// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.HSprite;
class ExplosiveBarrel extends en.Interactive {
    public static var __eclids: Array<Int> = [51275, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ExplosiveBarrel);

    public var activated: Bool;
    public var bouncing: Bool;
    public var elapsedTime: Float;
    public var outOfGameElapsedTime: Float;
    public var activatedByHero: Bool;
    public var haveExploded: Bool;
    public var duration: Float;
    public var durationOverriden: Bool;
    public var damage: Float;
    public var mobDamage: Float;
    public var range: Float;
    public var breachBonus: Float;
    public var forceX: Float;
    public var forceY: Float;
    public var rotationSpeed: Float;
    public var minTimeAfterHit: Float;
    public var minTimeAfterWallBounce: Float;
    public var explosionInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var sfx: hxd.res.Sound;
    public var outOfGameLifeDuration: Float;
    public var lessBright: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, activatedByHero: Bool = false, lessBright: Bool = false) {
        this.outOfGameLifeDuration = 3.0;
        this.durationOverriden = false;
        this.haveExploded = false;
        super(lvl, x, y);
        this.isAlwaysUpdated = true;
        super.initLife(99999.0, null);
        super.set_team(this._level.teamProp);
        this.bumpFrict = 1.0;
        this.baseWeight = 0.0;
        super.set_targetable(true);
        this.activationPriority = 2.0;
        this.bumpResistance = 1.0;
        this.setAffectS(25, 99999.0);
        this.setAffectS(26, 99999.0);
        this.setAffectS(76, 99999.0);
        this.hei = 28.799999999999997;
        this.radius = 24.0 * (activatedByHero ? 1.2 : 0.8);
        this.activated = false;
        this.bouncing = false;
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.activatedByHero = activatedByHero;
        this.lessBright = lessBright;
        this.colLayer = 64;
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        switch (x) {
            case 50, 89, 90:
            default:
                super.setAffectS(x, sec, val, ignoreResist);
        }
    }

    public function getSkillId(): String {
        return "Explode";
    }

    public override function init(): Void {
        var var54: Float;
        var typeof2: Type.ValueType;
        var var170: String;
        var var29: Array<Float>;
        var var74: Float;
        var var32: Float;
        var var84: Float;
        var var96: Float;
        var var109: Float;
        var var127: Float;
        var var143: Float;
        var var151: Float;
        var var185: Float;
        var typeof3: Type.ValueType;
        var var313: String;
        var var197: Array<Float>;
        var var210: Float;
        var var219: Float;
        var var224: Float;
        var var236: Float;
        var var252: Float;
        var var270: Float;
        var var286: Float;
        var var294: Float;
        super.init();
        var mobInfo: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("ExplosiveBarrel");
        this.explosionInf = null;
        for (skill in mobInfo.skill) {
            if (skill.id == this.getSkillId()) {
                this.explosionInf = skill;
            }
        }
        if (this.explosionInf == null) {
            throw "ExplosiveBarrel: skill not found \"" + this.getSkillId() + "\"";
        }
        if (!this.durationOverriden) {
            this.duration = cast(this.explosionInf.props.duration, Float);
        }
        if (this.activatedByHero) {
            var54 = 0.0;
        } else {
            var explosionInfPower: Dynamic = this.explosionInf.power;
            if (explosionInfPower == null) {
                var54 = 0.0;
            } else {
                typeof2 = Type.typeof(explosionInfPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var54 = cast(explosionInfPower, Float);
                    case TBool:
                        var54 = (cast(explosionInfPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var26):
                        if (var26 != hl.types.ArrayBase) {
                            if (var26 != String) {
                                var54 = 0.0;
                            } else {
                                if (explosionInfPower == null) {
                                    var170 = null;
                                } else {
                                    var170 = Std.string(explosionInfPower);
                                }
                                var54 = cast(Std.parseInt("0x" + var170.substr(1, 999)), Int);
                            }
                        } else {
                            var29 = explosionInfPower;
                            if (var29.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var74 = var29[0];
                                    if (null == null) {
                                        var32 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var84 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var84;
                                        var32 = 0.9 + ((Std.int(var84) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var96 = var74 * var32;
                                    if (Type.typeof(var29[0]) == Type.ValueType.TInt) {
                                        var109 = Std.int((var96 > 0.0 ? var96 + 0.5 : (var96 < 0.0 ? var96 - 0.5 : 0.0)));
                                    } else {
                                        var109 = var96;
                                    }
                                    var54 = var109;
                                } else {
                                    var54 = var29[0];
                                }
                            } else {
                                if (false) {
                                    var54 = (var29[0] + var29[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var127 = var29[0];
                                        var54 = var127 + Math.random() * (var29[1] - var127);
                                    } else {
                                        var143 = var29[0];
                                        var151 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var151;
                                        var54 = var143 + ((Std.int(var151) & 1073741823) : Int) % 10007 / 10007.0 * (var29[1] - var143);
                                    }
                                }
                            }
                        }
                    default:
                        var54 = 0.0;
                }
            }
        }
        this.damage = var54;
        if (this.activatedByHero) {
            var propsPower2: Dynamic = this.explosionInf.props.power2;
            if (propsPower2 == null) {
                var185 = 0.0;
            } else {
                typeof3 = Type.typeof(propsPower2);
                switch (typeof3) {
                    case TInt, TFloat:
                        var185 = cast(propsPower2, Float);
                    case TBool:
                        var185 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var193):
                        if (var193 != hl.types.ArrayBase) {
                            if (var193 != String) {
                                var185 = 0.0;
                            } else {
                                if (propsPower2 == null) {
                                    var313 = null;
                                } else {
                                    var313 = Std.string(propsPower2);
                                }
                                var185 = cast(Std.parseInt("0x" + var313.substr(1, 999)), Int);
                            }
                        } else {
                            var197 = propsPower2;
                            if (var197.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var210 = var197[0];
                                    if (null == null) {
                                        var219 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var224 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var224;
                                        var219 = 0.9 + ((Std.int(var224) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var236 = var210 * var219;
                                    if (Type.typeof(var197[0]) == Type.ValueType.TInt) {
                                        var252 = Std.int((var236 > 0.0 ? var236 + 0.5 : (var236 < 0.0 ? var236 - 0.5 : 0.0)));
                                    } else {
                                        var252 = var236;
                                    }
                                    var185 = var252;
                                } else {
                                    var185 = var197[0];
                                }
                            } else {
                                if (false) {
                                    var185 = (var197[0] + var197[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var270 = var197[0];
                                        var185 = var270 + Math.random() * (var197[1] - var270);
                                    } else {
                                        var286 = var197[0];
                                        var294 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var294;
                                        var185 = var286 + ((Std.int(var294) & 1073741823) : Int) % 10007 / 10007.0 * (var197[1] - var286);
                                    }
                                }
                            }
                        }
                    default:
                        var185 = 0.0;
                }
            }
        } else {
            var185 = 0.0;
        }
        this.mobDamage = var185;
        this.range = this.explosionInf.radius;
        this.breachBonus = this.explosionInf.breachResistance;
        this.forceX = cast(this.explosionInf.props.x, Float);
        this.forceY = cast(this.explosionInf.props.y, Float);
        this.rotationSpeed = Math.PI * cast(this.explosionInf.props.ang, Float);
        this.minTimeAfterHit = cast(this.explosionInf.props.triggerDelay, Float);
        this.minTimeAfterWallBounce = cast(this.explosionInf.props.triggerDelay2, Float);
        this.sfx = hxd.Res.load(this.explosionInf.sfxRelease).toSound();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "explosiveBarrel", 0.5, 0.5, Const.DP_ROOM_FRONT, null, null, null);
        var mobInfo: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("ExplosiveBarrel");
        super.setGlowColor(this.activatedByHero ? cast(mobInfo.flesh1, Int) : cast(mobInfo.glowInnerColor, Int), this.activatedByHero ? mobInfo.flesh2 : mobInfo.glowOuterColor, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.bouncing) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.rotation += this.dir * this.rotationSpeed;
        }
        var elapsedTimeOnFrame: Float = 0.03333333333333333;
        if (this.activated) {
            this.elapsedTime += elapsedTimeOnFrame;
            if (this.elapsedTime >= this.duration) {
                this.activated = false;
                this.explode();
            }
        }
        if (this.isOutOfGame) {
            this.outOfGameElapsedTime += elapsedTimeOnFrame;
        } else {
            if (this.outOfGameElapsedTime > 0.0) {
                this.outOfGameElapsedTime = 0.0;
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var22: Float = spr2.y - Math.round(14.399999999999999);
        spr2.posChanged = true;
        spr2.y = var22;
        var t: Float = this.elapsedTime / this.duration;
        if (this.activated) {
            var d: Float = 0.5 * (1.0 - t);
            if (!this.cd._hasSetF(1927282688, d * this.cd.baseFps, false)) {
                super.colorBlink(16711680, 0.5, 0.15);
            }
        }
        if (this.isOutOfGame && this.outOfGameLifeDuration < this.outOfGameElapsedTime) {
            super.destroy();
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.hasTag(19)) {
            this.explode();
            return;
        }
        if (a.hasTag(12) || a.hasTag(18) || a.hasTag(0)) {
            return;
        }
        var var41: Entity = (a.carrier != null ? a.carrier : a.source);
        var trueSource: Entity;
        if (var41 != null) {
            var var43: Entity = (a.carrier != null ? a.carrier : a.source);
            var is2: Bool = Std.is(var43, en.Bullet);
            if (is2) {
                var var46: Entity = (a.carrier != null ? a.carrier : a.source);
                var var7: en.Bullet;
                var7 = (cast var46 : en.Bullet);
                trueSource = var7.parent;
            } else {
                trueSource = a.source;
            }
        } else {
            trueSource = a.source;
        }
        if (!this.activated) {
            this.activate();
        } else {
            if (trueSource != null && (trueSource._team == this._level.teamHero) == this.activatedByHero && trueSource._team != this._level.teamMob) {
                return;
            }
        }
        var aSource: Entity = a.source;
        var var52: Int = (aSource == null ? this.dir : ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var var59: Int = (-var52 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var59) {
            this.onDirChange(var59);
        }
        this.dir = var59;
        var var12: Bool;
        if (this._level != null) {
            var var19: LevelMap = (this._level == null ? null : this._level.map);
            if (var19 != null) {
                var var66: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var70: Int;
                var70 = this.cy + 1;
                var var96: LevelMap;
                var var98: Int;
                var var99: Int;
                if (var66.hasColl(cx2, var70)) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var21: LevelMap = (this._level == null ? null : this._level.map);
                    var groundYr: Float;
                    groundYr = var21.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var12 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var96 = null;
                            } else {
                                var96 = this._level.map;
                            }
                            var98 = this.cx;
                            var99 = this.cy;
                            var12 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                        } else {
                            var12 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var96 = null;
                        } else {
                            var96 = this._level.map;
                        }
                        var98 = this.cx;
                        var99 = this.cy;
                        var12 = var98 >= 0 && var98 < var96.wid && var99 >= 0 && var99 < var96.hei && var96.collisions[var98 + var99 * var96.wid] & 512 != 0;
                    } else {
                        var12 = false;
                    }
                }
            } else {
                var12 = false;
            }
        } else {
            var12 = false;
        }
        var12 = !var12;
        this.bounce(var12);
        if (a.source != null && Std.is(a.source, en.inter.ExplosiveBarrel)) {
            this.setActivatedByHero((cast a.source : en.inter.ExplosiveBarrel).activatedByHero);
        } else {
            var var129: Bool;
            if (a.source != null && a.source._team == this._level.teamHero) {
                var129 = true;
            } else {
                if (a.carrier != null) {
                    var var125: Entity = (a.carrier != null ? a.carrier : a.source);
                    var129 = var125._team == this._level.teamHero;
                } else {
                    var129 = false;
                }
            }
            this.setActivatedByHero(var129);
        }
        this.addDelayIfNeeded(this.minTimeAfterHit);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        if (this.bouncing) {
            this.bounce();
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.activatedByHero && this._level.teamHero.opposingTeams.indexOf(e._team, null) == -1) {
            return;
        }
        if (!this.activatedByHero && this._level.teamMob.opposingTeams.indexOf(e._team, null) == -1) {
            return;
        }
        if (this.activated && this.bouncing && e._targetable && super.isOpponent(e)) {
            if (Std.is(e, en.Hero)) {
                var hero: en.Hero;
                hero = (cast e : en.Hero);
                if (hero.isDodgingWithoutParry()) {
                    return;
                }
                var atk: tool.atk.AttackData;
                atk = tool.atk.AttackUtils.createFromMob(this, 1, 1);
                atk.addTag(10);
                tool.atk.AttackUtils.hit(atk, e);
                if (atk.isBlocked() || hero.get_isRollParry()) {
                    var var37: Int;
                    var37 = (e.dir >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var37) {
                        this.onDirChange(var37);
                    }
                    this.dir = var37;
                    this.setActivatedByHero(true);
                    this.bounce(true);
                    return;
                }
            }
            if (e.affects[3].length > 0) {
                return;
            }
            if (Std.is(e, en.inter.Door)) {
                var door: en.inter.Door;
                door = (cast e : en.inter.Door);
                if (!door._closed || !door._breakable) {
                    return;
                }
            }
            if (Std.is(e, en.inter.ExplosiveBarrel)) {
                var other: en.inter.ExplosiveBarrel;
                other = (cast e : en.inter.ExplosiveBarrel);
                if (other.activatedByHero) {
                    this.setActivatedByHero(true);
                } else {
                    if (this.activatedByHero) {
                        other.setActivatedByHero(true);
                    }
                }
            }
            if (!this.haveExploded) {
                this.explode();
            }
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.bouncing) {
            var var9: Int = (-wDir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var9) {
                this.onDirChange(var9);
            }
            this.dir = var9;
            this.bounce(true);
        }
    }

    public function createAttack(target: Entity, dmg: Float): tool.atk.AttackData {
        if (this.activatedByHero) {
            return tool.atk.AttackUtils.createFromHero(this, dmg, null);
        }
        return tool.atk.AttackUtils.createFromMob(this, dmg, null);
    }

    public function explode(): Void {
        super.destroy();
        this.haveExploded = true;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, null, null);
        th.filterByGrenadeDistance(this.range * (this.activatedByHero ? 1.0 : 0.9), null);
        var var11: Array<Entity> = ([] : Array<Entity>);
        for (var19 in th.currents) {
            if (!var19.out) {
                var11.push(var19.e);
            }
        }
        var targets: Array<Entity> = var11;
        var var18: Array<Entity> = ([] : Array<Entity>);
        for (var78 in targets) {
            if (Std.is(var78, en.inter.ExplosiveBarrel)) {
                var18.push(var78);
            }
        }
        var var86: Array<en.inter.ExplosiveBarrel> = ([] : Array<en.inter.ExplosiveBarrel>);
        for (var90 in var18) {
            var86.push((cast var90 : en.inter.ExplosiveBarrel));
        }
        var others: Array<en.inter.ExplosiveBarrel> = var86;
        if (!this.activatedByHero) {
            for (other in others) {
                if (other.activatedByHero) {
                    for (oth in others) {
                        oth.setActivatedByHero(true);
                    }
                    this.setActivatedByHero(true);
                    break;
                }
            }
        } else {
            for (oth in others) {
                oth.setActivatedByHero(true);
            }
        }
        var touchedWall: Bool = false;
        var atk: tool.atk.AttackData;
        for (e in targets) {
            var ratio: Float;
            ratio = this.getIntensityFromDist(e, this.range);
            var dmg: Float;
            dmg = ratio;
            if (e._team == this._level.teamHero) {
                dmg = ratio * this.damage;
            } else {
                if (e._team == this._level.teamMob) {
                    dmg = ratio * this.mobDamage;
                } else {
                    dmg = ratio * Math.max(this.damage, this.mobDamage);
                }
            }
            if (dmg == 0.0) {
                continue;
            }
            atk = this.createAttack(e, dmg);
            atk.addTag(14);
            atk.breachBonus = this.breachBonus;
            atk.addTag(19);
            atk.addTag(21);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var var136: Float;
                    var136 = (this.cx + this.xr) * 24.0;
                    var var144: Float;
                    var144 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var150: Float;
                    var150 = (e.cx + e.xr) * 24.0;
                    var var158: Float;
                    var158 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    dist = Math.sqrt((var136 - var150) * (var136 - var150) + (var144 - var158) * (var144 - var158));
                }
                var forceX: Float;
                forceX = ratio * cast(this.explosionInf.props.bump, Float) * ((e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0) / dist;
                var forceY: Float;
                forceY = ratio * cast(this.explosionInf.props.bump, Float) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / dist;
                e.bump(forceX, forceY, null);
                if (Std.is(e, en.Hero) && e.collisionMode == CollisionMode.Ladder) {
                    (cast e : en.Hero).stopClimbing();
                }
                if (!touchedWall && Std.is(e, en.inter.BreakableWall)) {
                    touchedWall = true;
                }
            }
        }
        for (entity in this._level.listCurrentQuadElements) {
            var var220: Float;
            if (entity == null) {
                var220 = 99999.0;
            } else {
                var var222: Float;
                if (entity == null) {
                    var222 = 99999.0;
                } else {
                    var var232: Float;
                    var232 = this.cx + this.xr - (entity.cx + entity.xr);
                    var var247: Float;
                    var247 = this.cy + this.yr - 0.020833333333333332 * this.hei - (entity.cy + entity.yr - 0.020833333333333332 * entity.hei);
                    var222 = var232 * var232 + var247 * var247;
                }
                var220 = Math.sqrt(var222);
            }
            if (var220 < this.range) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, 1, Std.int((gameHero.brutalityTier + gameHero.survivalTier + gameHero.tacticTier) / 3.0), entity);
            }
        }
        this._level.lAudio.playEventAt(this.sfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var viewport2: Viewport = this._level.viewport;
        var var296: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
        var var57: Bool;
        if (((viewport2.wid >> 1) + 100 : Float) >= (var296 < 0.0 ? -var296 : var296)) {
            var var315: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
            var57 = (var315 < 0.0 ? -var315 : var315) <= ((viewport2.hei >> 1) + 100 : Float);
        } else {
            var57 = false;
        }
        if (var57) {
            var shakeForce: Float = (touchedWall ? 0.8 : 0.4);
            this._level.viewport.shakeS(shakeForce, shakeForce, 1.0);
            var var326: Null<Float> = (this.lessBright ? 0.05 : 0.3);
            var var329: Null<Float> = 0.05;
            if (var329 == null) {
                var329 = 0.1;
            }
            if (var326 == null) {
                var326 = 0.35;
            }
            this._level.fx.customMask(7625956, cast(var326, Float), 0.04, cast(var329, Float), cast(var329, Float) * 1.5, null);
            Boot.ME.slowMo(0.05, 0.0, true, null);
            var var345: pr.Level = this._level;
            var var349: Float = this.cx + this.xr;
            var var361: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var365: Null<Float> = (this.lessBright ? 0.5 : 2.5);
            FlashLight.create(var345, var349 * 24.0, var361, 7625956, 600.0, var365, 1.5, null);
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.range * 24.0, 300543, 4871097, true, 0.3);
        }
    }

    public function getIntensityFromDist(target: Entity, maxRangeCase: Float): Float {
        var fullDist: Int = 2;
        var var4: Float;
        if (target == null) {
            var4 = 99999.0;
        } else {
            var var13: Float;
            if (target == null) {
                var13 = 99999.0;
            } else {
                var var19: Float;
                var19 = this.cx + this.xr - (target.cx + target.xr);
                var var32: Float;
                var32 = this.cy + this.yr - 0.020833333333333332 * this.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                var13 = var19 * var19 + var32 * var32;
            }
            var4 = Math.sqrt(var13);
        }
        var dc: Float = var4 - target.radius / 24.0;
        if (fullDist >= dc) {
            return 1.0;
        }
        return 0.6 + 0.4 * (1.0 - (dc - fullDist) / (maxRangeCase - fullDist));
    }

    public function bounce(isWall: Bool = false, triggerDelay: Bool = true): Void {
        this.bouncing = true;
        this.bumpResistance = 0.0;
        this.bdx = this.bdy = 0.0;
        super.bump(this.dir * this.forceX, -(isWall ? 0.5 : 1.0) * this.forceY, null);
        var fx2: Fx = this._level.fx;
        var var28: Float = this.cx + this.xr;
        var var40: Float = (isWall ? (this.cx + this.xr) * 24.0 - this.dir * this.radius : (this.cy + this.yr) * 24.0);
        var var15: Null<Int> = (isWall ? this.dir : null);
        fx2.wood(var28 * 24.0, var40, 3, var15);
        if (isWall && triggerDelay) {
            this.addDelayIfNeeded(super.getDiminishingFactor(61, 1, 5, null) * this.minTimeAfterWallBounce);
        }
    }

    public function activate(): Void {
        this.activated = true;
        this.elapsedTime = 0.0;
    }

    public function setActivatedByHero(byHero: Bool): Void {
        if (this.activatedByHero == byHero) {
            return;
        }
        this.activatedByHero = byHero;
        this.radius = (this.activatedByHero ? 1.2 : 1.0) * 24.0;
        var var43: Float;
        if (this.activatedByHero) {
            var43 = 0.0;
        } else {
            var explosionInfPower: Dynamic = this.explosionInf.power;
            if (explosionInfPower == null) {
                var43 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(explosionInfPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var43 = cast(explosionInfPower, Float);
                    case TBool:
                        var43 = (cast(explosionInfPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var15):
                        if (var15 != hl.types.ArrayBase) {
                            if (var15 != String) {
                                var43 = 0.0;
                            } else {
                                var var30: String;
                                if (explosionInfPower == null) {
                                    var30 = null;
                                } else {
                                    var30 = Std.string(explosionInfPower);
                                }
                                var43 = cast(Std.parseInt("0x" + var30.substr(1, 999)), Int);
                            }
                        } else {
                            var var18: Array<Float>;
                            var18 = explosionInfPower;
                            if (var18.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var59: Float;
                                    var59 = var18[0];
                                    var var22: Float;
                                    if (null == null) {
                                        var22 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var69: Float;
                                        var69 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var69;
                                        var22 = 0.9 + ((Std.int(var69) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var81: Float;
                                    var81 = var59 * var22;
                                    var var94: Float;
                                    if (Type.typeof(var18[0]) == Type.ValueType.TInt) {
                                        var94 = Std.int((var81 > 0.0 ? var81 + 0.5 : (var81 < 0.0 ? var81 - 0.5 : 0.0)));
                                    } else {
                                        var94 = var81;
                                    }
                                    var43 = var94;
                                } else {
                                    var43 = var18[0];
                                }
                            } else {
                                if (false) {
                                    var43 = (var18[0] + var18[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var112: Float;
                                        var112 = var18[0];
                                        var43 = var112 + Math.random() * (var18[1] - var112);
                                    } else {
                                        var var128: Float;
                                        var128 = var18[0];
                                        var var136: Float;
                                        var136 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var136;
                                        var43 = var128 + ((Std.int(var136) & 1073741823) : Int) % 10007 / 10007.0 * (var18[1] - var128);
                                    }
                                }
                            }
                        }
                    default:
                        var43 = 0.0;
                }
            }
        }
        this.damage = var43;
        var var167: Float;
        if (this.activatedByHero) {
            var propsPower2: Dynamic = this.explosionInf.props.power2;
            if (propsPower2 == null) {
                var167 = 0.0;
            } else {
                var typeof3: Type.ValueType;
                typeof3 = Type.typeof(propsPower2);
                switch (typeof3) {
                    case TInt, TFloat:
                        var167 = cast(propsPower2, Float);
                    case TBool:
                        var167 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var175):
                        if (var175 != hl.types.ArrayBase) {
                            if (var175 != String) {
                                var167 = 0.0;
                            } else {
                                var var295: String;
                                if (propsPower2 == null) {
                                    var295 = null;
                                } else {
                                    var295 = Std.string(propsPower2);
                                }
                                var167 = cast(Std.parseInt("0x" + var295.substr(1, 999)), Int);
                            }
                        } else {
                            var var179: Array<Float>;
                            var179 = propsPower2;
                            if (var179.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var192: Float;
                                    var192 = var179[0];
                                    var var201: Float;
                                    if (null == null) {
                                        var201 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var206: Float;
                                        var206 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var206;
                                        var201 = 0.9 + ((Std.int(var206) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var218: Float;
                                    var218 = var192 * var201;
                                    var var234: Float;
                                    if (Type.typeof(var179[0]) == Type.ValueType.TInt) {
                                        var234 = Std.int((var218 > 0.0 ? var218 + 0.5 : (var218 < 0.0 ? var218 - 0.5 : 0.0)));
                                    } else {
                                        var234 = var218;
                                    }
                                    var167 = var234;
                                } else {
                                    var167 = var179[0];
                                }
                            } else {
                                if (false) {
                                    var167 = (var179[0] + var179[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var252: Float;
                                        var252 = var179[0];
                                        var167 = var252 + Math.random() * (var179[1] - var252);
                                    } else {
                                        var var268: Float;
                                        var268 = var179[0];
                                        var var276: Float;
                                        var276 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var276;
                                        var167 = var268 + ((Std.int(var276) & 1073741823) : Int) % 10007 / 10007.0 * (var179[1] - var268);
                                    }
                                }
                            }
                        }
                    default:
                        var167 = 0.0;
                }
            }
        } else {
            var167 = 0.0;
        }
        this.mobDamage = var167;
        var mobInfo: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("ExplosiveBarrel");
        var var309: Int;
        if (this.activatedByHero) {
            var309 = cast(mobInfo.flesh1, Int);
        } else {
            var309 = cast(mobInfo.glowInnerColor, Int);
        }
        var var312: Null<Int>;
        if (this.activatedByHero) {
            var312 = mobInfo.flesh2;
        } else {
            var312 = mobInfo.glowOuterColor;
        }
        super.setGlowColor(var309, var312, null, null);
    }

    public function addDelayIfNeeded(delay: Float): Void {
        this.elapsedTime = Math.min(this.elapsedTime, this.duration - delay);
    }

    public function canBeGrabbedByHomunculus(): Bool {
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ExplosiveBarrel.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ExplosiveBarrel.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.activated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var18: Int = (this.bouncing ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var18;
        var elapsedTime2: Float = this.elapsedTime;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), elapsedTime2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, elapsedTime2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var outOfGameElapsedTime2: Float = this.outOfGameElapsedTime;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), outOfGameElapsedTime2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, outOfGameElapsedTime2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var var78: Int = (this.activatedByHero ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out6.b);
        var pos4: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos4 + 1;
        b4[pos4] = var78;
        var duration2: Float = this.duration;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), duration2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, duration2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        var var115: Int = (this.durationOverriden ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out8.b);
        var pos5: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos5 + 1;
        b5[pos5] = var115;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("activated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bouncing");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("elapsedTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("outOfGameElapsedTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("activatedByHero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("duration");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("durationOverriden");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ExplosiveBarrel.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.haveExploded = false;
        this.durationOverriden = false;
        this.outOfGameLifeDuration = 3.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.activated = __ctx.input.get(__ctx.inPos++) != 0;
        this.bouncing = __ctx.input.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.elapsedTime = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.outOfGameElapsedTime = float2;
        this.activatedByHero = __ctx.input.get(__ctx.inPos++) != 0;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.duration = float3;
        this.durationOverriden = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
