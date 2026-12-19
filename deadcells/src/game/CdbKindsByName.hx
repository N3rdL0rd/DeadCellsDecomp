// This file has been completely decompiled.
class CdbKindsByName {
    public static var roomMarker: haxe.ds.StringMap<String>;

    public static function getRoomMarkerKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.roomMarker == null) {
            CdbKindsByName.roomMarker = new haxe.ds.StringMap<String>();
            var varArr: Array<{ @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }> = cast (cast (Data.roomMarker.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.roomMarker.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.roomMarker.exists(name)) {
            throw "CdbKindsByName: unknown roomMarker \"" + name + "\"";
        }
        return CdbKindsByName.roomMarker.get(name);
    }

    public static var lightConf: haxe.ds.StringMap<String>;

    public static function getLightConfKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.lightConf == null) {
            CdbKindsByName.lightConf = new haxe.ds.StringMap<String>();
            var varArr: Array<{ var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; }> = cast (cast (Data.lightConf.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.lightConf.set(k.name, k.name);
            }
        }
        if (!CdbKindsByName.lightConf.exists(name)) {
            throw "CdbKindsByName: unknown lightConf \"" + name + "\"";
        }
        return CdbKindsByName.lightConf.get(name);
    }

    public static var mob: haxe.ds.StringMap<String>;

    public static function getMobKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.mob == null) {
            CdbKindsByName.mob = new haxe.ds.StringMap<String>();
            var varArr: Array<{ var active: Bool; @:optional var blueprints: Array<DynElem>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<DynElem>; @:optional var name: String; @:optional var newSkill: Array<DynElem>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<DynElem>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }> = cast (cast (Data.mob.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.mob.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.mob.exists(name)) {
            throw "CdbKindsByName: unknown mob \"" + name + "\"";
        }
        return CdbKindsByName.mob.get(name);
    }

    public static var item: haxe.ds.StringMap<String>;

    public static function getItemKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.item == null) {
            CdbKindsByName.item = new haxe.ds.StringMap<String>();
            var varArr: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<DynElem>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<DynElem>; var tier1: String; var tier2: String; }> = cast (cast (Data.item.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.item.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.item.exists(name)) {
            throw "CdbKindsByName: unknown item \"" + name + "\"";
        }
        return CdbKindsByName.item.get(name);
    }

    public static var level: haxe.ds.StringMap<String>;

    public static function getLevelKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.level == null) {
            CdbKindsByName.level = new haxe.ds.StringMap<String>();
            var varArr: Array<{ var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<DynElem>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<DynElem>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<DynElem>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }> = cast (cast (Data.level.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.level.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.level.exists(name)) {
            throw "CdbKindsByName: unknown level \"" + name + "\"";
        }
        return CdbKindsByName.level.get(name);
    }

    public static var layer: haxe.ds.StringMap<String>;

    public static function getLayerKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.layer == null) {
            CdbKindsByName.layer = new haxe.ds.StringMap<String>();
            var varArr: Array<{ var id: String; }> = cast (cast (Data.layer.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.layer.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.layer.exists(name)) {
            throw "CdbKindsByName: unknown layer \"" + name + "\"";
        }
        return CdbKindsByName.layer.get(name);
    }

    public static var dlc: haxe.ds.StringMap<String>;

    public static function getDlcKind(name: String): String {
        if (name == null) {
            return null;
        }
        if (CdbKindsByName.dlc == null) {
            CdbKindsByName.dlc = new haxe.ds.StringMap<String>();
            var varArr: Array<{ var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var lockByDefault: Bool; var pressHidden: Bool; }> = cast (cast (Data.dlc.all));
            var varI: Int = 0;
            while (true) {
                if (varI >= varArr.length) break;
                var k = varArr[varI++];
                CdbKindsByName.dlc.set(k.id, k.id);
            }
        }
        if (!CdbKindsByName.dlc.exists(name)) {
            throw "CdbKindsByName: unknown dlc \"" + name + "\"";
        }
        return CdbKindsByName.dlc.get(name);
    }







}
