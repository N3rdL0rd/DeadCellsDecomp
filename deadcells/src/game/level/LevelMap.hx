// This file has been completely decompiled.
package level;

import level.ColType;
import level.DecoFlag;
import level.DecoTypes.DecoPlatform;
import level.DecoTypes.DecoTransition;
import level.DecoTypes.DecoZone;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import level.RoomLoot;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import libs.tilemap.Parser;
import libs.tilemap.Polygon;
import libs.tilemap.Segment;

class LevelMap implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(LevelMap);

    public var fastSpots: Array<SpotFlags>;
    public var collisions: Array<Int>;
    public var groundYr: Array<Float>;
    public var rooms: Array<Room>;
    public var wid: Int;
    public var hei: Int;
    public var id: String;
    public var viewportRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
    public var dynamicViewportRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
    public var infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Data.Level_mobs>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
    public var mobDmgTier: Int;
    public var mobLifeTier: Int;
    public var lootLevel: Int;
    public var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
    public var forcedBiome: String;
    public var seed: Int;
    public var decoGrid: Array<Int>;
    public var spots: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var platforms: Array<Platform>;
    public var bounds: h2d.col.Bounds;
    public var parser: Parser;
    public var platformGrid: Array<Platform>;
    public var cellToRoom: Array<Int>;
    public var initDone: Bool;
    public var blurredCols: Array<Float>;
    public var __uid: Int;

    public function new(user: User, ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, wid: Int, hei: Int) {
        var var48: Int = hxbit.Serializer.SEQ << 24;
        this.__uid = var48 | (++hxbit.Serializer.UID);
        this.initDone = false;
        this.set_infos(ldat);
        var lootInf: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = (cast this.infos);
        var bonusLootLevel: Int = 0;
        if (ldat.id == "Bank") {
            if (user.game.data.bankReplacedLevel == null) {
                user.game.data.bankReplacedLevel = "SewerShort";
                tool.log.LogUtils.logError("Bank replaced level couldn't be deserialized from save.", cast { fileName: "src/level/LevelMap.hx", lineNumber: 178, className: "level.LevelMap", methodName: "new" });
            }
            lootInf = Data.level.byId.get(user.game.data.bankReplacedLevel);
            bonusLootLevel = ldat.baseLootLevel;
        }
        this.lootLevel = lootInf.baseLootLevel + user.br_getExtraLootLevel() + bonusLootLevel;
        this.wid = wid;
        this.hei = hei;
        this.rooms = ([] : Array<Room>);
        var tierInf: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = ldat;
        if (ldat.id == "Bank") {
            tierInf = Data.level.byId.get(user.game.data.bankReplacedLevel);
        }
        this.mobDmgTier = Cdb.getMobTier(tierInf.id, user.br_numActivated());
        this.mobLifeTier = Cdb.getMobTier(tierInf.id, user.br_numActivated(), true);
        if (ldat.id == "Bank" && user.game.data.bankReplacedLevel != "PrisonCorrupt" && user.game.data.bankReplacedLevel != "PrisonDepths") {
            this.mobDmgTier += Cdb.getMobTier("Bank", user.br_numActivated());
            this.mobLifeTier += Cdb.getMobTier("Bank", user.br_numActivated(), true);
        }
        var allowInfamousMobScaling: Bool = true;
        allowInfamousMobScaling = tool.mod.script.ScriptManager.get_instance().doesAllowInfamousMobScaling();
        if (pr.Game.ME != null && this.mobDmgTier != 0 && allowInfamousMobScaling) {
            var h: en.Hero = pr.Game.ME.hero;
            var mobDmgTier2: Int = this.mobDmgTier;
            this.mobDmgTier = Const.getAdjustedMobTier(mobDmgTier2, h.brutalityTier + h.tacticTier + h.survivalTier);
        }
        var var119: Int = wid * hei;
        var var35: Array<Int> = ([] : Array<Int>);
        if (var119 > 0) {
            var35[var119 - 1] = cast(null, Int);
        }
        this.collisions = var35;
        var var131: Int = wid * hei;
        var var39: Array<Float> = ([] : Array<Float>);
        if (var131 > 0) {
            var39[var131 - 1] = cast(null, Float);
        }
        this.groundYr = var39;
        var collisionsLength: Int = this.collisions.length;
        for (i in 0...collisionsLength) {
            this.collisions[i] = 0;
            this.groundYr[i] = 1.0;
        }
        for (cx in 0...wid) {
            for (cy in 0...hei) {
                this.setCell(cx, cy, ColType.Plain);
            }
        }
    }

    public function set_infos(ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }): { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } {
        this.id = ldat.id;
        var customLevelInfo: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = tool.mod.script.ScriptManager.get_instance().getCustomLevelInfo(ldat);
        untyped this.infos = customLevelInfo;
        return customLevelInfo;
    }

    public function setCell(cx: Int, cy: Int, type: ColType): Void {
        if (cx < 0 || cx >= this.wid || cy < 0 || cy >= this.hei) {
            throw "out of bounds cell";
        }
        this.collisions[cx + cy * this.wid] = CollisionData.fromColType(type);
    }

    public function getGroundYr(cx: Int, cy: Int, xr: Float = 0.5, yr: Float = 0.5): Float {
        if (cx < 0 || cx >= this.wid || cy < 0 || cy >= this.hei) {
            return 1.0;
        }
        if (this.collisions[cx + cy * this.wid] & 512 != 0) {
            var targetYr: Float = (this.collisions[cx + cy * this.wid] & 1024 != 0 ? xr : 1.0 - xr);
            if (cy + 1 < this.hei) {
                if (this.collisions[cx + (cy + 1) * this.wid] & 128 != 0 || yr != 1.0) {
                    return targetYr;
                }
            }
        }
        return this.groundYr[cx + cy * this.wid];
    }

    public function init(): Void {
        if (this.initDone) {
            return;
        }
        this.initDone = true;
        this.set_infos(Data.level.byId.get(this.id));
        var var9: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = (this.forcedBiome != null ? Data.biome.byId.get(this.forcedBiome) : (this.infos : Data.Level).biome);
        this.biome = var9;
        this.platforms = new Array();
        var var48: Int = this.wid * this.hei;
        var var50: Array<Platform> = ([] : Array<Platform>);
        if (var48 > 0) {
            var50[var48 - 1] = cast null;
        }
        this.platformGrid = var50;
        var var18: Float = this.wid * 24;
        var var61: Int = this.hei * 24;
        var bounds2: h2d.col.Bounds = new h2d.col.Bounds();
        bounds2.xMin = 0.0;
        bounds2.yMin = 0.0;
        bounds2.xMax = var18;
        bounds2.yMax = var61;
        this.bounds = bounds2;
        var var65: Int = this.wid * this.hei;
        var var22: Array<Int> = ([] : Array<Int>);
        if (var65 > 0) {
            var22[var65 - 1] = cast(null, Int);
        }
        this.cellToRoom = var22;
        var cellToRoomLength: Int = this.cellToRoom.length;
        for (i in 0...cellToRoomLength) {
            this.cellToRoom[i] = -1;
        }
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            var var89: Int;
            var89 = r.x + r.wid;
            for (cx in r.x...var89) {
                var var92: Int;
                var92 = r.y + r.hei;
                for (cy in r.y...var92) {
                    this.cellToRoom[cx + cy * this.wid] = r.id;
                }
            }
        }
        var wid2: Int = this.wid;
        for (cx1 in 0...wid2) {
            var hei2: Int;
            hei2 = this.hei;
            for (cy1 in 0...hei2) {
                var var35: Bool;
                if (cy1 >= 2) {
                    if (this.collisions[cx1 + cy1 * this.wid] & 16 != 0) {
                        if (this.collisions[cx1 + (cy1 - 2) * this.wid] & 16 == 0) {
                            var35 = cx1 < 0 || cx1 >= this.wid || cy1 - 1 < 0 || cy1 - 1 >= this.hei || this.collisions[cx1 + (cy1 - 1) * this.wid] & 1 != 0;
                        } else {
                            var35 = false;
                        }
                    } else {
                        var35 = false;
                    }
                } else {
                    var35 = false;
                }
                var var36: Bool = (var35 ? cx1 < 0 || cx1 >= this.wid || cy1 - 2 < 0 || cy1 - 2 >= this.hei || this.collisions[cx1 + (cy1 - 2) * this.wid] & 1 != 0 : false);
                if (var36) {
                    var ly: Int;
                    ly = cy1;
                    while (this.collisions[cx1 + ly * this.wid] & 16 != 0) {
                        var d: Int;
                        d = this.collisions[cx1 + ly * this.wid];
                        d = d & -17;
                        var collisions2: Array<Int>;
                        collisions2 = this.collisions;
                        var var190: Int;
                        var190 = cx1 + ly * this.wid;
                        collisions2[var190] = d;
                        ly++;
                    }
                }
                if (cy1 < this.hei - 1) {
                    if (this.collisions[cx1 + cy1 * this.wid] & 512 != 0) {
                        if (this.collisions[cx1 + (cy1 + 1) * this.wid] & 1 == 0) {
                            var c: Int;
                            c = this.collisions[cx1 + (cy1 + 1) * this.wid];
                            var c1: Int;
                            c1 = c | 1 | 8 | 128 | 2;
                            c = c1;
                            this.collisions[cx1 + (cy1 + 1) * this.wid] = c1;
                        }
                    }
                }
            }
        }
        this.addCollisionOneWayUnderWall();
        this.addCollisionsAboveDoors();
        this.initSpots();
        this.parseAllPlatforms();
        this.initPlatformOccupation();
    }

    public function topWallTopDist(x: Int, y: Int, dir: Int): Int {
        var d: Int = 0;
        while (y - d > 0) {
            var var20: Int = y - d - 1;
            var var13: Bool;
            if (x >= 0 && x < this.wid && var20 >= 0 && var20 < this.hei) {
                if (this.collisions[x + var20 * this.wid] & 8 != 0) {
                    if (this.hasColl(x, var20 + 1)) {
                        var13 = ({ var probeY: Int = var20 - 1; x >= 0 && x < this.wid && probeY >= 0 && probeY < this.hei && this.collisions[x + probeY * this.wid] & 512 != 0; });
                    } else {
                        var13 = true;
                    }
                } else {
                    var13 = false;
                }
            } else {
                var13 = false;
            }
            if (var13) {
                return d + 1;
            }
            if (this.hasColl(x, y - d - 1) || !this.hasColl(x + dir, y - d - 1) || ({ var nx: Int = x + dir; var ny: Int = y - d - 1; nx >= 0 && nx < this.wid && ny >= 0 && ny < this.hei && this.collisions[nx + ny * this.wid] & 32 != 0; })) {
                return d;
            }
            d++;
        }
        return d;
    }

    public function initSpots(forced: Bool = false): Void {
        this.spots = new haxe.ds.IntMap<Dynamic>();
        var k: Int = 0;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 1;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 2;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 3;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 4;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 5;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 6;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 7;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 8;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 9;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 10;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 11;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 12;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 13;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 14;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 15;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 16;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 17;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 18;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 19;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 20;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 21;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 22;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 23;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 24;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 25;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 26;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 27;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 28;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 29;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 30;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 31;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        k = 32;
        this.spots.set(k, ([] : Array<tool.CPoint>));
        if (this.fastSpots != null && forced == false) {
            for (cx in 0...this.wid) {
                for (cy in 0...this.hei) {
                    var v: SpotFlags = this.fastSpots[cx + cy * this.wid];
                    for (k in [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32]) {
                        if (v != null) {
                            var var391: Int = (k > 31 ? v.high : v.low);
                            if (var391 & 1 << k != 0) {
                                (this.spots.get(k) : Array<tool.CPoint>).push(new tool.CPoint(cx, cy));
                            }
                        }
                    }
                }
            }
        } else {
            var var403: Int = this.wid * this.hei;
            var var407: Array<SpotFlags> = ([] : Array<SpotFlags>);
            if (var403 > 0) {
                var407[var403 - 1] = cast null;
            }
            this.fastSpots = var407;
            for (cx in 0...this.wid) {
                for (cy in 0...this.hei) {
                    if (this.collisions[cx + cy * this.wid] & 16 != 0) {
                        this.addSpot(0, cx, cy);
                        if (this.collisions[cx + (cy - 1) * this.wid] & 16 == 0) {
                            this.addSpot(0, cx, cy - 1);
                            this.addSpot(1, cx, cy - 2);
                            var c: Int = this.collisions[cx + (cy - 1) * this.wid];
                            c = c | 8;
                            var collisions2: Array<Int> = this.collisions;
                            collisions2[cx + (cy - 1) * this.wid] = c;
                        }
                        if (this.collisions[cx + (cy + 1) * this.wid] & 16 == 0) {
                            this.addSpot(2, cx, cy);
                        }
                    }
                    if (this.collisions[cx + cy * this.wid] & 512 != 0 && cy < this.hei - 1) {
                        this.addSpot(21, cx, cy + 1);
                    }
                    var var13: Bool;
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        var13 = this.collisions[cx + cy * this.wid] & 1 != 0;
                    } else {
                        var13 = true;
                    }
                    var var546: Bool;
                    if (!var13) {
                        var var528: Int = cy + 1;
                        var546 = !(cx >= 0 && cx < this.wid && var528 >= 0 && var528 < this.hei ? this.collisions[cx + var528 * this.wid] & 1 != 0 : true);
                    } else {
                        var546 = false;
                    }
                    if (var546) {
                        var var548: Int = cx - 1;
                        var var565: Bool;
                        if (var548 >= 0 && var548 < this.wid && cy >= 0 && cy < this.hei) {
                            var565 = this.collisions[var548 + cy * this.wid] & 1 != 0;
                        } else {
                            var565 = true;
                        }
                        var var583: Bool;
                        if (var565) {
                            var var567: Int = cx - 1;
                            var583 = !(var567 >= 0 && var567 < this.wid && cy >= 0 && cy < this.hei && this.collisions[var567 + cy * this.wid] & 32 != 0);
                        } else {
                            var583 = false;
                        }
                        var var643 = if (var583 && this.topWallTopDist(cx, cy, -1) >= 2) {
                            var var588: Int = cx + 1;
                            if ((var588 >= 0 && var588 < this.wid && cy >= 0 && cy < this.hei ? this.collisions[var588 + cy * this.wid] & 1 != 0 : true)) {
                                var var607: Int = cx + 1;
                                var var609: Int = cy + 1;
                                if (!(var607 >= 0 && var607 < this.wid && var609 >= 0 && var609 < this.hei ? this.collisions[var607 + var609 * this.wid] & 1 != 0 : true)) {
                                    var var626: Int = cx + 1;
                                    var var628: Int = cy - 1;
                                    !(var626 >= 0 && var626 < this.wid && var628 >= 0 && var628 < this.hei ? this.collisions[var626 + var628 * this.wid] & 1 != 0 : true);
                                } else {
                                    false;
                                }
                            } else {
                                true;
                            }
                        } else {
                            false;
                        };
                        if (var643) {
                            this.addSpot(19, cx, cy);
                        }
                        var var648: Int = cx + 1;
                        var var665: Bool;
                        if (var648 >= 0 && var648 < this.wid && cy >= 0 && cy < this.hei) {
                            var665 = this.collisions[var648 + cy * this.wid] & 1 != 0;
                        } else {
                            var665 = true;
                        }
                        var var684: Bool;
                        if (var665) {
                            var var667: Int = cx + 1;
                            var684 = !(var667 >= 0 && var667 < this.wid && cy >= 0 && cy < this.hei && this.collisions[var667 + cy * this.wid] & 32 != 0);
                        } else {
                            var684 = false;
                        }
                        var var747 = if (var684 && this.topWallTopDist(cx, cy, 1) >= 2) {
                            var var689: Int = cx - 1;
                            if ((var689 >= 0 && var689 < this.wid && cy >= 0 && cy < this.hei ? this.collisions[var689 + cy * this.wid] & 1 != 0 : true)) {
                                var var708: Int = cx - 1;
                                var var710: Int = cy + 1;
                                if (!(var708 >= 0 && var708 < this.wid && var710 >= 0 && var710 < this.hei ? this.collisions[var708 + var710 * this.wid] & 1 != 0 : true)) {
                                    var var729: Int = cx - 1;
                                    var var731: Int = cy - 1;
                                    !(var729 >= 0 && var729 < this.wid && var731 >= 0 && var731 < this.hei ? this.collisions[var729 + var731 * this.wid] & 1 != 0 : true);
                                } else {
                                    false;
                                }
                            } else {
                                true;
                            }
                        } else {
                            false;
                        };
                        if (var747) {
                            this.addSpot(20, cx, cy);
                        }
                    }
                }
            }
            for(r in this.rooms){
                if (r == null) {
                    continue;
                }
                for (m in (cast r.markers : Array<Marker>)) {
                    if (!(m.cx >= 0 && m.cx < r.wid && m.cy >= 0 && m.cy < r.hei)) continue; {
                        var mKind: String = m.kind;
                        switch (mKind) {
                            case "AutoRetractableSpikes", "Spikes":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        var var977: Int = r.x + m.cx + x;
                                        var var983: Int = r.y + m.cy + y + 1;
                                        var var1000: Bool;
                                        if (var977 >= 0 && var977 < this.wid && var983 >= 0 && var983 < this.hei) {
                                            var1000 = this.collisions[var977 + var983 * this.wid] & 1 != 0;
                                        } else {
                                            var1000 = true;
                                        }
                                        var var1027: Bool;
                                        if (!var1000) {
                                            var var1004: Int = r.x + m.cx + x;
                                            var var1010: Int = r.y + m.cy + y - 1;
                                            if (var1004 >= 0 && var1004 < this.wid && var1010 >= 0 && var1010 < this.hei) {
                                                var1027 = this.collisions[var1004 + var1010 * this.wid] & 1 != 0;
                                            } else {
                                                var1027 = true;
                                            }
                                        } else {
                                            var1027 = true;
                                        }
                                        var var1054: Bool;
                                        if (!var1027) {
                                            var var1033: Int = r.x + m.cx + x - 1;
                                            var var1037: Int = r.y + m.cy + y;
                                            if (var1033 >= 0 && var1033 < this.wid && var1037 >= 0 && var1037 < this.hei) {
                                                var1054 = this.collisions[var1033 + var1037 * this.wid] & 1 != 0;
                                            } else {
                                                var1054 = true;
                                            }
                                        } else {
                                            var1054 = true;
                                        }
                                        var var1081: Bool;
                                        if (!var1054) {
                                            var var1060: Int = r.x + m.cx + x + 1;
                                            var var1064: Int = r.y + m.cy + y;
                                            if (var1060 >= 0 && var1060 < this.wid && var1064 >= 0 && var1064 < this.hei) {
                                                var1081 = this.collisions[var1060 + var1064 * this.wid] & 1 != 0;
                                            } else {
                                                var1081 = true;
                                            }
                                        } else {
                                            var1081 = true;
                                        }
                                        if (var1081) {
                                            this.addSpot(17, r.x + m.cx + x, r.y + m.cy + y);
                                        }
                                    }
                                }
                            case "BossDoor", "CardLockedDoor", "Door", "KeyLockedDoor", "MoneyDoor", "TimedDoor", "TriggeredDoor", "TwitchDoor", "ATDoorOrange", "ATMDoor":
                                this.addSpot(3, r.x + m.cx, r.y + m.cy);
                                this.addSpot(4, r.x + m.cx, r.y + m.cy);
                                this.addSpot(4, r.x + m.cx, r.y + m.cy - 1);
                                this.addSpot(4, r.x + m.cx, r.y + m.cy - 2);
                            case "BreakableGround":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(22, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "BreakableTile":
                                for (x in -1...(m.width + 1)) {
                                    for (y in -1...(m.height + 1)) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                        this.addSpot(30, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "BreakableWall":
                                for (x in -1...(m.width + 1)) {
                                    for (y in -1...(m.height + 1)) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "DisableMobGen":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(26, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "DisableWallGrab":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(21, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "Elevator":
                                for (x in 0...m.width) {
                                    for (y in 1...((m.height : Int) - 1)) {
                                        this.addSpot(23, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "FakeSpawnCeiling":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(32, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "Lava":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(27, r.x + m.cx + x, r.y + m.cy + y);
                                        this.addSpot(26, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "NoLoot":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "NoMinimap":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(24, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "FakeBlackWall", "SecretBlackWall":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(26, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "SpecialEquipment":
                                if(r.rType=="TeleportGate") this.addSpot(3,r.x + m.cx + (m.width >> 1),r.y + m.cy + m.height - 1);
                            case "UnstablePF":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(23, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "Water":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        var var1330: Int = r.x + m.cx + x;
                                        var var1334: Int = r.y + m.cy + y;
                                        var var1351: Bool;
                                        if (var1330 >= 0 && var1330 < this.wid && var1334 >= 0 && var1334 < this.hei) {
                                            var1351 = this.collisions[var1330 + var1334 * this.wid] & 1 != 0;
                                        } else {
                                            var1351 = true;
                                        }
                                        if (!var1351) {
                                            this.addSpot(5, r.x + m.cx + x, r.y + m.cy + y);
                                        }
                                    }
                                }
                            default:
                                continue;
                        }
                    }
                }
            }
            for (r in this.rooms) {
                if (r == null) {
                    continue;
                }
                for (m in (cast r.markers : Array<Marker>)) {
                    if (!(m.cx >= 0 && m.cx < r.wid && m.cy >= 0 && m.cy < r.hei)) continue; {
                        var mKind2: String = m.kind;
                        switch (mKind2) {
                            case "AutoRetractableSpikes", "Spikes":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        var spotK: Int = 17;
                                        var var1464: Int = r.x + m.cx + x;
                                        var var1468: Int = r.y + m.cy + y;
                                        var var1471: Int = var1464 + var1468 * this.wid;
                                        var var1473: Bool;
                                        if (var1471 >= this.fastSpots.length) {
                                            var1473 = false;
                                        } else {
                                            var var1476: SpotFlags = this.fastSpots[var1471];
                                            if (var1476 != null && (spotK > 31 ? var1476.high : var1476.low) & 1 << spotK != 0) { var1473 = true; } else { var1473 = false; }
                                        }
                                        if (var1473) {
                                            this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                        }
                                    }
                                }
                            case "BreakableGround", "BreakableOneWay", "BreakableTile", "UnstablePF":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y - 1);
                                    }
                                }
                            case "Elevator", "FakeBlackWall", "NoMinimap", "Water":
                                for (x in 0...m.width) {
                                    for (y in 0...m.height) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            case "MultiPressurePlate", "SinglePressurePlate":
                                for (x in -1...(m.width + 1)) {
                                    for (y in -1...(m.height + 1)) {
                                        this.addSpot(25, r.x + m.cx + x, r.y + m.cy + y);
                                    }
                                }
                            default:
                                continue;
                        }
                    }
                }
            }
            for (cx in 0...this.wid) {
                for (cy in 0...this.hei) {
                    var var1567: Bool;
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        var1567 = this.collisions[cx + cy * this.wid] & 1 != 0;
                    } else {
                        var1567 = true;
                    }
                    if (var1567) {
                        var var1569: Int = cy + 1;
                        var var1586: Bool;
                        if (cx >= 0 && cx < this.wid && var1569 >= 0 && var1569 < this.hei) {
                            var1586 = this.collisions[cx + var1569 * this.wid] & 1 != 0;
                        } else {
                            var1586 = true;
                        }
                        var var1608: Bool;
                        if (!var1586) {
                            var spotK2: Int = 0;                        var var1592: Int = cx + (cy + 1) * this.wid;
                            var var1595: Bool;
                            if (var1592 >= this.fastSpots.length) {
                                var1595 = false;
                            } else {
                                var var1598: SpotFlags = this.fastSpots[var1592];
                                if (var1598 != null && (spotK2 > 31 ? var1598.high : var1598.low) & 1 << spotK2 != 0) { var1595 = true; } else { var1595 = false; }
                            }
                            var1608 = !var1595;
                        } else {
                            var1608 = false;
                        }
                        var var1631: Bool;
                        if (var1608) {
                            var spotK3: Int = 3;                        var var1615: Int = cx + (cy + 3) * this.wid;
                            var var1618: Bool;
                            if (var1615 >= this.fastSpots.length) {
                                var1618 = false;
                            } else {
                                var var1621: SpotFlags = this.fastSpots[var1615];
                                if (var1621 != null && (spotK3 > 31 ? var1621.high : var1621.low) & 1 << spotK3 != 0) { var1618 = true; } else { var1618 = false; }
                            }
                            var1631 = !var1618;
                        } else {
                            var1631 = false;
                        }
                        if (var1631) {
                            this.addSpot(6, cx, cy + 1);
                        }
                    } else {
                        var var1639: Int = cy + 1;
                        var var1656: Bool;
                        if (cx >= 0 && cx < this.wid && var1639 >= 0 && var1639 < this.hei) {
                            var1656 = this.collisions[cx + var1639 * this.wid] & 1 != 0;
                        } else {
                            var1656 = true;
                        }
                        if (!var1656) {
                            var var1658: Int = cx + 1;
                            var var1675: Bool;
                            if (var1658 >= 0 && var1658 < this.wid && cy >= 0 && cy < this.hei) {
                                var1675 = this.collisions[var1658 + cy * this.wid] & 1 != 0;
                            } else {
                                var1675 = true;
                            }
                            var var1696: Bool;
                            if (!var1675) {
                                var var1677: Int = cx + 1;
                                var y=cy + 1;                            if (var1677 >= 0 && var1677 < this.wid && y >= 0 && y < this.hei) {
                                    var1696 = this.collisions[var1677 + y * this.wid] & 1 != 0;
                                } else {
                                    var1696 = true;
                                }
                            } else {
                                var1696 = false;
                            }
                            if (var1696 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                                this.addSpot(7, cx + 1, cy);
                                for (d in 0...3) {
                                    var var1710: Int = cx + 1;
                                    var var1713: Int = cy + 1 + d;
                                    var var1730: Bool;
                                    if (var1710 >= 0 && var1710 < this.wid && var1713 >= 0 && var1713 < this.hei) {
                                        var1730 = this.collisions[var1710 + var1713 * this.wid] & 1 != 0;
                                    } else {
                                        var1730 = true;
                                    }
                                    var var1751: Bool;
                                    if (!var1730) {
                                        var var1732: Int = cx + 1;
                                        var var1735: Int = cy + 2 + d;
                                        if (var1732 >= 0 && var1732 < this.wid && var1735 >= 0 && var1735 < this.hei) {
                                            var1751 = this.collisions[var1732 + var1735 * this.wid] & 1 != 0;
                                        } else {
                                            var1751 = true;
                                        }
                                    } else {
                                        var1751 = false;
                                    }
                                    if (var1751) {
                                        break;
                                    }
                                    this.addSpot(15, cx, cy + 1 + d);
                                }
                            }
                            var var1759: Int = cx - 1;
                            var var1776: Bool;
                            if (var1759 >= 0 && var1759 < this.wid && cy >= 0 && cy < this.hei) {
                                var1776 = this.collisions[var1759 + cy * this.wid] & 1 != 0;
                            } else {
                                var1776 = true;
                            }
                            var var1797: Bool;
                            if (!var1776) {
                                var var1778: Int = cx - 1;
                                var y=cy + 1;                            if (var1778 >= 0 && var1778 < this.wid && y >= 0 && y < this.hei) {
                                    var1797 = this.collisions[var1778 + y * this.wid] & 1 != 0;
                                } else {
                                    var1797 = true;
                                }
                            } else {
                                var1797 = false;
                            }
                            if (var1797 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                                this.addSpot(8, cx - 1, cy);
                                for (d in 0...3) {
                                    var var1811: Int = cx - 1;
                                    var var1814: Int = cy + 1 + d;
                                    var var1831: Bool;
                                    if (var1811 >= 0 && var1811 < this.wid && var1814 >= 0 && var1814 < this.hei) {
                                        var1831 = this.collisions[var1811 + var1814 * this.wid] & 1 != 0;
                                    } else {
                                        var1831 = true;
                                    }
                                    var var1852: Bool;
                                    if (!var1831) {
                                        var var1833: Int = cx - 1;
                                        var var1836: Int = cy + 2 + d;
                                        if (var1833 >= 0 && var1833 < this.wid && var1836 >= 0 && var1836 < this.hei) {
                                            var1852 = this.collisions[var1833 + var1836 * this.wid] & 1 != 0;
                                        } else {
                                            var1852 = true;
                                        }
                                    } else {
                                        var1852 = false;
                                    }
                                    if (var1852) {
                                        break;
                                    }
                                    this.addSpot(14, cx, cy + 1 + d);
                                }
                            }
                        }
                        var var1860: Int = cy + 1;
                        var var1877: Bool;
                        if (cx >= 0 && cx < this.wid && var1860 >= 0 && var1860 < this.hei) {
                            var1877 = this.collisions[cx + var1860 * this.wid] & 1 != 0;
                        } else {
                            var1877 = true;
                        }
                        if (var1877) {
                            var var1879: Int = cx - 1;
                            var var1896: Bool;
                            if (var1879 >= 0 && var1879 < this.wid && cy >= 0 && cy < this.hei) {
                                var1896 = this.collisions[var1879 + cy * this.wid] & 1 != 0;
                            } else {
                                var1896 = true;
                            }
                            var var1918: Bool;
                            if (var1896) {
                                var var1898: Int = cx - 1;
                                var var1900: Int = cy - 1;
                                var1918 = !(var1898 >= 0 && var1898 < this.wid && var1900 >= 0 && var1900 < this.hei ? this.collisions[var1898 + var1900 * this.wid] & 1 != 0 : true);
                            } else {
                                var1918 = false;
                            }
                            var var1956: Bool;
                            if (var1918 && !(cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&512!=0)) {
                                var var1936 = cx - 1; var y=cy-1;
                                var1956 = !(var1936 >= 0 && var1936 < this.wid && y >= 0 && y < this.hei && this.collisions[var1936 + y * this.wid] & 512 != 0);
                            } else {
                                var1956 = false;
                            }
                            if (var1956) {
                                this.addSpot(9, cx, cy);
                            }
                            var var1961: Int = cx + 1;
                            var var1978: Bool;
                            if (var1961 >= 0 && var1961 < this.wid && cy >= 0 && cy < this.hei) {
                                var1978 = this.collisions[var1961 + cy * this.wid] & 1 != 0;
                            } else {
                                var1978 = true;
                            }
                            var var2000: Bool;
                            if (var1978) {
                                var var1980: Int = cx + 1;
                                var var1982: Int = cy - 1;
                                var2000 = !(var1980 >= 0 && var1980 < this.wid && var1982 >= 0 && var1982 < this.hei ? this.collisions[var1980 + var1982 * this.wid] & 1 != 0 : true);
                            } else {
                                var2000 = false;
                            }
                            var var2038: Bool;
                            if (var2000 && !(cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&512!=0)) {
                                var var2018 = cx + 1; var y=cy-1;
                                var2038 = !(var2018 >= 0 && var2018 < this.wid && y >= 0 && y < this.hei && this.collisions[var2018 + y * this.wid] & 512 != 0);
                            } else {
                                var2038 = false;
                            }
                            if (var2038) {
                                this.addSpot(10, cx, cy);
                            }
                        }
                        var var2043: Int = cy + 1;
                        var var2060: Bool;
                        if (cx >= 0 && cx < this.wid && var2043 >= 0 && var2043 < this.hei) {
                            var2060 = this.collisions[cx + var2043 * this.wid] & 1 != 0;
                        } else {
                            var2060 = true;
                        }
                        if (var2060) {
                            this.addSpot(11, cx, cy);
                            var var2065: Int = cy - 1;
                            var var2082: Bool;
                            if (cx >= 0 && cx < this.wid && var2065 >= 0 && var2065 < this.hei) {
                                var2082 = this.collisions[cx + var2065 * this.wid] & 1 != 0;
                            } else {
                                var2082 = true;
                            }
                            var var2101: Bool;
                            if (!var2082) {
                                var y=cy - 2;                            if (cx >= 0 && cx < this.wid && y >= 0 && y < this.hei) {
                                    var2101 = this.collisions[cx + y * this.wid] & 1 != 0;
                                } else {
                                    var2101 = true;
                                }
                            } else {
                                var2101 = false;
                            }
                            if (var2101) {
                                this.addSpot(16, cx, cy);
                                this.addSpot(16, cx, cy - 1);
                            }
                        }
                        if (this.hasMarker("FatalFall", cx, cy)) {
                            this.addSpot(12, cx, cy);
                        }
                    }
                }
            }
            var addFatalFall: ((Int, Int) -> Void) = function(lx: Int, rx: Int) {
                var maxY: Int = 0;
                for (cx in ({var start=lx-1;start<0?0:start;})...({var lim=rx+2;var end=this.wid;end<lim?end:lim;})) {
                    var cy=this.hei-1;
                    while (maxY < cy) {
                        var var54: Bool;
                        if ((cx>=0 && cx<this.wid && cy>=0 && cy<this.hei ? this.collisions[cx+cy*this.wid]&1 !=0 : true)) {
                            var above = cy-1;var54=!(cx>=0 && cx<this.wid && above>=0 && above<this.hei ? this.collisions[cx+above*this.wid]&1 !=0 : true);
                        } else {
                            var54 = false;
                        }
                        if (var54) {
                            maxY = cy;
                            break;
                        }
                        cy--;
                    }
                }
                for (cx1 in lx...(rx+1)) {
                    var cy1: Int = maxY + Std.int(cast 8);
                    this.addSpot(12, cx1, cy1);
                    this.addSpot(12, cx1, cy1 + 1);
                    this.addSpot(12, cx1, cy1 + 2);
                }
            };
            var sx: Int = -1;
            for (cx in 0...this.wid) {
                var hei5: Int = this.hei;
                var var2119: Int = hei5 - 1;
                var var2136: Bool;
                if (cx >= 0 && cx < this.wid && var2119 >= 0 && var2119 < this.hei) {
                    var2136 = this.collisions[cx + var2119 * this.wid] & 1 != 0;
                } else {
                    var2136 = true;
                }
                if (var2136) {
                    if (sx > -1) {
                        addFatalFall(sx, cx - 1);
                        sx = -1;
                    }
                } else {
                    if (sx < 0) {
                        sx = cx;
                    }
                }
            }
            if (sx > -1) {
                addFatalFall(sx, this.wid - 1);
            }
        }
    }

    public function addCollisionOneWayUnderWall(): Void {
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            var hei2: Int;
            hei2 = this.hei;
            for (cy in 0...hei2) {
                var var13: Bool;
                if (this.collisions[cx + cy * this.wid] & 8 != 0) {
                    var13 = this.hasColl(cx, cy - 1);
                } else {
                    var13 = false;
                }
                var var58: Bool;
                if (var13) {
                    var58 = !(cx >= 0 && cx < this.wid && cy - 2 >= 0 && cy - 2 < this.hei && this.collisions[cx + (cy - 2) * this.wid] & 512 != 0);
                } else {
                    var58 = false;
                }
                if (var58) {
                    var d: Int;
                    d = this.collisions[cx + cy * this.wid];
                    d = d | 1;
                    d = d & -129;
                    d = d & -3;
                    d = d & -9;
                    this.collisions[cx + cy * this.wid] = d;
                }
            }
        }
    }

    public function addCollisionsAboveDoors(): Void {
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                var cx: Int;
                cx = r.x + m.cx;
                var cy: Int;
                cy = r.y + m.cy;
                var mKind: String;
                mKind = m.kind;
                var h: Int;
                switch (mKind) {
                    case "ATDoorOrange", "ATMDoor", "BossDoor", "CardLockedDoor", "KeyLockedDoor", "MoneyDoor", "TimedDoor", "TriggeredDoor", "TwitchDoor":
                        h = 4;
                    case "Door":
                        h = 3;
                    default:
                        h = 0;
                }
                if (h > 0) {
                    var y: Int;
                    y = cy - h;
                    while (y >= 0) {
                        var stop: Bool;
                        stop = cx < 0 || cx >= this.wid || y < 0 || y >= this.hei || this.collisions[cx + y * this.wid] & 1 != 0;
                        if (stop) {
                            break;
                        }
                        var d: Int;
                        d = this.collisions[cx + y * this.wid];
                        d = d | 1;
                        this.collisions[cx + y * this.wid] = d;
                        y--;
                    }
                }
            }
        }
    }

    public function computeCollisionMarkers(): Void {
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "OverrideColOutside" && r.flags.value & 8 != 0) {
                    var mCustomId: String;
                    mCustomId = m.customId;
                    var colType: ColType;
                    if (mCustomId == null) {
                        colType = ColType.Empty;
                    } else {
                        colType = switch (mCustomId) {
                            case "Empty": ColType.Empty;
                            case "Invisible": ColType.Invisible;
                            case "Ladder": ColType.Ladder;
                            case "OneWay": ColType.OneWay;
                            case "Plain": ColType.Plain;
                            case "RollZone": ColType.RollZone;
                            default: ColType.Empty;
                        }
                    }
                    var mWidth: Int;
                    mWidth = m.width;
                    for (xOff in 0...mWidth) {
                        var mHeight: Int;
                        mHeight = m.height;
                        for (yOff in 0...mHeight) {
                            var cx: Int;
                            cx = r.x + m.cx + xOff;
                            var cy: Int;
                            cy = r.y + m.cy + yOff;
                            var fromColType2: Int;
                            fromColType2 = CollisionData.fromColType(colType);
                            this.collisions[cx + cy * this.wid] = fromColType2;
                        }
                    }
                }
            }
        }
    }

    public function initDecoFlags(): Void {
        var var1402: Int;
        var var1422: Int;
        var var42: Int = this.wid * this.hei;
        var var4: Array<Int> = ([] : Array<Int>);
        if (var42 > 0) {
            var4[var42 - 1] = cast(null, Int);
        }
        this.decoGrid = var4;
        this.parser = new Parser(this.decoGrid, this.wid, this.hei);
        for (i1 in 0...this.decoGrid.length) {
            this.decoGrid[i1] = 0;
        }
        var cx: Int;
        for (cx in 0...this.wid) {
            for (cy in 0...this.hei) {
                if (this.collisions[cx + cy * this.wid] & 16 != 0) {
                    if (this.collisions[cx + cy * this.wid] & 32 == 0) {
                        var var87: Int = cx + cy * this.wid;
                        var decoGrid2: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid2[var87];
                        decoGrid2[var87] = varrmw0 | 16384;
                        if (this.collisions[cx + (cy - 1) * this.wid] & 16 == 0) {
                            var var117: Int = cx + (cy - 1) * this.wid;
                            var decoGrid3: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid3[var117];
                            decoGrid3[var117] = varrmw0 | 16384;
                            var var134: Int = cx + (cy - 1) * this.wid;
                            var decoGrid4: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid4[var134];
                            decoGrid4[var134] = varrmw0 | 128;
                            var var151: Int = cx + (cy - 2) * this.wid;
                            var decoGrid5: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid5[var151];
                            decoGrid5[var151] = varrmw0 | 32768;
                        }
                    }
                }
            }
        }
        var cy1: Int;
        for(r in this.rooms){
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                switch(m.kind){
                    case "ATDoorOrange", "ATMDoor", "BossDoor", "CardLockedDoor", "Door", "KeyLockedDoor":
                        var var276: Int = r.x + m.cx;
                        var var279: Int = r.y + m.cy;
                        var var282: Int = var276 + var279 * this.wid;
                        var decoGrid6: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid6[var282];
                        decoGrid6[var282] = varrmw0 | 131072;
                        var var297: Int = r.x + m.cx;
                        var var300: Int = r.y + m.cy;
                        var var305: Int = var297 + (var300 - 1) * this.wid;
                        var decoGrid7: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid7[var305];
                        decoGrid7[var305] = varrmw0 | 131072;
                        var var320: Int = r.x + m.cx;
                        var var323: Int = r.y + m.cy;
                        var var328: Int = var320 + (var323 - 2) * this.wid;
                        var decoGrid8: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid8[var328];
                        decoGrid8[var328] = varrmw0 | 131072;
                    case "BreakableGround":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var348: Int = r.x + m.cx + x;
                                var var351: Int = r.y + m.cy + y;
                                var var354: Int = var348 + var351 * this.wid;
                                var decoGrid9: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid9[var354];
                                decoGrid9[var354] = varrmw0 | 262144;
                            }
                        }
                        for (x in 0...m.width) {
                            var var371: Int = r.x + m.cx + x;
                            var var374: Int = r.y + m.cy;
                            var var379: Int = var371 + (var374 - 1) * this.wid;
                            var decoGrid10: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid10[var379];
                            decoGrid10[var379] = varrmw0 | 512;
                            var var395: Int = r.x + m.cx + x;
                            var var398: Int = r.y + m.cy;
                            var var403: Int = var395 + (var398 - 1) * this.wid;
                            var decoGrid11: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid11[var403];
                            decoGrid11[var403] = varrmw0 | 2;
                            var var419: Int = r.x + m.cx + x;
                            var var422: Int = r.y + m.cy;
                            var var427: Int = var419 + (var422 - 1) * this.wid;
                            var decoGrid12: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid12[var427];
                            decoGrid12[var427] = varrmw0 | 134217728;
                        }
                    case "BreakableOneWay":
                        for (x in 0...m.width) {
                            var var445: Int = r.x + m.cx + x;
                            var var448: Int = r.y + m.cy;
                            var var453: Int = var445 + (var448 - 1) * this.wid;
                            var decoGrid13: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid13[var453];
                            decoGrid13[var453] = varrmw0 | 524288;
                            var var469: Int = r.x + m.cx + x;
                            var var472: Int = r.y + m.cy;
                            var var475: Int = var469 + var472 * this.wid;
                            var decoGrid14: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid14[var475];
                            decoGrid14[var475] = varrmw0 | 524288;
                        }
                    case "BreakableTile":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var495: Int = r.x + m.cx + x;
                                var var499: Int = r.y + m.cy + y;
                                var var502: Int = var495 + var499 * this.wid;
                                var decoGrid15: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid15[var502];
                                decoGrid15[var502] = varrmw0 | 32;
                                var var518: Int = r.x + m.cx + x;
                                var var522: Int = r.y + m.cy + y;
                                var var525: Int = var518 + var522 * this.wid;
                                var decoGrid16: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid16[var525];
                                decoGrid16[var525] = varrmw0 | 64;
                                var var541: Int = r.x + m.cx + x;
                                var var545: Int = r.y + m.cy + y;
                                var var548: Int = var541 + var545 * this.wid;
                                var decoGrid17: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid17[var548];
                                decoGrid17[var548] = varrmw0 | 262144;
                                var var564: Int = r.x + m.cx + x;
                                var var568: Int = r.y + m.cy + y;
                                var var571: Int = var564 + var568 * this.wid;
                                var decoGrid18: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid18[var571];
                                decoGrid18[var571] = varrmw0 | 2;
                                var var587: Int = r.x + m.cx + x;
                                var var591: Int = r.y + m.cy + y;
                                var var594: Int = var587 + var591 * this.wid;
                                var decoGrid19: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid19[var594];
                                decoGrid19[var594] = varrmw0 | 268435456;
                            }
                        }
                    case "CarnivorousPlant":
                        var var611: Int = r.x + m.cx - 1;
                        var var614: Int = r.y + m.cy;
                        var var619: Int = var611 + (var614 - 1) * this.wid;
                        var decoGrid20: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid20[var619];
                        decoGrid20[var619] = varrmw0 | 2;
                        var var634: Int = r.x + m.cx;
                        var var637: Int = r.y + m.cy;
                        var var642: Int = var634 + (var637 - 1) * this.wid;
                        var decoGrid21: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid21[var642];
                        decoGrid21[var642] = varrmw0 | 2;
                        var var659: Int = r.x + m.cx + 1;
                        var var662: Int = r.y + m.cy;
                        var var667: Int = var659 + (var662 - 1) * this.wid;
                        var decoGrid22: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid22[var667];
                        decoGrid22[var667] = varrmw0 | 2;
                    case "CustomDeco":
                        if(m.customId=="noHoles"){
                            for (x in 0...m.width) {
                                for (y in 0...m.height) {
                                    var var688: Int = r.x + m.cx + x;
                                    var var692: Int = r.y + m.cy + y;
                                    var var695: Int = var688 + var692 * this.wid;
                                    var decoGrid23: Array<Int> = this.decoGrid;
                                    var varrmw0: Int = decoGrid23[var695];
                                    decoGrid23[var695] = varrmw0 | 32;
                                }
                            }}
                    case "FakeBlackWall":
                        for (x in 0...m.width + 2) {
                            for (y in 0...m.height + 2) {
                                var var721: Int = r.x + m.cx + x - 1;
                                var var725: Int = r.y + m.cy + y;
                                var var730: Int = var721 + (var725 - 1) * this.wid;
                                var decoGrid24: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid24[var730];
                                decoGrid24[var730] = varrmw0 | 268435456;
                            }
                        }
                    case "FlipPF", "UnstablePF":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var750: Int = r.x + m.cx + x;
                                var var754: Int = r.y + m.cy + y;
                                var var759: Int = var750 + (var754 - 1) * this.wid;
                                var decoGrid25: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid25[var759];
                                decoGrid25[var759] = varrmw0 | 524288;
                            }
                        }
                    case "Lava":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var779: Int = r.x + m.cx + x;
                                var var783: Int = r.y + m.cy + y;
                                var var786: Int = var779 + var783 * this.wid;
                                var decoGrid26: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid26[var786];
                                decoGrid26[var786] = varrmw0 | 2;
                            }
                        }
                    case "SecretBlackWall":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var806: Int = r.x + m.cx + x;
                                var var810: Int = r.y + m.cy + y;
                                var var813: Int = var806 + var810 * this.wid;
                                var decoGrid27: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid27[var813];
                                decoGrid27[var813] = varrmw0 | 64;
                            }
                        }
                        for (x in 0...m.width + 2) {
                            for (y in 0...m.height + 2) {
                                var var839: Int = r.x + m.cx + x - 1;
                                var var843: Int = r.y + m.cy + y;
                                var var848: Int = var839 + (var843 - 1) * this.wid;
                                var decoGrid28: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid28[var848];
                                decoGrid28[var848] = varrmw0 | 268435456;
                            }
                        }
                    case "Water":
                        for (x in 0...m.width) {
                            for (y in 0...m.height) {
                                var var868: Int = r.x + m.cx + x;
                                var var872: Int = r.y + m.cy + y;
                                var var875: Int = var868 + var872 * this.wid;
                                var decoGrid29: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid29[var875];
                                decoGrid29[var875] = varrmw0 | 2097152;
                            }
                        }
                }
            }
            for (kind in (cast r.loots : Array<RoomLoot>)) {
                switch ((kind : RoomLoot)) {
                    case FreeItem(enumParam1845, enumParam1844, i, onAltar):
                        var iKind: tool.InventItemKind = i.kind;
                        var var27: String;
                        switch (iKind) {
                            case Weapon(enumParam1846):
                                var27 = enumParam1846;
                            case Active(enumParam1847):
                                var27 = enumParam1847;
                            case Talisman(enumParam1848):
                                var27 = enumParam1848;
                            case BagItem(enumParam1849):
                                var27 = enumParam1849;
                            case __D_Passive:
                                var27 = null;
                            case Consumable(enumParam1850):
                                var27 = enumParam1850;
                            case PreciousLoot(enumParam1851):
                                var27 = enumParam1851;
                            case Meta(enumParam1852):
                                var27 = enumParam1852;
                            case Perk(enumParam1853):
                                var27 = enumParam1853;
                            case Skin(enumParam1854):
                                var27 = enumParam1854;
                            case Head(enumParam1855):
                                var27 = enumParam1855;
                            case Aspect(enumParam1856):
                                var27 = enumParam1856;
                            case BossRushStatueUnlock(enumParam1857):
                                var27 = enumParam1857;
                        }
                        if (var27 == null) {
                            if (onAltar) {
                                var var912: Int = enumParam1845 + enumParam1844 * this.wid;
                                var decoGrid30: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid30[var912];
                                decoGrid30[var912] = varrmw0 | 2;
                                var var929: Int = enumParam1845 + (enumParam1844 - 1) * this.wid;
                                var decoGrid31: Array<Int> = this.decoGrid;
                                var varrmw0: Int = decoGrid31[var929];
                                decoGrid31[var929] = varrmw0 | 2;
                            }
                        } else {
                            switch (var27) {
                                case "AnyUp", "BrutalityUp", "QuarterUp", "SurvivalUp", "TacticUp":
                                    var var1006: Int = enumParam1845 + enumParam1844 * this.wid;
                                    var decoGrid34: Array<Int> = this.decoGrid;
                                    var varrmw0: Int = decoGrid34[var1006];
                                    decoGrid34[var1006] = varrmw0 | 2;
                                    var var1023: Int = enumParam1845 + (enumParam1844 - 1) * this.wid;
                                    var decoGrid35: Array<Int> = this.decoGrid;
                                    var varrmw0: Int = decoGrid35[var1023];
                                    decoGrid35[var1023] = varrmw0 | 2;
                                default:
                                    if(onAltar){
                                        var var974: Int = enumParam1845 + enumParam1844 * this.wid;
                                        var decoGrid32: Array<Int> = this.decoGrid;
                                        var varrmw0: Int = decoGrid32[var974];
                                        decoGrid32[var974] = varrmw0 | 2;
                                        var var991: Int = enumParam1845 + (enumParam1844 - 1) * this.wid;
                                        var decoGrid33: Array<Int> = this.decoGrid;
                                        var varrmw0: Int = decoGrid33[var991];
                                        decoGrid33[var991] = varrmw0 | 2;}
                            }
                        }
                    default:
                }
            }
        }
        for (cx1 in 0...this.wid) {
            for (cy in 0...this.hei) {
                var var29: Bool;
                if (cx1 >= 0 && cx1 < this.wid && cy >= 0 && cy < this.hei) {
                    var29 = this.collisions[cx1 + cy * this.wid] & 1 != 0;
                } else {
                    var29 = true;
                }
                var var1074: Bool;
                if (!var29) {
                    var var1057: Int = cy + 1;
                    var1074=!(cx1>=0 && cx1<this.wid && var1057>=0 && var1057<this.hei ? this.collisions[cx1+var1057*this.wid]&1!=0:true);
                } else {
                    var1074 = false;
                }
                if (var1074) {
                    var var1076: Int = cx1 + 1;
                    var var1093: Bool;
                    if (var1076 >= 0 && var1076 < this.wid && cy >= 0 && cy < this.hei) {
                        var1093 = this.collisions[var1076 + cy * this.wid] & 1 != 0;
                    } else {
                        var1093 = true;
                    }
                    var var33: Bool;
                    if (!var1093) {
                        var var1095: Int = cx1 + 1;
                        var boundary=cy + 1;                    if (var1095 >= 0 && var1095 < this.wid && boundary >= 0 && boundary < this.hei) {
                            var33 = this.collisions[var1095 + boundary * this.wid] & 1 != 0;
                        } else {
                            var33 = true;
                        }
                    } else {
                        var33 = false;
                    }
                    if (var33 && this.getGroundY(cx1, cy + 1) - cy >= 2) {
                        var var1123: Int = cx1 + 1 + cy * this.wid;
                        var decoGrid36: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid36[var1123];
                        decoGrid36[var1123] = varrmw0 | 1024;
                    }
                    var var1137: Int = cx1 - 1;
                    var var1154: Bool;
                    if (var1137 >= 0 && var1137 < this.wid && cy >= 0 && cy < this.hei) {
                        var1154 = this.collisions[var1137 + cy * this.wid] & 1 != 0;
                    } else {
                        var1154 = true;
                    }
                    var var34: Bool;
                    if (!var1154) {
                        var var1156: Int = cx1 - 1;
                        var boundary=cy + 1;                    if (var1156 >= 0 && var1156 < this.wid && boundary >= 0 && boundary < this.hei) {
                            var34 = this.collisions[var1156 + boundary * this.wid] & 1 != 0;
                        } else {
                            var34 = true;
                        }
                    } else {
                        var34 = false;
                    }
                    if (var34 && this.getGroundY(cx1, cy + 1) - cy >= 2) {
                        var var1183: Int = cx1 - 1 + cy * this.wid;
                        var decoGrid37: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid37[var1183];
                        decoGrid37[var1183] = varrmw0 | 1024;
                    }
                }
            }
        }
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            for(cx in r.x...(r.x+r.wid)){
                for(cy in r.y...(r.y+r.hei)){
                    var var1226: Bool;
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        var1226 = this.collisions[cx + cy * this.wid] & 225 == 1;
                    } else {
                        var1226 = true;
                    }
                    var var1280: Bool;
                    if (var1226) {
                        var1280 = if (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei) { if(this.collisions[cx+cy*this.wid]&8!=0) {
                                var below = cy+1; if ((cx>=0 && cx<this.wid && below>=0 && below<this.hei ? this.collisions[cx+below*this.wid]&1!=0:true)) {
                                    var above = cy-1; cx>=0 && cx<this.wid && above>=0 && above<this.hei && this.collisions[cx+above*this.wid]&512!=0;
                                } else true;
                            } else false;  } else false;
                    } else {
                        var1280 = true;
                    }
                    var bgWall = var1280 || (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei ? this.decoGrid[cx+cy*this.wid]:0)&16384!=0 || (cx>=0 && cx<this.wid && cy>=0 && cy<this.hei && this.collisions[cx+cy*this.wid]&64!=0);
                    if (r.flags.value & 8 != 0 && r.flags.value & 16 == 0) {
                        var transp: Bool = true;
                        for (m in r.getMarkersOfType("BgWall")) {
                            if (cx >= r.x + m.cx && cy >= r.y + m.cy && cx < r.x + m.cx + m.width && cy < r.y + m.cy + m.height) {
                                transp = false;
                            }
                        }
                        if (transp) {
                            bgWall = false;
                        }
                    } else {
                        if (bgWall) {
                            for (m in r.getMarkersOfType("NoBgWall")) {
                                if (cx >= r.x + m.cx && cy >= r.y + m.cy && cx < r.x + m.cx + m.width && cy < r.y + m.cy + m.height) {
                                    bgWall = false;
                                }
                            }
                        }
                    }
                    if (bgWall) {
                        var var1373: Int = cx + cy * this.wid;
                        var decoGrid38: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid38[var1373];
                        decoGrid38[var1373] = varrmw0 | 8;
                    }
                }
            }
        }
        for (cx1 in 0...this.wid) {
            for (cy1 in 0...this.hei) {
                var spotK4: Int = 12;
                var var1393: Int = cx1 + cy1 * this.wid;
                var var1396: Bool;
                if (var1393 >= this.fastSpots.length) {
                    var1396 = false;
                } else {
                    var var37: SpotFlags = this.fastSpots[var1393];
                    if (var37 != null && (spotK4 > 31 ? var37.high : var37.low) & 1 << spotK4 != 0) { var1396 = true; } else { var1396 = false; }
                }
                var var1428: Bool;
                if (var1396) {
                    var spotK5: Int = 12;
                    var var1412: Int = cx1 + (cy1 - 1) * this.wid;
                    var var1415: Bool;
                    if (var1412 >= this.fastSpots.length) {
                        var1415 = false;
                    } else {
                        var var1418: SpotFlags = this.fastSpots[var1412];
                        if (var1418 != null && (spotK5 > 31 ? var1418.high : var1418.low) & 1 << spotK5 != 0) { var1415 = true; } else { var1415 = false; }
                    }
                    var1428 = !var1415;
                } else {
                    var1428 = false;
                }
                if (var1428) {
                    var var1432: Int = cx1 + cy1 * this.wid;
                    var decoGrid39: Array<Int> = this.decoGrid;
                    var varrmw0: Int = decoGrid39[var1432];
                    decoGrid39[var1432] = varrmw0 | 67108864;
                }
                var var1461: Bool;
                if (cx1 >= 0 && cx1 < this.wid && cy1 >= 0 && cy1 < this.hei) {
                    var1461 = this.collisions[cx1 + cy1 * this.wid] & 225 == 1;
                } else {
                    var1461 = true;
                }
                if (var1461) {
                    var var1464: Int = cx1 + cy1 * this.wid;
                    var decoGrid40: Array<Int> = this.decoGrid;
                    var varrmw0: Int = decoGrid40[var1464];
                    decoGrid40[var1464] = varrmw0 | 64;
                    var var1530: Bool;
                    var hit2 = if (cx1>=0 && cx1<this.wid && cy1>=0 && cy1<this.hei) { if(this.collisions[cx1+cy1*this.wid]&8!=0) {
                            var below = cy1+1; if ((cx1>=0 && cx1<this.wid && below>=0 && below<this.hei ? this.collisions[cx1+below*this.wid]&1!=0:true)) {
                                var above = cy1-1; cx1>=0 && cx1<this.wid && above>=0 && above<this.hei && this.collisions[cx1+above*this.wid]&512!=0;
                            } else true;
                        } else false;  } else false;var1530=hit2;
                    if (var1530) {
                        var var1533: Int = cx1 + cy1 * this.wid;
                        var decoGrid41: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid41[var1533];
                        decoGrid41[var1533] = varrmw0 | 128;
                    }
                } else {
                    var flags = this.collisions[cx1+cy1*this.wid]; if (flags&160!=0 && flags&256==0){
                        var var1563: Int = cx1 + cy1 * this.wid;
                        var decoGrid42: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid42[var1563];
                        decoGrid42[var1563] = varrmw0 | 256;
                    } else {
                        var var1596: Bool;
                        if (cy1 < this.hei - 1) {
                            var var1586: Int = this.collisions[cx1 + (cy1 + 1) * this.wid];
                            var1596 = var1586 & 160 != 0 && var1586 & 256 == 0;
                        } else {
                            var1596 = false;
                        }
                        if (var1596) {
                            var var1599: Int = cx1 + cy1 * this.wid;
                            var decoGrid43: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid43[var1599];
                            decoGrid43[var1599] = varrmw0 | 8192;
                        }
                    }
                    if(cy1 < this.hei-1 && cx1>=0 && cx1<this.wid && cy1>=0 && cy1<this.hei && this.collisions[cx1+cy1*this.wid]&512!=0){
                        var var1633: Int = cx1 + cy1 * this.wid;
                        var decoGrid44: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid44[var1633];
                        decoGrid44[var1633] = varrmw0 | 1073741824;
                    } else {
                        var var1667:Bool;if(cy1<this.hei-1){var nxt=cy1+1;var1667=(cx1>=0 && cx1<this.wid && nxt>=0 && nxt<this.hei ? this.collisions[cx1+nxt*this.wid]&225==1:true);} else var1667=false;
                        if (var1667) {
                            var var1670 = cx1 + cy1 * this.wid;
                            var var1671 = this.decoGrid;
                            var var1673 = var1671[var1670];
                            var1671[var1670] = var1673 | 512;
                            var var1684 = cy1 + 1;
                            var hit4 = if (cx1>=0 && cx1<this.wid && var1684>=0 && var1684<this.hei) { if(this.collisions[cx1+var1684*this.wid]&8!=0) {
                                    var below = var1684+1; if ((cx1>=0 && cx1<this.wid && below>=0 && below<this.hei ? this.collisions[cx1+below*this.wid]&1!=0:true)) {
                                        var above = var1684-1; cx1>=0 && cx1<this.wid && above>=0 && above<this.hei && this.collisions[cx1+above*this.wid]&512!=0;
                                    } else true;
                                } else false;  } else false;var var39=hit4;
                            if (var39) {
                                var var1738 = cx1 + cy1 * this.wid;
                                var var1739 = this.decoGrid;
                                var varrmw0: Int = var1739[var1738];
                                var1739[var1738] = varrmw0 | 2048;
                            }
                            var var1752 = cy1 + 2;
                            var var1769=(cx1>=0 && cx1<this.wid && var1752>=0 && var1752<this.hei ? this.collisions[cx1+var1752*this.wid]&1!=0:true);
                            var var41:Bool;                            if (!var1769) {
                                var var1771 = cy1 + 2;
                                var var1781:Int;                                if (cx1 >= 0 && cx1 < this.wid && var1771 >= 0 && var1771 < this.hei) {
                                    var1781 = this.decoGrid[cx1 + var1771 * this.wid];
                                } else {
                                    var1781 = 0;
                                }
                                var41 = var1781 & 8 == 0;
                            } else {
                                var41 = false;
                            }
                            if (var41) {
                                var var1792 = cx1 + (cy1 + 1) * this.wid;
                                var var1793 = this.decoGrid;
                                var varrmw0: Int = var1793[var1792];
                                var1793[var1792] = varrmw0 | 1048576;
                            }
                        }
                    }
                    var var1824: Bool;
                    if (cy1 > 0) {
                        var boundary=cy1 - 1;                    if (cx1 >= 0 && cx1 < this.wid && boundary >= 0 && boundary < this.hei) {
                            var1824 = this.collisions[cx1 + boundary * this.wid] & 225 == 1;
                        } else {
                            var1824 = true;
                        }
                    } else {
                        var1824 = false;
                    }
                    if (var1824) {
                        var var1827: Int = cx1 + cy1 * this.wid;
                        var decoGrid45: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid45[var1827];
                        decoGrid45[var1827] = varrmw0 | 4194304;
                        var var1841: Int = cy1 - 1;
                        var var1895: Bool;
                        var hit3 = if (cx1>=0 && cx1<this.wid && var1841>=0 && var1841<this.hei) { if(this.collisions[cx1+var1841*this.wid]&8!=0) {
                                var below = var1841+1; if ((cx1>=0 && cx1<this.wid && below>=0 && below<this.hei ? this.collisions[cx1+below*this.wid]&1!=0:true)) {
                                    var above = var1841-1; cx1>=0 && cx1<this.wid && above>=0 && above<this.hei && this.collisions[cx1+above*this.wid]&512!=0;
                                } else true;
                            } else false;  } else false;var1895=hit3;
                        if (var1895) {
                            var var1898: Int = cx1 + cy1 * this.wid;
                            var decoGrid46: Array<Int> = this.decoGrid;
                            var varrmw0: Int = decoGrid46[var1898];
                            decoGrid46[var1898] = varrmw0 | 4096;
                        }
                    }
                    var var1912: Int = cx1 + 1;
                    var var1929: Bool;
                    if (var1912 >= 0 && var1912 < this.wid && cy1 >= 0 && cy1 < this.hei) {
                        var1929 = this.collisions[var1912 + cy1 * this.wid] & 225 == 1;
                    } else {
                        var1929 = true;
                    }
                    var var1948: Bool;
                    if (!var1929) {
                        var boundary=cx1 - 1;                    if (boundary >= 0 && boundary < this.wid && cy1 >= 0 && cy1 < this.hei) {
                            var1948 = this.collisions[boundary + cy1 * this.wid] & 225 == 1;
                        } else {
                            var1948 = true;
                        }
                    } else {
                        var1948 = true;
                    }
                    if (var1948) {
                        var var1951: Int = cx1 + cy1 * this.wid;
                        var decoGrid47: Array<Int> = this.decoGrid;
                        var varrmw0: Int = decoGrid47[var1951];
                        decoGrid47[var1951] = varrmw0 | 65536;
                    }
                }
            }
        }
    }

    public function parseAllPlatforms(): Void {
        this.platforms = ([] : Array<Platform>);
        for (cx in 0...this.wid) {
            for (cy in 0...this.hei) {
                var coll=(cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei ? this.collisions[cx+cy*this.wid] & 1 != 0 : true);var blocked = if(!coll) {var yy=cy-1;(cx >= 0 && cx < this.wid && yy >= 0 && yy < this.hei && this.collisions[cx+yy*this.wid] & 512 != 0);}else true; if(blocked)continue;
                var below = cy<this.hei-1 ? {var yy=cy+1;(cx >= 0 && cx < this.wid && yy >= 0 && yy < this.hei ? this.collisions[cx+yy*this.wid] & 257 == 1 : true);} : false;
                var connected:Bool;
                if(below && !(cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei && this.collisions[cx+cy*this.wid] & 512 != 0)) {
                    var previousX=cx-1;
                    var collision = (previousX >= 0 && previousX < this.wid && cy >= 0 && cy < this.hei ? this.collisions[previousX+cy*this.wid] & 257 == 1 : true);
                    var leftOpen:Bool;
                    if(collision) {
                        var x=cx-1; var y=cy-1;
                        var above=(x >= 0 && x < this.wid && y >= 0 && y < this.hei && this.collisions[x+y*this.wid] & 512 != 0);
                        var y1=y+1;
                        var ledge=(x >= 0 && x < this.wid && y1 >= 0 && y1 < this.hei && this.collisions[x+(y+1)*this.wid] & 8 != 0);
                        var side:Bool;
                        if(above) {
                            if(this.collisions[x+y*this.wid] & 1024 != 0) {
                                var x1=x-1;
                                side=(x1 >= 0 && x1 < this.wid && y >= 0 && y < this.hei && this.collisions[x-1+y*this.wid] & 8 != 0);
                            } else {
                                var x1=x+1;
                                side=(x1 >= 0 && x1 < this.wid && y >= 0 && y < this.hei && this.collisions[x+1+y*this.wid] & 8 != 0);
                            }
                        } else side=false;
                        leftOpen=!(above && (ledge || side));
                    } else leftOpen=false;
                    var candidate:Bool;
                    if(!leftOpen) {
                        var x=cx-1;var y=cy+1;
                        candidate=!(x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.collisions[x+y*this.wid] & 257 == 1 : true);
                    }else candidate=true;
                    var isSpot:Bool;
                    if(!candidate) {
                        var bit = 3;
                        var idx = cx-1+cy*this.wid;
                        if(idx >= this.fastSpots.length) isSpot=false;
                        else {
                            var spot:SpotFlags=this.fastSpots[idx];
                            isSpot=spot != null && (bit>31?spot.high:spot.low) & 1 << bit != 0;
                        }
                    }else isSpot=true;
                    if(!isSpot) {
                        var x = cx-1;
                        connected=(x >= 0 && x < this.wid && cy >= 0 && cy < this.hei && this.collisions[x+cy*this.wid] & 512 != 0);
                    }else connected=true;
                }else connected=false;
                if(connected) {
                    this.platforms.push(this.parsePlatform(cx, cy));
                }
            }
        }
        for (i in 0...this.platformGrid.length) {
            this.platformGrid[i] = null;
        }
        for (pf in this.platforms) {
            for (cx in pf.left...(pf.left+pf.wid-1+1)) {
                this.platformGrid[cx+pf.walkY*this.wid]=pf;this.platformGrid[cx+(pf.walkY+1)*this.wid]=pf;
            }
        }
        this.updateGroundYrs();
    }

    public function updateGroundYrs(): Void {
        for (pf in this.platforms) {
            for (x in pf.left...pf.left + pf.wid - 1 + 1) {
                this.groundYr[x + pf.walkY * this.wid] = 1.0;
            }
        }
    }

    public function parsePlatformAt(doorX: Int, doorY: Int): Bool {
        var oldPlatforms: Array<Platform> = ([] : Array<Platform>);
        var cx: Int = doorX - 1;
        var pf: Platform = this.platformGrid[cx + doorY * this.wid];
        if (pf != null && oldPlatforms.indexOf(pf, null) < 0) {
            oldPlatforms.push(pf);
        }
        pf = this.platformGrid[doorX + doorY * this.wid];
        if (pf != null && oldPlatforms.indexOf(pf, null) < 0) {
            oldPlatforms.push(pf);
        }
        cx = doorX + 1;
        pf = this.platformGrid[cx + doorY * this.wid];
        if (pf != null && oldPlatforms.indexOf(pf, null) < 0) {
            oldPlatforms.push(pf);
        }
        var left: Int;
        var right: Int;
        if (oldPlatforms.length > 0) {
            left = oldPlatforms[0].left;
            var var74: Platform = oldPlatforms[0];
            right = var74.left + var74.wid - 1;
            var oldPlatformsLength: Int = oldPlatforms.length;
            for (i in 1...oldPlatformsLength) {
                pf = oldPlatforms[i];
                if (pf.left < left) {
                    left = pf.left;
                }
                if (right < pf.left + pf.wid - 1) {
                    right = pf.left + pf.wid - 1;
                }
            }
        } else {
            left = doorX;
            right = doorX;
        }
        var newPlatforms: Array<Platform> = ([] : Array<Platform>);
        var cy: Int = doorY;
        for (cx in left...(right+1)) {
            var coll=(cx >= 0 && cx < this.wid && doorY >= 0 && doorY < this.hei ? this.collisions[cx+doorY*this.wid] & 1 != 0 : true); if(coll || (cx >= 0 && cx < this.wid && doorY >= 0 && doorY < this.hei && this.collisions[cx+doorY*this.wid] & 512 != 0)) continue;
            var below = doorY<this.hei-1 ? {var yy=doorY+1;(cx >= 0 && cx < this.wid && yy >= 0 && yy < this.hei ? this.collisions[cx+yy*this.wid] & 1 != 0 : true);} : false;
            var connected:Bool;
            if(below && !(cx >= 0 && cx < this.wid && doorY >= 0 && doorY < this.hei && this.collisions[cx+doorY*this.wid] & 512 != 0)) {
                var previousX=cx-1;
                var collision = (previousX >= 0 && previousX < this.wid && doorY >= 0 && doorY < this.hei ? this.collisions[previousX+doorY*this.wid] & 1 != 0 : true);
                var leftOpen:Bool;
                if(collision) {
                    var x=cx-1; var y=doorY-1;
                    var above=(x >= 0 && x < this.wid && y >= 0 && y < this.hei && this.collisions[x+y*this.wid] & 512 != 0);
                    var y1=y+1;
                    var ledge=(x >= 0 && x < this.wid && y1 >= 0 && y1 < this.hei && this.collisions[x+(y+1)*this.wid] & 8 != 0);
                    var side:Bool;
                    if(above) {
                        if(this.collisions[x+y*this.wid] & 1024 != 0) {
                            var x1=x-1;
                            side=(x1 >= 0 && x1 < this.wid && y >= 0 && y < this.hei && this.collisions[x-1+y*this.wid] & 8 != 0);
                        } else {
                            var x1=x+1;
                            side=(x1 >= 0 && x1 < this.wid && y >= 0 && y < this.hei && this.collisions[x+1+y*this.wid] & 8 != 0);
                        }
                    } else side=false;
                    leftOpen=!(above && (ledge || side));
                } else leftOpen=false;
                var candidate:Bool;
                if(!leftOpen) {
                    var x=cx-1;var y=doorY+1;
                    candidate=!(x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.collisions[x+y*this.wid] & 1 != 0 : true);
                }else candidate=true;
                var isSpot:Bool;
                if(!candidate) {
                    var bit = 3;
                    var idx = cx-1+doorY*this.wid;
                    if(idx >= this.fastSpots.length) isSpot=false;
                    else {
                        var spot:SpotFlags=this.fastSpots[idx];
                        isSpot=spot != null && (bit>31?spot.high:spot.low) & 1 << bit != 0;
                    }
                }else isSpot=true;
                if(!isSpot) {
                    var x = cx-1;
                    connected=(x >= 0 && x < this.wid && doorY >= 0 && doorY < this.hei && this.collisions[x+doorY*this.wid] & 512 != 0);
                }else connected=true;
            }else connected=false;
            if(connected) {
                newPlatforms.push(this.parsePlatform(cx, doorY));
            }
        }
        for(cx in left...(right+1)) {
            for(y in cy...(cy+1)) {
                this.platformGrid[cx+y*this.wid]=null;
            }
        }
        for(pf in oldPlatforms) {
            this.platforms.remove(pf);
        }
        for (pf in newPlatforms) {
            this.platforms.push(pf);
            for(cx in pf.left...(pf.left+pf.wid-1+1)) {
                this.platformGrid[cx+pf.walkY*this.wid]=pf;this.platformGrid[cx+(pf.walkY+1)*this.wid]=pf;
            }
        }
        this.updateGroundYrs();
        return true;
    }

    public function hasMobStatue(): Bool {
        var mobs: Array<Data.Level_mobs> = this.infos.mobs;
        var i: Int = 0;
        while (i < mobs.length) {
            var m: { @:optional var maxCombatRoomsBefore: Null<Int>; @:optional var maxDifficulty: Null<Int>; @:optional var maxSpawn: Null<Int>; var minCombatRoomsBefore: Int; var minDifficulty: Int; @:optional var mob: String; @:optional var packSize: Dynamic; @:optional var props: { @:optional var inDoor: Null<Bool>; @:optional var inEgg: Null<Bool>; @:optional var inStone: Null<Bool>; @:optional var minDistBetweenThem: Null<Float>; @:optional var outOfStoneInstantly: Null<Bool>; @:optional var spawnChance: Null<Float>; }; var quantityFactor: Float; @:optional var requiredDepth: Dynamic; @:optional var requiredLevel: String; var singleRoom: Bool; @:optional var singleRoomRatio: Null<Float>; @:optional var spawnWith: Array<DynElem>; } = mobs[i++];
            if (cast(m.props.inStone, Bool)) {
                return true;
            }
        }
        return false;
    }

    public function hasZoneDecoFlag(f: DecoFlag, cx: Int, cy: Int, width: Int, height: Int, onEveryTile: Bool = false): Bool {
        var var9: Int = cx + width;
        for (x in cx...var9) {
            var var12: Int;
            var12 = cy + height;
            for (y in cy...var12) {
                var var25: Int = (x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.decoGrid[x + y * this.wid] : 0);
                if (var25 & 1 << Type.enumIndex(f) != 0) {
                    if (!onEveryTile) {
                        return true;
                    }
                } else {
                    if (onEveryTile) {
                        return false;
                    }
                }
            }
        }
        return onEveryTile;
    }

    public function hasZoneAnyDecoFlag(f: Int, cx: Int, cy: Int, width: Int, height: Int): Bool {
        var var7: Int = cx + width;
        for (x in cx...var7) {
            var var10: Int;
            var10 = cy + height;
            for (y in cy...var10) {
                var var23: Int = (x >= 0 && x < this.wid && y >= 0 && y < this.hei ? this.decoGrid[x + y * this.wid] : 0);
                if (var23 & f != 0) {
                    return true;
                }
            }
        }
        return false;
    }

    public function removeSpot(k: Int, cx: Int, cy: Int): Void {
        var ar: Array<tool.CPoint> = this.spots.get(k);
        if (ar != null) {
            for (c in ar) {
                if (c.cx == cx && c.cy == cy) {
                    ar.remove(c);
                    break;
                }
            }
        }
        var spotFlags: SpotFlags = this.fastSpots[cx + cy * this.wid];
        if (spotFlags != null) {
            if (k > 31) {
                spotFlags.high = spotFlags.high & -1 - (1 << k);
            } else {
                spotFlags.low = spotFlags.low & -1 - (1 << k);
            }
        }
    }

    public function checkCollRect(cx: Int, cy: Int, wid: Int, hei: Int, wantedColl: Bool): Bool {
        var var7: Int = cx + wid;
        for (x in cx...var7) {
            var var10: Int;
            var10 = cy + hei;
            for (y in cy...var10) {
                var var18: Bool;
                if ((this.hasColl(x, y)) == wantedColl) {
                    if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                        if (this.collisions[x + y * this.wid] & 32 != 0) {
                            var18 = true;
                        } else if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                            if (this.collisions[x + y * this.wid] & 64 != 0) {
                                var18 = true;
                            } else if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 8 != 0) {
                                    if (this.hasColl(x, y + 1)) {
                                        var18 = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                    } else {
                                        var18 = true;
                                    }
                                } else {
                                    var18 = false;
                                }
                            } else {
                                var18 = false;
                            }
                        } else {
                            if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 8 != 0) {
                                    if (this.hasColl(x, y + 1)) {
                                        var18 = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                    } else {
                                        var18 = true;
                                    }
                                } else {
                                    var18 = false;
                                }
                            } else {
                                var18 = false;
                            }
                        }
                    } else {
                        if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                            if (this.collisions[x + y * this.wid] & 64 == 0) {
                                if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                    if (this.collisions[x + y * this.wid] & 8 != 0) {
                                        if (this.hasColl(x, y + 1)) {
                                            var18 = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                        } else {
                                            var18 = true;
                                        }
                                    } else {
                                        var18 = false;
                                    }
                                } else {
                                    var18 = false;
                                }
                            } else {
                                var18 = true;
                            }
                        } else {
                            if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 8 != 0) {
                                    if (this.hasColl(x, y + 1)) {
                                        var18 = x >= 0 && x < this.wid && y - 1 >= 0 && y - 1 < this.hei && this.collisions[x + (y - 1) * this.wid] & 512 != 0;
                                    } else {
                                        var18 = true;
                                    }
                                } else {
                                    var18 = false;
                                }
                            } else {
                                var18 = false;
                            }
                        }
                    }
                } else {
                    var18 = true;
                }
                if (var18) {
                    return false;
                }
            }
        }
        return true;
    }

    public function getRoomAt(cx: Int, cy: Int): Room {
        var id: Int = (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei ? this.cellToRoom[cx + cy * this.wid] : -1);
        if (id < 0) {
            return null;
        }
        return this.rooms[id];
    }

    public function getRoomById(id: Int): Room {
        for (r in this.rooms) {
            if (r.id == id) {
                return r;
            }
        }
        return null;
    }

    public function addSpot(k: Int, cx: Float, cy: Float): Void {
        var cx1: Int = Std.int(cx);
        var cy1: Int = Std.int(cy);
        (this.spots.get(k) : Array<tool.CPoint>).push(new tool.CPoint(cx1, cy1));
        if (this.fastSpots[cx1 + cy1 * this.wid] == null) {
            this.fastSpots[cx1 + cy1 * this.wid] = new SpotFlags();
        }
        var spotFlags: SpotFlags = this.fastSpots[cx1 + cy1 * this.wid];
        if (k > 31) {
            spotFlags.high = spotFlags.high | 1 << k;
        } else {
            spotFlags.low = spotFlags.low | 1 << k;
        }
    }

    public function getSpots(k: Int): Array<tool.CPoint> {
        if (this.spots.exists(k)) {
            return this.spots.get(k);
        }
        return ([] : Array<tool.CPoint>);
    }

    public function getGroundY(cx: Int, cy: Int): Int {
        while (true) {
            var y1: Int = cy + 1;
            var bad: Bool = this.hasColl(cx, y1);
            if (bad) {
                break;
            }
            cy++;
        }
        return cy;
    }

    public function getCeilY(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false, ignoreFakeCeil: Null<Bool> = true): Int {
        var hasCollision: Bool;
        if (this.hasColl(cx, cy - 1)) {
            var var14: Bool;
            if (cast(ignoreOneWay, Bool)) {
                var var39: Int;
                var39 = cy - 1;
                if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                    if (this.collisions[cx + var39 * this.wid] & 8 != 0) {
                        if (this.hasColl(cx, var39 + 1)) {
                            var14 = ({ var probeY: Int = var39 - 1; cx >= 0 && cx < this.wid && probeY >= 0 && probeY < this.hei && this.collisions[cx + probeY * this.wid] & 512 != 0; });
                        } else {
                            var14 = true;
                        }
                    } else {
                        var14 = false;
                    }
                } else {
                    var14 = false;
                }
            } else {
                var14 = false;
            }
            hasCollision = !var14;
        } else {
            hasCollision = false;
        }
        var hasFakeCeil: Bool;
        if (!cast(ignoreFakeCeil, Bool)) {
            var spotBit0: Int = 32;
            var var97: Int = cx + (cy - 1) * this.wid;
            if (var97 >= this.fastSpots.length) {
                hasFakeCeil = false;
            } else {
                var var18: SpotFlags;
                var18 = this.fastSpots[var97];
                var var108: Bool;
                if (var18 != null) {
                    var var103: Int = (31 < spotBit0 ? var18.high : var18.low);
                    var108 = var103 & 1 << spotBit0 != 0;
                } else {
                    var108 = false;
                }
                hasFakeCeil = var108;
            }
        } else {
            hasFakeCeil = false;
        }
        while (!hasCollision) {
            if (hasFakeCeil) {
                break;
            }
            cy--;
            if (this.hasColl(cx, cy - 1)) {
                var var21: Bool;
                if (cast(ignoreOneWay, Bool)) {
                    var var131: Int;
                    var131 = cy - 1;
                    if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                        if (this.collisions[cx + var131 * this.wid] & 8 != 0) {
                            if (this.hasColl(cx, var131 + 1)) {
                                var21 = ({ var probeY: Int = var131 - 1; cx >= 0 && cx < this.wid && probeY >= 0 && probeY < this.hei && this.collisions[cx + probeY * this.wid] & 512 != 0; });
                            } else {
                                var21 = true;
                            }
                        } else {
                            var21 = false;
                        }
                    } else {
                        var21 = false;
                    }
                } else {
                    var21 = false;
                }
                hasCollision = !var21;
            } else {
                hasCollision = false;
            }
            if (!cast(ignoreFakeCeil, Bool)) {
                var spotBit1: Int = 32;
                var var192: Int = cx + (cy - 1) * this.wid;
                if (var192 >= this.fastSpots.length) {
                    hasFakeCeil = false;
                } else {
                    var var198: SpotFlags;
                    var198 = this.fastSpots[var192];
                    var var207: Bool;
                    if (var198 != null) {
                        var var202: Int = (31 < spotBit1 ? var198.high : var198.low);
                        var207 = var202 & 1 << spotBit1 != 0;
                    } else {
                        var207 = false;
                    }
                    hasFakeCeil = var207;
                }
            } else {
                hasFakeCeil = false;
            }
        }
        return cy;
    }

    public function toCeilY(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false): Int {
        return cy - this.getCeilY(cx, cy, ignoreOneWay, null);
    }

    public function getLeftWall(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false): Int {
        while (true) {
            var var13: Bool;
            if (this.hasColl(cx - 1, cy)) {
                if (cast(ignoreOneWay, Bool)) {
                    var var31: Int;
                    var31 = cx - 1;
                    if (cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei) {
                        if (this.collisions[var31 + cy * this.wid] & 8 != 0) {
                            if (this.hasColl(var31, cy + 1)) {
                                var13 = var31 >= 0 && var31 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var31 + (cy - 1) * this.wid] & 512 != 0;
                            } else {
                                var13 = true;
                            }
                        } else {
                            var13 = false;
                        }
                    } else {
                        var13 = false;
                    }
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
            if (!var13) {
                break;
            }
            cx--;
        }
        return cx;
    }

    public function getRightWall(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false): Int {
        while (true) {
            var var13: Bool;
            if (this.hasColl(cx + 1, cy)) {
                if (cast(ignoreOneWay, Bool)) {
                    var var31: Int;
                    var31 = cx + 1;
                    if (cx + 1 >= 0 && cx + 1 < this.wid && cy >= 0 && cy < this.hei) {
                        if (this.collisions[var31 + cy * this.wid] & 8 != 0) {
                            if (this.hasColl(var31, cy + 1)) {
                                var13 = var31 >= 0 && var31 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var31 + (cy - 1) * this.wid] & 512 != 0;
                            } else {
                                var13 = true;
                            }
                        } else {
                            var13 = false;
                        }
                    } else {
                        var13 = false;
                    }
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
            if (!var13) {
                break;
            }
            cx++;
        }
        return cx;
    }

    public function getWaterSurfaceY(cx: Int, cy: Int): Float {
        var r: Room = this.getRoomAt(cx, cy);
        for (m in r.markers) {
            if (m.kind != "Water" || cx < r.x + m.cx || cx >= r.x + m.cx + m.width || cy < r.y + m.cy || cy >= r.y + m.cy + m.height) {
                continue;
            }
            return (r.y + m.cy + m.yr) * 24.0;
        }
        return 0.0;
    }

    public function hasMarker(mk: String, cx: Int, cy: Int): Bool {
        var r: Room = this.getRoomAt(cx, cy);
        if (r == null) {
            return false;
        }
        var rx: Int = cx - r.x;
        var ry: Int = cy - r.y;
        for (m in r.markers) {
            if (m.kind == mk && rx >= m.cx && rx < m.cx + m.width && ry >= m.cy && ry < m.cy + m.height) {
                return true;
            }
        }
        return false;
    }

    public function isRoomRevealedAt(cx: Int, cy: Int): Bool {
        var r: Room = this.getRoomAt(cx, cy);
        if (r != null) {
            return r.revealed;
        }
        return true;
    }

    public function revealRoomAt(cx: Int, cy: Int): Bool {
        if (this.isRoomRevealedAt(cx, cy)) {
            return false;
        }
        var r: Room = this.getRoomAt(cx, cy);
        r.revealed = true;
        return true;
    }

    public function getRoomPlatforms(rid: Int, exclusives: Bool): Array<Platform> {
        var a: Array<Platform> = ([] : Array<Platform>);
        for (p in this.platforms) {
            var var19: Bool;
            if (exclusives) {
                var pLMap: LevelMap;
                pLMap = p.lMap;
                var pLeft: Int;
                pLeft = p.left;
                var pWalkY: Int;
                pWalkY = p.walkY;
                var var31: Int = (pLeft >= 0 && pLeft < pLMap.wid && pWalkY >= 0 && pWalkY < pLMap.hei ? pLMap.cellToRoom[pLeft + pWalkY * pLMap.wid] : -1);
                if (var31 == rid) {
                    var pLMap2: LevelMap;
                    pLMap2 = p.lMap;
                    var var38: Int;
                    var38 = p.left + p.wid - 1;
                    var pWalkY2: Int;
                    pWalkY2 = p.walkY;
                    var var47: Int = (var38 >= 0 && var38 < pLMap2.wid && pWalkY2 >= 0 && pWalkY2 < pLMap2.hei ? pLMap2.cellToRoom[var38 + pWalkY2 * pLMap2.wid] : -1);
                    var19 = var47 == rid;
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
            if (!var19 && (exclusives || !p.overlapsRoom(rid))) {
                continue;
            }
            a.push(p);
        }
        return a;
    }

    public function countRoomPlatforms(rid: Int, exclusives: Bool): Int {
        var n: Int = 0;
        for (p in this.platforms) {
            var var18: Bool;
            if (exclusives) {
                var pLMap: LevelMap;
                pLMap = p.lMap;
                var pLeft: Int;
                pLeft = p.left;
                var pWalkY: Int;
                pWalkY = p.walkY;
                var var28: Int = (pLeft >= 0 && pLeft < pLMap.wid && pWalkY >= 0 && pWalkY < pLMap.hei ? pLMap.cellToRoom[pLeft + pWalkY * pLMap.wid] : -1);
                if (var28 == rid) {
                    var pLMap2: LevelMap;
                    pLMap2 = p.lMap;
                    var var35: Int;
                    var35 = p.left + p.wid - 1;
                    var pWalkY2: Int;
                    pWalkY2 = p.walkY;
                    var var44: Int = (var35 >= 0 && var35 < pLMap2.wid && pWalkY2 >= 0 && pWalkY2 < pLMap2.hei ? pLMap2.cellToRoom[var35 + pWalkY2 * pLMap2.wid] : -1);
                    var18 = var44 == rid;
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
            if (!var18 && (exclusives || !p.overlapsRoom(rid))) {
                continue;
            }
            n++;
        }
        return n;
    }

    public function initPlatformOccupation(): Void {
		for (r in this.rooms) {
			if (r == null) {
				continue;
			}
			for (m in (cast r.markers : Array<Marker>)) {
				if ((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist != null) {
					for (dx in -cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int)...m.width + cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int)) {
						for (dy in -cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int)...m.height + cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int)) {
							this.addPlatformOccupation(m.cx + r.x + dx, m.cy + r.y + dy, 0);
						}
					}
				}
			}
		}
	}

    public function addPlatformOccupation(cx: Int, cy: Int, dist: Null<Int> = 1): Void {
        if (cast(dist, Int) < 0) {
            return;
        }
        var pf: Platform = this.platformGrid[cx + cy * this.wid];
        if (pf != null) {
            pf.addOccupation(cx, dist);
        } else {
            var left: Platform = this.platformGrid[cx - 1 + cy * this.wid];
            if (left != null) {
                left.addOccupation(cx - 1, cast(dist, Int) - 1);
            }
            var right: Platform = this.platformGrid[cx + 1 + cy * this.wid];
            if (right != null) {
                right.addOccupation(cx + 1, cast(dist, Int) - 1);
            }
        }
    }

    public function parsePlatform(cx: Int, cy: Int): Platform {
        var wid: Int = 1;
        while (true) {
            var var6: Int = cx + wid;
            var var38: Bool = (cx + wid >= 0 && cx + wid < this.wid && cy >= 0 && cy < this.hei ? this.collisions[var6 + cy * this.wid] & 257 == 1 : true);
            var var127: Bool;
            if (var38) {
                var var39: Int = cx + wid;
                var var41: Int = cy - 1;
                var var56: Bool = var39 >= 0 && var39 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var39 + var41 * this.wid] & 512 != 0;
                var var14: Bool = var39 >= 0 && var39 < this.wid && var41 + 1 >= 0 && var41 + 1 < this.hei && this.collisions[var39 + (var41 + 1) * this.wid] & 8 != 0;
                var var17: Bool;
                if (var56) {
                    if (this.collisions[var39 + var41 * this.wid] & 1024 != 0) {
                        var17 = var39 - 1 >= 0 && var39 - 1 < this.wid && var41 >= 0 && var41 < this.hei && this.collisions[var39 - 1 + var41 * this.wid] & 8 != 0;
                    } else {
                        var17 = var39 + 1 >= 0 && var39 + 1 < this.wid && var41 >= 0 && var41 < this.hei && this.collisions[var39 + 1 + var41 * this.wid] & 8 != 0;
                    }
                } else {
                    var17 = false;
                }
                var127 = var56 && (var14 || var17);
            } else {
                var127 = true;
            }
            var var148: Bool;
            if (var127) {
                var var129: Int = cx + wid;
                var148 = this.hasCollEq(var129, cy + 1, 257, 1);
            } else {
                var148 = false;
            }
            var var164: Bool;
            if (var148) {
                var var153: Int = cx + wid + cy * this.wid;
                var var16: Bool;
                if (var153 >= this.fastSpots.length) {
                    var16 = false;
                } else {
                    var var21: SpotFlags;
                    var21 = this.fastSpots[var153];
                    var spotK12: Int = 3;
                    if (var21 != null && (spotK12 > 31 ? var21.high : var21.low) & 1 << spotK12 != 0) { var16 = true; } else { var16 = false; }
                }
                var164 = !var16;
            } else {
                var164 = false;
            }
            if (!var164) {
                break;
            }
            wid++;
        }
        var pf: Platform = new Platform(this, cx, cy, wid);
        var r: Room = this.getRoomAt(cx, cy);
        if (r != null) {
            r.addPlatform(pf);
        }
        var var173: Int = pf.left + pf.wid - 1 + 1;
        for (cx2 in pf.left...var173) {
            var var178: Int;
            var178 = cx2 + pf.walkY * this.wid;
            var var181: Bool;
            if (var178 >= this.fastSpots.length) {
                var181 = false;
            } else {
                var var184: SpotFlags;
                var184 = this.fastSpots[var178];
                var spotK13: Int = 5;
                if (var184 != null && (spotK13 > 31 ? var184.high : var184.low) & 1 << spotK13 != 0) { var181 = true; } else { var181 = false; }
            }
            if (var181) {
                pf.addOccupation(cx2, null);
            }
        }
        return pf;
    }

    public function buildBlurredCols(): Void {
        var hei2: Int;
        var reduce: Int = 1;
        var p: hxd.Pixels = hxd.Pixels.alloc(this.wid, this.hei, h3d.mat.Texture.nativeFormat);
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            hei2 = this.hei;
            for (cy in 0...hei2) {
                p.setPixel(cx, cy, (this.hasColl(cx, cy) ? -1 : -16777216));
            }
        }
        var tsrc: h3d.mat.Texture = h3d.mat.Texture.fromPixels(p, null);
        var trdx: h3d.mat.Texture = new h3d.mat.Texture(this.wid >> reduce, this.hei >> reduce, [h3d.mat.TextureFlags.Target], null, null);
        var tout: h3d.mat.Texture = new h3d.mat.Texture(this.wid, this.hei, [h3d.mat.TextureFlags.Target], null, null);
        h3d.pass.Copy.run(tsrc, trdx, null, null);
        var blur: h3d.pass.Blur = new h3d.pass.Blur(cast 4, cast 1, cast 0, cast 1);
        blur.apply(Boot.ME.s2d.ctx, trdx, tout);
        Boot.ME.s2d.ctx.engine.clear(0, null, null);
        var v: Array<Int> = tout.capturePixels().toVector();
        var var96: Int = this.wid * this.hei;
        var var49: Array<Float> = ([] : Array<Float>);
        if (var96 > 0) {
            var49[var96 - 1] = cast(null, Float);
        }
        var out: Array<Float> = var49;
        var vLength: Int = v.length;
        for (i in 0...vLength) {
            out[i] = (v[i] & 255) / 256.0;
        }
        tsrc.dispose();
        trdx.dispose();
        tout.dispose();
        this.blurredCols = out;
    }

    public function listWalls(minHeight: Int, visibleCheck: Bool = true): Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }> {
        var r: Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }>);
        var curL: { var cx: Int; var cy: Int; var dir: Int; var h: Int; } = null;
        var curR: { var cx: Int; var cy: Int; var dir: Int; var h: Int; } = null;
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            var hei2: Int;
            hei2 = this.hei;
            for (cy in 0...hei2) {
                var hasCol: Bool;
                if (visibleCheck) {
                    hasCol = this.hasCollEq(cx, cy, 225, 1);
                } else {
                    hasCol = this.hasColl(cx, cy);
                }
                var var71: Bool;
                if (hasCol && visibleCheck) {
                    var71 = !(this.hasCollEq(cx - 1, cy, 225, 1));
                } else {
                    var71 = !(this.hasColl(cx - 1, cy));
                }
                if (var71) {
                    if (curL == null) {
                        curL = { cx: cx, cy: cy, h: 1, dir: -1 };
                    } else {
                        curL.h++;
                    }
                } else {
                    if (curL != null) {
                        if (curL.h >= minHeight) {
                            r.push(curL);
                        }
                        curL = null;
                    }
                }
                var var116: Bool;
                if (hasCol && visibleCheck) {
                    var116 = !(this.hasCollEq(cx + 1, cy, 225, 1));
                } else {
                    var116 = !(this.hasColl(cx + 1, cy));
                }
                if (var116) {
                    if (curR == null) {
                        curR = { cx: cx, cy: cy, h: 1, dir: 1 };
                    } else {
                        curR.h++;
                    }
                } else {
                    if (curR != null) {
                        if (curR.h >= minHeight) {
                            r.push(curR);
                        }
                        curR = null;
                    }
                }
            }
        }
        if (curL != null && curL.h >= minHeight) {
            r.push(curL);
        }
        if (curR != null && curR.h >= minHeight) {
            r.push(curR);
        }
        return r;
    }

    public function listDecoPlatforms(minWidth: Int, req: Int = 512, excl: Int = 2, split: Int = 0, invalidate: Int = 0): Array<DecoPlatform> {
        var r: Array<DecoPlatform> = ([] : Array<DecoPlatform>);
        var mask: Int = req | excl;
        var hei2: Int = this.hei;
        for (cy in 0...hei2) {
            var sx: Int;
            sx = -1;
            var all: Int;
            all = 0;
            var curSplit: Int;
            curSplit = 0;
            var wid2: Int;
            wid2 = this.wid;
            for (cx in 0...wid2) {
                var f: Int;
                f = this.decoGrid[cx + cy * this.wid];
                if (f & mask == req) {
                    if (f & split != curSplit && sx > -1) {
                        var var38: Int;
                        var38 = cx - sx;
                        if (cx - sx >= minWidth && all & invalidate == 0) {
                            r.push(new DecoPlatform(sx, cy, var38, all));
                        }
                        sx = -1;
                        all = 0;
                    }
                    if (sx < 0) {
                        sx = cx;
                        curSplit = f & split;
                    }
                    all = all | f;
                } else {
                    if (sx > -1) {
                        var var47: Int;
                        var47 = cx - sx;
                        if (cx - sx >= minWidth && all & invalidate == 0) {
                            r.push(new DecoPlatform(sx, cy, var47, all));
                        }
                        sx = -1;
                        all = 0;
                    }
                }
            }
            if (sx > -1) {
                var var56: Int;
                var56 = this.wid - sx;
                if (var56 >= minWidth && all & invalidate == 0) {
                    r.push(new DecoPlatform(sx, cy, var56, all));
                }
                sx = -1;
                all = 0;
            }
        }
        return r;
    }

    public function listWallTransitions(innerSel: Selector, outerSel: Selector, borderSel: Selector, upInnerSel: Selector, upOuterSel: Selector): Array<DecoTransition> {
        var result: Array<DecoTransition> = ([] : Array<DecoTransition>);
        var leftTransitions: Array<DecoTransition> = ([] : Array<DecoTransition>);
        var rightTransitions: Array<DecoTransition> = ([] : Array<DecoTransition>);
        var segs: Array<Segment> = this.parser.getTransitionSegments(3, innerSel, outerSel);
        var s: Segment = null;
        var topSize: Int;
        var botSize: Int;
        var size: Int;
        for (s_it in segs) {
            s = s_it;
            topSize = this.parser.scanTransition(s.a.x, s.a.y, 1, borderSel, innerSel);
            botSize = this.parser.scanTransition(s.a.x, s.b.y, 1, innerSel, borderSel);
            if (topSize < botSize) {
                size = topSize;
            } else {
                size = botSize;
            }
            var aX: Int;
            aX = s.a.x;
            var var57: Int;
            var57 = s.b.y - 1;
            var var64: Int = (aX >= 0 && aX < this.wid && var57 >= 0 && var57 < this.hei ? this.decoGrid[aX + var57 * this.wid] : 0);
            if (var64 & 131072 != 0 && size > 1) {
                size = 1;
            }
            if (size > 0) {
                var t: DecoTransition;
                t = new DecoTransition(s.a.x, s.a.y, size, s.b.y - s.a.y, Direction.Right);
                result.push(t);
                leftTransitions.push(t);
            }
        }
        segs = this.parser.getTransitionSegments(1, innerSel, outerSel);
        var s: Segment = null;
        for (s_it in segs) {
            s = s_it;
            topSize = this.parser.scanTransition(s.a.x - 1, s.a.y, 3, borderSel, innerSel);
            botSize = this.parser.scanTransition(s.a.x - 1, s.b.y, 3, innerSel, borderSel);
            if (topSize < botSize) {
                size = topSize;
            } else {
                size = botSize;
            }
            var var108: Int;
            var108 = s.a.x - 1;
            var var112: Int;
            var112 = s.b.y - 1;
            var var122: Int = (var108 >= 0 && var108 < this.wid && var112 >= 0 && var112 < this.hei ? this.decoGrid[var108 + var112 * this.wid] : 0);
            if (var122 & 131072 != 0 && size > 1) {
                size = 1;
            }
            if (size > 0) {
                var t1: DecoTransition;
                t1 = new DecoTransition(s.a.x - size, s.a.y, size, s.b.y - s.a.y, Direction.Left);
                result.push(t1);
                rightTransitions.push(t1);
            }
        }
        segs = this.parser.getTransitionSegments(2, innerSel, outerSel);
        var s: Segment = null;
        var leftSize: Int;
        var rightSize: Int;
        for (s_it in segs) {
            s = s_it;
            leftSize = this.parser.scanTransition(s.a.x, s.a.y - 1, 0, borderSel, innerSel);
            rightSize = this.parser.scanTransition(s.b.x, s.a.y - 1, 0, innerSel, borderSel);
            if (leftSize < rightSize) {
                size = leftSize;
            } else {
                size = rightSize;
            }
            if (size > 0) {
                result.push(new DecoTransition(s.a.x, s.a.y - size, s.b.x - s.a.x, size, Direction.Up));
            }
        }
        segs = this.parser.getTransitionSegments(0, upInnerSel, upOuterSel);
        for (s in segs) {
            leftSize = this.parser.scanTransition(s.a.x, s.a.y, 2, borderSel, upInnerSel);
            rightSize = this.parser.scanTransition(s.b.x, s.a.y, 2, upInnerSel, borderSel);
            if (leftSize < rightSize) {
                size = leftSize;
            } else {
                size = rightSize;
            }
            if (size > 0) {
                result.push(new DecoTransition(s.a.x, s.a.y, s.b.x - s.a.x, size, Direction.Down));
            }
        }
        for (lt in leftTransitions) {
            for (rt in rightTransitions) {
                if (rt.xmin >= lt.xmin && rt.xmin < lt.xmax) {
                    var ltXmin: Int;
                    ltXmin = lt.xmin;
                    var var232: Int;
                    var232 = rt.xmax - rt.xmin >> 1;
                    rt.xmin = lt.xmax = ltXmin + var232;
                }
            }
        }
        return result;
    }

    public function maxHist(stack: CustomStack, row: Array<Int>, rect: h2d.col.Bounds): Int {
        var maxArea: Int = 0;
        var i: Int = 0;
        while (i < row.length) {
            if (stack.length == 0 || row[stack.v[stack.length - 1]] <= row[i]) {
                var var38: Int = i;
                i++;
                if (stack.length + 1 > stack.v.length) {
                    var var48: Int = stack.v.length * 3 >> 1;
                    var var53: Array<Int> = ([] : Array<Int>);
                    if (var48 > 0) {
                        var53[var48 - 1] = cast(null, Int);
                    }
                    (cast var53 : hl.types.ArrayBase).blit(0, cast stack.v, 0, stack.length);
                    stack.v = var53;
                }
                stack.v[stack.length++] = var38;
            } else {
                stack.length--;
                var var81: Int = row[stack.v[stack.length]];
                var var85: Int = 0;
                var var86: Int = i;
                if (stack.length != 0) {
                    var var99: Int = stack.v[stack.length - 1] + 1;
                    var85 = var99;
                    var86 = i - var99;
                }
                var varArea: Int = var81 * var86;
                if (maxArea < varArea) {
                    maxArea = varArea;
                    var var18: Float = -var81 + 1;
                    rect.xMin = var85;
                    rect.yMin = var18;
                    rect.xMax = (var85 : Float) + var86;
                    rect.yMax = var18 + var81;
                }
            }
        }
        while (stack.length != 0) {
            stack.length--;
            var var120: Int = row[stack.v[stack.length]];
            var var124: Int = 0;
            var var125: Int = i;
            if (stack.length != 0) {
                var var138: Int = stack.v[stack.length - 1] + 1;
                var124 = var138;
                var125 = i - var138;
            }
            var varArea2: Int = var120 * var125;
            if (maxArea < varArea2) {
                maxArea = varArea2;
                var var144: Float = -var120 + 1;
                rect.xMin = var124;
                rect.yMin = var144;
                rect.xMax = (var124 : Float) + var125;
                rect.yMax = var144 + var120;
            }
        }
        return maxArea;
    }

    public function findBiggestRect(req: Int, excl: Int, tmpStack: CustomStack, tmpRow: Array<Int>, maxRect: h2d.col.Bounds): Int {
        var mask: Int = req | excl;
        var maxArea: Int = 0;
        var tmpRect: h2d.col.Bounds = new h2d.col.Bounds();
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            tmpRow[cx] = 0;
        }
        var hei2: Int = this.hei;
        for (cy in 0...hei2) {
            var wid3: Int;
            wid3 = this.wid;
            for (cx in 0...wid3) {
                var var34: Int = (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei ? this.decoGrid[cx + cy * this.wid] : 0);
                if (var34 & mask == req) {
                    var varrmw0: Int;
                    varrmw0 = tmpRow[cx];
                    tmpRow[cx] = varrmw0 + 1;
                } else {
                    tmpRow[cx] = 0;
                }
            }
            var area: Int;
            area = this.maxHist(tmpStack, tmpRow, tmpRect);
            if (maxArea < area) {
                maxArea = area;
                maxRect.load(tmpRect);
                maxRect.xMin += 0.0;
                maxRect.xMax += 0.0;
                maxRect.yMin += cy;
                maxRect.yMax += cy;
            }
        }
        return maxArea;
    }

    public function listDecoZones(req: Int, minArea: Int, excl: Int = 2): Array<DecoZone> {
        for (var8 in 0...this.hei) {
            for (var11 in 0...this.wid) {
                var flags: Int = (var11 >= 0 && var11 < this.wid && var8 >= 0 && var8 < this.hei ? this.decoGrid[var11 + var8 * this.wid] : 0);
                flags &= ~1;
            }
        }
        excl = excl | 1;
        var result: Array<DecoZone> = ([] : Array<DecoZone>);
        var tmpStack: CustomStack = new CustomStack();
        var rowLen: Int = this.wid;
        var var63: Array<Int> = ([] : Array<Int>);
        if (rowLen > 0) {
            var63[rowLen - 1] = cast(null, Int);
        }
        var tmpRow: Array<Int> = var63;
        while (true) {
            var maxRect: h2d.col.Bounds = new h2d.col.Bounds();
            var maxArea: Int = this.findBiggestRect(req, excl, tmpStack, tmpRow, maxRect);
            if (maxArea < minArea) {
                break;
            }
            var cx: Int = Std.int(maxRect.xMin);
            var cy: Int = Std.int(maxRect.yMin);
            var cw: Int = Std.int(maxRect.xMax - maxRect.xMin);
            var ch: Int = Std.int(maxRect.yMax - maxRect.yMin);
            var var31: DecoFlag = DecoFlag.Tmp;
            for (var77 in 0...ch) {
                for (var34 in 0...cw) {
                    var var79: Int;
                    var79 = cx + var34 + (cy + var77) * this.wid;
                    var grid: Array<Int> = this.decoGrid;
                    var bit: Int = 1 << Type.enumIndex(var31);
                    var merged: Int = grid[var79] | bit;
                    grid[var79] = merged;
                }
            }
            var z: DecoZone = new DecoZone(null, null, null, null);
            z.xmin = cx;
            z.ymin = cy;
            z.xmax = cx + cw;
            z.ymax = cy + ch;
            result.push(z);
            if ((result.length : Int) % 15 == 0) {
                Boot.tryRender();
            }
        }
        for (r in result) {
            r.init(this);
        }
        return result;
    }

    public function getCollisionPolygons(): Array<Polygon> {
        var parser: Parser = new Parser(this.collisions, this.wid, this.hei);
        var mask: Int = 253;
        return parser.getCollisionPolygons(new Selector(1, mask, Compare.Equal, null, null));
    }

    public function getCLID(): Int {
        return LevelMap.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var fastSpots2: Array<SpotFlags> = cast this.fastSpots;
        if (fastSpots2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var33: Int = fastSpots2.length + 1;
            if (var33 >= 0 && var33 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var33;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var33);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in fastSpots2) {
                __ctx.addKnownRef(var11);
            }
        }
        var collisions2: Array<Int> = this.collisions;
        if (collisions2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var var77: Int = collisions2.length + 1;
            if (var77 >= 0 && var77 < 128) {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var77;
            } else {
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out8.b);
                var pos7: Int;
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var77);
                @:privateAccess out9.pos += 4;
            }
            for (var111 in collisions2) {
                if (var111 >= 0 && var111 < 128) {
                    var out10: haxe.io.BytesBuffer;
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    var b8: hl.Bytes;
                    b8 = (@:privateAccess out10.b);
                    var pos8: Int;
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = var111;
                } else {
                    var out11: haxe.io.BytesBuffer;
                    out11 = __ctx.out;
                    if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                        (@:privateAccess out11.__expand(0));
                    }
                    var b9: hl.Bytes;
                    b9 = (@:privateAccess out11.b);
                    var pos9: Int;
                    pos9 = (@:privateAccess out11.pos);
                    @:privateAccess out11.pos = pos9 + 1;
                    b9[pos9] = 128;
                    var out12: haxe.io.BytesBuffer;
                    out12 = __ctx.out;
                    var pos10: Int;
                    pos10 = (@:privateAccess out12.pos);
                    if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                        (@:privateAccess out12.__expand(0));
                    }
                    var b10: hl.Bytes;
                    b10 = (@:privateAccess out12.b);
                    var pos11: Int;
                    pos11 = (@:privateAccess out12.pos);
                    b10.setI32((@:privateAccess out12.pos), var111);
                    var pos12: Int;
                    pos12 = (@:privateAccess out12.pos);
                    @:privateAccess out12.pos += 4;
                }
            }
        }
        var groundYr2: Array<Float> = this.groundYr;
        if (groundYr2 == null) {
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                (@:privateAccess out13.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out13.b);
            var pos13: Int = (@:privateAccess out13.pos);
            @:privateAccess out13.pos = pos13 + 1;
            b11[pos13] = 0;
        } else {
            var var154: Int = groundYr2.length + 1;
            if (var154 >= 0 && var154 < 128) {
                var out14: haxe.io.BytesBuffer;
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                var b12: hl.Bytes;
                b12 = (@:privateAccess out14.b);
                var pos14: Int;
                pos14 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos14 + 1;
                b12[pos14] = var154;
            } else {
                var out15: haxe.io.BytesBuffer;
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                var b13: hl.Bytes;
                b13 = (@:privateAccess out15.b);
                var pos15: Int;
                pos15 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos15 + 1;
                b13[pos15] = 128;
                var out16: haxe.io.BytesBuffer;
                out16 = __ctx.out;
                if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                    (@:privateAccess out16.__expand(0));
                }
                (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), var154);
                @:privateAccess out16.pos += 4;
            }
            for (var19 in groundYr2) {
                var out17: haxe.io.BytesBuffer;
                out17 = __ctx.out;
                var pos16: Int;
                pos16 = (@:privateAccess out17.pos);
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                var pos17: Int;
                pos17 = (@:privateAccess out17.pos);
                if ((@:privateAccess out17.pos) & 3 == 0) {
                    (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), var19);
                } else {
                    var bytesAlignBuffer: hl.Bytes;
                    bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    bytesAlignBuffer.setF32(0, var19);
                    ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                var pos18: Int;
                pos18 = (@:privateAccess out17.pos);
                @:privateAccess out17.pos += 4;
            }
        }
        var rooms2: Array<Room> = cast this.rooms;
        if (rooms2 == null) {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out18.b);
            var pos19: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos19 + 1;
            b14[pos19] = 0;
        } else {
            var var226: Int = rooms2.length + 1;
            if (var226 >= 0 && var226 < 128) {
                var out19: haxe.io.BytesBuffer;
                out19 = __ctx.out;
                if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                    (@:privateAccess out19.__expand(0));
                }
                var b15: hl.Bytes;
                b15 = (@:privateAccess out19.b);
                var pos20: Int;
                pos20 = (@:privateAccess out19.pos);
                @:privateAccess out19.pos = pos20 + 1;
                b15[pos20] = var226;
            } else {
                var out20: haxe.io.BytesBuffer;
                out20 = __ctx.out;
                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                    (@:privateAccess out20.__expand(0));
                }
                var b16: hl.Bytes;
                b16 = (@:privateAccess out20.b);
                var pos21: Int;
                pos21 = (@:privateAccess out20.pos);
                @:privateAccess out20.pos = pos21 + 1;
                b16[pos21] = 128;
                var out21: haxe.io.BytesBuffer;
                out21 = __ctx.out;
                if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                    (@:privateAccess out21.__expand(0));
                }
                (@:privateAccess out21.b).setI32((@:privateAccess out21.pos), var226);
                @:privateAccess out21.pos += 4;
            }
            for (var22 in rooms2) {
                __ctx.addKnownRef(var22);
            }
        }
        var wid2: Int = this.wid;
        if (wid2 >= 0 && wid2 < 128) {
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.pos) == (@:privateAccess out22.size)) {
                (@:privateAccess out22.__expand(0));
            }
            var b17: hl.Bytes = (@:privateAccess out22.b);
            var pos22: Int = (@:privateAccess out22.pos);
            @:privateAccess out22.pos = pos22 + 1;
            b17[pos22] = wid2;
        } else {
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b18: hl.Bytes = (@:privateAccess out23.b);
            var pos23: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos23 + 1;
            b18[pos23] = 128;
            var out24: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
                (@:privateAccess out24.__expand(0));
            }
            (@:privateAccess out24.b).setI32((@:privateAccess out24.pos), wid2);
            @:privateAccess out24.pos += 4;
        }
        var hei2: Int = this.hei;
        if (hei2 >= 0 && hei2 < 128) {
            var out25: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                (@:privateAccess out25.__expand(0));
            }
            var b19: hl.Bytes = (@:privateAccess out25.b);
            var pos24: Int = (@:privateAccess out25.pos);
            @:privateAccess out25.pos = pos24 + 1;
            b19[pos24] = hei2;
        } else {
            var out26: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                (@:privateAccess out26.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out26.b);
            var pos25: Int = (@:privateAccess out26.pos);
            @:privateAccess out26.pos = pos25 + 1;
            b20[pos25] = 128;
            var out27: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                (@:privateAccess out27.__expand(0));
            }
            (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), hei2);
            @:privateAccess out27.pos += 4;
        }
        var id2: String = this.id;
        if (id2 == null) {
            var out28: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                (@:privateAccess out28.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out28.b);
            var pos26: Int = (@:privateAccess out28.pos);
            @:privateAccess out28.pos = pos26 + 1;
            b21[pos26] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(id2, null);
            var var336: Int = ofString2.length + 1;
            if (var336 >= 0 && var336 < 128) {
                var out29: haxe.io.BytesBuffer;
                out29 = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                var b22: hl.Bytes;
                b22 = (@:privateAccess out29.b);
                var pos27: Int;
                pos27 = (@:privateAccess out29.pos);
                @:privateAccess out29.pos = pos27 + 1;
                b22[pos27] = var336;
            } else {
                var out30: haxe.io.BytesBuffer;
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                var b23: hl.Bytes;
                b23 = (@:privateAccess out30.b);
                var pos28: Int;
                pos28 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos28 + 1;
                b23[pos28] = 128;
                var out31: haxe.io.BytesBuffer;
                out31 = __ctx.out;
                if ((@:privateAccess out31.size) < (@:privateAccess out31.pos) + 4) {
                    (@:privateAccess out31.__expand(0));
                }
                (@:privateAccess out31.b).setI32((@:privateAccess out31.pos), var336);
                @:privateAccess out31.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var v: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; } = this.viewportRect;
        var fbits: Int;
        if (v == null) {
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                (@:privateAccess out32.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out32.b);
            var pos29: Int = (@:privateAccess out32.pos);
            @:privateAccess out32.pos = pos29 + 1;
            b24[pos29] = 0;
        } else {
            fbits = 0;
            var var381: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out33: haxe.io.BytesBuffer;
                out33 = __ctx.out;
                if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                    (@:privateAccess out33.__expand(0));
                }
                var b25: hl.Bytes;
                b25 = (@:privateAccess out33.b);
                var pos30: Int;
                pos30 = (@:privateAccess out33.pos);
                @:privateAccess out33.pos = pos30 + 1;
                b25[pos30] = var381;
            } else {
                var out34: haxe.io.BytesBuffer;
                out34 = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                var b26: hl.Bytes;
                b26 = (@:privateAccess out34.b);
                var pos31: Int;
                pos31 = (@:privateAccess out34.pos);
                @:privateAccess out34.pos = pos31 + 1;
                b26[pos31] = 128;
                var out35: haxe.io.BytesBuffer;
                out35 = __ctx.out;
                if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                    (@:privateAccess out35.__expand(0));
                }
                (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), var381);
                @:privateAccess out35.pos += 4;
            }
            var vXMax: Int = v.xMax;
            if (vXMax >= 0 && vXMax < 128) {
                var out36: haxe.io.BytesBuffer;
                out36 = __ctx.out;
                if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                    (@:privateAccess out36.__expand(0));
                }
                var b27: hl.Bytes;
                b27 = (@:privateAccess out36.b);
                var pos32: Int;
                pos32 = (@:privateAccess out36.pos);
                @:privateAccess out36.pos = pos32 + 1;
                b27[pos32] = vXMax;
            } else {
                var out37: haxe.io.BytesBuffer;
                out37 = __ctx.out;
                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                    (@:privateAccess out37.__expand(0));
                }
                var b28: hl.Bytes;
                b28 = (@:privateAccess out37.b);
                var pos33: Int;
                pos33 = (@:privateAccess out37.pos);
                @:privateAccess out37.pos = pos33 + 1;
                b28[pos33] = 128;
                var out38: haxe.io.BytesBuffer;
                out38 = __ctx.out;
                if ((@:privateAccess out38.size) < (@:privateAccess out38.pos) + 4) {
                    (@:privateAccess out38.__expand(0));
                }
                (@:privateAccess out38.b).setI32((@:privateAccess out38.pos), vXMax);
                @:privateAccess out38.pos += 4;
            }
            var vXMin: Int = v.xMin;
            if (vXMin >= 0 && vXMin < 128) {
                var out39: haxe.io.BytesBuffer;
                out39 = __ctx.out;
                if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                    (@:privateAccess out39.__expand(0));
                }
                var b29: hl.Bytes;
                b29 = (@:privateAccess out39.b);
                var pos34: Int;
                pos34 = (@:privateAccess out39.pos);
                @:privateAccess out39.pos = pos34 + 1;
                b29[pos34] = vXMin;
            } else {
                var out40: haxe.io.BytesBuffer;
                out40 = __ctx.out;
                if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                    (@:privateAccess out40.__expand(0));
                }
                var b30: hl.Bytes;
                b30 = (@:privateAccess out40.b);
                var pos35: Int;
                pos35 = (@:privateAccess out40.pos);
                @:privateAccess out40.pos = pos35 + 1;
                b30[pos35] = 128;
                var out41: haxe.io.BytesBuffer;
                out41 = __ctx.out;
                if ((@:privateAccess out41.size) < (@:privateAccess out41.pos) + 4) {
                    (@:privateAccess out41.__expand(0));
                }
                (@:privateAccess out41.b).setI32((@:privateAccess out41.pos), vXMin);
                @:privateAccess out41.pos += 4;
            }
            var vYMax: Int = v.yMax;
            if (vYMax >= 0 && vYMax < 128) {
                var out42: haxe.io.BytesBuffer;
                out42 = __ctx.out;
                if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                    (@:privateAccess out42.__expand(0));
                }
                var b31: hl.Bytes;
                b31 = (@:privateAccess out42.b);
                var pos36: Int;
                pos36 = (@:privateAccess out42.pos);
                @:privateAccess out42.pos = pos36 + 1;
                b31[pos36] = vYMax;
            } else {
                var out43: haxe.io.BytesBuffer;
                out43 = __ctx.out;
                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                var b32: hl.Bytes;
                b32 = (@:privateAccess out43.b);
                var pos37: Int;
                pos37 = (@:privateAccess out43.pos);
                @:privateAccess out43.pos = pos37 + 1;
                b32[pos37] = 128;
                var out44: haxe.io.BytesBuffer;
                out44 = __ctx.out;
                if ((@:privateAccess out44.size) < (@:privateAccess out44.pos) + 4) {
                    (@:privateAccess out44.__expand(0));
                }
                (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), vYMax);
                @:privateAccess out44.pos += 4;
            }
            var vYMin: Int = v.yMin;
            if (vYMin >= 0 && vYMin < 128) {
                var out45: haxe.io.BytesBuffer;
                out45 = __ctx.out;
                if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                    (@:privateAccess out45.__expand(0));
                }
                var b33: hl.Bytes;
                b33 = (@:privateAccess out45.b);
                var pos38: Int;
                pos38 = (@:privateAccess out45.pos);
                @:privateAccess out45.pos = pos38 + 1;
                b33[pos38] = vYMin;
            } else {
                var out46: haxe.io.BytesBuffer;
                out46 = __ctx.out;
                if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                    (@:privateAccess out46.__expand(0));
                }
                var b34: hl.Bytes;
                b34 = (@:privateAccess out46.b);
                var pos39: Int;
                pos39 = (@:privateAccess out46.pos);
                @:privateAccess out46.pos = pos39 + 1;
                b34[pos39] = 128;
                var out47: haxe.io.BytesBuffer;
                out47 = __ctx.out;
                if ((@:privateAccess out47.size) < (@:privateAccess out47.pos) + 4) {
                    (@:privateAccess out47.__expand(0));
                }
                (@:privateAccess out47.b).setI32((@:privateAccess out47.pos), vYMin);
                @:privateAccess out47.pos += 4;
            }
        }
        v = this.dynamicViewportRect;
        if (v == null) {
            var out48: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
                (@:privateAccess out48.__expand(0));
            }
            var b35: hl.Bytes = (@:privateAccess out48.b);
            var pos40: Int = (@:privateAccess out48.pos);
            @:privateAccess out48.pos = pos40 + 1;
            b35[pos40] = 0;
        } else {
            fbits = 0;
            var var546: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out49: haxe.io.BytesBuffer;
                out49 = __ctx.out;
                if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                    (@:privateAccess out49.__expand(0));
                }
                var b36: hl.Bytes;
                b36 = (@:privateAccess out49.b);
                var pos41: Int;
                pos41 = (@:privateAccess out49.pos);
                @:privateAccess out49.pos = pos41 + 1;
                b36[pos41] = var546;
            } else {
                var out50: haxe.io.BytesBuffer;
                out50 = __ctx.out;
                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                    (@:privateAccess out50.__expand(0));
                }
                var b37: hl.Bytes;
                b37 = (@:privateAccess out50.b);
                var pos42: Int;
                pos42 = (@:privateAccess out50.pos);
                @:privateAccess out50.pos = pos42 + 1;
                b37[pos42] = 128;
                var out51: haxe.io.BytesBuffer;
                out51 = __ctx.out;
                if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                    (@:privateAccess out51.__expand(0));
                }
                (@:privateAccess out51.b).setI32((@:privateAccess out51.pos), var546);
                @:privateAccess out51.pos += 4;
            }
            var vXMax2: Int = v.xMax;
            if (vXMax2 >= 0 && vXMax2 < 128) {
                var out52: haxe.io.BytesBuffer;
                out52 = __ctx.out;
                if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                    (@:privateAccess out52.__expand(0));
                }
                var b38: hl.Bytes;
                b38 = (@:privateAccess out52.b);
                var pos43: Int;
                pos43 = (@:privateAccess out52.pos);
                @:privateAccess out52.pos = pos43 + 1;
                b38[pos43] = vXMax2;
            } else {
                var out53: haxe.io.BytesBuffer;
                out53 = __ctx.out;
                if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                    (@:privateAccess out53.__expand(0));
                }
                var b39: hl.Bytes;
                b39 = (@:privateAccess out53.b);
                var pos44: Int;
                pos44 = (@:privateAccess out53.pos);
                @:privateAccess out53.pos = pos44 + 1;
                b39[pos44] = 128;
                var out54: haxe.io.BytesBuffer;
                out54 = __ctx.out;
                if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                    (@:privateAccess out54.__expand(0));
                }
                (@:privateAccess out54.b).setI32((@:privateAccess out54.pos), vXMax2);
                @:privateAccess out54.pos += 4;
            }
            var vXMin2: Int = v.xMin;
            if (vXMin2 >= 0 && vXMin2 < 128) {
                var out55: haxe.io.BytesBuffer;
                out55 = __ctx.out;
                if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                    (@:privateAccess out55.__expand(0));
                }
                var b40: hl.Bytes;
                b40 = (@:privateAccess out55.b);
                var pos45: Int;
                pos45 = (@:privateAccess out55.pos);
                @:privateAccess out55.pos = pos45 + 1;
                b40[pos45] = vXMin2;
            } else {
                var out56: haxe.io.BytesBuffer;
                out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                var b41: hl.Bytes;
                b41 = (@:privateAccess out56.b);
                var pos46: Int;
                pos46 = (@:privateAccess out56.pos);
                @:privateAccess out56.pos = pos46 + 1;
                b41[pos46] = 128;
                var out57: haxe.io.BytesBuffer;
                out57 = __ctx.out;
                if ((@:privateAccess out57.size) < (@:privateAccess out57.pos) + 4) {
                    (@:privateAccess out57.__expand(0));
                }
                (@:privateAccess out57.b).setI32((@:privateAccess out57.pos), vXMin2);
                @:privateAccess out57.pos += 4;
            }
            var vYMax2: Int = v.yMax;
            if (vYMax2 >= 0 && vYMax2 < 128) {
                var out58: haxe.io.BytesBuffer;
                out58 = __ctx.out;
                if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                    (@:privateAccess out58.__expand(0));
                }
                var b42: hl.Bytes;
                b42 = (@:privateAccess out58.b);
                var pos47: Int;
                pos47 = (@:privateAccess out58.pos);
                @:privateAccess out58.pos = pos47 + 1;
                b42[pos47] = vYMax2;
            } else {
                var out59: haxe.io.BytesBuffer;
                out59 = __ctx.out;
                if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                    (@:privateAccess out59.__expand(0));
                }
                var b43: hl.Bytes;
                b43 = (@:privateAccess out59.b);
                var pos48: Int;
                pos48 = (@:privateAccess out59.pos);
                @:privateAccess out59.pos = pos48 + 1;
                b43[pos48] = 128;
                var out60: haxe.io.BytesBuffer;
                out60 = __ctx.out;
                if ((@:privateAccess out60.size) < (@:privateAccess out60.pos) + 4) {
                    (@:privateAccess out60.__expand(0));
                }
                (@:privateAccess out60.b).setI32((@:privateAccess out60.pos), vYMax2);
                @:privateAccess out60.pos += 4;
            }
            var vYMin2: Int = v.yMin;
            if (vYMin2 >= 0 && vYMin2 < 128) {
                var out61: haxe.io.BytesBuffer;
                out61 = __ctx.out;
                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                    (@:privateAccess out61.__expand(0));
                }
                var b44: hl.Bytes;
                b44 = (@:privateAccess out61.b);
                var pos49: Int;
                pos49 = (@:privateAccess out61.pos);
                @:privateAccess out61.pos = pos49 + 1;
                b44[pos49] = vYMin2;
            } else {
                var out62: haxe.io.BytesBuffer;
                out62 = __ctx.out;
                if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                    (@:privateAccess out62.__expand(0));
                }
                var b45: hl.Bytes;
                b45 = (@:privateAccess out62.b);
                var pos50: Int;
                pos50 = (@:privateAccess out62.pos);
                @:privateAccess out62.pos = pos50 + 1;
                b45[pos50] = 128;
                var out63: haxe.io.BytesBuffer;
                out63 = __ctx.out;
                if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
                    (@:privateAccess out63.__expand(0));
                }
                (@:privateAccess out63.b).setI32((@:privateAccess out63.pos), vYMin2);
                @:privateAccess out63.pos += 4;
            }
        }
        var mobDmgTier2: Int = this.mobDmgTier;
        if (mobDmgTier2 >= 0 && mobDmgTier2 < 128) {
            var out64: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                (@:privateAccess out64.__expand(0));
            }
            var b46: hl.Bytes = (@:privateAccess out64.b);
            var pos51: Int = (@:privateAccess out64.pos);
            @:privateAccess out64.pos = pos51 + 1;
            b46[pos51] = mobDmgTier2;
        } else {
            var out65: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                (@:privateAccess out65.__expand(0));
            }
            var b47: hl.Bytes = (@:privateAccess out65.b);
            var pos52: Int = (@:privateAccess out65.pos);
            @:privateAccess out65.pos = pos52 + 1;
            b47[pos52] = 128;
            var out66: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                (@:privateAccess out66.__expand(0));
            }
            (@:privateAccess out66.b).setI32((@:privateAccess out66.pos), mobDmgTier2);
            @:privateAccess out66.pos += 4;
        }
        var mobLifeTier2: Int = this.mobLifeTier;
        if (mobLifeTier2 >= 0 && mobLifeTier2 < 128) {
            var out67: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                (@:privateAccess out67.__expand(0));
            }
            var b48: hl.Bytes = (@:privateAccess out67.b);
            var pos53: Int = (@:privateAccess out67.pos);
            @:privateAccess out67.pos = pos53 + 1;
            b48[pos53] = mobLifeTier2;
        } else {
            var out68: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out68.pos) == (@:privateAccess out68.size)) {
                (@:privateAccess out68.__expand(0));
            }
            var b49: hl.Bytes = (@:privateAccess out68.b);
            var pos54: Int = (@:privateAccess out68.pos);
            @:privateAccess out68.pos = pos54 + 1;
            b49[pos54] = 128;
            var out69: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out69.size) < (@:privateAccess out69.pos) + 4) {
                (@:privateAccess out69.__expand(0));
            }
            (@:privateAccess out69.b).setI32((@:privateAccess out69.pos), mobLifeTier2);
            @:privateAccess out69.pos += 4;
        }
        var lootLevel2: Int = this.lootLevel;
        if (lootLevel2 >= 0 && lootLevel2 < 128) {
            var out70: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                (@:privateAccess out70.__expand(0));
            }
            var b50: hl.Bytes = (@:privateAccess out70.b);
            var pos55: Int = (@:privateAccess out70.pos);
            @:privateAccess out70.pos = pos55 + 1;
            b50[pos55] = lootLevel2;
        } else {
            var out71: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                (@:privateAccess out71.__expand(0));
            }
            var b51: hl.Bytes = (@:privateAccess out71.b);
            var pos56: Int = (@:privateAccess out71.pos);
            @:privateAccess out71.pos = pos56 + 1;
            b51[pos56] = 128;
            var out72: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out72.size) < (@:privateAccess out72.pos) + 4) {
                (@:privateAccess out72.__expand(0));
            }
            (@:privateAccess out72.b).setI32((@:privateAccess out72.pos), lootLevel2);
            @:privateAccess out72.pos += 4;
        }
        var forcedBiome2: String = this.forcedBiome;
        if (forcedBiome2 == null) {
            var out73: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                (@:privateAccess out73.__expand(0));
            }
            var b52: hl.Bytes = (@:privateAccess out73.b);
            var pos57: Int = (@:privateAccess out73.pos);
            @:privateAccess out73.pos = pos57 + 1;
            b52[pos57] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(forcedBiome2, null);
            var var808: Int = ofString3.length + 1;
            if (var808 >= 0 && var808 < 128) {
                var out74: haxe.io.BytesBuffer;
                out74 = __ctx.out;
                if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                    (@:privateAccess out74.__expand(0));
                }
                var b53: hl.Bytes;
                b53 = (@:privateAccess out74.b);
                var pos58: Int;
                pos58 = (@:privateAccess out74.pos);
                @:privateAccess out74.pos = pos58 + 1;
                b53[pos58] = var808;
            } else {
                var out75: haxe.io.BytesBuffer;
                out75 = __ctx.out;
                if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                    (@:privateAccess out75.__expand(0));
                }
                var b54: hl.Bytes;
                b54 = (@:privateAccess out75.b);
                var pos59: Int;
                pos59 = (@:privateAccess out75.pos);
                @:privateAccess out75.pos = pos59 + 1;
                b54[pos59] = 128;
                var out76: haxe.io.BytesBuffer;
                out76 = __ctx.out;
                if ((@:privateAccess out76.size) < (@:privateAccess out76.pos) + 4) {
                    (@:privateAccess out76.__expand(0));
                }
                (@:privateAccess out76.b).setI32((@:privateAccess out76.pos), var808);
                @:privateAccess out76.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        var seed2: Int = this.seed;
        if (seed2 >= 0 && seed2 < 128) {
            var out77: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                (@:privateAccess out77.__expand(0));
            }
            var b55: hl.Bytes = (@:privateAccess out77.b);
            var pos60: Int = (@:privateAccess out77.pos);
            @:privateAccess out77.pos = pos60 + 1;
            b55[pos60] = seed2;
        } else {
            var out78: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                (@:privateAccess out78.__expand(0));
            }
            var b56: hl.Bytes = (@:privateAccess out78.b);
            var pos61: Int = (@:privateAccess out78.pos);
            @:privateAccess out78.pos = pos61 + 1;
            b56[pos61] = 128;
            var out79: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out79.size) < (@:privateAccess out79.pos) + 4) {
                (@:privateAccess out79.__expand(0));
            }
            (@:privateAccess out79.b).setI32((@:privateAccess out79.pos), seed2);
            @:privateAccess out79.pos += 4;
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("fastSpots");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PSerializable("level.SpotFlags") : Dynamic)));
        schema.fieldsNames.push("collisions");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("groundYr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("rooms");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("level.Room") : Dynamic)));
        schema.fieldsNames.push("wid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("id");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("viewportRect");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj([{ name: "xMax", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "xMin", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "yMax", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "yMin", opt: false, type: hxbit.PropTypeDesc.PInt }]));
        schema.fieldsNames.push("dynamicViewportRect");
        var schemaFieldsTypes2: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        schemaFieldsTypes2.push(hxbit.PropTypeDesc.PObj([{ name: "xMax", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "xMin", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "yMax", opt: false, type: hxbit.PropTypeDesc.PInt }, { name: "yMin", opt: false, type: hxbit.PropTypeDesc.PInt }]));
        schema.fieldsNames.push("mobDmgTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("mobLifeTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("lootLevel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("forcedBiome");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("seed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(LevelMap.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.initDone = false;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<SpotFlags>;
        var var21: Array<Int>;
        var inPos4: Int;
        var var95: Int;
        var var27: Array<Float>;
        var var161: Array<Room>;
        var v0: String;
        var xMax: Int;
        var xMin: Int;
        var yMax: Int;
        var yMin: Int;
        var input2: haxe.io.Bytes = __ctx.input;
        var var42: Int = input2.get(__ctx.inPos++);
        if (var42 == 128) {
            var42 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var50: Int = var42;
        if (var50 == 0) {
            var8 = null;
        } else {
            var50--;
            var init_var52: Array<SpotFlags> = ([] : Array<SpotFlags>);
            if (var50 > 0) {
                init_var52[var50 - 1] = cast null;
            }
            var var52: Array<SpotFlags> = init_var52;
            for (var15 in 0...var50) {
                var e0: SpotFlags = (cast __ctx.getRef(SpotFlags, SpotFlags.__clid) : SpotFlags);
                var52[var15] = e0;
            }
            var8 = var52;
        }
        this.fastSpots = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var var66: Int = input3.get(__ctx.inPos++);
        if (var66 == 128) {
            var66 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var76: Int = var66;
        if (var76 == 0) {
            var21 = null;
        } else {
            var76--;
            var init_var80: Array<Int> = ([] : Array<Int>);
            if (var76 > 0) {
                init_var80[var76 - 1] = cast(null, Int);
            }
            var var80: Array<Int> = init_var80;
            for (var92 in 0...var76) {
                var input4: haxe.io.Bytes = __ctx.input;
                var var97: Int = input4.get(__ctx.inPos++);
                if (var97 == 128) {
                    var97 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var80[var92] = var97;
            }
            var21 = var80;
        }
        this.collisions = var21;
        var input5: haxe.io.Bytes = __ctx.input;
        var var111: Int = input5.get(__ctx.inPos++);
        if (var111 == 128) {
            var111 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var121: Int = var111;
        if (var121 == 0) {
            var27 = null;
        } else {
            var121--;
            var init_var126: Array<Float> = ([] : Array<Float>);
            if (var121 > 0) {
                init_var126[var121 - 1] = cast(null, Float);
            }
            var var126: Array<Float> = init_var126;
            for (var137 in 0...var121) {
                var e02: Float = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var126[var137] = e02;
            }
            var27 = var126;
        }
        this.groundYr = var27;
        var input6: haxe.io.Bytes = __ctx.input;
        var var151: Int = input6.get(__ctx.inPos++);
        if (var151 == 128) {
            var151 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var151 == 0) {
            var161 = null;
        } else {
            var161 = ([] : Array<Room>);
            var var167: Int = var151 - 1;
            for (var168 in 0...var167) {
                var e01: Room = (cast __ctx.getRef(Room, Room.__clid) : Room);
                var161[var168] = e01;
            }
        }
        this.rooms = var161;
        var input7: haxe.io.Bytes = __ctx.input;
        var var177: Int = input7.get(__ctx.inPos++);
        if (var177 == 128) {
            var177 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.wid = var177;
        var input8: haxe.io.Bytes = __ctx.input;
        var var189: Int = input8.get(__ctx.inPos++);
        if (var189 == 128) {
            var189 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.hei = var189;
        var input9: haxe.io.Bytes = __ctx.input;
        var var201: Int = input9.get(__ctx.inPos++);
        if (var201 == 128) {
            var201 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        { var len: Int = var201; if (len == 0) { v0 = null; } else { len--; v0 = __ctx.input.getString(__ctx.inPos, len, null); __ctx.inPos += len; } }
        this.id = v0;
        var input10: haxe.io.Bytes = __ctx.input;
        var var220: Int = input10.get(__ctx.inPos++);
        if (var220 == 128) {
            var220 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var220;
        if (var220 == 0) {
            this.viewportRect = null;
        } else {
            fbits--;
            var input11: haxe.io.Bytes = __ctx.input;
            xMax = input11.get(__ctx.inPos++);
            if (xMax == 128) {
                xMax = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input12: haxe.io.Bytes = __ctx.input;
            xMin = input12.get(__ctx.inPos++);
            if (xMin == 128) {
                xMin = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input13: haxe.io.Bytes = __ctx.input;
            yMax = input13.get(__ctx.inPos++);
            if (yMax == 128) {
                yMax = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input14: haxe.io.Bytes = __ctx.input;
            yMin = input14.get(__ctx.inPos++);
            if (yMin == 128) {
                yMin = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.viewportRect = { xMax: xMax, xMin: xMin, yMax: yMax, yMin: yMin };
        }
        var input15: haxe.io.Bytes = __ctx.input;
        var var274: Int = input15.get(__ctx.inPos++);
        if (var274 == 128) {
            var274 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        fbits = var274;
        if (var274 == 0) {
            this.dynamicViewportRect = null;
        } else {
            fbits--;
            var input16: haxe.io.Bytes = __ctx.input;
            xMax = input16.get(__ctx.inPos++);
            if (xMax == 128) {
                xMax = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input17: haxe.io.Bytes = __ctx.input;
            xMin = input17.get(__ctx.inPos++);
            if (xMin == 128) {
                xMin = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input18: haxe.io.Bytes = __ctx.input;
            yMax = input18.get(__ctx.inPos++);
            if (yMax == 128) {
                yMax = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input19: haxe.io.Bytes = __ctx.input;
            yMin = input19.get(__ctx.inPos++);
            if (yMin == 128) {
                yMin = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.dynamicViewportRect = { xMax: xMax, xMin: xMin, yMax: yMax, yMin: yMin };
        }
        var input20: haxe.io.Bytes = __ctx.input;
        var var333: Int = input20.get(__ctx.inPos++);
        if (var333 == 128) {
            var333 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mobDmgTier = var333;
        var input21: haxe.io.Bytes = __ctx.input;
        var var345: Int = input21.get(__ctx.inPos++);
        if (var345 == 128) {
            var345 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mobLifeTier = var345;
        var input22: haxe.io.Bytes = __ctx.input;
        var var357: Int = input22.get(__ctx.inPos++);
        if (var357 == 128) {
            var357 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lootLevel = var357;
        var input23: haxe.io.Bytes = __ctx.input;
        var var369: Int = input23.get(__ctx.inPos++);
        if (var369 == 128) {
            var369 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        { var len: Int = var369; if (len == 0) { v0 = null; } else { len--; v0 = __ctx.input.getString(__ctx.inPos, len, null); __ctx.inPos += len; } }
        this.forcedBiome = v0;
        var input24: haxe.io.Bytes = __ctx.input;
        var var389: Int = input24.get(__ctx.inPos++);
        if (var389 == 128) {
            var389 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.seed = var389;
    }

    public inline function hasColl(cx: Int, cy: Int): Bool {
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            return this.collisions[cx + cy * this.wid] & 1 != 0;
        }
        return true;
    }
    public inline function hasCollMask(cx: Int, cy: Int, mask: Int): Bool {
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            return this.collisions[cx + cy * this.wid] & mask != 0;
        }
        return true;
    }

    extern public inline function isSlope(cx: Int, cy: Int): Bool {
        return cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei && this.collisions[cx + cy * this.wid] & 512 != 0;
    }

    public inline function hasCollEq(cx: Int, cy: Int, mask: Int, v: Int): Bool {
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            return this.collisions[cx + cy * this.wid] & mask == v;
        }
        return true;
    }
}

abstract CollisionData(Dynamic) from Dynamic to Dynamic {
    public static function fromColType(type: ColType): Int {
        var var1: Int = Type.enumIndex(type);
        switch (var1) {
            case 0:
                var1 = 0;
            case 1:
                var1 = 3;
            case 2:
                var1 = 11;
            case 3:
                var1 = 16;
            case 4:
                var1 = 65;
            case 5:
                var1 = 35;
            case 6:
                var1 = 512;
            case 7:
                var1 = 1536;
        }
        return var1;
    }
}

class CustomStack {
    public var v: Array<Int>;
    public var length: Int;

    public function new() {
        var var1: Array<Int> = ([] : Array<Int>);
        var1[127] = cast(null, Int);
        this.v = var1;
    }
}
