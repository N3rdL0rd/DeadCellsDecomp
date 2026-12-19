// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;
import tool.Cooldown.__ClosureCtx_14046;
class Shocker extends en.Mob {
    public static var __eclids: Array<Int> = [15555, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Shocker);

    public var hitArea: tool.Area;
    public var pts: Array<tool.CPoint>;
    public var oldPos: tool.CPoint;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Shocker", dmgTier, lifeTier);
        this.hei = 72.0;
        this.radius = 27.599999999999998;
        super.setAffectResist(8, 0.5);
        super.setAffectResist(90, 1.0);
        super.setAffectResist(89, 1.0);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Shocker {
        var e: en.mob.Shocker = new en.mob.Shocker(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/shocker.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/shocker_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("atkLoad", 1, null, () -> this.cd.fastCheck.exists(-2116026368));
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function init(): Void {
        super.init();
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        super.setGlowColor(cast(this._infos.glowInnerColor, Int), null, null, null);
    }

    public override function contactAttack(e: Entity): Void {
    }

    public override function behaviourAi(): Void {
    }

    public override function inDetectArea(e: Entity): Bool {
        var var2: Float;
        if (e == null) {
            var2 = 99999.0;
        } else {
            var var14: Float;
            if (e == null) {
                var14 = 99999.0;
            } else {
                var var20: Float;
                var20 = this.cx + this.xr - (e.cx + e.xr);
                var var33: Float;
                var33 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var14 = var20 * var20 + var33 * var33;
            }
            var2 = Math.sqrt(var14);
        }
        return var2 <= super.getOldSkillInfos("shock").radius * 2.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shock");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(inf.radius);
        atk.canUseOn = function(e: Entity): Bool {
        var var2: LevelMap = (this._level == null ? null : this._level.map);
        var eCx: Int = e.cx;
        var eCy: Int = e.cy;
        if (var2.hasColl(eCx, eCy) && !this.sightCheckCase(e.cx, e.cy - 1, false, null)) {
            return this.sightCheckCase(e.cx, e.cy + 1, false, null);
        }
        return true;
    };
        atk.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.CdInst;
        atk.playChargeSfx(null, this.isAlive, false, 0.2, null);
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        var cd2: tool.Cooldown = this.cd;
        var var38: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-2113929216);
        if (get2 == null || !(var38 < get2.frames) || !false) {
            if (var38 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var38;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2113929216, var38);
                    cd2.fastCheck.set(-2113929216, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atk.dynOnCharging = (this_) -> {
        if (this_ >= 0.4) {
            this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.distance, Float) * 24.0, (this_ - 0.4) / 0.6, 16711680);
        }
        var fx2: Fx = this._level.fx;
        if (this._infos == null) {
            var get2: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get2;
        }
        fx2.chargeCaster(this, this_, cast(this._infos.glowOuterColor, Int));
        if (this._infos == null) {
            var get3: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get3;
        }
        var glowInnerColor2: Int = cast(this._infos.glowInnerColor, Int);
        if (this._infos == null) {
            var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get(this.type);
            this._infos = get4;
        }
        var glowOuterColor2: Int = cast(this._infos.glowOuterColor, Int);
        var var94: Float = ((glowInnerColor2 >>> 16 : UInt));
        var var100: Float = var94 + ((((glowOuterColor2 >>> 16 : UInt))) - var94) * this_;
        var var105: Float = ((glowInnerColor2 >>> 8 & 255 : UInt));
        var var113: Float = var105 + ((((glowOuterColor2 >>> 8 & 255 : UInt))) - var105) * this_;
        var var116: Float = (glowInnerColor2 & 255 : UInt);
        var var27: Float = var116 + (((glowOuterColor2 & 255 : UInt)) - var116) * this_;
        var var142: Int = Std.int((var100 > 0.0 ? var100 + 0.5 : (var100 < 0.0 ? var100 - 0.5 : 0.0))) << 16 | Std.int((var113 > 0.0 ? var113 + 0.5 : (var113 < 0.0 ? var113 - 0.5 : 0.0))) << 8 | Std.int((var27 > 0.0 ? var27 + 0.5 : (var27 < 0.0 ? var27 - 0.5 : 0.0)));
        this.setGlowColor(var142, null, null, null);
        return;
    };
        atk.dynOnExecute = function(__lam0: Float): Void { __anon_28692(__ClosureCtx_14046.Ctx(inf, atk, this), __lam0); };
        this.hitArea = new tool.Area(cast(inf.props.distance, Float) * 24.0, null);
        this.hitArea.setRelativePos(this, 0.0, 0.0);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (super.getOldSkill("shock").isReady()) {
            var oldSkill: OldSkill = super.getOldSkill("shock");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shock";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepare(null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(-2116026368) && !this.cd._hasSetF(-2111832064, (0.1 + Math.random() * 0.1) * this.cd.baseFps, false)) {
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), 11742535, 24.0 * (8.0 + Math.random() * 3.0), 1.0 + Math.random(), 0.1 + Math.random() * 0.19999999999999998, null);
        }
        if (!this.cd.fastCheck.exists(-2116026368) && !super.hasSkillCharging() && this.cd.fastCheck.exists(-2113929216)) {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-2113929216);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setGlowColor(cast(this._infos.glowInnerColor, Int), null, null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var var73: Bool;
        var e: tool.Team.TeamIterator;
        var var105: tool.Team;
        var e1: Entity;
        var hitArea2: tool.Area;
        var var116: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var123: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var132: Float;
        var e1Radius: Float;
        var var134: Float;
        var widPx2: Float;
        var var145: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var152: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var163: Float;
        var e1Radius2: Float;
        var var165: Float;
        var widPx3: Float;
        var var37: Bool;
        var var176: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var191: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var204: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var215: Float;
        var e1Hei: Float;
        var var219: Float;
        var e1Hei2: Float;
        var var223: Float;
        var widPx4: Float;
        var var40: Bool;
        var var235: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var251: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var264: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var275: Float;
        var e1Hei3: Float;
        var var279: Float;
        var e1Hei4: Float;
        var var283: Float;
        var widPx5: Float;
        var var113: Bool;
        var var297: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var304: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var315: Float;
        var e1Radius3: Float;
        var var317: Float;
        var widPx6: Float;
        var var323: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var330: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var341: Float;
        var e1Radius4: Float;
        var var343: Float;
        var widPx7: Float;
        var var348: Bool;
        var var350: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var366: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var379: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var390: Float;
        var e1Hei5: Float;
        var var394: Float;
        var e1Hei6: Float;
        var var398: Float;
        var heiPx2: Float;
        var var403: Bool;
        var var405: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var421: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var434: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var445: Float;
        var e1Hei7: Float;
        var var449: Float;
        var e1Hei8: Float;
        var var453: Float;
        var heiPx3: Float;
        var var463: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var468: Float;
        var relativeTo27: Entity;
        var var479: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var493: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var507: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var521: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var527: Float;
        var e1Hei9: Float;
        var var531: Float;
        var widPx8: Float;
        var var544: Float;
        var e1Radius5: Float;
        var var546: Float;
        var widPx9: Float;
        var var548: Float;
        var e1Radius6: Float;
        var var559: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var564: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var578: Float;
        var widPx10: Float;
        var var582: Float;
        var e1Radius7: Float;
        var var589: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var594: Float;
        var relativeTo35: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var606: Float;
        var widPx11: Float;
        var var612: Float;
        var e1Radius8: Float;
        var var617: Bool;
        var var620: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var634: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var648: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var662: Float;
        var e1Hei10: Float;
        var var666: Float;
        var heiPx4: Float;
        var var670: Float;
        var e1Radius9: Float;
        var var675: Bool;
        var var678: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var692: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var706: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var720: Float;
        var e1Hei11: Float;
        var var724: Float;
        var heiPx5: Float;
        var var728: Float;
        var e1Radius10: Float;
        var var735: pr.Level;
        var fx2: Fx;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var740: Float;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var748: Float;
        var hei9: Float;
        var var752: Float;
        var e1Cx15: Int;
        var e1Cx16: Float;
        var e1Xr8: Float;
        var var756: Float;
        var e1Cy15: Int;
        var e1Cy16: Float;
        var e1Yr8: Float;
        var var764: Float;
        var e1Hei12: Float;
        var survivalTier2: Int;
        var var779: Int;
        var tacticTier2: Int;
        var a: tool.atk.AttackData;
        var cd4: tool.Cooldown;
        var propsDistance: Float;
        var var890: Array<h2d.col.IPoint>;
        var var56: LevelMap;
        var x2: Int;
        var y2: Int;
        var wid2: Int;
        var var913: Bool;
        var var915: Bool;
        var var58: LevelMap;
        var x3: Int;
        var var920: Int;
        var y3: Int;
        var wid3: Int;
        var var936: Bool;
        var var63: LevelMap;
        var x4: Int;
        var var941: Int;
        var y4: Int;
        var wid4: Int;
        var var957: Bool;
        var var958: Bool;
        var var960: LevelMap;
        var x5: Int;
        var y5: Int;
        var var965: Int;
        var wid5: Int;
        var var67: Bool;
        var var982: Bool;
        var var984: LevelMap;
        var x6: Int;
        var y6: Int;
        var var989: Int;
        var wid6: Int;
        var var1006: Bool;
        var var1013: Array<tool.CPoint>;
        var x7: Int;
        var y7: Int;
        var i: Int;
        var var1030: Int;
        var pts2: Array<tool.CPoint>;
        var pt: tool.CPoint;
        var ptCx: Int;
        var tx: Float;
        var ptCy: Int;
        var ty: Float;
        var var1048: pr.Level;
        var fx3: Fx;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var1053: Float;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var1059: Float;
        var hei10: Float;
        super.fixedUpdate();
        if (this.oldPos != null) {
            var oldPos2: tool.CPoint = this.oldPos;
            var73 = !(oldPos2.cx == this.cx && oldPos2.cy == this.cy);
        } else {
            var73 = true;
        }
        if (var73) {
            this.oldPos = new tool.CPoint(this.cx, this.cy);
            this.pts = null;
        }
        if (this.cd.fastCheck.exists(-2116026368)) {
            var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shock");
            if (!this.cd._hasSetF(-2109734912, 0.25 * this.cd.baseFps, false)) {
                if (ui.Console.ME.flags.exists("area")) {
                    this._level.fx.debugArea(this.hitArea, null);
                }
                if (this._team == null) {
                    e = null;
                } else {
                    var105 = this._team;
                    e = var105.opponentsIterator.reset(var105);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    hitArea2 = this.hitArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea2.isCircle) {
                                if (hitArea2.relativeTo == null) {
                                    var116 = hitArea2.x;
                                } else {
                                    relativeTo3 = hitArea2.relativeTo;
                                    cx2 = relativeTo3.cx;
                                    cx3 = relativeTo3.cx;
                                    xr2 = relativeTo3.xr;
                                    var123 = (cx3 + relativeTo3.xr) * 24.0;
                                    relativeTo2 = hitArea2.relativeTo;
                                    var116 = var123 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var132 = (e1Cx2 + e1.xr) * 24.0;
                                e1Radius = e1.radius;
                                var134 = var132 - e1.radius;
                                widPx2 = hitArea2.widPx;
                                if (var116 >= var134 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (hitArea2.relativeTo == null) {
                                        var145 = hitArea2.x;
                                    } else {
                                        relativeTo4 = hitArea2.relativeTo;
                                        cx4 = relativeTo4.cx;
                                        cx5 = relativeTo4.cx;
                                        xr3 = relativeTo4.xr;
                                        var152 = (cx5 + relativeTo4.xr) * 24.0;
                                        relativeTo5 = hitArea2.relativeTo;
                                        var145 = var152 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    e1Cx3 = e1.cx;
                                    e1Cx4 = e1.cx;
                                    e1Xr2 = e1.xr;
                                    var163 = (e1Cx4 + e1.xr) * 24.0;
                                    e1Radius2 = e1.radius;
                                    var165 = var163 + e1.radius;
                                    widPx3 = hitArea2.widPx;
                                    var37 = var145 < var165 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var37 = false;
                                }
                                if (var37) {
                                    if (hitArea2.relativeTo == null) {
                                        var176 = hitArea2.y;
                                    } else {
                                        relativeTo6 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo7 = hitArea2.relativeTo;
                                            cy2 = relativeTo7.cy;
                                            cy3 = relativeTo7.cy;
                                            yr2 = relativeTo7.yr;
                                            var191 = (cy3 + relativeTo7.yr) * 24.0;
                                            relativeTo8 = hitArea2.relativeTo;
                                            var176 = var191 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo9 = hitArea2.relativeTo;
                                            cy4 = relativeTo9.cy;
                                            cy5 = relativeTo9.cy;
                                            yr3 = relativeTo9.yr;
                                            var204 = (cy5 + relativeTo9.yr) * 24.0;
                                            hei2 = relativeTo9.hei;
                                            var176 = var204 - relativeTo9.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy = e1.cy;
                                    e1Cy2 = e1.cy;
                                    e1Yr = e1.yr;
                                    var215 = (e1Cy2 + e1.yr) * 24.0;
                                    e1Hei = e1.hei;
                                    var219 = var215 - e1.hei * 0.5;
                                    e1Hei2 = e1.hei;
                                    var223 = var219 - e1.hei * 0.5;
                                    widPx4 = hitArea2.widPx;
                                    var40 = var176 >= var223 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var40 = false;
                                }
                                if (var40) {
                                    if (hitArea2.relativeTo == null) {
                                        var235 = hitArea2.y;
                                    } else {
                                        relativeTo10 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo11 = hitArea2.relativeTo;
                                            cy6 = relativeTo11.cy;
                                            cy7 = relativeTo11.cy;
                                            yr4 = relativeTo11.yr;
                                            var251 = (cy7 + relativeTo11.yr) * 24.0;
                                            relativeTo12 = hitArea2.relativeTo;
                                            var235 = var251 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo13 = hitArea2.relativeTo;
                                            cy8 = relativeTo13.cy;
                                            cy9 = relativeTo13.cy;
                                            yr5 = relativeTo13.yr;
                                            var264 = (cy9 + relativeTo13.yr) * 24.0;
                                            hei3 = relativeTo13.hei;
                                            var235 = var264 - relativeTo13.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy3 = e1.cy;
                                    e1Cy4 = e1.cy;
                                    e1Yr2 = e1.yr;
                                    var275 = (e1Cy4 + e1.yr) * 24.0;
                                    e1Hei3 = e1.hei;
                                    var279 = var275 - e1.hei * 0.5;
                                    e1Hei4 = e1.hei;
                                    var283 = var279 + e1.hei * 0.5;
                                    widPx5 = hitArea2.widPx;
                                    var113 = var235 < var283 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var113 = false;
                                }
                            } else {
                                if (hitArea2.relativeTo == null) {
                                    var297 = hitArea2.x;
                                } else {
                                    relativeTo14 = hitArea2.relativeTo;
                                    cx6 = relativeTo14.cx;
                                    cx7 = relativeTo14.cx;
                                    xr4 = relativeTo14.xr;
                                    var304 = (cx7 + relativeTo14.xr) * 24.0;
                                    relativeTo15 = hitArea2.relativeTo;
                                    var297 = var304 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr3 = e1.xr;
                                var315 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius3 = e1.radius;
                                var317 = var315 - e1.radius;
                                widPx6 = hitArea2.widPx;
                                if (var297 >= var317 - hitArea2.widPx * 0.5) {
                                    if (hitArea2.relativeTo == null) {
                                        var323 = hitArea2.x;
                                    } else {
                                        relativeTo16 = hitArea2.relativeTo;
                                        cx8 = relativeTo16.cx;
                                        cx9 = relativeTo16.cx;
                                        xr5 = relativeTo16.xr;
                                        var330 = (cx9 + relativeTo16.xr) * 24.0;
                                        relativeTo17 = hitArea2.relativeTo;
                                        var323 = var330 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr4 = e1.xr;
                                    var341 = (e1Cx8 + e1.xr) * 24.0;
                                    e1Radius4 = e1.radius;
                                    var343 = var341 + e1.radius;
                                    widPx7 = hitArea2.widPx;
                                    var348 = var323 < var343 + hitArea2.widPx * 0.5;
                                } else {
                                    var348 = false;
                                }
                                if (var348) {
                                    if (hitArea2.relativeTo == null) {
                                        var350 = hitArea2.y;
                                    } else {
                                        relativeTo18 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = hitArea2.relativeTo;
                                            cy10 = relativeTo19.cy;
                                            cy11 = relativeTo19.cy;
                                            yr6 = relativeTo19.yr;
                                            var366 = (cy11 + relativeTo19.yr) * 24.0;
                                            relativeTo20 = hitArea2.relativeTo;
                                            var350 = var366 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo21 = hitArea2.relativeTo;
                                            cy12 = relativeTo21.cy;
                                            cy13 = relativeTo21.cy;
                                            yr7 = relativeTo21.yr;
                                            var379 = (cy13 + relativeTo21.yr) * 24.0;
                                            hei4 = relativeTo21.hei;
                                            var350 = var379 - relativeTo21.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy5 = e1.cy;
                                    e1Cy6 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var390 = (e1Cy6 + e1.yr) * 24.0;
                                    e1Hei5 = e1.hei;
                                    var394 = var390 - e1.hei * 0.5;
                                    e1Hei6 = e1.hei;
                                    var398 = var394 - e1.hei * 0.5;
                                    heiPx2 = hitArea2.heiPx;
                                    var403 = var350 >= var398 - hitArea2.heiPx * 0.5;
                                } else {
                                    var403 = false;
                                }
                                if (var403) {
                                    if (hitArea2.relativeTo == null) {
                                        var405 = hitArea2.y;
                                    } else {
                                        relativeTo22 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo23 = hitArea2.relativeTo;
                                            cy14 = relativeTo23.cy;
                                            cy15 = relativeTo23.cy;
                                            yr8 = relativeTo23.yr;
                                            var421 = (cy15 + relativeTo23.yr) * 24.0;
                                            relativeTo24 = hitArea2.relativeTo;
                                            var405 = var421 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo25 = hitArea2.relativeTo;
                                            cy16 = relativeTo25.cy;
                                            cy17 = relativeTo25.cy;
                                            yr9 = relativeTo25.yr;
                                            var434 = (cy17 + relativeTo25.yr) * 24.0;
                                            hei5 = relativeTo25.hei;
                                            var405 = var434 - relativeTo25.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr4 = e1.yr;
                                    var445 = (e1Cy8 + e1.yr) * 24.0;
                                    e1Hei7 = e1.hei;
                                    var449 = var445 - e1.hei * 0.5;
                                    e1Hei8 = e1.hei;
                                    var453 = var449 + e1.hei * 0.5;
                                    heiPx3 = hitArea2.heiPx;
                                    var113 = var405 < var453 + hitArea2.heiPx * 0.5;
                                } else {
                                    var113 = false;
                                }
                            }
                        } else {
                            if (hitArea2.isCircle) {
                                if (hitArea2.relativeTo == null) {
                                    var463 = hitArea2.x;
                                } else {
                                    relativeTo26 = hitArea2.relativeTo;
                                    cx10 = relativeTo26.cx;
                                    cx11 = relativeTo26.cx;
                                    xr6 = relativeTo26.xr;
                                    var468 = cx11 + relativeTo26.xr;
                                    relativeTo27 = hitArea2.relativeTo;
                                    var463 = var468 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                if (hitArea2.relativeTo == null) {
                                    var479 = hitArea2.y;
                                } else {
                                    relativeTo28 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo29 = hitArea2.relativeTo;
                                        cy18 = relativeTo29.cy;
                                        cy19 = relativeTo29.cy;
                                        yr10 = relativeTo29.yr;
                                        var493 = cy19 + relativeTo29.yr;
                                        relativeTo30 = hitArea2.relativeTo;
                                        var479 = var493 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo31 = hitArea2.relativeTo;
                                        cy20 = relativeTo31.cy;
                                        cy21 = relativeTo31.cy;
                                        yr11 = relativeTo31.yr;
                                        var507 = cy21 + relativeTo31.yr;
                                        hei6 = relativeTo31.hei;
                                        var479 = var507 * 24.0 - relativeTo31.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                e1Cx9 = e1.cx;
                                e1Cx10 = e1.cx;
                                e1Xr5 = e1.xr;
                                var521 = (e1Cx10 + e1.xr) * 24.0;
                                e1Cy9 = e1.cy;
                                e1Cy10 = e1.cy;
                                e1Yr5 = e1.yr;
                                var527 = (e1Cy10 + e1.yr) * 24.0;
                                e1Hei9 = e1.hei;
                                var531 = var527 - e1.hei * 0.5;
                                widPx8 = hitArea2.widPx;
                                var544 = hitArea2.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius5 = e1.radius;
                                var546 = var544 + e1.radius;
                                widPx9 = hitArea2.widPx;
                                var548 = hitArea2.widPx / 24.0;
                                e1Radius6 = e1.radius;
                                var113 = (var463 - var521) * (var463 - var521) + (var479 - var531) * (var479 - var531) <= var546 * (var548 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (hitArea2.relativeTo == null) {
                                    var559 = hitArea2.x;
                                } else {
                                    relativeTo32 = hitArea2.relativeTo;
                                    cx12 = relativeTo32.cx;
                                    cx13 = relativeTo32.cx;
                                    xr7 = relativeTo32.xr;
                                    var564 = cx13 + relativeTo32.xr;
                                    relativeTo33 = hitArea2.relativeTo;
                                    var559 = var564 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx11 = e1.cx;
                                e1Cx12 = e1.cx;
                                e1Xr6 = e1.xr;
                                var578 = (e1Cx12 + e1.xr) * 24.0;
                                widPx10 = hitArea2.widPx;
                                var582 = var559 - hitArea2.widPx * 0.5;
                                e1Radius7 = e1.radius;
                                if (var578 >= var582 - e1.radius * 0.75) {
                                    if (hitArea2.relativeTo == null) {
                                        var589 = hitArea2.x;
                                    } else {
                                        relativeTo34 = hitArea2.relativeTo;
                                        cx14 = relativeTo34.cx;
                                        cx15 = relativeTo34.cx;
                                        xr8 = relativeTo34.xr;
                                        var594 = cx15 + relativeTo34.xr;
                                        relativeTo35 = hitArea2.relativeTo;
                                        var589 = var594 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    e1Cx13 = e1.cx;
                                    e1Cx14 = e1.cx;
                                    e1Xr7 = e1.xr;
                                    var606 = e1Cx14 + e1.xr;
                                    widPx11 = hitArea2.widPx;
                                    var612 = var589 + hitArea2.widPx * 0.5;
                                    e1Radius8 = e1.radius;
                                    var617 = var606 * 24.0 < var612 + e1.radius * 0.75;
                                } else {
                                    var617 = false;
                                }
                                if (var617) {
                                    if (hitArea2.relativeTo == null) {
                                        var620 = hitArea2.y;
                                    } else {
                                        relativeTo36 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo37 = hitArea2.relativeTo;
                                            cy22 = relativeTo37.cy;
                                            cy23 = relativeTo37.cy;
                                            yr12 = relativeTo37.yr;
                                            var634 = cy23 + relativeTo37.yr;
                                            relativeTo38 = hitArea2.relativeTo;
                                            var620 = var634 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo39 = hitArea2.relativeTo;
                                            cy24 = relativeTo39.cy;
                                            cy25 = relativeTo39.cy;
                                            yr13 = relativeTo39.yr;
                                            var648 = cy25 + relativeTo39.yr;
                                            hei7 = relativeTo39.hei;
                                            var620 = var648 * 24.0 - relativeTo39.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy11 = e1.cy;
                                    e1Cy12 = e1.cy;
                                    e1Yr6 = e1.yr;
                                    var662 = (e1Cy12 + e1.yr) * 24.0;
                                    e1Hei10 = e1.hei;
                                    var666 = var662 - e1.hei * 0.5;
                                    heiPx4 = hitArea2.heiPx;
                                    var670 = var620 - hitArea2.heiPx * 0.5;
                                    e1Radius9 = e1.radius;
                                    var675 = var666 >= var670 - e1.radius * 0.75;
                                } else {
                                    var675 = false;
                                }
                                if (var675) {
                                    if (hitArea2.relativeTo == null) {
                                        var678 = hitArea2.y;
                                    } else {
                                        relativeTo40 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo41 = hitArea2.relativeTo;
                                            cy26 = relativeTo41.cy;
                                            cy27 = relativeTo41.cy;
                                            yr14 = relativeTo41.yr;
                                            var692 = cy27 + relativeTo41.yr;
                                            relativeTo42 = hitArea2.relativeTo;
                                            var678 = var692 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo43 = hitArea2.relativeTo;
                                            cy28 = relativeTo43.cy;
                                            cy29 = relativeTo43.cy;
                                            yr15 = relativeTo43.yr;
                                            var706 = cy29 + relativeTo43.yr;
                                            hei8 = relativeTo43.hei;
                                            var678 = var706 * 24.0 - relativeTo43.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy13 = e1.cy;
                                    e1Cy14 = e1.cy;
                                    e1Yr7 = e1.yr;
                                    var720 = (e1Cy14 + e1.yr) * 24.0;
                                    e1Hei11 = e1.hei;
                                    var724 = var720 - e1.hei * 0.5;
                                    heiPx5 = hitArea2.heiPx;
                                    var728 = var678 + hitArea2.heiPx * 0.5;
                                    e1Radius10 = e1.radius;
                                    var113 = var724 < var728 + e1.radius * 0.75;
                                } else {
                                    var113 = false;
                                }
                            }
                        }
                    } else {
                        var113 = false;
                    }
                    if (var113) {
                        var735 = this._level;
                        fx2 = this._level.fx;
                        cx16 = this.cx;
                        cx17 = this.cx;
                        xr9 = this.xr;
                        var740 = cx17 + this.xr;
                        cy30 = this.cy;
                        cy31 = this.cy;
                        yr16 = this.yr;
                        var748 = (cy31 + this.yr) * 24.0;
                        hei9 = this.hei;
                        var752 = var748 - this.hei * 0.5;
                        e1Cx15 = e1.cx;
                        e1Cx16 = e1.cx;
                        e1Xr8 = e1.xr;
                        var756 = e1Cx16 + e1.xr;
                        e1Cy15 = e1.cy;
                        e1Cy16 = e1.cy;
                        e1Yr8 = e1.yr;
                        var764 = (e1Cy16 + e1.yr) * 24.0;
                        e1Hei12 = e1.hei;
                        fx2.lightningBolt(var740 * 24.0, var752, var756 * 24.0, var764 - e1.hei * 0.5, 5.0 + Math.random() * 5.0, 16762368, 16711680, 1.1, null, null);
                        survivalTier2 = this.survivalTier;
                        var779 = this.brutalityTier + this.survivalTier;
                        tacticTier2 = this.tacticTier;
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, Std.int((var779 + this.tacticTier) / 3.0));
                        a.addTag(7);
                        a.addTag(14);
                        a.addTag(9);
                        a.disableOneWayProtection = true;
                        tool.atk.AttackUtils.hit(a, e1);
                    }
                }
            }
            if (!this.cd._hasSetF(-2107637760, 0.2 * this.cd.baseFps, false)) {
                this._level.fx.shocker((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(inf.props.distance, Float) * 24.0, 15536702, 6770608);
            }
            if (!this.cd.fastCheck.exists(-2105540608)) {
                cd4 = this.cd;
                cd4._setF(-2105540608, (0.08 + Math.random() * 0.039999999999999994) * this.cd.baseFps, false);
                if (this.pts == null) {
                    propsDistance = cast(inf.props.distance, Float);
                    var890 = ([] : Array<h2d.col.IPoint>);
                    for (var55 in Bresenham.getDisc(this.cx, this.cy, Std.int(propsDistance))) {
                        if (this._level == null) {
                            var56 = null;
                        } else {
                            var56 = this._level.map;
                        }
                        x2 = var55.x;
                        y2 = var55.y;
                        if (x2 >= 0 && x2 < var56.wid && y2 >= 0 && y2 < var56.hei) {
                            wid2 = var56.wid;
                            var913 = var56.collisions[x2 + y2 * var56.wid] & 1 != 0;
                        } else {
                            var913 = true;
                        }
                        if (!var913) {
                            var915 = false;
                        } else {
                            if (this._level == null) {
                                var58 = null;
                            } else {
                                var58 = this._level.map;
                            }
                            x3 = var55.x;
                            var920 = var55.x - 1;
                            y3 = var55.y;
                            if (var920 >= 0 && var920 < var58.wid && y3 >= 0 && y3 < var58.hei) {
                                wid3 = var58.wid;
                                var936 = var58.collisions[var920 + y3 * var58.wid] & 1 != 0;
                            } else {
                                var936 = true;
                            }
                            if (var936) {
                                if (this._level == null) {
                                    var63 = null;
                                } else {
                                    var63 = this._level.map;
                                }
                                x4 = var55.x;
                                var941 = var55.x + 1;
                                y4 = var55.y;
                                if (var941 >= 0 && var941 < var63.wid && y4 >= 0 && y4 < var63.hei) {
                                    wid4 = var63.wid;
                                    var957 = var63.collisions[var941 + y4 * var63.wid] & 1 != 0;
                                } else {
                                    var957 = true;
                                }
                                var958 = !var957;
                            } else {
                                var958 = true;
                            }
                            if (!var958) {
                                if (this._level == null) {
                                    var960 = null;
                                } else {
                                    var960 = this._level.map;
                                }
                                x5 = var55.x;
                                y5 = var55.y;
                                var965 = var55.y - 1;
                                if (x5 >= 0 && x5 < var960.wid && var965 >= 0 && var965 < var960.hei) {
                                    wid5 = var960.wid;
                                    var67 = var960.collisions[x5 + var965 * var960.wid] & 1 != 0;
                                } else {
                                    var67 = true;
                                }
                                var982 = !var67;
                            } else {
                                var982 = true;
                            }
                            if (!var982) {
                                if (this._level == null) {
                                    var984 = null;
                                } else {
                                    var984 = this._level.map;
                                }
                                x6 = var55.x;
                                y6 = var55.y;
                                var989 = var55.y + 1;
                                if (x6 >= 0 && x6 < var984.wid && var989 >= 0 && var989 < var984.hei) {
                                    wid6 = var984.wid;
                                    var1006 = var984.collisions[x6 + var989 * var984.wid] & 1 != 0;
                                } else {
                                    var1006 = true;
                                }
                                var915 = !var1006;
                            } else {
                                var915 = true;
                            }
                        }
                        if (var915) {
                            var890.push(var55);
                        }
                    }
                    var1013 = ([] : Array<tool.CPoint>);
                    for (var1017 in var890) {
                        x7 = var1017.x;
                        y7 = var1017.y;
                        var1013.push(new tool.CPoint(x7, var1017.y));
                    }
                    this.pts = var1013;
                }
                if (this.pts.length > 1) {
                    i = 0;
                    var1030 = 1 + Std.random(2);
                    while (i < var1030) {
                        i++;
                        pts2 = cast this.pts;
                        pt = this.pts[Std.random(this.pts.length)];
                        ptCx = pt.cx;
                        tx = (pt.cx + 0.5) * 24.0;
                        ptCy = pt.cy;
                        ty = (pt.cy + 0.5) * 24.0;
                        var1048 = this._level;
                        fx3 = this._level.fx;
                        cx18 = this.cx;
                        cx19 = this.cx;
                        xr10 = this.xr;
                        var1053 = cx19 + this.xr;
                        cy32 = this.cy;
                        cy33 = this.cy;
                        yr17 = this.yr;
                        var1059 = cy33 + this.yr;
                        hei10 = this.hei;
                        fx3.lightningBolt(var1053 * 24.0, var1059 * 24.0 - this.hei * 0.5, tx, ty, 5.0 + Math.random() * 5.0, 15536702, 4734666, 0.75, null, null);
                    }
                } else {
                    this.pts = null;
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Shocker.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Shocker.__clid;
    }

    public static function __anon_28692(inf: __ClosureCtx_14046, atk: Float): Void {
        (switch (inf) { case __ClosureCtx_14046.Ctx(_, _, __param): __param; }).spr.get_anim().stopWithStateAnims();
        (switch (inf) { case __ClosureCtx_14046.Ctx(_, __param, _): __param; }).playReleaseSfx(null, null);
        var cd2: tool.Cooldown = (switch (inf) { case __ClosureCtx_14046.Ctx(_, _, __param): __param; }).cd;
        cd2._setF(-2116026368, cast((switch (inf) { case __ClosureCtx_14046.Ctx(__param, _, _): __param; }).props.duration, Float) * (switch (inf) { case __ClosureCtx_14046.Ctx(_, _, __param): __param; }).cd.baseFps, false);
    }
}
