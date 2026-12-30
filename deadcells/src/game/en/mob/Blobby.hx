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
        var onSlope: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        onSlope = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var m1: LevelMap = (this._level == null ? null : this._level.map);
                        onSlope = this.cx >= 0 && this.cx < m1.wid && this.cy >= 0 && this.cy < m1.hei && m1.collisions[this.cx + this.cy * m1.wid] & 512 != 0;
                    } else {
                        onSlope = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var m2: LevelMap = (this._level == null ? null : this._level.map);
                    onSlope = this.cx >= 0 && this.cx < m2.wid && this.cy >= 0 && this.cy < m2.hei && m2.collisions[this.cx + this.cy * m2.wid] & 512 != 0;
                } else {
                    onSlope = false;
                }
            } else {
                onSlope = false;
            }
        } else {
            onSlope = false;
        }
        if (onSlope) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, 0.5, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, 0.5, function(): Bool {
        var onSlope: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        onSlope = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var m1: LevelMap = (this._level == null ? null : this._level.map);
                        onSlope = this.cx >= 0 && this.cx < m1.wid && this.cy >= 0 && this.cy < m1.hei && m1.collisions[this.cx + this.cy * m1.wid] & 512 != 0;
                    } else {
                        onSlope = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var m2: LevelMap = (this._level == null ? null : this._level.map);
                    onSlope = this.cx >= 0 && this.cx < m2.wid && this.cy >= 0 && this.cy < m2.hei && m2.collisions[this.cx + this.cy * m2.wid] & 512 != 0;
                } else {
                    onSlope = false;
                }
            } else {
                onSlope = false;
            }
        } else {
            onSlope = false;
        }
        if (onSlope) {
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
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUse = () -> {
            var aTarget2: Entity = this.aTarget;
            var var4: Float;
            if (aTarget2 == null) {
                var4 = 99999.0;
            } else {
                var var19: Float;
                if (aTarget2 == null) {
                    var19 = 99999.0;
                } else {
                    var scale=0.020833333333333332;            var var27: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var var43: Float = this.cy + this.yr - scale * this.hei - (aTarget2.cy + aTarget2.yr - scale * aTarget2.hei);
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
        atk.dynOnChargeStart = function():Void {
            this.setAffectS(5, inf.charge + inf.lockAiAfter);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.sprScaleY; }, function(atk: Dynamic): Void { this.sprScaleY = cast(atk, Float); }, null, 0.0, TType.TElasticStart, inf.charge * 1000.0);
            var var37: (Void -> Float) = function(): Float {return this.sprScaleX=2.0-this.sprScaleY;};
            var var21: (Void -> Void);
            var21 = var37;
            _tween.update(var21);
            this.delayer.addS(null, function() {
                var fx2: Fx = this._level.fx;
                var var22: Float = this.cx + this.xr;
                var var29: Float = this.cy + this.yr;
                var radius2: Float = this.radius;
                if (this._infos == null) {
                    var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var flesh12: Null<Int> = this._infos.flesh1;
                if (this._infos == null) {
                    var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                    this._infos = get3;
                }
                fx2.dirtExplosion(var22 * 24.0, var29 * 24.0, radius2, cast(flesh12, Int), cast(this._infos.flesh2, Int), true);
            }, cast(inf.props.delay, Float));
            this.spr.get_anim().play("stunIdle", null, null).stopOnLastFrame().reverse();
            atk.playChargeSfx(null, null);
        };
        atk.dynOnChargeComplete = function():Void {
            var propsRange: Float = cast(inf.props.range, Int);
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper((cast Bresenham.getDisc(this.aTarget.cx, this.aTarget.cy, Std.int(propsRange)) : Array<h2d.col.IPoint>));
            for (var97 in 0...dh.elementsCount) {
                var out2: Bool;
                out2 = dh.all[var97].out;
                var var192: Bool;
                if (!out2) {
                    var var101: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var101 = dh.all[var97];
                    var item2: h2d.col.IPoint;
                    item2 = var101.item;
                    var var22: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK2:Int=17;                var var110: Int;
                    var110 = item2.x + item2.y * var22.wid;
                    var var28: Bool;
                    if (var110 >= var22.fastSpots.length) {
                        var28 = false;
                    } else {
                        var var29: SpotFlags;
                        var29 = var22.fastSpots[var110];
                        if (var29 != null && (spotK2 > 31 ? var29.high : var29.low) & 1 << spotK2 != 0) { var28 = true; } else { var28 = false; }
                    }
                    var var142: Bool;
                    if (!var28) {
                        var var27: LevelMap = (this._level == null ? null : this._level.map);
                        var x2: Int;
                        x2 = item2.x;
                        var var129: Int;
                        var129 = item2.y - 1;
                        var var31: Bool;
                        if (x2 >= 0 && x2 < var27.wid && var129 >= 0 && var129 < var27.hei) {
                            var31 = var27.collisions[x2 + var129 * var27.wid] & 1 != 0;
                        } else {
                            var31 = true;
                        }
                        var142 = !var31;
                    } else {
                        var142 = false;
                    }
                    var var166: Bool;
                    if (var142) {
                        var var145: LevelMap = (this._level == null ? null : this._level.map);
                        var x3: Int;
                        x3 = item2.x;
                        var y3: Int;
                        y3 = item2.y;
                        var var36: Bool;
                        if (x3 >= 0 && x3 < var145.wid && y3 >= 0 && y3 < var145.hei) {
                            var36 = var145.collisions[x3 + y3 * var145.wid] & 1 != 0;
                        } else {
                            var36 = true;
                        }
                        var166 = !var36;
                    } else {
                        var166 = false;
                    }
                    var var37: Bool;
                    if (var166) {
                        var var169: LevelMap = (this._level == null ? null : this._level.map);
                        var x4: Int;
                        x4 = item2.x;
                        var var175: Int;
                        var175 = item2.y + 1;
                        if (x4 >= 0 && x4 < var169.wid && var175 >= 0 && var175 < var169.hei) {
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
                    dh.all[var97].out = true;
                }
            }
            for (var199 in 0...dh.elementsCount) {
                var var242: Bool;
                if (!dh.all[var199].out) {
                    var var207: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var207 = dh.all[var199];
                    var item5: h2d.col.IPoint;
                    item5 = var207.item;
                    var var214: LevelMap = (this._level == null ? null : this._level.map);
                    var var39:Platform=var214.platformGrid[item5.x+(item5.y+1)*var214.wid];
                    var242 = var39 == null || var39.wid < 3 || item5.x - var39.left < 2 || var39.left + var39.wid - 1 - item5.x < 2;
                } else {
                    var242 = false;
                }
                if (var242) {
                    dh.all[var199].out = true;
                }
            }
            for (var250 in 0...dh.elementsCount) {
                if (!dh.all[var250].out) {
                    var var258: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var258 = dh.all[var250];
                    var score2: Float;
                    score2 = var258.score;
                    var var40: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var40 = dh.all[var250];
                    var item7: h2d.col.IPoint;
                    item7 = var40.item;
                    var checkSpecial:Bool=false;var flag:Null<Int>=null;                var var269: Entity;
                    var269 = this;
                    var var270: Int;
                    var270 = item7.x;
                    var var271: Int;
                    var271 = item7.y;
                    var var273: Int;
                    var273 = this.aTarget.cx;
                    var var276: Int;
                    var276 = this.aTarget.cy;
                    var var278: LevelMap = (var269._level == null ? null : var269._level.map);
                    var var281: Bool;
                    if (var278 == null) {
                        var281 = true;
                    } else {
                        var var283: LevelMap = (var269._level == null ? null : var269._level.map);
                        var var319: LevelMap;
                        var var325: Array<Int>;
                        var var326: Int;
                        var var328: Int;
                        var var330: Int;
                        var var372: Bool;
                        if (!(var270 >= 0 && var270 < var283.wid && var271 >= 0 && var271 < var283.hei && (!var283.hasColl(var270,var271) || var283.collisions[var270 + var271 * var283.wid] & 4 != 0))){
                            if(checkSpecial){
                                if (var269._level == null) {
                                    var319 = null;
                                } else {
                                    var319 = var269._level.map;
                                }
                                if (var270 >= 0 && var270 < var319.wid && var271 >= 0 && var271 < var319.hei) {
                                    var330 =var319.collisions[var270+var271*var319.wid];
                                    if (var330 & 8 != 0) {
                                        if (var319.hasColl(var270, var271 + 1)) {
                                            var above=var271-1;                                                var372 = var270 >= 0 && var270 < var319.wid && above >= 0 && above < var319.hei && var319.collisions[var270 + (above) * var319.wid] & 512 != 0;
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
                        }else{var372=true;}
                        if (!var372) {
                            if (flag != null) {
                                var var374: LevelMap = (var269._level == null ? null : var269._level.map);
                                var var376: Int;
                                var376 = cast(flag,Int);
                                var var379: Int;
                                var379 = var270 + var271 * var374.wid;
                                if (var379 >= var374.fastSpots.length) {
                                    var281 = false;
                                } else {
                                    var var385: SpotFlags;
                                    var385 = var374.fastSpots[var379];
                                    var var394: Bool;
                                    if (var385 != null && (var376 > 31 ? var385.high : var385.low) & 1 << var376 != 0) { var394 = true; } else { var394 = false; }
                                    var281 = var394;
                                }
                            } else {
                                var281 = false;
                            }
                        } else {
                            var281 = true;
                        }
                    }
                    var var520: Bool;
                    if (var281) {
                        var var398: LevelMap = (var269._level == null ? null : var269._level.map);
                        var var401: Bool;
                        if (var398 == null) {
                            var401 = true;
                        } else {
                            var var403: LevelMap = (var269._level == null ? null : var269._level.map);
                            var var439: LevelMap;
                            var var445: Array<Int>;
                            var var446: Int;
                            var var448: Int;
                            var var450: Int;
                            var var494: Bool;
                            if (!(var273 >= 0 && var273 < var403.wid && var276 >= 0 && var276 < var403.hei && (!var403.hasColl(var273,var276) || var403.collisions[var273 + var276 * var403.wid] & 4 != 0))){
                                if(checkSpecial){
                                    if (var269._level == null) {
                                        var439 = null;
                                    } else {
                                        var439 = var269._level.map;
                                    }
                                    if (var273 >= 0 && var273 < var439.wid && var276 >= 0 && var276 < var439.hei) {
                                        var450 =var439.collisions[var273+var276*var439.wid];
                                        if (var450 & 8 != 0) {
                                            if (var439.hasColl(var273, var276 + 1)) {
                                                var above=var276-1;                                                    var494 = var273 >= 0 && var273 < var439.wid && above >= 0 && above < var439.hei && var439.collisions[var273 + (above) * var439.wid] & 512 != 0;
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
                            }else{var494=true;}
                            if (!var494) {
                                if (flag != null) {
                                    var var496: LevelMap = (var269._level == null ? null : var269._level.map);
                                    var var498: Int;
                                    var498 = cast(flag,Int);
                                    var var501: Int;
                                    var501 = var273 + var276 * var496.wid;
                                    if (var501 >= var496.fastSpots.length) {
                                        var401 = false;
                                    } else {
                                        var var507: SpotFlags;
                                        var507 = var496.fastSpots[var501];
                                        var var516: Bool;
                                        if (var507 != null && (var498 > 31 ? var507.high : var507.low) & 1 << var498 != 0) { var516 = true; } else { var516 = false; }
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
                    var var523: Bool;
                    if (var520) {
                        var523 = false;
                    } else {
                        var var524: Int;
                        var524 = var276 - var271;
                        var var525: Int;
                        var525 = var273 - var270;
                        var var527: Int;
                        var527 = (var524 < 0 ? -var524 : var524);
                        var var529: Int;
                        var529 = (var525 < 0 ? -var525 : var525);
                        var var530: Bool;
                        var530 = var527 > var529;
                        if (var530){
                            var var531: Int;
                            var531 = var270;
                            var270 = var271;
                            var271 = var531;
                            var var532: Int;
                            var532 = var273;
                            var273 = var276;
                            var276 = var532;
                        }
                        if (var273 < var270) {
                            var var533: Int;
                            var533 = var270;
                            var270 = var273;
                            var273 = var533;
                            var var534: Int;
                            var534 = var271;
                            var271 = var276;
                            var276 = var534;
                        }
                        var var535: Int;
                        var535 = var273 - var270;
                        var var536: Int;
                        var536 = var276 - var271;
                        var var537: Int;
                        var var537T: Int = (var536 < 0 ? -var536 : var536);
                        var537 = Math.floor(var537T);
                        var var540: Int;
                        var540 = Math.floor(var535 / 2.0);
                        var var49: Int;
                        var49 = var271;
                        var var50: Int;
                        var50 = (var271 < var276 ? 1 : -1);
                        var var541: Bool;
                        var541 = true;
                        if (var530) {
                            var var53: Int;
                            var53 = var273 + 1;
                            for (var542 in var270...var53) {
                                var var544: LevelMap = (var269._level == null ? null : var269._level.map);
                                var var52: Bool;
                                if (var544 == null) {
                                    var52 = true;
                                } else {
                                    var var547: LevelMap = (var269._level == null ? null : var269._level.map);
                                    var var580: LevelMap;
                                    var var586: Array<Int>;
                                    var var587: Int;
                                    var var589: Int;
                                    var var591: Int;
                                    var var60: Bool;
                                    if (!(var49 >= 0 && var49 < var547.wid && var542 >= 0 && var542 < var547.hei && (!var547.hasColl(var49,var542) || var547.collisions[var49 + var542 * var547.wid] & 4 != 0))){
                                        if(checkSpecial){
                                            if (var269._level == null) {
                                                var580 = null;
                                            } else {
                                                var580 = var269._level.map;
                                            }
                                            if (var49 >= 0 && var49 < var580.wid && var542 >= 0 && var542 < var580.hei) {
                                                var591 =var580.collisions[var49+var542*var580.wid];
                                                if (var591 & 8 != 0) {
                                                    if (var580.hasColl(var49, var542 + 1)) {
                                                        var above=var542-1;                                                            var60 = var49 >= 0 && var49 < var580.wid && above >= 0 && above < var580.hei && var580.collisions[var49 + (above) * var580.wid] & 512 != 0;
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
                                    }else{var60=true;}
                                    if (!var60) {
                                        if (flag != null) {
                                            var var634: LevelMap = (var269._level == null ? null : var269._level.map);
                                            var var636: Int;
                                            var636 = cast(flag,Int);
                                            var var639: Int;
                                            var639 = var49 + var542 * var634.wid;
                                            if (var639 >= var634.fastSpots.length) {
                                                var52 = false;
                                            } else {
                                                var var645: SpotFlags;
                                                var645 = var634.fastSpots[var639];
                                                var var654: Bool;
                                                if (var645 != null && (var636 > 31 ? var645.high : var645.low) & 1 << var636 != 0) { var654 = true; } else { var654 = false; }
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
                                var var658: Int;
                                var658 = var540 - var537;
                                var540 = var658;
                                if (var658 < 0) {
                                    var49 += var50;
                                    var540 += var535;
                                }
                            }
                        } else {
                            var var664: Int;
                            var664 = var273 + 1;
                            for (var665 in var270...var664) {
                                var var667: LevelMap = (var269._level == null ? null : var269._level.map);
                                var var670: Bool;
                                if (var667 == null) {
                                    var670 = true;
                                } else {
                                    var var672: LevelMap = (var269._level == null ? null : var269._level.map);
                                    var var708: LevelMap;
                                    var var714: Array<Int>;
                                    var var715: Int;
                                    var var717: Int;
                                    var var719: Int;
                                    var var763: Bool;
                                    if (!(var665 >= 0 && var665 < var672.wid && var49 >= 0 && var49 < var672.hei && (!var672.hasColl(var665,var49) || var672.collisions[var665 + var49 * var672.wid] & 4 != 0))){
                                        if(checkSpecial){
                                            if (var269._level == null) {
                                                var708 = null;
                                            } else {
                                                var708 = var269._level.map;
                                            }
                                            if (var665 >= 0 && var665 < var708.wid && var49 >= 0 && var49 < var708.hei) {
                                                var719 =var708.collisions[var665+var49*var708.wid];
                                                if (var719 & 8 != 0) {
                                                    if (var708.hasColl(var665, var49 + 1)) {
                                                        var above=var49-1;                                                            var763 = var665 >= 0 && var665 < var708.wid && above >= 0 && above < var708.hei && var708.collisions[var665 + (above) * var708.wid] & 512 != 0;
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
                                    }else{var763=true;}
                                    if (!var763) {
                                        if (flag != null) {
                                            var var765: LevelMap = (var269._level == null ? null : var269._level.map);
                                            var var767: Int;
                                            var767 = cast(flag,Int);
                                            var var770: Int;
                                            var770 = var665 + var49 * var765.wid;
                                            if (var770 >= var765.fastSpots.length) {
                                                var670 = false;
                                            } else {
                                                var var776: SpotFlags;
                                                var776 = var765.fastSpots[var770];
                                                var var785: Bool;
                                                if (var776 != null && (var767 > 31 ? var776.high : var776.low) & 1 << var767 != 0) { var785 = true; } else { var785 = false; }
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
                                var var789: Int;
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
            for (var796 in 0...dh.elementsCount) {
                if (!dh.all[var796].out) {
                    var var827: Bool;
                    if (this.aTarget.dx != 0.0) {
                        var aTargetDx: Float;
                        aTargetDx = this.aTarget.dx;
                        var var811: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                        var811 = dh.all[var796];
                        var x5: Int;
                        x5 = (var811.item : h2d.col.IPoint).x;
                        var var821: Float;
                        var821 = x5 - this.aTarget.cx;
                        var827 = (aTargetDx > 0.0 ? 1 : (aTargetDx < 0.0 ? -1 : 0)) == (var821 > 0.0 ? 1 : (var821 < 0.0 ? -1 : 0));
                    } else {
                        var827 = false;
                    }
                    var var830: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var830 = dh.all[var796];
                    var830.score += (var827 ? 5.0 : 0.0);
                }
            }
            for (var837 in 0...dh.elementsCount) {
                if (!dh.all[var837].out) {
                    var var845: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var845 = dh.all[var837];
                    var item10: h2d.col.IPoint;
                    item10 = var845.item;
                    var aTarget7: Entity;
                    aTarget7 = this.aTarget;
                    var cx3: Float;
                    cx3 = aTarget7.cx;
                    var var855: Float;
                    var855 = cx3 + aTarget7.xr;
                    var cy3: Float;
                    cy3 = aTarget7.cy;
                    var var859: Float;
                    var859 = cy3 + aTarget7.yr;
                    var var863: Float;
                    var863 = var859 - 0.020833333333333332 * aTarget7.hei;
                    var var867: Float;
                    var867 = item10.x + 0.5;
                    var var870: Float;
                    var870 = item10.y + 0.5;
                    var var873: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var873 = dh.all[var837];
                    var score3: Float;
                    score3 = var873.score;
                    var var881: Float;
                    var881 = Math.sqrt((var855 - var867) * (var855 - var867) + (var863 - var870) * (var863 - var870));
                    var var882: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var882 = inf;
                    var873.score = score3 + -Math.abs(var881 - cast(var882.props.x, Float));
                }
            }
            for (var890 in 0...dh.elementsCount) {
                if (!dh.all[var890].out) {
                    var var898: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var898 = dh.all[var890];
                    var item12: h2d.col.IPoint;
                    item12 = var898.item;
                    var cx5: Float;
                    cx5 = this.cx;
                    var var908: Float;
                    var908 = cx5 + this.xr;
                    var cy5: Float;
                    cy5 = this.cy;
                    var var914: Float;
                    var914 = cy5 + this.yr;
                    var var919: Float;
                    var919 = var914 - 0.020833333333333332 * this.hei;
                    var var923: Float;
                    var923 = item12.x + 0.5;
                    var var927: Float;
                    var927 = item12.y + 0.5;
                    var var930: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var930 = dh.all[var890];
                    var930.score += Math.sqrt((var908 - var923) * (var908 - var923) + (var919 - var927) * (var919 - var927));
                }
            }
            for (var944 in 0...dh.elementsCount) {
                if (!dh.all[var944].out) {
                    var var952: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var952 = dh.all[var944];
                    var score4: Float;
                    score4 = var952.score;
                    var aTargetCy: Int;
                    aTargetCy = this.aTarget.cy;
                    var var961: tool.DecisionHelper.DecisionElement<h2d.col.IPoint>;
                    var961 = dh.all[var944];
                    var item14: h2d.col.IPoint;
                    item14 = var961.item;
                    var952.score = score4 + -Math.abs(aTargetCy - item14.y);
                }
            }
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt == null) {
                pt = new h2d.col.IPoint(this.cx, this.cy);
            }
            this.setPosCase(pt.x, pt.y, null, null);
            var aTarget9: Entity = this.aTarget;
            var var983: Int;
            if (aTarget9 == null) {
                var983 = this.dir;
            } else {
                var var989: Float = this.cx + this.xr;
                var983 = ((aTarget9.cx + aTarget9.xr) * 24.0 < var989 * 24.0 ? -1 : 1);
            }
            var var999: Int = (var983 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var999) {
                this.onDirChange(var999);
            }
            this.dir = var999;
            var fx2: Fx = this._level.fx;
            var var1013: Float = this.cx + this.xr;
            var var1021: Float = this.cy + this.yr;
            if (this._infos == null) {
                var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                this._infos = get2;
            }
            var flesh12: Null<Int> = this._infos.flesh1;
            if (this._infos == null) {
                var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                this._infos = get3;
            }
            fx2.dirtExplosion(var1013 * 24.0, var1021 * 24.0, 3.0, cast(flesh12, Int), cast(this._infos.flesh2, Int), true);
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return this.sprScaleY; }, function(atk: Dynamic): Void { this.sprScaleY = cast(atk, Float); }, null, 1.0, TType.TElasticEnd, inf.lockAiAfter * 1000.0);
            var var1056: (Void -> Float) = function(): Float {return this.sprScaleX=2.0-this.sprScaleY;};
            var var87: (Void -> Void);
            var87 = var1056;
            _tween.update(var87);
            this.spr.get_anim().play("stun", null, null);
            atk.playReleaseSfx(null, null);
        };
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
            atk1.playChargeSfx(null, null);
            return;
        };
        atk1.dynOnCharging = (inf) -> {
            var f=0.32;var announce=1.0-f;
            this._level.fx.chargeSemiCircle((this.cx + this.xr) * 24.0 + this.dir * offset, (this.cy + this.yr) * 24.0 - this.hei * 0.5, inf1.radius * 24.0, Math.min(1.0, inf / announce), 30952);
            return;
        };
        atk1.dynOnAttackAnim = () -> {
            var var30: pr.Level;
            var var50: en.mob.Blobby;
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
            var var90: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
            var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
            var var104: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
            var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
            }
            atk1.playReleaseSfx(null, null);
            var start: Int = -3;
            var stop: Int = 6;
            var count: Int = 4;
            for (i in 0...count) {
                var fx2:Fx=this._level.fx;        var var74: Float = (this.cx + this.xr) * 24.0 + (i * (stop - start) / count + Math.random() * 0.35 * (Std.random(2) * 2 - 1) + start) * 24.0;var var80=(this.cy+this.yr)*24.0;
                if (this._infos == null) {
                    get2 = Data.mob.byId.get(this.type);
                    this._infos = get2;
                }
                var flesh12=this._infos.flesh1;
                if (this._infos == null) {
                    get3 = Data.mob.byId.get(this.type);
                    this._infos = get3;
                }
                fx2.dirtExplosion(var74,var80,5.0,cast(flesh12,Int),cast(this._infos.flesh2,Int),true);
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
        var var51: (Void -> Void);
        atk1.dynOnTouchEntity = (inf) -> {
            var var30: Int;
            var var248: Int;
            var var46: Bool;
            var var359: Int;
            var var50: Int;
            var var51: Int;
            var var53: Int;
            var var488: Int;
            var var611: Int;
            var var62: ((Int, Int) -> Bool);
            var get2: tool.Cooldown.CdInst;
            var var14: Bool;
            var var106: Bool;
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
            if (Std.is(inf, en.inter.Door) || Std.is(inf, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = this._level.map;
                }
                var tr0_eCx: Int = inf.cx;
                var tr0_eCy: Int = inf.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                var106 = this.sightCheckCase(inf.cx - 1, inf.cy, (null : Null<Int>)) || this.sightCheckCase(inf.cx + 1, inf.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((inf.cx + inf.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((inf.cy + inf.yr) * 24.0 - inf.hei * 0.5) / 24.0);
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
                        var106 = false;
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
                        var106 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        var106 = false;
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
                        var106 = tr0_var626;
                    }
                }
            }
            if (!var106) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
            if (a.isSuccess()) {
                inf.bump(cast(inf1.props.bump,Float)*(inf==null?this.dir:((this.cx+this.xr)*24.0>(inf.cx+inf.xr)*24.0?-1:1)),0.1,null);
                var cd2: tool.Cooldown = this.cd;
                var var701: Float = 0.5 * this.cd.baseFps;
                var var704: Bool;
                if (cd2.fastCheck.exists(1950351360)) {
                    var704 = true;
                } else {
                    var var709: Float = Math.ffloor(var701 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(1950351360);
                    if (get2 != null && var709 < get2.frames && false) {} else {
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
                                var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(1950351360, var709);
                                cd2.fastCheck.set(1950351360, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var704 = false;
                }
                if (!var704) {
                    atk1.playHitSfx(null, null);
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
            var var51: LevelMap;
            var var53: Int;
            var var54: Int;
            var var18: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            return var18 && this.aTarget != null;
        };
        atk2.dynOnChargeStart = () -> {
            var play2: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
            }
            play2.stopOnLastFrame();
            atk2.playChargeSfx(null, null);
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
            atk2.playReleaseSfx(null, null);
            return;
        };
        var var30: (Void -> ((Entity, tool.atk.AttackData) -> Void)) = () -> {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf2.power, null);
            var dir2: Int = this.dir;
            var ang: Float = (dir2 == 1 ? -cast(inf2.props.ang, Float) : 3.14 + cast(inf2.props.ang, Float));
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
                var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                this._infos = get2;
            }
            b.trailColor1 = cast(this._infos.flesh1, Int);
            if (this._infos == null) {
                var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
                this._infos = get3;
            }
            b.trailColor2 = cast(this._infos.flesh2, Int);
            b.tail = en.BulletTail.Line(16758801, 0.4, null);
            b.isHeavy = true;
            var var29: ((Entity, tool.atk.AttackData) -> Void) = function(inf: Entity, rtLiftedArg1: tool.atk.AttackData): Void {
                if (rtLiftedArg1.isSuccess()) {
                    this._level.fx.dirtExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 5.0, 6507316, 6451334);
                    inf.bump(this.dir * cast(inf2.props.bump, Float), 0.0, null);
                }
            };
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
        super.postUpdate();
        var var62: Bool;
        if (!super.isWalking()) {
            var anim: AnimManager = this.spr.get_anim();
            var62 = !anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "idle";
        } else {
            var62 = true;
        }
        var chirp: Bool;
        if (var62) {
            var cd2: tool.Cooldown = this.cd;
            var cdFps: tool.Cooldown = this.cd;
            var frames: Float = (0.1 + Math.random() * 0.19999999999999998) * cdFps.baseFps;
            chirp = !cd2._hasSetF(1952448512, frames, false);
        } else {
            chirp = false;
        }
        if (chirp) {
            var rearX: Float = (this.cx + this.xr) * 24.0 + this.dir * (this.radius + 24.0 * (0.3 + Math.random() * 0.2));
            var frontX: Float = (this.cx + this.xr) * 24.0 - this.dir * (this.radius * 1.5 + 24.0 * (0.3 + Math.random() * 1.5));
            var minX: Float = (rearX < frontX ? rearX : frontX);
            var maxX: Float = (frontX < rearX ? rearX : frontX);
            var x: Float = minX;
            while (maxX >= x) {
                var y: Float;
                y = (this.cy + this.yr) * 24.0;
                var caseX: Int;
                caseX = Std.int(x / 24.0);
                var var29: LevelMap = (this._level == null ? null : this._level.map);
                var cy2: Int;
                cy2 = this.cy;
                var var135: Bool = var29.hasColl(caseX, cy2);
                var var193: Bool;
                if (!var135) {
                    var var33: LevelMap = (this._level == null ? null : this._level.map);
                    var var31: Int = this.cy + 1;
                    if (caseX >= 0 && caseX < var33.wid && var31 >= 0 && var31 < var33.hei) {
if (caseX >= 0 && caseX < var33.wid && var31 >= 0 && var31 < var33.hei) {
if (var33.collisions[caseX + var31 * var33.wid] & 8 != 0) {
                        if (var33.hasColl(caseX, var31 + 1)) {
                            var193 = ({ var probeY: Int = var31 - 1; caseX >= 0 && caseX < var33.wid && probeY >= 0 && probeY < var33.hei && var33.collisions[caseX + probeY * var33.wid] & 512 != 0; });
                        } else {
                            var193 = true;
                        }
                    } else {var193 = false;}
} else {var193 = false;}
} else {
                        var193 = false;
                    }
                } else {
                    var193 = false;
                }
                var var213: Bool;
                if (var193) {
                    var map2: LevelMap;
                    map2 = this._level.map;
                    var spotK: Int = cast 5;
                    var var200: Int;
                    var200 = this.cx + this.cy * map2.wid;
                    var var40: Bool;
                    if (var200 >= map2.fastSpots.length) {
                        var40 = false;
                    } else {
                        var var41: SpotFlags;
                        var41 = map2.fastSpots[var200];
                        if (var41 != null && (spotK > 31 ? var41.high : var41.low) & 1 << spotK != 0) { var40 = true; } else { var40 = false; }
                    }
                    var213 = !var40;
                } else {
                    var213 = false;
                }
                if (var213) {
                    this._level.fx.aoeOil(x, y, ({
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        this._infos.flesh1;
                    }), ({
                        if (this._infos == null) {
                            this._infos = Data.mob.byId.get(this.type);
                        }
                        this._infos.flesh2;
                    }));
                }
                x += (0.75 + Math.random() * 0.25) * 24.0;
            }
        }
        var var296: Bool;
        var296 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (var296 && super.isWalking() && this.spr != null && this.spr.get_anim() != null) {
            var var306: AnimInstance = this.spr.get_anim().stack[0];
            if (var306 != null) {
                var var328: Float;
                var328 = 1.0 - Math.cos((this.spr.frame + this.spr.get_anim().stack[0].curFrameCpt) / 4.0 * Math.PI);
                var spr2: HSprite;
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.scaleX = this.dir * (1.0 + var328 * 0.1);
                var spr3: HSprite;
                spr3 = this.spr;
                var sprScaleX: Float;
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
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).setAffectS(5, (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).charge + (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).lockAiAfter);
        var tw2: Tweenie = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY; }, function(atk: Dynamic): Void { (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY = cast(atk, Float); }, null, 0.0, TType.TElasticStart, (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).charge * 1000.0);
        var var37: (Void -> Float) = function(): Float {
        var var1: en.mob.Blobby = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
        var var5: Float = 2.0 - (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY;
        var1.sprScaleX = var5;
        return var5;
    };
        var var21: (Void -> Void);
        var21 = var37;
        _tween.update(var21);
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).delayer.addS(null, function() {
        var fx2: Fx = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.fx;
        var var22: Float = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).cx + (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).xr;
        var var29: Float = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).cy + (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).yr;
        var radius2: Float = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).radius;
        if ((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos = get2;
        }
        var flesh12: Null<Int> = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos.flesh1;
        if ((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos = get3;
        }
        fx2.dirtExplosion(var22 * 24.0, var29 * 24.0, radius2, cast(flesh12, Int), cast((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos.flesh2, Int), true);
    }, cast((switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).props.delay, Float));
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).spr.get_anim().play("stunIdle", null, null).stopOnLastFrame().reverse();
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, __param, _): __param; }).playChargeSfx(null, null);
    }

    public static function __anon_27445(inf: __ClosureCtx_12355): Void {
        var propsRange: Float = cast((switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).props.range, Int);
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast Bresenham.getDisc((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).aTarget.cx, (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).aTarget.cy, Std.int(propsRange)) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var97 in 0...dhElementsCount) {
            var dhAll: Array<Dynamic>;
            dhAll = dh.all;
            var out2: Bool;
            out2 = dh.all[var97].out;
            var var192: Bool;
            if (!out2) {
                var dhAll2: Array<Dynamic>;
                dhAll2 = dh.all;
                var var101: tool.DecisionHelper.DecisionElement<Dynamic>;
                var101 = dh.all[var97];
                var item3: Dynamic;
                item3 = var101.item;
                var item2: h2d.col.IPoint;
                item2 = var101.item;
                var var105: en.mob.Blobby;
                var105 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var var22: LevelMap = (var105._level == null ? null : (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map);
                var wid2: Int;
                wid2 = var22.wid;
                var var110: Int;
                var110 = item2.x + item2.y * var22.wid;
                var var28: Bool;
                if (var110 >= var22.fastSpots.length) {
                    var28 = false;
                } else {
                    var fastSpots2: Array<Dynamic>;
                    fastSpots2 = var22.fastSpots;
                    var var29: SpotFlags;
                    var29 = var22.fastSpots[var110];
                    var spotK2: Int = 17;
                    if (var29 != null && (spotK2 > 31 ? var29.high : var29.low) & 1 << spotK2 != 0) { var28 = true; } else { var28 = false; }
                }
                var var142: Bool;
                if (!var28) {
                    var var123: en.mob.Blobby;
                    var123 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    var var27: LevelMap = (var123._level == null ? null : (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map);
                    var x2: Int;
                    x2 = item2.x;
                    var y2: Int;
                    y2 = item2.y;
                    var var129: Int;
                    var129 = item2.y - 1;
                    var var31: Bool;
                    if (x2 >= 0 && x2 < var27.wid && var129 >= 0 && var129 < var27.hei) {
                        var wid3: Int;
                        wid3 = var27.wid;
                        var31 = var27.collisions[x2 + var129 * var27.wid] & 1 != 0;
                    } else {
                        var31 = true;
                    }
                    var142 = !var31;
                } else {
                    var142 = false;
                }
                var var166: Bool;
                if (var142) {
                    var var143: en.mob.Blobby;
                    var143 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    var var145: LevelMap = (var143._level == null ? null : (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map);
                    var x3: Int;
                    x3 = item2.x;
                    var y3: Int;
                    y3 = item2.y;
                    var var36: Bool;
                    if (x3 >= 0 && x3 < var145.wid && y3 >= 0 && y3 < var145.hei) {
                        var wid5: Int;
                        wid5 = var145.wid;
                        var36 = var145.collisions[x3 + y3 * var145.wid] & 1 != 0;
                    } else {
                        var36 = true;
                    }
                    var166 = !var36;
                } else {
                    var166 = false;
                }
                var var37: Bool;
                if (var166) {
                    var var167: en.mob.Blobby;
                    var167 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    var var169: LevelMap = (var167._level == null ? null : (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map);
                    var x4: Int;
                    x4 = item2.x;
                    var y4: Int;
                    y4 = item2.y;
                    var var175: Int;
                    var175 = item2.y + 1;
                    if (x4 >= 0 && x4 < var169.wid && var175 >= 0 && var175 < var169.hei) {
                        var wid6: Int;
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
                var dhAll3: Array<Dynamic>;
                dhAll3 = dh.all;
                dh.all[var97].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var199 in 0...dhElementsCount2) {
            var dhAll4: Array<Dynamic>;
            dhAll4 = dh.all;
            var var242: Bool;
            if (!dh.all[var199].out) {
                var dhAll5: Array<Dynamic>;
                dhAll5 = dh.all;
                var var207: tool.DecisionHelper.DecisionElement<Dynamic>;
                var207 = dh.all[var199];
                var item4: Dynamic;
                item4 = var207.item;
                var item5: h2d.col.IPoint;
                item5 = var207.item;
                var var212: en.mob.Blobby;
                var212 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var var214: LevelMap = (var212._level == null ? null : (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._level.map);
                var y5: Int;
                y5 = item5.y;
                var var221: Int;
                var221 = item5.y + 1;
                var wid7: Int;
                wid7 = var214.wid;
                var var39: Platform;
                var39 = var214.platformGrid[item5.x + var221 * var214.wid];
                var242 = var39 == null || var39.wid < 3 || item5.x - var39.left < 2 || var39.left + var39.wid - 1 - item5.x < 2;
            } else {
                var242 = false;
            }
            if (var242) {
                var dhAll6: Array<Dynamic>;
                dhAll6 = dh.all;
                dh.all[var199].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var250 in 0...dhElementsCount3) {
            var dhAll7: Array<Dynamic>;
            dhAll7 = dh.all;
            if (!dh.all[var250].out) {
                var dhAll8: Array<Dynamic>;
                dhAll8 = dh.all;
                var var258: tool.DecisionHelper.DecisionElement<Dynamic>;
                var258 = dh.all[var250];
                var score2: Float;
                score2 = var258.score;
                var dhAll9: Array<Dynamic>;
                dhAll9 = dh.all;
                var var40: tool.DecisionHelper.DecisionElement<Dynamic>;
                var40 = dh.all[var250];
                var item6: Dynamic;
                item6 = var40.item;
                var item7: h2d.col.IPoint;
                item7 = var40.item;
                var var268: en.mob.Blobby;
                var268 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var var269: Entity;
                var269 = var268;
                var var270: Int;
                var270 = item7.x;
                var var271: Int;
                var271 = item7.y;
                var var272: en.mob.Blobby;
                var272 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var aTarget2: Entity;
                aTarget2 = var272.aTarget;
                var var273: Int;
                var273 = var272.aTarget.cx;
                var var274: en.mob.Blobby;
                var274 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var aTarget3: Entity;
                aTarget3 = var274.aTarget;
                var var276: Int;
                var276 = var274.aTarget.cy;
                var var278: LevelMap = (var269._level == null ? null : var269._level.map);
                var var281: Bool;
                if (var278 == null) {
                    var281 = true;
                } else {
                    var var283: LevelMap = (var269._level == null ? null : var269._level.map);
                    var var319: LevelMap;
                    var var325: Array<Int>;
                    var var326: Int;
                    var var328: Int;
                    var var330: Int;
                    var var372: Bool;
                    if (var270 >= 0 && var270 < var283.wid && var271 >= 0 && var271 < var283.hei) {
                        var var305: Bool;
                        if (var270 >= 0 && var270 < var283.wid && var271 >= 0 && var271 < var283.hei) {
                            var wid8: Int;
                            wid8 = var283.wid;
                            var305 = var283.collisions[var270 + var271 * var283.wid] & 1 != 0;
                        } else {
                            var305 = true;
                        }
                        if (var305) {
                            var wid9: Int;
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
                                            if (var319.hasColl(var270, var271 + 1)) {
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
                                    if (var319.hasColl(var270, var271 + 1)) {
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
                            var var374: LevelMap = (var269._level == null ? null : var269._level.map);
                            var var376: Int;
                            var376 = cast(null, Int);
                            var wid10: Int;
                            wid10 = var374.wid;
                            var var379: Int;
                            var379 = var270 + var271 * var374.wid;
                            if (var379 >= var374.fastSpots.length) {
                                var281 = false;
                            } else {
                                var fastSpots3: Array<Dynamic>;
                                fastSpots3 = var374.fastSpots;
                                var var385: SpotFlags;
                                var385 = var374.fastSpots[var379];
                                var var394: Bool;
                                if (var385 != null && (var376 > 31 ? var385.high : var385.low) & 1 << var376 != 0) { var394 = true; } else { var394 = false; }
                                var281 = var394;
                            }
                        } else {
                            var281 = false;
                        }
                    } else {
                        var281 = true;
                    }
                }
                var var520: Bool;
                if (var281) {
                    var var398: LevelMap = (var269._level == null ? null : var269._level.map);
                    var var401: Bool;
                    if (var398 == null) {
                        var401 = true;
                    } else {
                        var var403: LevelMap = (var269._level == null ? null : var269._level.map);
                        var var439: LevelMap;
                        var var445: Array<Int>;
                        var var446: Int;
                        var var448: Int;
                        var var450: Int;
                        var var494: Bool;
                        if (var273 >= 0 && var273 < var403.wid && var276 >= 0 && var276 < var403.hei) {
                            var var425: Bool;
                            if (var273 >= 0 && var273 < var403.wid && var276 >= 0 && var276 < var403.hei) {
                                var wid11: Int;
                                wid11 = var403.wid;
                                var425 = var403.collisions[var273 + var276 * var403.wid] & 1 != 0;
                            } else {
                                var425 = true;
                            }
                            if (var425) {
                                var wid12: Int;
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
                                                if (var439.hasColl(var273, var276 + 1)) {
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
                                        if (var439.hasColl(var273, var276 + 1)) {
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
                                var var496: LevelMap = (var269._level == null ? null : var269._level.map);
                                var var498: Int;
                                var498 = cast(null, Int);
                                var wid13: Int;
                                wid13 = var496.wid;
                                var var501: Int;
                                var501 = var273 + var276 * var496.wid;
                                if (var501 >= var496.fastSpots.length) {
                                    var401 = false;
                                } else {
                                    var fastSpots4: Array<Dynamic>;
                                    fastSpots4 = var496.fastSpots;
                                    var var507: SpotFlags;
                                    var507 = var496.fastSpots[var501];
                                    var var516: Bool;
                                    if (var507 != null && (var498 > 31 ? var507.high : var507.low) & 1 << var498 != 0) { var516 = true; } else { var516 = false; }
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
                var var523: Bool;
                if (var520) {
                    var523 = false;
                } else {
                    var var524: Int;
                    var524 = var276 - var271;
                    var var525: Int;
                    var525 = var273 - var270;
                    var var527: Int;
                    var527 = (var524 < 0 ? -var524 : var524);
                    var var529: Int;
                    var529 = (var525 < 0 ? -var525 : var525);
                    var var530: Bool;
                    var530 = var527 > var529;
                    if (var527 > var529) {
                        var var531: Int;
                        var531 = var270;
                        var270 = var271;
                        var271 = var531;
                        var var532: Int;
                        var532 = var273;
                        var273 = var276;
                        var276 = var532;
                    }
                    if (var273 < var270) {
                        var var533: Int;
                        var533 = var270;
                        var270 = var273;
                        var273 = var533;
                        var var534: Int;
                        var534 = var271;
                        var271 = var276;
                        var276 = var534;
                    }
                    var var535: Int;
                    var535 = var273 - var270;
                    var var536: Int;
                    var536 = var276 - var271;
                    var var537: Int;
                    var var537T: Int = (var536 < 0 ? -var536 : var536);
                    var537 = Math.floor(var537T);
                    var var540: Int;
                    var540 = Math.floor(var535 / 2.0);
                    var var49: Int;
                    var49 = var271;
                    var var50: Int;
                    var50 = (var271 < var276 ? 1 : -1);
                    var var541: Bool;
                    var541 = true;
                    if (var530) {
                        var var53: Int;
                        var53 = var273 + 1;
                        for (var542 in var270...var53) {
                            var var544: LevelMap = (var269._level == null ? null : var269._level.map);
                            var var52: Bool;
                            if (var544 == null) {
                                var52 = true;
                            } else {
                                var var547: LevelMap = (var269._level == null ? null : var269._level.map);
                                var var580: LevelMap;
                                var var586: Array<Int>;
                                var var587: Int;
                                var var589: Int;
                                var var591: Int;
                                var var60: Bool;
                                if (var49 >= 0 && var49 < var547.wid && var542 >= 0 && var542 < var547.hei) {
                                    var var566: Bool;
                                    if (var49 >= 0 && var49 < var547.wid && var542 >= 0 && var542 < var547.hei) {
                                        var wid4: Int;
                                        wid4 = var547.wid;
                                        var566 = var547.collisions[var49 + var542 * var547.wid] & 1 != 0;
                                    } else {
                                        var566 = true;
                                    }
                                    if (var566) {
                                        var wid14: Int;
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
                                                        if (var580.hasColl(var49, var542 + 1)) {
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
                                                if (var580.hasColl(var49, var542 + 1)) {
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
                                        var var634: LevelMap = (var269._level == null ? null : var269._level.map);
                                        var var636: Int;
                                        var636 = cast(null, Int);
                                        var wid15: Int;
                                        wid15 = var634.wid;
                                        var var639: Int;
                                        var639 = var49 + var542 * var634.wid;
                                        if (var639 >= var634.fastSpots.length) {
                                            var52 = false;
                                        } else {
                                            var fastSpots5: Array<Dynamic>;
                                            fastSpots5 = var634.fastSpots;
                                            var var645: SpotFlags;
                                            var645 = var634.fastSpots[var639];
                                            var var654: Bool;
                                            if (var645 != null && (var636 > 31 ? var645.high : var645.low) & 1 << var636 != 0) { var654 = true; } else { var654 = false; }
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
                            var var658: Int;
                            var658 = var540 - var537;
                            var540 = var658;
                            if (var658 < 0) {
                                var49 += var50;
                                var540 += var535;
                            }
                        }
                    } else {
                        var var664: Int;
                        var664 = var273 + 1;
                        for (var665 in var270...var664) {
                            var var667: LevelMap = (var269._level == null ? null : var269._level.map);
                            var var670: Bool;
                            if (var667 == null) {
                                var670 = true;
                            } else {
                                var var672: LevelMap = (var269._level == null ? null : var269._level.map);
                                var var708: LevelMap;
                                var var714: Array<Int>;
                                var var715: Int;
                                var var717: Int;
                                var var719: Int;
                                var var763: Bool;
                                if (var665 >= 0 && var665 < var672.wid && var49 >= 0 && var49 < var672.hei) {
                                    var var694: Bool;
                                    if (var665 >= 0 && var665 < var672.wid && var49 >= 0 && var49 < var672.hei) {
                                        var wid16: Int;
                                        wid16 = var672.wid;
                                        var694 = var672.collisions[var665 + var49 * var672.wid] & 1 != 0;
                                    } else {
                                        var694 = true;
                                    }
                                    if (var694) {
                                        var wid17: Int;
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
                                                        if (var708.hasColl(var665, var49 + 1)) {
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
                                                if (var708.hasColl(var665, var49 + 1)) {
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
                                        var var765: LevelMap = (var269._level == null ? null : var269._level.map);
                                        var var767: Int;
                                        var767 = cast(null, Int);
                                        var wid18: Int;
                                        wid18 = var765.wid;
                                        var var770: Int;
                                        var770 = var665 + var49 * var765.wid;
                                        if (var770 >= var765.fastSpots.length) {
                                            var670 = false;
                                        } else {
                                            var fastSpots6: Array<Dynamic>;
                                            fastSpots6 = var765.fastSpots;
                                            var var776: SpotFlags;
                                            var776 = var765.fastSpots[var770];
                                            var var785: Bool;
                                            if (var776 != null && (var767 > 31 ? var776.high : var776.low) & 1 << var767 != 0) { var785 = true; } else { var785 = false; }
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
                            var var789: Int;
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
            var dhAll10: Array<Dynamic>;
            dhAll10 = dh.all;
            if (!dh.all[var796].out) {
                var var802: en.mob.Blobby;
                var802 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var aTarget4: Entity;
                aTarget4 = var802.aTarget;
                var var827: Bool;
                if (var802.aTarget.dx != 0.0) {
                    var var806: en.mob.Blobby;
                    var806 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    var aTarget5: Entity;
                    aTarget5 = var806.aTarget;
                    var aTargetDx: Float;
                    aTargetDx = var806.aTarget.dx;
                    var dhAll11: Array<Dynamic>;
                    dhAll11 = dh.all;
                    var var811: tool.DecisionHelper.DecisionElement<Dynamic>;
                    var811 = dh.all[var796];
                    var item8: Dynamic;
                    item8 = var811.item;
                    var x5: Int;
                    x5 = (var811.item : h2d.col.IPoint).x;
                    var var817: en.mob.Blobby;
                    var817 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                    var aTarget6: Entity;
                    aTarget6 = var817.aTarget;
                    var var821: Float;
                    var821 = x5 - var817.aTarget.cx;
                    var827 = (aTargetDx > 0.0 ? 1 : (aTargetDx < 0.0 ? -1 : 0)) == (var821 > 0.0 ? 1 : (var821 < 0.0 ? -1 : 0));
                } else {
                    var827 = false;
                }
                var dhAll12: Array<Dynamic>;
                dhAll12 = dh.all;
                var var830: tool.DecisionHelper.DecisionElement<Dynamic>;
                var830 = dh.all[var796];
                var830.score += (var827 ? 5.0 : 0.0);
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var837 in 0...dhElementsCount5) {
            var dhAll13: Array<Dynamic>;
            dhAll13 = dh.all;
            if (!dh.all[var837].out) {
                var dhAll14: Array<Dynamic>;
                dhAll14 = dh.all;
                var var845: tool.DecisionHelper.DecisionElement<Dynamic>;
                var845 = dh.all[var837];
                var item9: Dynamic;
                item9 = var845.item;
                var item10: h2d.col.IPoint;
                item10 = var845.item;
                var var850: en.mob.Blobby;
                var850 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var aTarget7: Entity;
                aTarget7 = var850.aTarget;
                var cx2: Int;
                cx2 = aTarget7.cx;
                var cx3: Float;
                cx3 = aTarget7.cx;
                var xr2: Float;
                xr2 = aTarget7.xr;
                var var855: Float;
                var855 = cx3 + aTarget7.xr;
                var cy2: Int;
                cy2 = aTarget7.cy;
                var cy3: Float;
                cy3 = aTarget7.cy;
                var yr2: Float;
                yr2 = aTarget7.yr;
                var var859: Float;
                var859 = cy3 + aTarget7.yr;
                var hei2: Float;
                hei2 = aTarget7.hei;
                var var863: Float;
                var863 = var859 - 0.020833333333333332 * aTarget7.hei;
                var x6: Int;
                x6 = item10.x;
                var var867: Float;
                var867 = item10.x + 0.5;
                var y6: Int;
                y6 = item10.y;
                var var870: Float;
                var870 = item10.y + 0.5;
                var dhAll15: Array<Dynamic>;
                dhAll15 = dh.all;
                var var873: tool.DecisionHelper.DecisionElement<Dynamic>;
                var873 = dh.all[var837];
                var score3: Float;
                score3 = var873.score;
                var var881: Float;
                var881 = Math.sqrt((var855 - var867) * (var855 - var867) + (var863 - var870) * (var863 - var870));
                var var882: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                var882 = (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; });
                var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                props2 = var882.props;
                var873.score = score3 + -Math.abs(var881 - cast(var882.props.x, Float));
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var890 in 0...dhElementsCount6) {
            var dhAll16: Array<Dynamic>;
            dhAll16 = dh.all;
            if (!dh.all[var890].out) {
                var dhAll17: Array<Dynamic>;
                dhAll17 = dh.all;
                var var898: tool.DecisionHelper.DecisionElement<Dynamic>;
                var898 = dh.all[var890];
                var item11: Dynamic;
                item11 = var898.item;
                var item12: h2d.col.IPoint;
                item12 = var898.item;
                var var903: en.mob.Blobby;
                var903 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var cx4: Int;
                cx4 = var903.cx;
                var cx5: Float;
                cx5 = var903.cx;
                var var906: en.mob.Blobby;
                var906 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var xr3: Float;
                xr3 = var906.xr;
                var var908: Float;
                var908 = cx5 + var906.xr;
                var var909: en.mob.Blobby;
                var909 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var cy4: Int;
                cy4 = var909.cy;
                var cy5: Float;
                cy5 = var909.cy;
                var var912: en.mob.Blobby;
                var912 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var yr3: Float;
                yr3 = var912.yr;
                var var914: Float;
                var914 = cy5 + var912.yr;
                var var916: en.mob.Blobby;
                var916 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var hei3: Float;
                hei3 = var916.hei;
                var var919: Float;
                var919 = var914 - 0.020833333333333332 * var916.hei;
                var x7: Int;
                x7 = item12.x;
                var var923: Float;
                var923 = item12.x + 0.5;
                var y7: Int;
                y7 = item12.y;
                var var927: Float;
                var927 = item12.y + 0.5;
                var dhAll18: Array<Dynamic>;
                dhAll18 = dh.all;
                var var930: tool.DecisionHelper.DecisionElement<Dynamic>;
                var930 = dh.all[var890];
                var930.score += Math.sqrt((var908 - var923) * (var908 - var923) + (var919 - var927) * (var919 - var927));
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var944 in 0...dhElementsCount7) {
            var dhAll19: Array<Dynamic>;
            dhAll19 = dh.all;
            if (!dh.all[var944].out) {
                var dhAll20: Array<Dynamic>;
                dhAll20 = dh.all;
                var var952: tool.DecisionHelper.DecisionElement<Dynamic>;
                var952 = dh.all[var944];
                var score4: Float;
                score4 = var952.score;
                var var956: en.mob.Blobby;
                var956 = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
                var aTarget8: Entity;
                aTarget8 = var956.aTarget;
                var aTargetCy: Int;
                aTargetCy = var956.aTarget.cy;
                var dhAll21: Array<Dynamic>;
                dhAll21 = dh.all;
                var var961: tool.DecisionHelper.DecisionElement<Dynamic>;
                var961 = dh.all[var944];
                var item13: Dynamic;
                item13 = var961.item;
                var item14: h2d.col.IPoint;
                item14 = var961.item;
                var y8: Int;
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
        var var983: Int;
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
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos = get2;
        }
        var flesh12: Null<Int> = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos.flesh1;
        if ((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).type);
            (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos = get3;
        }
        fx2.dirtExplosion(var1013 * 24.0, var1021 * 24.0, 3.0, cast(flesh12, Int), cast((switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; })._infos.flesh2, Int), true);
        var tw2: Tweenie = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY; }, function(atk: Dynamic): Void { (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY = cast(atk, Float); }, null, 1.0, TType.TElasticEnd, (switch (inf) { case __ClosureCtx_12355.Ctx(__param, _, _): __param; }).lockAiAfter * 1000.0);
        var var1056: (Void -> Float) = function(): Float {
        var var1: en.mob.Blobby = (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; });
        var propsRange: Float = 2.0 - (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).sprScaleY;
        var1.sprScaleX = propsRange;
        return propsRange;
    };
        var var87: (Void -> Void);
        var87 = var1056;
        _tween.update(var87);
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, _, __param): __param; }).spr.get_anim().play("stun", null, null);
        (switch (inf) { case __ClosureCtx_12355.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
    }

    public static function __anon_27460(arg0: __ClosureCtx_12369, inf: Entity, b: tool.atk.AttackData): Void {
        if (b.isSuccess()) {
            (switch (arg0) { case __ClosureCtx_12369.Ctx(__param, _, _): __param; })._level.fx.dirtExplosion(((switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).cx + (switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).xr) * 24.0, ((switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).cy + (switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).yr) * 24.0 - (switch (arg0) { case __ClosureCtx_12369.Ctx(_, _, __param): __param; }).hei * 0.5, 5.0, 6507316, 6451334);
            inf.bump((switch (arg0) { case __ClosureCtx_12369.Ctx(__param, _, _): __param; }).dir * cast((switch (arg0) { case __ClosureCtx_12369.Ctx(_, __param, _): __param; }).props.bump, Float), 0.0, null);
        }
    }
}
