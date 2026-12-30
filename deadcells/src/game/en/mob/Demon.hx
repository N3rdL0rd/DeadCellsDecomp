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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var49 = (this._level == null ? null : this._level.map); var var51 = this.cx; var var52 = this.cy; var51 >= 0 && var51 < var49.wid && var52 >= 0 && var52 < var49.hei && var49.collisions[var51 + var52 * var49.wid] & 512 != 0; });
        if (!var18) {
            return this.isUnconscious();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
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
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walkB", 3, null, () -> this.dy + this.bdy < -0.05);
        this.spr.get_anim().registerStateAnim("walkC", 2, null, () -> this.dy + this.bdy > 0.05);
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "atkALoad", "idleAtkALoad", null, null, null);
        this.spr.get_anim().registerTransition("atkA", "*", "atkAIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkBLoad", "idleAtkBLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "*", "atkBIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("*", "atkCLoad", "idleAtkCLoad", null, null, null);
        this.spr.get_anim().registerTransition("atkC", "*", "atkCIdle", cast 2, null, null);
        this.spr.get_anim().registerTransition("land", "*", "rise", cast 2, null, null);
        this.spr.get_anim().registerTransition("stun", "*", "stunIdle", 1.5, null, null);
        this.sprScaleX = this.sprScaleY = 0.55 + Math.random() * 0.04999999999999993;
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
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnExecute = (this_) -> {
        this.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
        var oldSkill: OldSkill = this.getOldSkill("chain1");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "chain1";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        if (this._infos == null) {
            var row: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = row;
        }
        cd2._setF(-2042626048, cast(this._infos.props.delay, Float) * cd3.baseFps, false);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("fxDemonAtkB/fxDemonAtkB", (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) + this.dir * 20), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), this.dir, (this.sprScaleX + this.sprScaleY) * 0.5, atk.getCastSpeed(), null);
        return;
    };
        atk.dynOnTouchEntity = (this_) -> {
        if (tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_).isSuccess()) {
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
        atk1.playChargeSfx(null, null);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        atk1.playReleaseSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("fxDemonAtkC/fxDemonAtkC", (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) + this.dir * 20), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), this.dir, (this.sprScaleX + this.sprScaleY) * 0.5, atk1.getCastSpeed(), null);
        return;
    };
        atk1.dynOnExecute = function(this_): Void { this.bump(this.dir * cast(inf1.props.bump, Float), 0.0, null); };
        atk1.dynOnTouchEntity = (inf) -> {
        tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        if (this.queuedOldSkill == null) {
            var oldSkill: OldSkill = this.getOldSkill("chain2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain2";
            }
            this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), true, null);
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
        atk2.playChargeSfx(null, null);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play2: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        return;
    };
        atk2.dynOnChargeComplete = () -> {
        this._level.fx.playEnmAnim("fxDemonAtkB/fxDemonAtkB", (((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0)) + this.dir * 20), ((this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0)), this.dir, (this.sprScaleX + this.sprScaleY) * 0.5, atk2.getCastSpeed(), null);
        return;
    };
        atk2.dynOnExecute = function(this_): Void { this.bump(this.dir * cast(inf2.props.bump, Float), 0.0, null); };
        atk2.dynOnTouchEntity = (inf) -> {
        tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        if (this.queuedOldSkill == null) {
            var oldSkill: OldSkill = this.getOldSkill("chain1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "chain1";
            }
            this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), true, null);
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
        atk3.playChargeSfx(null, null);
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
        var var23: Bool;
        var var73: Float;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47246) : Array<en.mob.Demon>)) {
            if (e != this && e.life > 0 && !e.destroyed) {
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    if (e == null) {
                        var35 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var var43: Float = this.cx + this.xr - (e.cx + e.xr);
                        var var59: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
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
                var eCd: tool.Cooldown = e.cd;
                eCd._setF(-2040528896, cast(inf3.props.lock, Float) * e.cd.baseFps, false);
            }
        }
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        var var57: Float;
        this.remainingShots--;
        if (this.remainingShots <= 0) {
            this.cd._unsetK(-2038431744);
        }
        atk3.playReleaseSfx(null, null);
        var aTarget2: Entity = this.aTarget;
        var57 = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (aTarget2.cx + aTarget2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
        var var97: Float = (this.dir == 1 ? 0.0 : 3.14);
        var propsAng: Float = cast(inf3.props.ang, Float);
        var var105: Float = var97;
        var var26: Float = var57;
        while (var26 < -3.141592653589793) {
            var26 += 6.283185307179586;
        }
        while (var26 > 3.141592653589793) {
            var26 -= 6.283185307179586;
        }
        var angA: Float = var26;
        var angB: Float = var105;
        while (angB < -3.141592653589793) {
            angB += 6.283185307179586;
        }
        while (angB > 3.141592653589793) {
            angB -= 6.283185307179586;
        }
        var var111: Float = angA - angB;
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
        b.onBulletHit = function(__lam0: Entity, __lam1: tool.atk.AttackData): Void {
            if (__lam1.isSuccess()) {
                this._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 26.400000000000002, 16777088, 16739328);
            }
        };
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
        var var23: Bool;
        var var77: Float;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47246) : Array<en.mob.Demon>)) {
            if (e != this && e.life > 0 && !e.destroyed) {
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    if (e == null) {
                        var40 = 99999.0;
                    } else {
                        var roundtripScale: Float = 0.020833333333333332;
                        var var48: Float = this.cx + this.xr - (e.cx + e.xr);
                        var var64: Float = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                        var40 = var48 * var48 + var64 * var64;
                    }
                    var15 = Math.sqrt(var40);
                }
                var23 = var15 <= 12.0;
            } else {
                var23 = false;
            }
            if (var23) {
                var eCd: tool.Cooldown = e.cd;
                eCd._setF(-2036334592, cast(inf4.props.lock, Float) * e.cd.baseFps, false);
            }
        }
        this.cd._unsetK(-2038431744);
        s.playChargeSfx(null, null);
        return;
    };
        s.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 10795474); };
        s.dynOnExecute = (inf) -> {
        this.startFlight();
        if (this.aTarget == null) {
            this.bump(0.0, -cast(inf4.props.bump, Float), null);
        } else {
            var aTarget2: Entity = this.aTarget;
            this.bump(cast(s.data, Int) * (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) * 0.15, -cast(inf4.props.bump, Float), null);
        }
        this.lockAiS(inf4.lockAiAfter);
        s.playReleaseSfx(null, null);
        return;
    };
    }


    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var var34: Bool;
        if (this.isFlying) {
            var var4: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var34 = !(var4.hasColl(cx2, cy2));
        } else {
            var34 = false;
        }
        if (var34 && a.dmgType == DamageType.Physical) {
            var r: Float = super.getDiminishingFactor(59, 3, 6, null);
            super.setAffectS(8, r);
            super.bump(-0.2 * a.dirSourceToTarget(), 0.0, null);
            if (r > 0.0) {
                this.stopFlight(false);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.y += this.yFlightOff;
            var var12: LevelMap;
        }
        var var20: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    var20 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    var20 = false;
                }
            } else {
                var20 = true;
            }
        } else {
            var20 = false;
        }
        if (!var20 || super.isUnconscious()) {
            this.yFlightOff += (0.0 - this.yFlightOff) * 0.25;
        } else {
            this.yFlightOff += (-18.0 - this.yFlightOff) * 0.1;
        }
        var anim: AnimManager = this.spr.get_anim();
        var var25: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        var var143: Bool;
        if (var25 != "idle") {
            var anim2: AnimManager = this.spr.get_anim();
            var var138: String = (!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[0].group : null);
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
            if (!cd2._hasSetF(-2034237440, cast(this._infos.props.speed, Float) * 2.0 * cd3.baseFps, false)) {
                var gameTw2: Tweenie;
                gameTw2 = this._level.game.tw;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var _tween: Tween;
                _tween = gameTw2.create_(function(): Dynamic { return this.hoverSprYOffset; }, function(_setV: Dynamic): Void { this.hoverSprYOffset = cast(_setV, Float); }, null, 5.0, TType.TEase, cast(this._infos.props.speed, Float) * 1000.0);
                _tween.onEnd = function() {
        var gameTw: Tweenie = this._level.game.tw;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        gameTw.create_(function(): Dynamic { return this.hoverSprYOffset; }, function(_setV: Dynamic): Void { this.hoverSprYOffset = cast(_setV, Float); }, null, -5.0, TType.TEase, cast(this._infos.props.speed, Float) * 1000.0);
    };
            }
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.y -= this.hoverSprYOffset;
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (!this.elite && Std.is(e, en.Hero) && !this.cd._hasSetF(-2032140288, 1.2 * this.cd.baseFps, false) && this.isFlying) {
            var r: Float = super.getDiminishingFactor(59, 3, 6, null);
            super.setAffectS(8, r);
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
            super.setAffectS(63, 3.0);
        }
    }

    public override function inDetectArea(e: Entity): Bool {
        var var9: Bool;
        if (!super.inDetectArea(e)) {
            var var5: Float = this.cx - e.cx;
            if ((var5 < 0.0 ? -var5 : var5) <= 2.0 && e.cy >= this.cy - 8 && this.cy + 8 >= e.cy) {
                var var34: Float;
                var34 = this.cy - e.cy;
                var9 = (var34 < 0.0 ? -var34 : var34) >= 3.0;
            } else {
                var9 = false;
            }
        } else {
            var9 = true;
        }
        var var11: Room;
        if (!var9) {
            if (this._level == null) {
                var11 = null;
            } else {
                var var13: LevelMap = (this._level == null ? null : this._level.map);
                var11 = var13.getRoomAt(this.cx, this.cy);
            }
        } else {
            return true;
        }
        var var14: Room;
        if (e._level == null) {
            var14 = null;
        } else {
            var var43: LevelMap = (e._level == null ? null : e._level.map);
            var14 = var43.getRoomAt(e.cx, e.cy);
        }
        var var48: Float;
        if (var11 == var14) {
            if (e == null) {
                var48 = 99999.0;
            } else {
                var var50: Float;
                if (e == null) {
                    var50 = 99999.0;
                } else {
                    var var58: Float;
                    var58 = this.cx + this.xr - (e.cx + e.xr);
                    var var71: Float;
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
        var d: Int = maxDist;
        while (true) {
            var var566: Bool;
            if (minDist < d) {
                var allowSlope = false;
                var spot:Null<Int> = null;
                var caster:Entity = this;
                var aTarget2: Entity = this.aTarget;
                var var59: Int = aTarget2.cx + searchDir * d;
                var aTarget3: Entity = this.aTarget;
                var var62: Int = aTarget3.cy - 3;
                var aTarget4: Entity = this.aTarget;
                var var64: Int = aTarget4.cx;
                var aTarget5: Entity = this.aTarget;
                var var13: Int = aTarget5.cy;
                var var14: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                var var16: Bool;
                if (var14 == null) {
                    var16 = true;
                } else {
                    var var68: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                    var var20: LevelMap;
                    var var25: Bool;
                    if (!(var59 >= 0 && var59 < var68.wid && var62 >= 0 && var62 < var68.hei && (!var68.hasColl(var59, var62) || var68.collisions[var59 + var62 * var68.wid] & 4 != 0))) {
                        if (allowSlope) {
                            if ((this : en.mob.Demon)._level == null) {
                                var20 = null;
                            } else {
                                var20 = (this : en.mob.Demon)._level.map;
                            }
                            if (var59 >= 0 && var59 < var20.wid && var62 >= 0 && var62 < var20.hei) {
                                if (var20.collisions[var59 + var62 * var20.wid] & 8 != 0) {
                                    if (var20.hasColl(var59, var62 + 1)) {
                                        var rpAbove = var62 - 1;
                                        var25 = var59 >= 0 && var59 < var20.wid && rpAbove >= 0 && rpAbove < var20.hei && var20.collisions[var59 + rpAbove * var20.wid] & 512 != 0;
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
                    } else var25 = true;
                    if (!var25) {
                        if (spot != null) {
                            var var152: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                            var var154: Int = cast(spot, Int);
                            var var157: Int = var59 + var62 * var152.wid;
                            if (var157 >= var152.fastSpots.length) {
                                var16 = false;
                            } else {
                                var var28: SpotFlags = var152.fastSpots[var157];
                                var var168: Bool;
                                if (var28 != null && (31 < var154 ? var28.high : var28.low) & 1 << var154 != 0) { var168 = true; } else { var168 = false; }
                                var16 = var168;
                            }
                        } else {
                            var16 = false;
                        }
                    } else {
                        var16 = true;
                    }
                }
                var var293: Bool;
                if (var16) {
                    var var172: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                    var var175: Bool;
                    if (var172 == null) {
                        var175 = true;
                    } else {
                        var var177: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                        var var213: LevelMap;
                        var var31: Bool;
                        if (!(var64 >= 0 && var64 < var177.wid && var13 >= 0 && var13 < var177.hei && (!var177.hasColl(var64, var13) || var177.collisions[var64 + var13 * var177.wid] & 4 != 0))) {
                            if (allowSlope) {
                                if ((this : en.mob.Demon)._level == null) {
                                    var213 = null;
                                } else {
                                    var213 = (this : en.mob.Demon)._level.map;
                                }
                                if (var64 >= 0 && var64 < var213.wid && var13 >= 0 && var13 < var213.hei) {
                                    if (var213.collisions[var64 + var13 * var213.wid] & 8 != 0) {
                                        if (var213.hasColl(var64, var13 + 1)) {
                                            var rpAbove3 = var13 - 1;
                                            var31 = var64 >= 0 && var64 < var213.wid && rpAbove3 >= 0 && rpAbove3 < var213.hei && var213.collisions[var64 + rpAbove3 * var213.wid] & 512 != 0;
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
                        } else var31 = true;
                        if (!var31) {
                            if (spot != null) {
                                var var269: LevelMap = ((this : en.mob.Demon)._level == null ? null : (this : en.mob.Demon)._level.map);
                                var var271: Int = cast(spot, Int);
                                var var274: Int = var64 + var13 * var269.wid;
                                if (var274 >= var269.fastSpots.length) {
                                    var175 = false;
                                } else {
                                    var var280: SpotFlags = var269.fastSpots[var274];
                                    var var289: Bool;
                                    if (var280 != null && (31 < var271 ? var280.high : var280.low) & 1 << var271 != 0) { var289 = true; } else { var289 = false; }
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
                var var296: Bool;
                if (var293) {
                    var296 = false;
                } else {
                    var var297: Int = var13 - var62;
                    var var298: Int = var64 - var59;
                    var var300: Int = (var297 < 0 ? -var297 : var297);
                    var var302: Int = (var298 < 0 ? -var298 : var298);
                    var var303: Bool = var300 > var302;
                    if (var303) {
                        var var304: Int = var59;
                        var59 = var62;
                        var62 = var304;
                        var var305: Int = var64;
                        var64 = var13;
                        var13 = var305;
                    }
                    if (var64 < var59) {
                        var var306: Int = var59;
                        var59 = var64;
                        var64 = var306;
                        var var307: Int = var62;
                        var62 = var13;
                        var13 = var307;
                    }
                    var var308: Int = var64 - var59;
                    var var309: Int = var13 - var62;
                    var var310T: Int = (var309 < 0 ? -var309 : var309);
                    var var310: Int = Math.floor(var310T);
                    var var313: Int = Math.floor(var308 / 2.0);
                    var var37: Int = var62;
                    var var38: Int = (var62 < var13 ? 1 : -1);
                    var var32: Bool = true;
                    if (var303) {
                        for (var314 in var59...(var64 + 1)) {
                            var var316: LevelMap = (caster._level == null ? null : caster._level.map);
                            var var40: Bool;
                            if (var316 == null) {
                                var40 = true;
                            } else {
                                var var319: LevelMap = (caster._level == null ? null : caster._level.map);
                                var var352: LevelMap;
                                var var48: Bool;
                                if (!(var37 >= 0 && var37 < var319.wid && var314 >= 0 && var314 < var319.hei && (!var319.hasColl(var37, var314) || var319.collisions[var37 + var314 * var319.wid] & 4 != 0))) {
                                    if (allowSlope) {
                                        if (caster._level == null) {
                                            var352 = null;
                                        } else {
                                            var352 = caster._level.map;
                                        }
                                        if (var37 >= 0 && var37 < var352.wid && var314 >= 0 && var314 < var352.hei) {
                                            if (var352.collisions[var37 + var314 * var352.wid] & 8 != 0) {
                                                if (var352.hasColl(var37, var314 + 1)) {
                                                    var rpAbove5 = var314 - 1;
                                                    var48 = var37 >= 0 && var37 < var352.wid && rpAbove5 >= 0 && rpAbove5 < var352.hei && var352.collisions[var37 + rpAbove5 * var352.wid] & 512 != 0;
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
                                } else var48 = true;
                                if (!var48) {
                                    if (spot != null) {
                                        var var406: LevelMap = (caster._level == null ? null : caster._level.map);
                                        var var408: Int = cast(spot, Int);
                                        var var411: Int = var37 + var314 * var406.wid;
                                        if (var411 >= var406.fastSpots.length) {
                                            var40 = false;
                                        } else {
                                            var var417: SpotFlags = var406.fastSpots[var411];
                                            var var426: Bool;
                                            if (var417 != null && (31 < var408 ? var417.high : var417.low) & 1 << var408 != 0) { var426 = true; } else { var426 = false; }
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
                            var var430: Int = var313 - var310;
                            var313 = var430;
                            if (var430 < 0) {
                                var37 += var38;
                                var313 += var308;
                            }
                        }
                    } else {
                        for (var437 in var59...(var64 + 1)) {
                            var var439: LevelMap = (caster._level == null ? null : caster._level.map);
                            var var442: Bool;
                            if (var439 == null) {
                                var442 = true;
                            } else {
                                var var444: LevelMap = (caster._level == null ? null : caster._level.map);
                                var var480: LevelMap;
                                var var535: Bool;
                                if (!(var437 >= 0 && var437 < var444.wid && var37 >= 0 && var37 < var444.hei && (!var444.hasColl(var437, var37) || var444.collisions[var437 + var37 * var444.wid] & 4 != 0))) {
                                    if (allowSlope) {
                                        if (caster._level == null) {
                                            var480 = null;
                                        } else {
                                            var480 = caster._level.map;
                                        }
                                        if (var437 >= 0 && var437 < var480.wid && var37 >= 0 && var37 < var480.hei) {
                                            if (var480.collisions[var437 + var37 * var480.wid] & 8 != 0) {
                                                if (var480.hasColl(var437, var37 + 1)) {
                                                    var rpAbove7 = var37 - 1;
                                                    var535 = var437 >= 0 && var437 < var480.wid && rpAbove7 >= 0 && rpAbove7 < var480.hei && var480.collisions[var437 + rpAbove7 * var480.wid] & 512 != 0;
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
                                } else var535 = true;
                                if (!var535) {
                                    if (spot != null) {
                                        var var537: LevelMap = (caster._level == null ? null : caster._level.map);
                                        var var539: Int = cast(spot, Int);
                                        var var542: Int = var437 + var37 * var537.wid;
                                        if (var542 >= var537.fastSpots.length) {
                                            var442 = false;
                                        } else {
                                            var var548: SpotFlags = var537.fastSpots[var542];
                                            var var557: Bool;
                                            if (var548 != null && (31 < var539 ? var548.high : var548.low) & 1 << var539 != 0) { var557 = true; } else { var557 = false; }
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
                            var var561: Int = var313 - var310;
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
            var exists2: Bool = var51.flags.exists("demon");
            if (exists2) {
                var var569: pr.Level = this._level;
                var fx2: Fx = var569.fx;
                fx2.markerCase(this.aTarget.cx + searchDir * d, this.aTarget.cy - 3, 16711680, 0.1);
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
        var owner = this;
        if (this.isFlying) {
            var var81: Bool;
            if (this.aTarget != null) {
                var aTarget3: Entity = this.aTarget;
                var81 = !(aTarget3.life > 0 && !aTarget3.destroyed);
            } else {
                var81 = true;
            }
            var all: Array<h2d.col.IPoint>;
            var dh: tool.DecisionHelper<h2d.col.IPoint>;
            var t: h2d.col.IPoint;
            if (var81) {
                if (!this.cd._hasSetF(-2030043136, 5.0 * this.cd.baseFps, false)) {
                    ui.Console.ME.flags.exists("demon");
                    var all = Bresenham.getDisc(this.cx, this.cy, 12);
                    var dh = new tool.DecisionHelper((cast all : Array<h2d.col.IPoint>));
                    for (var105 in 0...dh.elementsCount) {
                        var var171: Bool;
                        if (!dh.all[var105].out) {
                            var var109: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var105];
                            var item2: h2d.col.IPoint = var109.item;
                            var var35: LevelMap = (owner._level == null ? null : owner._level.map);
                            var x2: Int = item2.x;
                            var y2: Int = item2.y;
                            var var126: Bool;
                            if (x2 >= 0 && x2 < var35.wid && y2 >= 0 && y2 < var35.hei) {
                                var126 = var35.collisions[x2 + y2 * var35.wid] & 1 != 0;
                            } else {
                                var126 = true;
                            }
                            var var147: Bool;
                            if (!var126) {
                                var147 = !(owner._level == null ? null : owner._level.map).hasColl(item2.x, item2.y + 1);
                            } else {
                                var147 = false;
                            }
                            var var46: Bool;
                            if (var147) {
                                var var149: LevelMap = (owner._level == null ? null : owner._level.map);
                                var x4: Int = item2.x;
                                var y4: Int = item2.y;
                                var var154: Int = y4 + 2;
                                if (x4 >= 0 && x4 < var149.wid && var154 >= 0 && var154 < var149.hei) {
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
                            dh.all[var105].out = true;
                        }
                    }
                    for (var181 in 0...dh.elementsCount) {
                        if (!dh.all[var181].out) {
                            var var190: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var181];
                            var item5: h2d.col.IPoint = var190.item;
                            var var11 = owner.cx + owner.xr;
                            var var200 = owner.cy + owner.yr - 0.020833333333333332 * owner.hei;
                            var var16 = item5.x + 0.5;
                            var var205 = item5.y + 0.5;
                            var var208: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var181];
                            var208.score += -Math.sqrt((var11 - var16) * (var11 - var16) + (var200 - var205) * (var200 - var205));
                        }
                    }
                    for (var217 in 0...dh.elementsCount) {
                        if (!dh.all[var217].out) {
                            var var226: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var217];
                            var item6: h2d.col.IPoint = var226.item;
                            item6;
                            var var233: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var217];
                            var233.score += Math.random() * 4.0;
                        }
                    }
                    var t = dh.getBest();
                    if (t != null) {
                        var flyTo2: tool.CPoint = this.flyTo;
                        flyTo2.cx = t.x;
                        flyTo2.cy = t.y;
                    } else {
                        ui.Console.ME.flags.exists("demon");
                    }
                }
            } else {
                var var277: Bool;
                if (this.remainingShots > 0) {
                    var277 = !this.cd._hasSetF(-2027945984, 0.3 * this.cd.baseFps, false);
                } else {
                    var277 = false;
                }
                if (var277) {
                    var aTarget4: Entity = this.aTarget;
                    var searchShootSpot2: Bool = this.searchShootSpot(4, 9, -(aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)));
                    if (!searchShootSpot2) {
                        var aTarget2: Entity = this.aTarget;
                        this.searchShootSpot(4, 9, (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)));
                    }
                }
                var var366: Bool;
                if (this.remainingShots <= 0) {
                    var aTarget5: Entity = this.aTarget;
                    var366 = aTarget5._level != null && (aTarget5._level == null ? null : aTarget5._level.map) != null && ((aTarget5._level == null ? null : aTarget5._level.map).hasColl(aTarget5.cx, aTarget5.cy + 1) && aTarget5.yr >= (aTarget5._level == null ? null : aTarget5._level.map).getGroundYr(aTarget5.cx, aTarget5.cy, aTarget5.xr, aTarget5.yr) && aTarget5.dy == 0.0 || !aTarget5.ignoreSlopes && Math.abs(aTarget5.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget5._level == null ? null : aTarget5._level.map); var slopeX: Int = aTarget5.cx; var slopeY: Int = aTarget5.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                } else {
                    var366 = false;
                }
                var var396: Bool;
                if (var366) {
                    var396 = !this.cd._hasSetF(-2038431744, 1.5 * this.cd.baseFps, false);
                } else {
                    var396 = false;
                }
                if (var396) {
                    ui.Console.ME.flags.exists("demon");
                    var all = Bresenham.getDisc(this.aTarget.cx, this.aTarget.cy, 6);
                    var dh = new tool.DecisionHelper((cast all : Array<h2d.col.IPoint>));
                    for (var411 in 0...dh.elementsCount) {
                        var var543: Bool;
                        if (!dh.all[var411].out) {
                            var var420: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var411];
                            var item8: h2d.col.IPoint = var420.item;
                            var var426: LevelMap = (owner._level == null ? null : owner._level.map);
                            var x6: Int = item8.x;
                            var y6: Int = item8.y;
                            var var446: Bool;
                            if (x6 >= 0 && x6 < var426.wid && y6 >= 0 && y6 < var426.hei) {
                                var446 = var426.collisions[x6 + y6 * var426.wid] & 1 != 0;
                            } else {
                                var446 = true;
                            }
                            var var471: Bool;
                            if (!var446) {
                                var471 = !(owner._level == null ? null : owner._level.map).hasColl(item8.x, item8.y - 1);
                            } else {
                                var471 = false;
                            }
                            var var495: Bool;
                            if (var471) {
                                var495 = !(owner._level == null ? null : owner._level.map).hasColl(item8.x, item8.y + 1);
                            } else {
                                var495 = false;
                            }
                            var var519: Bool;
                            if (var495) {
                                var519 = !(owner._level == null ? null : owner._level.map).hasColl(item8.x, item8.y + 2);
                            } else {
                                var519 = false;
                            }
                            var var59: Bool;
                            if (var519) {
                                var var521: LevelMap = (owner._level == null ? null : owner._level.map);
                                var x10: Int = item8.x;
                                var y10: Int = item8.y;
                                var var526: Int = y10 + 3;
                                if (x10 >= 0 && x10 < var521.wid && var526 >= 0 && var526 < var521.hei) {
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
                            dh.all[var411].out = true;
                        }
                    }
                    for (var553 in 0...dh.elementsCount) {
                        var var571: Bool;
                        if (!dh.all[var553].out) {
                            var var562: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var553];
                            var item10: h2d.col.IPoint = var562.item;
                            var571 = !owner.aTarget.sightCheckCase(item10.x, item10.y, (null:Null<Int>));
                        } else {
                            var571 = false;
                        }
                        if (var571) {
                            dh.all[var553].out = true;
                        }
                    }
                    for (var580 in 0...dh.elementsCount) {
                        if (!dh.all[var580].out) {
                            var var589: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var580];
                            var item12: h2d.col.IPoint = var589.item;
                            var var595: LevelMap = (owner._level == null ? null : owner._level.map);
                            var var599: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var580];
                            var599.score += (var595.platformGrid[item12.x + (item12.y + 3) * var595.wid] == owner.aTarget.get_pf() ? 20.0 : 0.0);
                        }
                    }
                    for (var618 in 0...dh.elementsCount) {
                        if (!dh.all[var618].out) {
                            var var627: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var618];
                            var item14: h2d.col.IPoint = var627.item;
                            var var634: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var618];
                            var634.score += (item14.y >= owner.aTarget.cy - 2 && item14.y <= owner.aTarget.cy ? 10.0 : 0.0);
                        }
                    }
                    for (var649 in 0...dh.elementsCount) {
                        if (!dh.all[var649].out) {
                            var var658: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var649];
                            var item16: h2d.col.IPoint = var658.item;
                            var var665 = owner.cx + owner.xr;
                            var var16 = owner.cy + owner.yr - 0.020833333333333332 * owner.hei;
                            var var672 = item16.x + 0.5;
                            var var49 = item16.y + 0.5;
                            var var677: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var649];
                            var677.score += -Math.sqrt((var665 - var672) * (var665 - var672) + (var16 - var49) * (var16 - var49)) * 0.3;
                        }
                    }
                    for (var688 in 0...dh.elementsCount) {
                        if (!dh.all[var688].out) {
                            var var697: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var688];
                            var item18: h2d.col.IPoint = var697.item;
                            var aTarget8: Entity = owner.aTarget;
                            var var705 = aTarget8.cx + aTarget8.xr;
                            var var16 = aTarget8.cy + aTarget8.yr - 0.020833333333333332 * aTarget8.hei;
                            var var712 = item18.x + 0.5;
                            var var49 = item18.y + 0.5;
                            var var717: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var688];
                            var717.score += Math.sqrt((var705 - var712) * (var705 - var712) + (var16 - var49) * (var16 - var49)) > 3.0 ? 2.0 : 0.0;
                        }
                    }
                    for (var729 in 0...dh.elementsCount) {
                        if (!dh.all[var729].out) {
                            var var738: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var729];
                            var item20: h2d.col.IPoint = var738.item;
                            var y15: Int = item20.y;
                            var var746: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var729];
                            var746.score += ((owner._level == null ? null : owner._level.map).getGroundY(item20.x, y15) - y15 <= 3 ? 3.0 : 0.0);
                        }
                    }
                    for (var760 in 0...dh.elementsCount) {
                        if (!dh.all[var760].out) {
                            var var769: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var760];
                            var score7: Float = var769.score;
                            var var66: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var760];
                            var item22: h2d.col.IPoint = var66.item;
                            var var780: LevelMap = (owner._level == null ? null : owner._level.map);
                            var x14: Int = item22.x;
                            var y16: Int = item22.y;
                            var var785: Int = y16 + 2;
                            var var802: Bool;
                            if (x14 >= 0 && x14 < var780.wid && var785 >= 0 && var785 < var780.hei) {
                                var802 = var780.collisions[x14 + var785 * var780.wid] & 1 != 0;
                            } else {
                                var802 = true;
                            }
                            var var820: Bool;
                            if (var802) {
                                var var804: LevelMap = (owner._level == null ? null : owner._level.map);
                                var var815: Platform = var804.platformGrid[item22.x + (item22.y + 2) * var804.wid];
                                var aTarget9: Entity = owner.aTarget;
                                var820 = var815 == aTarget9.get_pf();
                            } else {
                                var820 = false;
                            }
                            var769.score = score7 + (var820 ? 5.0 : 0.0);
                        }
                    }
                    for (var824 in 0...dh.elementsCount) {
                        if (!dh.all[var824].out) {
                            var var833: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var824];
                            var item23: h2d.col.IPoint = var833.item;
                            item23;
                            var var840: tool.DecisionHelper.DecisionElement<h2d.col.IPoint> = dh.all[var824];
                            var840.score += Std.random(3);
                        }
                    }
                    var t = dh.getBest();
                    if (t != null) {
                        var flyTo3: tool.CPoint = this.flyTo;
                        flyTo3.cx = t.x;
                        flyTo3.cy = t.y;
                    } else {
                        ui.Console.ME.flags.exists("demon");
                    }
                }
                var var861: Bool;
                if (this.remainingShots <= 0) {
                    var aTarget10: Entity = this.aTarget;
                    var861 = aTarget10.collisionMode == CollisionMode.Ladder || aTarget10.collisionMode == CollisionMode.WallGrab;
                } else {
                    var861 = false;
                }
                if (var861) {
                    var flyTo4: tool.CPoint = this.flyTo;
                    var aTarget11: Entity = this.aTarget;
                    flyTo4.cx = this.aTarget.cx - (aTarget11 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget11.cx + aTarget11.xr) * 24.0 ? -1 : 1)) * 2;
                    flyTo4.cy = this.aTarget.cy;
                }
            }
            var var904: Bool;
            if (this.remainingShots <= 0 && this.aTarget != null) {
                var aTarget12: Entity = this.aTarget;
                var var883:Float;
                if (aTarget12 == null) {
                    var883 = 99999.0;
                } else {
                    var var16:Float;
                    if (aTarget12 == null) {
                        var16 = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var var49 = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                        var dy = this.cy + this.yr - rpHalf * this.hei - (aTarget12.cy + aTarget12.yr - rpHalf * aTarget12.hei);
                        var16 = var49 * var49 + dy * dy;
                    }
                    var883 = Math.sqrt(var16);
                }
                var904 = var883 <= 8.0;
            } else {
                var904 = false;
            }
            var var928: Bool;
            if (var904 && super.distToGroundCase() <= 3.0) {
                var var907: LevelMap = (this._level == null ? null : this._level.map);
                var cx8: Int = this.cx;
                var cy6: Int = this.cy;
                var928 = !(var907.hasColl(cx8, cy6));
            } else {
                var928 = false;
            }
            var var948: Bool;
            if (var928) {
                var pf2: Platform = this.aTarget.get_pf();
                var var932: LevelMap = (this._level == null ? null : this._level.map);
                var cx9: Int = this.cx;
                var var936: LevelMap = (this._level == null ? null : this._level.map);
                var groundY2: Int = var936.getGroundY(this.cx, this.cy);
                var948 = pf2 == var932.platformGrid[cx9 + groundY2 * var932.wid];
            } else {
                var948 = false;
            }
            if (var948) {
                this.stopFlight(true);
            }
            var var974: Bool;
            if (this.aTarget == null && super.distToGroundCase() <= 2.0) {
                var var953: LevelMap = (this._level == null ? null : this._level.map);
                var cx10: Int = this.cx;
                var cy7: Int = this.cy;
                var974 = !(var953.hasColl(cx10, cy7));
            } else {
                var974 = false;
            }
            if (var974) {
                this.stopFlight(true);
            }
        } else {
            super.behaviourAi();
            if (this.flySkill.isReady() && !this.cd.fastCheck.exists(-2036334592)) {
                var var1043: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (!var1043 && super.distToGroundCase() >= 4.0) {
                    this.dy *= 0.7;
                    this.flySkill.prepare(0);
                } else {
                    var var1113: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    var var1146: Bool;
                    if (var1113 && this.aTarget != null) {
                        var aTarget13: Entity = this.aTarget;
                        var var1116: Float;
                        if (aTarget13 == null) {
                            var1116 = 99999.0;
                        } else {
                            var var51:Float;
                            if (aTarget13 == null) {
                                var51 = 99999.0;
                            } else {
                                var rpHalf2 = 0.020833333333333332;
                                var var1125: Float = this.cx + this.xr - (aTarget13.cx + aTarget13.xr);
                                var var1138: Float = this.cy + this.yr - rpHalf2 * this.hei - (aTarget13.cy + aTarget13.yr - rpHalf2 * aTarget13.hei);
                                var51 = var1125 * var1125 + var1138 * var1138;
                            }
                            var1116 = Math.sqrt(var51);
                        }
                        var1146 = var1116 <= cast(this.flyInfos.props.max, Int);
                    } else {
                        var1146 = false;
                    }
                    if (var1146) {
                        var aTarget14: Entity = this.aTarget;
                        var var1212: Bool = aTarget14._level != null && (aTarget14._level == null ? null : aTarget14._level.map) != null && ((aTarget14._level == null ? null : aTarget14._level.map).hasColl(aTarget14.cx, aTarget14.cy + 1) && aTarget14.yr >= (aTarget14._level == null ? null : aTarget14._level.map).getGroundYr(aTarget14.cx, aTarget14.cy, aTarget14.xr, aTarget14.yr) && aTarget14.dy == 0.0 || !aTarget14.ignoreSlopes && Math.abs(aTarget14.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget14._level == null ? null : aTarget14._level.map); var slopeX: Int = aTarget14.cx; var slopeY: Int = aTarget14.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        var var1218: Bool;
                        if (!var1212) {
                            var aTarget15: Entity = this.aTarget;
                            var1218 = aTarget15.collisionMode == CollisionMode.Ladder || aTarget15.collisionMode == CollisionMode.WallGrab;
                        } else {
                            var1218 = true;
                        }
                        if (var1218 && this.aTarget.get_pf() != super.get_pf()) {
                            this.flySkill.prepare(1);
                        } else {
                            var aTarget16: Entity = this.aTarget;
                            var var1228: Float;
                            if (aTarget16 == null) {
                                var1228 = 99999.0;
                            } else {
                                var var1230: Float;
                                if (aTarget16 == null) {
                                    var1230 = 99999.0;
                                } else {
                                    var rpHalf3 = 0.020833333333333332;
                                    var var1240: Float = this.cx + this.xr - (aTarget16.cx + aTarget16.xr);
                                    var var1253: Float = this.cy + this.yr - rpHalf3 * this.hei - (aTarget16.cy + aTarget16.yr - rpHalf3 * aTarget16.hei);
                                    var1230 = var1240 * var1240 + var1253 * var1253;
                                }
                                var1228 = Math.sqrt(var1230);
                            }
                            if (var1228 >= 12.0) {
                                this.flySkill.prepare(1);
                            } else {
                                if (!this.cd.fastCheck.exists(-2025848832) && !this.cd.fastCheck.exists(-2040528896)) {
                                    ui.Console.ME.flags.exists("demon");
                                    var rpCd = this.cd;
                                    this.cd._setF(-2025848832, cast(super.getOldSkillInfos("airShoot").props.delay, Float) * rpCd.baseFps, false);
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
                var a: Float;
                a = Math.atan2((this.flyTo.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.flyTo.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
                this.dy += Math.sin(a) * cast(this.flyInfos.props.speed, Float) * super.getMoveSpeedMul();
            } else {
                this.dx *= 0.8;
                this.dy *= 0.8;
            }
            if (!this.cd._hasSetF(-2023751680, 0.2 * this.cd.baseFps, false)) {
                var var164: Int;
                if (this.aTarget == null) {
                    var164 = ((this.cx + this.xr) * 24.0 < (this.flyTo.cx + 0.5) * 24.0 ? 1 : -1);
                } else {
                    var aTarget2: Entity;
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
        var var224: Bool;
        if (this.isFlying && this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            var var191: Float;
            if (aTarget3 == null) {
                var191 = 99999.0;
            } else {
                var var193: Float;
                if (aTarget3 == null) {
                    var193 = 99999.0;
                } else {
                    var var203: Float;
                    var203 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var var218: Float;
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
        cd3._setF(316669952, 10.0 * this.cd.baseFps, false);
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
        this.isFlying = __ctx.input.get(__ctx.inPos++) != 0;
        this.flyTo = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var var20: Int = __ctx.input.get(__ctx.inPos++);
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
