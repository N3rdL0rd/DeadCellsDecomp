// This file has been completely decompiled.
package en.gr;

import level.LevelMap;
import libs.misc.Bresenham;
class ChickenGrenade extends en.Grenade {
    public static var __eclids: Array<Int> = [64977, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.ChickenGrenade);

    public var parentItem: tool.InventItem;
    public var parentHero: en.Hero;

    public function new(e: Entity, pHero: en.Hero, i: tool.InventItem) {
        super(e, null);
        this.parentHero = pHero;
        this.parentItem = i;
        super.set_team(pHero._team);
        super.addAllAffixesFrom(i);
        this.triggerOnTouchOpponent = true;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, null, null, null, null, true, null, null);
        this.spr.get_anim().registerStateAnim("chicken_egg", 0, null, null);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (Std.is(e, en.inter.Door) && this.canTrigger() && this.parent != null && e._targetable && this.collisionMode != CollisionMode.None && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(973078528, 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            var get3: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
            if (super.hasReceivedAffix("OilDeploy")) {
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            this._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var get5: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (this.sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = this._level;
            var get3: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, get3 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * this.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct, Float)) {
                var get4: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
                get4 = Data.mob.byId.get("S_HeroChicken");
                var get6: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; };
                get6 = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic;
                propsPower = get6.props.power;
                var var143: Float;
                if (propsPower == null) {
                    var143 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var143 = cast(propsPower, Float);
                        case TBool:
                            var143 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var39):
                            if (var39 != hl.types.ArrayBase) {
                                if (var39 != String) {
                                    var143 = 0.0;
                                } else {
                                    var var51: String = (propsPower == null ? null : Std.string(propsPower));
                                    var143 = cast(Std.parseInt("0x" + var51.substr(1, 999)), Int);
                                }
                            } else {
                                var var42: Array<Float>;
                                var42 = propsPower;
                                if (var42.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var159: Float;
                                        var159 = var42[0];
                                        var var165: Float;
                                        if (null == null) {
                                            var165 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var170: Float;
                                            var170 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var170;
                                            var165 = 0.9 + ((Std.int(var170) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var182: Float;
                                        var182 = var159 * var165;
                                        var var195: Float = (Type.typeof(var42[0]) == Type.ValueType.TInt ? Std.int((var182 > 0.0 ? var182 + 0.5 : (var182 < 0.0 ? var182 - 0.5 : 0.0))) : var182);
                                        var143 = var195;
                                    } else {
                                        var143 = var42[0];
                                    }
                                } else {
                                    if (false) {
                                        var143 = (var42[0] + var42[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var213: Float;
                                            var213 = var42[0];
                                            var143 = var213 + Math.random() * (var42[1] - var213);
                                        } else {
                                            var var229: Float;
                                            var229 = var42[0];
                                            var var237: Float;
                                            var237 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var237;
                                            var143 = var229 + ((Std.int(var237) & 1073741823) : Int) % 10007 / 10007.0 * (var42[1] - var229);
                                        }
                                    }
                                }
                            }
                        default:
                            var143 = 0.0;
                    }
                }
                var var268: Int;
                var268 = Std.int((var143 > 0.0 ? var143 + 0.5 : (var143 < 0.0 ? var143 - 0.5 : 0.0)));
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var var269: Int;
                var269 = 0;
                while (var269 < var268) {
                    var269++;
                    var create2: en.mob.S_HeroChicken;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var2: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var var86: Bool;
        if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
            if (var2.hasCollEq(cx2, cy2, 225, 1)) {
                var var13: Bool;
                if (cx2 >= 0 && cx2 < var2.wid && cy2 >= 0 && cy2 < var2.hei) {
                    if (var2.collisions[cx2 + cy2 * var2.wid] & 8 != 0) {
                        if (var2.hasColl(cx2, cy2 + 1)) {
                            var13 = cx2 >= 0 && cx2 < var2.wid && cy2 - 1 >= 0 && cy2 - 1 < var2.hei && var2.collisions[cx2 + (cy2 - 1) * var2.wid] & 512 != 0;
                        } else {
                            var13 = true;
                        }
                    } else {
                        var13 = false;
                    }
                } else {
                    var13 = false;
                }
                var86 = !var13;
            } else {
                var86 = false;
            }
        } else {
            var86 = false;
        }
        if (var86) {
            super.setPosCase(this.parentHero.cx, this.parentHero.cy, null, null);
        }
    }

    public function explosion(g: en.Grenade, power: Float, range: Float, bonus: Float, stackTime: Float): Void {
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(range, null);
        var var14: Array<Entity> = ([] : Array<Entity>);
        for (var22 in th.currents) {
            if (!var22.out) {
                var14.push(var22.e);
            }
        }
        var targets: Array<Entity> = var14;
        for (e in targets) {
            var ratio: Float;
            ratio = super.getIntensityFromDist(e, range);
            var parentHero2: en.Hero;
            parentHero2 = this.parentHero;
            var parentItem2: tool.InventItem;
            parentItem2 = this.parentItem;
            var var65: Dynamic;
            var65 = power;
            var var27: Float;
            var var41: Float;
            if (var65 == null) {
                var27 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(var65);
                switch (typeof2) {
                    case TInt, TFloat:
                        var27 = cast(var65, Float);
                    case TBool:
                        var27 = (cast(var65, Bool) == true ? 1.0 : 0.0);
                    case TClass(var35):
                        if (var35 != hl.types.ArrayBase) {
                            if (var35 != String) {
                                var27 = 0.0;
                            } else {
                                var var48: String = (var65 == null ? null : Std.string(var65));
                                var27 = cast(Std.parseInt("0x" + var48.substr(1, 999)), Int);
                            }
                        } else {
                            var var38: Array<Float>;
                            var38 = var65;
                            if (var38.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var82: Float;
                                    var82 = var38[0];
                                    if (null == null) {
                                        var41 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var92: Float;
                                        var92 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var92;
                                        var41 = 0.9 + ((Std.int(var92) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var104: Float;
                                    var104 = var82 * var41;
                                    var var117: Float = (Type.typeof(var38[0]) == Type.ValueType.TInt ? Std.int((var104 > 0.0 ? var104 + 0.5 : (var104 < 0.0 ? var104 - 0.5 : 0.0))) : var104);
                                    var27 = var117;
                                } else {
                                    var27 = var38[0];
                                }
                            } else {
                                if (false) {
                                    var41 = var38[1];
                                    var var129: Float;
                                    var129 = var38[0] + var41;
                                    var41 = 0.5;
                                    var27 = var129 * 0.5;
                                } else {
                                    if (null == null) {
                                        var var133: Float;
                                        var133 = var38[0];
                                        var27 = var133 + Math.random() * (var38[1] - var133);
                                    } else {
                                        var var148: Float;
                                        var148 = var38[0];
                                        var41 = null.seed;
                                        var41 = null.seed * 16807.0;
                                        var41 %= 2147483647.0;
                                        null.seed = var41;
                                        var27 = var148 + ((Std.int(var41) & 1073741823) : Int) % 10007 / 10007.0 * (var38[1] - var148);
                                    }
                                }
                            }
                        }
                    default:
                        var27 = 0.0;
                }
            }
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromHeroItem(parentHero2, parentItem2, var27 * ratio);
            var eAffects: Array<Dynamic>;
            eAffects = e.affects;
            if (e.affects[129].length > 0) {
                var41 = e.countAffect(129);
                atk.critMul = Math.pow(1.0 + bonus, var41);
                atk.setTag(2, true);
            } else {
                atk.critMul = 1.0;
            }
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var var197: Int;
                if (e == null) {
                    var197 = g.dir;
                } else {
                    var gCx: Float;
                    gCx = g.cx;
                    var41 = g.xr;
                    var var200: Float;
                    var200 = gCx + var41;
                    var41 = e.cx;
                    var41 += e.xr;
                    var41 *= 24.0;
                    var197 = (var41 < var200 * 24.0 ? -1 : 1);
                }
                e.bump(var197 * 0.07, -0.1, null);
                var41 = 0.0;
                e.setAffectS(129, stackTime);
            }
        }
        this._level.fx.playAnimOld("FxEgg", (this.cx + this.xr - 0.35) * 24.0, (this.cy + this.yr - 2.4) * 24.0, 1, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.ChickenGrenade.__eclids;
    }

    public override function getCLID(): Int {
        return en.gr.ChickenGrenade.__clid;
    }
}
