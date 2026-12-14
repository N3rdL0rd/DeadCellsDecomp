// This file has been completely decompiled.
package pr;

import libs.Process;
import libs.RandDeck;
import libs.StdUtils.ArrayStd;
class Infection extends Process {
    public var game: pr.Game;
    public var infectionTier: Int;
    public var rules: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var isLessThanTenPrctMobsLeft: Bool;
    public var gracePeriodSources: Array<en.Mob>;
    public var chargeTeleportationValue: { var isActive: Bool; var value: Float; };
    public var volteDivider: { var isActive: Bool; var value: Float; };
    public var mobsSpeedMultiplier: { var isActive: Bool; var value: Float; };
    public var heroDamageBonus: { var isActive: Bool; var value: Float; };
    public var mobsDamageBonus: { var isActive: Bool; var value: Float; };
    public var mobTpWithNeighbourRange: { var isActive: Bool; var value: Float; };
    public var mobDeck: RandDeck;

    public function new(game: pr.Game) {
        this.game = game;
        super(game);
        this.infectionTier = 0;
        this.isLessThanTenPrctMobsLeft = false;
        this.gracePeriodSources = ([] : Array<en.Mob>);
    }

    public static function getRulesActivatingAtTier(tier: Int): Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }> {
        var res: Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }> = ([] : Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>);
        for (rule in (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>)) {
            if (pr.Infection.isInfectionRuleActiveForTier(rule, tier) && !pr.Infection.isInfectionRuleActiveForTier(rule, tier - 1)) {
                res.push(rule);
            }
        }
        return res;
    }

    public static function getRulesActiveAt(tier: Int): Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }> {
        var res: Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }> = ([] : Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>);
        for (rule in (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>)) {
            if (pr.Infection.isInfectionRuleActiveForTier(rule, tier)) {
                res.push(rule);
            }
        }
        return res;
    }

    public static function isInfectionRuleActiveForTier(rule: { @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }, tier: Int): Bool {
        if (rule.minTier != null && rule.maxTier != null) {
            return tier >= cast(rule.minTier, Int) && tier <= cast(rule.maxTier, Int);
        }
        if (rule.minTier != null) {
            return tier >= cast(rule.minTier, Int);
        }
        return rule.maxTier != null && tier <= cast(rule.maxTier, Int);
    }

    public function get_isInGracePeriod(): Bool {
        return this.gracePeriodSources.length > 0;
    }

    public override function init(): Void {
        super.init();
        this.mobsSpeedMultiplier = { isActive: false, value: 1.0 };
        this.volteDivider = { isActive: false, value: 1.0 };
        this.chargeTeleportationValue = { isActive: false, value: -1.0 };
        this.heroDamageBonus = { isActive: false, value: 0.0 };
        this.mobsDamageBonus = { isActive: false, value: 0.0 };
        this.mobTpWithNeighbourRange = { isActive: false, value: 0.0 };
        this.initRuleProcess();
        this.initMobPool();
    }

    public function resetIsLessThanTenPrctMobsLeft(): Void {
        this.isLessThanTenPrctMobsLeft = false;
    }

    public function initRuleProcess(): Void {
        this.rules = new haxe.ds.StringMap<Dynamic>();
        for (rule in (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>)) {
            this.rules.set(rule.ruleId, this.createRuleProcess(rule));
        }
    }

    public function initMobPool(): Void {
        this.mobDeck = new RandDeck(null, Std.int(cast 15));
        var var7: Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }> = ([] : Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>);
        for (var18 in (cast (cast (Data.mob.all)) : Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>)) {
            if (var18.active && var18.genTags & 1 << 9 == 0) {
                var7.push(var18);
            }
        }
        var all: Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }> = var7;
        (cast (ArrayStd.shuffle((cast all : Array<Dynamic>), null)));
        var var38: Int = Std.int(cast 15);
        for (i in 0...var38) {
            this.mobDeck.push(all[i].id);
        }
    }

    public function loadMobAtlas(): Void {
        for (mobKind in (cast (cast (this.mobDeck.a)) : Array<String>)) {
            Assets.getSprMob(mobKind);
        }
    }

    public function createRuleProcess(rule: { @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }): pr.InfectionRule {
        var ruleGroup: Int = rule.group;
        switch (ruleGroup) {
            case 0:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.mobsSpeedMultiplier, "speedMultiplierValue");
            case 1:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.volteDivider, "volteDividerValue");
            case 2:
                return new pr.infection.FasterAggressiveTeleport(this, rule.ruleId, this.chargeTeleportationValue);
            case 3:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.heroDamageBonus, "heroDamageBonus");
            case 4:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.mobsDamageBonus, "mobDamageBonus");
            case 5:
                return new pr.infection.MobBecomesElite(this, rule.ruleId);
            case 6:
                return new pr.infection.MoreMobs(this, rule.ruleId);
            case 7:
                return new pr.infection.VariableInfectionRule(this, rule.ruleId, this.mobTpWithNeighbourRange, "alertRange");
            default:
                return null;
        }
    }

    public override function update(): Void {
        super.update();
        this.updateGracePeriod();
        this.updateInfectionRules();
    }

    public function updateGracePeriod(): Void {
        for (mob in this.gracePeriodSources) {
            if (mob.life > 0 && !mob.destroyed && mob.cd != null && mob.cd.fastCheck.exists(109051904)) {
                continue;
            }
            this.cancelGracePeriodFrom(mob);
        }
    }

    public function updateInfectionRules(): Void {
        var ruleProcess: pr.InfectionRule;
        if (this.infectionTier != this.game.data.infectionTier) {
            var rule: { @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; } = null;
            for (rule_it in (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>)) {
                rule = rule_it;
                ruleProcess = this.rules.get(rule.ruleId);
                if (ruleProcess != null && !this.isInfectionRuleActive(rule.ruleId)) {
                    ruleProcess.deactivate();
                }
            }
            for (rule in (cast (cast (Data.infectionRule.all)) : Array<{ @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; }>)) {
                ruleProcess = this.rules.get(rule.ruleId);
                if (ruleProcess != null && this.isInfectionRuleActive(rule.ruleId)) {
                    ruleProcess.activate();
                }
            }
        }
        this.infectionTier = this.game.data.infectionTier;
    }

    public function isInfectionRuleActive(ruleId: String): Bool {
        var rule: { @:optional var description: String; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var isActive: Bool; @:optional var maxTier: Null<Int>; @:optional var minTier: Null<Int>; @:optional var props: { @:optional var aggroTeleportCharge: Null<Float>; @:optional var alertRange: Null<Int>; @:optional var heroDamageBonus: Null<Float>; @:optional var maxEliteTransformationCD: Null<Float>; @:optional var maxMobSpawningCD: Null<Float>; @:optional var minEliteTransformationCD: Null<Float>; @:optional var minMobSpawningCD: Null<Float>; @:optional var mobDamageBonus: Null<Float>; @:optional var speedMultiplierValue: Null<Float>; @:optional var value: Null<Float>; @:optional var volteDividerValue: Null<Float>; }; @:optional var ruleId: String; @:optional var title: String; } = Data.infectionRule.byId.get(ruleId);
        if (rule == null) {
            return false;
        }
        return rule.isActive && pr.Infection.isInfectionRuleActiveForTier(rule, this.game.data.infectionTier);
    }

    public function startGracePeriodFrom(mob: en.Mob, overrideTime: Float = -1.0): Void {
        var var8: Float;
        var cdInst: tool.Cooldown.CdInst;
        this.gracePeriodSources.push(mob);
        if (mob.cd != null) {
            var mobCd: tool.Cooldown = mob.cd;
            if (overrideTime > 0.0) {
                var8 = overrideTime;
            } else {
                var8 = cast 15;
            }
            var var24: Float = Math.ffloor(var8 * mob.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = mobCd.fastCheck.get(109051904);
            if (get2 == null || var24 >= get2.frames || !false) {
                if (var24 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        mobCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        mobCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var24;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(109051904, var24);
                        mobCd.fastCheck.set(109051904, cdInst);
                        mobCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function cancelGracePeriodFrom(mob: en.Mob): Void {
        this.gracePeriodSources.remove(mob);
        if (mob.cd != null) {
            var mobCd: tool.Cooldown = mob.cd;
            var get2: tool.Cooldown.CdInst = mobCd.fastCheck.get(109051904);
            if (get2 != null) {
                mobCd.cdList.remove(get2);
                get2.frames = 0.0;
                mobCd.fastCheck.remove(get2.k);
            }
        }
    }
}
