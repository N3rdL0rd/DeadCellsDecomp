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
    public var infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Data.Level_mobs>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
    public var mobDmgTier: Int;
    public var mobLifeTier: Int;
    public var lootLevel: Int;
    public var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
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

    public function new(user: User, ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, wid: Int, hei: Int) {
        var var48: Int = hxbit.Serializer.SEQ << 24;
        var var51: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var51;
        this.__uid = var48 | var51;
        this.initDone = false;
        this.set_infos(ldat);
        var lootInf: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = this.infos;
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
        var tierInf: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = ldat;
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

    public function set_infos(ldat: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }): { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } {
        this.id = ldat.id;
        var customLevelInfo: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = tool.mod.script.ScriptManager.get_instance().getCustomLevelInfo(ldat);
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
        var var9: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
        var var89: Int;
        var var92: Int;
        var hei2: Int;
        var var35: Bool;
        var var36: Bool;
        var ly: Int;
        var d: Int;
        var collisions2: Array<Int>;
        var var190: Int;
        var c: Int;
        var c1: Int;
        if (this.initDone) {
            return;
        }
        this.initDone = true;
        this.set_infos(Data.level.byId.get(this.id));
        if (this.forcedBiome != null) {
            var9 = Data.biome.byId.get(this.forcedBiome);
        } else {
            var9 = (this.infos : Data.Level).biome;
        }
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
            var89 = r.x + r.wid;
            for (cx in r.x...var89) {
                var92 = r.y + r.hei;
                for (cy in r.y...var92) {
                    this.cellToRoom[cx + cy * this.wid] = r.id;
                }
            }
        }
        var wid2: Int = this.wid;
        for (cx1 in 0...wid2) {
            hei2 = this.hei;
            for (cy1 in 0...hei2) {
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
                if (var35) {
                    var36 = cx1 < 0 || cx1 >= this.wid || cy1 - 2 < 0 || cy1 - 2 >= this.hei || this.collisions[cx1 + (cy1 - 2) * this.wid] & 1 != 0;
                } else {
                    var36 = false;
                }
                if (var36) {
                    ly = cy1;
                    while (this.collisions[cx1 + ly * this.wid] & 16 != 0) {
                        d = this.collisions[cx1 + ly * this.wid];
                        d = d & -17;
                        collisions2 = this.collisions;
                        var190 = cx1 + ly * this.wid;
                        collisions2[var190] = d;
                        ly++;
                    }
                }
                if (cy1 < this.hei - 1) {
                    if (this.collisions[cx1 + cy1 * this.wid] & 512 != 0) {
                        if (this.collisions[cx1 + (cy1 + 1) * this.wid] & 1 == 0) {
                            c = this.collisions[cx1 + (cy1 + 1) * this.wid];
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
        var var13: Bool;
        var var108: Bool;
        var var17: Bool;
        var d: Int = 0;
        while (y - d > 0) {
            var var20: Int = y - d - 1;
            if (x >= 0 && x < this.wid && y - d - 1 >= 0 && y - d - 1 < this.hei) {
                if (this.collisions[x + var20 * this.wid] & 8 != 0) {
                    if (x < 0 || x >= this.wid || var20 + 1 < 0 || var20 + 1 >= this.hei || this.collisions[x + (var20 + 1) * this.wid] & 1 != 0) {
                        var13 = x >= 0 && x < this.wid && var20 - 1 >= 0 && var20 - 1 < this.hei && this.collisions[x + (var20 - 1) * this.wid] & 512 != 0;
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
            var var71: Int = y - d - 1;
            if (!(x < 0 || x >= this.wid || y - d - 1 < 0 || y - d - 1 >= this.hei || this.collisions[x + var71 * this.wid] & 1 != 0)) {
                var var89: Int = x + dir;
                var var92: Int = y - d - 1;
                var108 = !(var89 < 0 || var89 >= this.wid || y - d - 1 < 0 || y - d - 1 >= this.hei || this.collisions[var89 + var92 * this.wid] & 1 != 0);
            } else {
                var108 = true;
            }
            if (!var108) {
                var var109: Int = x + dir;
                var var112: Int = y - d - 1;
                var17 = var109 >= 0 && var109 < this.wid && y - d - 1 >= 0 && y - d - 1 < this.hei && this.collisions[var109 + var112 * this.wid] & 32 != 0;
            } else {
                var17 = true;
            }
            if (var17) {
                return d;
            }
            d++;
        }
        return d;
    }

    public function initSpots(forced: Bool = false): Void {
        var hei2: Int;
        var wid2: Int;
        var v: SpotFlags;
        var var391: Int;
        var hei3: Int;
        var wid11: Int;
        var var30: Float;
        var var31: Float;
        var wid12: Int;
        var var444: Float;
        var var447: Float;
        var var449: Float;
        var var452: Float;
        var wid13: Int;
        var c: Int;
        var collisions2: Array<Int>;
        var wid14: Int;
        var wid15: Int;
        var wid16: Int;
        var wid17: Int;
        var var13: Bool;
        var var528: Int;
        var wid18: Int;
        var var545: Bool;
        var var546: Bool;
        var var548: Int;
        var wid19: Int;
        var var565: Bool;
        var var567: Int;
        var wid3: Int;
        var var32: Bool;
        var var583: Bool;
        var var588: Int;
        var wid20: Int;
        var var605: Bool;
        var var607: Int;
        var var609: Int;
        var wid4: Int;
        var var624: Bool;
        var var626: Int;
        var var628: Int;
        var wid5: Int;
        var var36: Bool;
        var var643: Bool;
        var var648: Int;
        var wid21: Int;
        var var665: Bool;
        var var667: Int;
        var wid22: Int;
        var var39: Bool;
        var var684: Bool;
        var var689: Int;
        var wid23: Int;
        var var706: Bool;
        var var708: Int;
        var var710: Int;
        var wid24: Int;
        var var727: Bool;
        var var729: Int;
        var var731: Int;
        var wid6: Int;
        var var40: Bool;
        var var747: Bool;
        var mKind: String;
        var mCx: Int;
        var var934: Float;
        var mCy: Int;
        var mCx2: Int;
        var var943: Float;
        var mCy2: Int;
        var mCx3: Int;
        var var952: Float;
        var mCy3: Int;
        var mCx4: Int;
        var var963: Float;
        var mCy4: Int;
        var mWidth: Int;
        var mHeight: Int;
        var mCx5: Int;
        var var977: Int;
        var mCy5: Int;
        var var983: Int;
        var wid25: Int;
        var var1000: Bool;
        var mCx6: Int;
        var var1004: Int;
        var mCy6: Int;
        var var1010: Int;
        var wid26: Int;
        var var1027: Bool;
        var mCx7: Int;
        var var1033: Int;
        var mCy7: Int;
        var var1037: Int;
        var wid27: Int;
        var var1054: Bool;
        var mCx8: Int;
        var var1060: Int;
        var mCy8: Int;
        var var1064: Int;
        var wid28: Int;
        var var1081: Bool;
        var mCx9: Int;
        var var1087: Float;
        var mCy9: Int;
        var mWidth2: Int;
        var mHeight2: Int;
        var mCx10: Int;
        var var1102: Float;
        var mCy10: Int;
        var mWidth3: Int;
        var var1111: Int;
        var mHeight3: Int;
        var var1115: Int;
        var mCx11: Int;
        var var1121: Float;
        var mCy11: Int;
        var mCx12: Int;
        var var1132: Float;
        var mCy12: Int;
        var mWidth4: Int;
        var var1141: Int;
        var mHeight4: Int;
        var var1145: Int;
        var mCx13: Int;
        var var1151: Float;
        var mCy13: Int;
        var mWidth5: Int;
        var mHeight5: Int;
        var mCx14: Int;
        var var1166: Float;
        var mCy14: Int;
        var mWidth6: Int;
        var mHeight6: Int;
        var mCx15: Int;
        var var1181: Float;
        var mCy15: Int;
        var mWidth7: Int;
        var mHeight7: Int;
        var var1192: Int;
        var mCx16: Int;
        var var1198: Float;
        var mCy16: Int;
        var mWidth8: Int;
        var mHeight8: Int;
        var mCx17: Int;
        var var1213: Float;
        var mCy17: Int;
        var mWidth9: Int;
        var mHeight9: Int;
        var mCx18: Int;
        var var1228: Float;
        var mCy18: Int;
        var mCx19: Int;
        var var1239: Float;
        var mCy19: Int;
        var mWidth10: Int;
        var mHeight10: Int;
        var mCx20: Int;
        var var1254: Float;
        var mCy20: Int;
        var mWidth11: Int;
        var mHeight11: Int;
        var mCx21: Int;
        var var1269: Float;
        var mCy21: Int;
        var mWidth12: Int;
        var mHeight12: Int;
        var mCx22: Int;
        var var1284: Float;
        var mCy22: Int;
        var mCx23: Int;
        var var1294: Int;
        var mWidth13: Int;
        var var1299: Float;
        var mCy23: Int;
        var var1302: Int;
        var mHeight13: Int;
        var mWidth14: Int;
        var mHeight14: Int;
        var mCx24: Int;
        var var1317: Float;
        var mCy24: Int;
        var mWidth15: Int;
        var mHeight15: Int;
        var mCx25: Int;
        var var1330: Int;
        var mCy25: Int;
        var var1334: Int;
        var wid29: Int;
        var var1351: Bool;
        var mCx26: Int;
        var var1357: Float;
        var mCy26: Int;
        var mKind2: String;
        var mWidth16: Int;
        var mHeight16: Int;
        var mCx27: Int;
        var var1464: Int;
        var mCy27: Int;
        var var1468: Int;
        var wid30: Int;
        var var1471: Int;
        var var1473: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var1476: SpotFlags;
        var var1480: Int;
        var mCx28: Int;
        var var1490: Float;
        var mCy28: Int;
        var mWidth17: Int;
        var mHeight17: Int;
        var mCx29: Int;
        var var1505: Float;
        var mCy29: Int;
        var mWidth18: Int;
        var mHeight18: Int;
        var mCx30: Int;
        var var1522: Float;
        var mCy30: Int;
        var mWidth19: Int;
        var var1531: Int;
        var mHeight19: Int;
        var var1535: Int;
        var mCx31: Int;
        var var1541: Float;
        var mCy31: Int;
        var hei4: Int;
        var wid32: Int;
        var var1567: Bool;
        var var1569: Int;
        var wid33: Int;
        var var1586: Bool;
        var wid34: Int;
        var var1592: Int;
        var var1595: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1598: SpotFlags;
        var var1602: Int;
        var var1608: Bool;
        var wid35: Int;
        var var1615: Int;
        var var1618: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1621: SpotFlags;
        var var1625: Int;
        var var1631: Bool;
        var var1639: Int;
        var wid36: Int;
        var var1656: Bool;
        var var1658: Int;
        var wid37: Int;
        var var1675: Bool;
        var var1677: Int;
        var wid38: Int;
        var var1696: Bool;
        var var1705: Float;
        var var1706: Float;
        var var1710: Int;
        var var1713: Int;
        var wid39: Int;
        var var1730: Bool;
        var var1732: Int;
        var var1735: Int;
        var wid7: Int;
        var var1751: Bool;
        var var1759: Int;
        var wid40: Int;
        var var1776: Bool;
        var var1778: Int;
        var wid41: Int;
        var var1797: Bool;
        var var1806: Float;
        var var1807: Float;
        var var1811: Int;
        var var1814: Int;
        var wid42: Int;
        var var1831: Bool;
        var var1833: Int;
        var var1836: Int;
        var wid8: Int;
        var var1852: Bool;
        var var1860: Int;
        var wid43: Int;
        var var1877: Bool;
        var var1879: Int;
        var wid44: Int;
        var var1896: Bool;
        var var1898: Int;
        var var1900: Int;
        var wid45: Int;
        var var1917: Bool;
        var var1918: Bool;
        var wid46: Int;
        var var1936: Int;
        var var1956: Bool;
        var var1961: Int;
        var wid47: Int;
        var var1978: Bool;
        var var1980: Int;
        var var1982: Int;
        var wid48: Int;
        var var1999: Bool;
        var var2000: Bool;
        var wid49: Int;
        var var2018: Int;
        var var2038: Bool;
        var var2043: Int;
        var wid50: Int;
        var var2060: Bool;
        var var2062: Float;
        var var2063: Float;
        var var2065: Int;
        var wid51: Int;
        var var2082: Bool;
        var wid52: Int;
        var var2101: Bool;
        var var2103: Float;
        var var2104: Float;
        var hei5: Int;
        var var2119: Int;
        var wid54: Int;
        var var2136: Bool;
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
            var wid9: Int = this.wid;
            for (cx in 0...wid9) {
                hei2 = this.hei;
                for (cy in 0...hei2) {
                    wid2 = this.wid;
                    v = this.fastSpots[cx + cy * this.wid];
                    var k_src = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32];
                    for (k in k_src) {
                        if (v != null) {
                            if (k > 31) {
                                var391 = v.high;
                            } else {
                                var391 = v.low;
                            }
                            if (var391 & 1 << k != 0) {
                                (this.spots.get(k) : Array<Dynamic>).push(new tool.CPoint(cx, cy));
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
            var wid10: Int = this.wid;
            for (cx in 0...wid10) {
                hei3 = this.hei;
                for (cy in 0...hei3) {
                    wid11 = this.wid;
                    if (this.collisions[cx + cy * this.wid] & 16 != 0) {
                        var30 = cx;
                        var31 = cy;
                        this.addSpot(0, var30, var31);
                        wid12 = this.wid;
                        if (this.collisions[cx + (cy - 1) * this.wid] & 16 == 0) {
                            var444 = cx;
                            var447 = cy - 1;
                            this.addSpot(0, var444, var447);
                            var449 = cx;
                            var452 = cy - 2;
                            this.addSpot(1, var449, var452);
                            wid13 = this.wid;
                            c = this.collisions[cx + (cy - 1) * this.wid];
                            c = c | 8;
                            collisions2 = this.collisions;
                            wid14 = this.wid;
                            collisions2[cx + (cy - 1) * this.wid] = c;
                        }
                        wid15 = this.wid;
                        if (this.collisions[cx + (cy + 1) * this.wid] & 16 == 0) {
                            this.addSpot(2, cx, cy);
                        }
                    }
                    wid16 = this.wid;
                    if (this.collisions[cx + cy * this.wid] & 512 != 0 && cy < this.hei - 1) {
                        this.addSpot(21, cx, cy + 1);
                    }
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        wid17 = this.wid;
                        var13 = this.collisions[cx + cy * this.wid] & 1 != 0;
                    } else {
                        var13 = true;
                    }
                    if (!var13) {
                        var528 = cy + 1;
                        if (cx >= 0 && cx < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                            wid18 = this.wid;
                            var545 = this.collisions[cx + var528 * this.wid] & 1 != 0;
                        } else {
                            var545 = true;
                        }
                        var546 = !var545;
                    } else {
                        var546 = false;
                    }
                    if (var546) {
                        var548 = cx - 1;
                        if (cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei) {
                            wid19 = this.wid;
                            var565 = this.collisions[var548 + cy * this.wid] & 1 != 0;
                        } else {
                            var565 = true;
                        }
                        if (var565) {
                            var567 = cx - 1;
                            if (cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei) {
                                wid3 = this.wid;
                                var32 = this.collisions[var567 + cy * this.wid] & 32 != 0;
                            } else {
                                var32 = false;
                            }
                            var583 = !var32;
                        } else {
                            var583 = false;
                        }
                        if (var583 && this.topWallTopDist(cx, cy, -1) >= 2) {
                            var588 = cx + 1;
                            if (cx + 1 >= 0 && cx + 1 < this.wid && cy >= 0 && cy < this.hei) {
                                wid20 = this.wid;
                                var605 = this.collisions[var588 + cy * this.wid] & 1 != 0;
                            } else {
                                var605 = true;
                            }
                            if (var605) {
                                var607 = cx + 1;
                                var609 = cy + 1;
                                if (var607 >= 0 && var607 < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                                    wid4 = this.wid;
                                    var624 = this.collisions[var607 + var609 * this.wid] & 1 != 0;
                                } else {
                                    var624 = true;
                                }
                                if (!var624) {
                                    var626 = cx + 1;
                                    var628 = cy - 1;
                                    if (var626 >= 0 && var626 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                                        wid5 = this.wid;
                                        var36 = this.collisions[var626 + var628 * this.wid] & 1 != 0;
                                    } else {
                                        var36 = true;
                                    }
                                    var643 = !var36;
                                } else {
                                    var643 = false;
                                }
                            } else {
                                var643 = true;
                            }
                        } else {
                            var643 = false;
                        }
                        if (var643) {
                            this.addSpot(19, cx, cy);
                        }
                        var648 = cx + 1;
                        if (cx + 1 >= 0 && cx + 1 < this.wid && cy >= 0 && cy < this.hei) {
                            wid21 = this.wid;
                            var665 = this.collisions[var648 + cy * this.wid] & 1 != 0;
                        } else {
                            var665 = true;
                        }
                        if (var665) {
                            var667 = cx + 1;
                            if (cx + 1 >= 0 && cx + 1 < this.wid && cy >= 0 && cy < this.hei) {
                                wid22 = this.wid;
                                var39 = this.collisions[var667 + cy * this.wid] & 32 != 0;
                            } else {
                                var39 = false;
                            }
                            var684 = !var39;
                        } else {
                            var684 = false;
                        }
                        if (var684 && this.topWallTopDist(cx, cy, 1) >= 2) {
                            var689 = cx - 1;
                            if (cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei) {
                                wid23 = this.wid;
                                var706 = this.collisions[var689 + cy * this.wid] & 1 != 0;
                            } else {
                                var706 = true;
                            }
                            if (var706) {
                                var708 = cx - 1;
                                var710 = cy + 1;
                                if (var708 >= 0 && var708 < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                                    wid24 = this.wid;
                                    var727 = this.collisions[var708 + var710 * this.wid] & 1 != 0;
                                } else {
                                    var727 = true;
                                }
                                if (!var727) {
                                    var729 = cx - 1;
                                    var731 = cy - 1;
                                    if (var729 >= 0 && var729 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                                        wid6 = this.wid;
                                        var40 = this.collisions[var729 + var731 * this.wid] & 1 != 0;
                                    } else {
                                        var40 = true;
                                    }
                                    var747 = !var40;
                                } else {
                                    var747 = false;
                                }
                            } else {
                                var747 = true;
                            }
                        } else {
                            var747 = false;
                        }
                        if (var747) {
                            this.addSpot(20, cx, cy);
                        }
                    }
                }
            }
            var r: Room = null;
            for (r_it in this.rooms) {
                r = r_it;
                if (r == null) {
                    continue;
                }
                for (m in (cast r.markers : Array<Marker>)) {
                    if (m.cx >= 0 && m.cx < r.wid && m.cy >= 0 && m.cy < r.hei) {
                        mKind = m.kind;
                        switch (mKind) {
                            case "ATDoorOrange", "ATMDoor", "BossDoor", "CardLockedDoor", "Door", "KeyLockedDoor", "MoneyDoor", "TimedDoor", "TriggeredDoor", "TwitchDoor":
                                mCx = m.cx;
                                var934 = r.x + m.cx;
                                mCy = m.cy;
                                this.addSpot(3, var934, r.y + m.cy);
                                mCx2 = m.cx;
                                var943 = r.x + m.cx;
                                mCy2 = m.cy;
                                this.addSpot(4, var943, r.y + m.cy);
                                mCx3 = m.cx;
                                var952 = r.x + m.cx;
                                mCy3 = m.cy;
                                this.addSpot(4, var952, r.y + m.cy - 1);
                                mCx4 = m.cx;
                                var963 = r.x + m.cx;
                                mCy4 = m.cy;
                                this.addSpot(4, var963, r.y + m.cy - 2);
                            case "AutoRetractableSpikes", "Spikes":
                                mWidth = m.width;
                                for (x in 0...mWidth) {
                                    mHeight = m.height;
                                    for (y in 0...mHeight) {
                                        mCx5 = m.cx;
                                        var977 = r.x + m.cx + x;
                                        mCy5 = m.cy;
                                        var983 = r.y + m.cy + y + 1;
                                        if (var977 >= 0 && var977 < this.wid && var983 >= 0 && var983 < this.hei) {
                                            wid25 = this.wid;
                                            var1000 = this.collisions[var977 + var983 * this.wid] & 1 != 0;
                                        } else {
                                            var1000 = true;
                                        }
                                        if (!var1000) {
                                            mCx6 = m.cx;
                                            var1004 = r.x + m.cx + x;
                                            mCy6 = m.cy;
                                            var1010 = r.y + m.cy + y - 1;
                                            if (var1004 >= 0 && var1004 < this.wid && var1010 >= 0 && var1010 < this.hei) {
                                                wid26 = this.wid;
                                                var1027 = this.collisions[var1004 + var1010 * this.wid] & 1 != 0;
                                            } else {
                                                var1027 = true;
                                            }
                                        } else {
                                            var1027 = true;
                                        }
                                        if (!var1027) {
                                            mCx7 = m.cx;
                                            var1033 = r.x + m.cx + x - 1;
                                            mCy7 = m.cy;
                                            var1037 = r.y + m.cy + y;
                                            if (var1033 >= 0 && var1033 < this.wid && var1037 >= 0 && var1037 < this.hei) {
                                                wid27 = this.wid;
                                                var1054 = this.collisions[var1033 + var1037 * this.wid] & 1 != 0;
                                            } else {
                                                var1054 = true;
                                            }
                                        } else {
                                            var1054 = true;
                                        }
                                        if (!var1054) {
                                            mCx8 = m.cx;
                                            var1060 = r.x + m.cx + x + 1;
                                            mCy8 = m.cy;
                                            var1064 = r.y + m.cy + y;
                                            if (var1060 >= 0 && var1060 < this.wid && var1064 >= 0 && var1064 < this.hei) {
                                                wid28 = this.wid;
                                                var1081 = this.collisions[var1060 + var1064 * this.wid] & 1 != 0;
                                            } else {
                                                var1081 = true;
                                            }
                                        } else {
                                            var1081 = true;
                                        }
                                        if (var1081) {
                                            mCx9 = m.cx;
                                            var1087 = r.x + m.cx + x;
                                            mCy9 = m.cy;
                                            this.addSpot(17, var1087, r.y + m.cy + y);
                                        }
                                    }
                                }
                            case "BreakableGround":
                                mWidth2 = m.width;
                                for (x in 0...mWidth2) {
                                    mHeight2 = m.height;
                                    for (y in 0...mHeight2) {
                                        mCx10 = m.cx;
                                        var1102 = r.x + m.cx + x;
                                        mCy10 = m.cy;
                                        this.addSpot(22, var1102, r.y + m.cy + y);
                                    }
                                }
                            case "BreakableTile":
                                mWidth3 = m.width;
                                var1111 = m.width + 1;
                                for (x in -1...var1111) {
                                    mHeight3 = m.height;
                                    var1115 = m.height + 1;
                                    for (y in -1...var1115) {
                                        mCx11 = m.cx;
                                        var1121 = r.x + m.cx + x;
                                        mCy11 = m.cy;
                                        this.addSpot(25, var1121, r.y + m.cy + y);
                                        mCx12 = m.cx;
                                        var1132 = r.x + m.cx + x;
                                        mCy12 = m.cy;
                                        this.addSpot(30, var1132, r.y + m.cy + y);
                                    }
                                }
                            case "BreakableWall":
                                mWidth4 = m.width;
                                var1141 = m.width + 1;
                                for (x in -1...var1141) {
                                    mHeight4 = m.height;
                                    var1145 = m.height + 1;
                                    for (y in -1...var1145) {
                                        mCx13 = m.cx;
                                        var1151 = r.x + m.cx + x;
                                        mCy13 = m.cy;
                                        this.addSpot(25, var1151, r.y + m.cy + y);
                                    }
                                }
                            case "DisableMobGen":
                                mWidth5 = m.width;
                                for (x in 0...mWidth5) {
                                    mHeight5 = m.height;
                                    for (y in 0...mHeight5) {
                                        mCx14 = m.cx;
                                        var1166 = r.x + m.cx + x;
                                        mCy14 = m.cy;
                                        this.addSpot(26, var1166, r.y + m.cy + y);
                                    }
                                }
                            case "DisableWallGrab":
                                mWidth6 = m.width;
                                for (x in 0...mWidth6) {
                                    mHeight6 = m.height;
                                    for (y in 0...mHeight6) {
                                        mCx15 = m.cx;
                                        var1181 = r.x + m.cx + x;
                                        mCy15 = m.cy;
                                        this.addSpot(21, var1181, r.y + m.cy + y);
                                    }
                                }
                            case "Elevator":
                                mWidth7 = m.width;
                                for (x in 0...mWidth7) {
                                    mHeight7 = m.height;
                                    var1192 = (m.height : Int) - 1;
                                    for (y in 1...var1192) {
                                        mCx16 = m.cx;
                                        var1198 = r.x + m.cx + x;
                                        mCy16 = m.cy;
                                        this.addSpot(23, var1198, r.y + m.cy + y);
                                    }
                                }
                            case "FakeSpawnCeiling":
                                mWidth8 = m.width;
                                for (x in 0...mWidth8) {
                                    mHeight8 = m.height;
                                    for (y in 0...mHeight8) {
                                        mCx17 = m.cx;
                                        var1213 = r.x + m.cx + x;
                                        mCy17 = m.cy;
                                        this.addSpot(32, var1213, r.y + m.cy + y);
                                    }
                                }
                            case "Lava":
                                mWidth9 = m.width;
                                for (x in 0...mWidth9) {
                                    mHeight9 = m.height;
                                    for (y in 0...mHeight9) {
                                        mCx18 = m.cx;
                                        var1228 = r.x + m.cx + x;
                                        mCy18 = m.cy;
                                        this.addSpot(27, var1228, r.y + m.cy + y);
                                        mCx19 = m.cx;
                                        var1239 = r.x + m.cx + x;
                                        mCy19 = m.cy;
                                        this.addSpot(26, var1239, r.y + m.cy + y);
                                    }
                                }
                            case "NoLoot":
                                mWidth10 = m.width;
                                for (x in 0...mWidth10) {
                                    mHeight10 = m.height;
                                    for (y in 0...mHeight10) {
                                        mCx20 = m.cx;
                                        var1254 = r.x + m.cx + x;
                                        mCy20 = m.cy;
                                        this.addSpot(25, var1254, r.y + m.cy + y);
                                    }
                                }
                            case "NoMinimap":
                                mWidth11 = m.width;
                                for (x in 0...mWidth11) {
                                    mHeight11 = m.height;
                                    for (y in 0...mHeight11) {
                                        mCx21 = m.cx;
                                        var1269 = r.x + m.cx + x;
                                        mCy21 = m.cy;
                                        this.addSpot(24, var1269, r.y + m.cy + y);
                                    }
                                }
                            case "FakeBlackWall", "SecretBlackWall":
                                mWidth12 = m.width;
                                for (x in 0...mWidth12) {
                                    mHeight12 = m.height;
                                    for (y in 0...mHeight12) {
                                        mCx22 = m.cx;
                                        var1284 = r.x + m.cx + x;
                                        mCy22 = m.cy;
                                        this.addSpot(26, var1284, r.y + m.cy + y);
                                    }
                                }
                            case "SpecialEquipment":
                                if (r.rType != "TeleportGate") {
                                    continue;
                                }
                                mCx23 = m.cx;
                                var1294 = r.x + m.cx;
                                mWidth13 = m.width;
                                var1299 = var1294 + (m.width >> 1);
                                mCy23 = m.cy;
                                var1302 = r.y + m.cy;
                                mHeight13 = m.height;
                                this.addSpot(3, var1299, var1302 + m.height - 1);
                            case "UnstablePF":
                                mWidth14 = m.width;
                                for (x in 0...mWidth14) {
                                    mHeight14 = m.height;
                                    for (y in 0...mHeight14) {
                                        mCx24 = m.cx;
                                        var1317 = r.x + m.cx + x;
                                        mCy24 = m.cy;
                                        this.addSpot(23, var1317, r.y + m.cy + y);
                                    }
                                }
                            case "Water":
                                mWidth15 = m.width;
                                for (x in 0...mWidth15) {
                                    mHeight15 = m.height;
                                    for (y in 0...mHeight15) {
                                        mCx25 = m.cx;
                                        var1330 = r.x + m.cx + x;
                                        mCy25 = m.cy;
                                        var1334 = r.y + m.cy + y;
                                        if (var1330 >= 0 && var1330 < this.wid && var1334 >= 0 && var1334 < this.hei) {
                                            wid29 = this.wid;
                                            var1351 = this.collisions[var1330 + var1334 * this.wid] & 1 != 0;
                                        } else {
                                            var1351 = true;
                                        }
                                        if (!var1351) {
                                            mCx26 = m.cx;
                                            var1357 = r.x + m.cx + x;
                                            mCy26 = m.cy;
                                            this.addSpot(5, var1357, r.y + m.cy + y);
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
                    if (m.cx >= 0 && m.cx < r.wid && m.cy >= 0 && m.cy < r.hei) {
                        mKind2 = m.kind;
                        switch (mKind2) {
                            case "AutoRetractableSpikes", "Spikes":
                                mWidth16 = m.width;
                                for (x in 0...mWidth16) {
                                    mHeight16 = m.height;
                                    for (y in 0...mHeight16) {
                                        mCx27 = m.cx;
                                        var1464 = r.x + m.cx + x;
                                        mCy27 = m.cy;
                                        var1468 = r.y + m.cy + y;
                                        wid30 = this.wid;
                                        var1471 = var1464 + var1468 * this.wid;
                                        if (var1471 >= this.fastSpots.length) {
                                            var1473 = false;
                                        } else {
                                            fastSpots2 = cast this.fastSpots;
                                            var1476 = this.fastSpots[var1471];
                                            if (var1476 != null) {
                                                if (31 < 17) {
                                                    var1480 = var1476.high;
                                                } else {
                                                    var1480 = var1476.low;
                                                }
                                                var1473 = var1480 & 1 << 17 != 0;
                                            } else {
                                                var1473 = false;
                                            }
                                        }
                                        if (var1473) {
                                            mCx28 = m.cx;
                                            var1490 = r.x + m.cx + x;
                                            mCy28 = m.cy;
                                            this.addSpot(25, var1490, r.y + m.cy + y);
                                        }
                                    }
                                }
                            case "BreakableGround", "BreakableOneWay", "BreakableTile", "UnstablePF":
                                mWidth17 = m.width;
                                for (x in 0...mWidth17) {
                                    mHeight17 = m.height;
                                    for (y in 0...mHeight17) {
                                        mCx29 = m.cx;
                                        var1505 = r.x + m.cx + x;
                                        mCy29 = m.cy;
                                        this.addSpot(25, var1505, r.y + m.cy + y - 1);
                                    }
                                }
                            case "Elevator", "FakeBlackWall", "NoMinimap", "Water":
                                mWidth18 = m.width;
                                for (x in 0...mWidth18) {
                                    mHeight18 = m.height;
                                    for (y in 0...mHeight18) {
                                        mCx30 = m.cx;
                                        var1522 = r.x + m.cx + x;
                                        mCy30 = m.cy;
                                        this.addSpot(25, var1522, r.y + m.cy + y);
                                    }
                                }
                            case "MultiPressurePlate", "SinglePressurePlate":
                                mWidth19 = m.width;
                                var1531 = m.width + 1;
                                for (x in -1...var1531) {
                                    mHeight19 = m.height;
                                    var1535 = m.height + 1;
                                    for (y in -1...var1535) {
                                        mCx31 = m.cx;
                                        var1541 = r.x + m.cx + x;
                                        mCy31 = m.cy;
                                        this.addSpot(25, var1541, r.y + m.cy + y);
                                    }
                                }
                            default:
                                continue;
                        }
                    }
                }
            }
            var wid31: Int = this.wid;
            for (cx in 0...wid31) {
                hei4 = this.hei;
                for (cy in 0...hei4) {
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        wid32 = this.wid;
                        var1567 = this.collisions[cx + cy * this.wid] & 1 != 0;
                    } else {
                        var1567 = true;
                    }
                    if (var1567) {
                        var1569 = cy + 1;
                        if (cx >= 0 && cx < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                            wid33 = this.wid;
                            var1586 = this.collisions[cx + var1569 * this.wid] & 1 != 0;
                        } else {
                            var1586 = true;
                        }
                        if (!var1586) {
                            wid34 = this.wid;
                            var1592 = cx + (cy + 1) * this.wid;
                            if (var1592 >= this.fastSpots.length) {
                                var1595 = false;
                            } else {
                                fastSpots3 = cast this.fastSpots;
                                var1598 = this.fastSpots[var1592];
                                if (var1598 != null) {
                                    if (31 < 0) {
                                        var1602 = var1598.high;
                                    } else {
                                        var1602 = var1598.low;
                                    }
                                    var1595 = var1602 & 1 << 0 != 0;
                                } else {
                                    var1595 = false;
                                }
                            }
                            var1608 = !var1595;
                        } else {
                            var1608 = false;
                        }
                        if (var1608) {
                            wid35 = this.wid;
                            var1615 = cx + (cy + 3) * this.wid;
                            if (var1615 >= this.fastSpots.length) {
                                var1618 = false;
                            } else {
                                fastSpots4 = cast this.fastSpots;
                                var1621 = this.fastSpots[var1615];
                                if (var1621 != null) {
                                    if (31 < 3) {
                                        var1625 = var1621.high;
                                    } else {
                                        var1625 = var1621.low;
                                    }
                                    var1618 = var1625 & 1 << 3 != 0;
                                } else {
                                    var1618 = false;
                                }
                            }
                            var1631 = !var1618;
                        } else {
                            var1631 = false;
                        }
                        if (var1631) {
                            this.addSpot(6, cx, cy + 1);
                        }
                    } else {
                        var1639 = cy + 1;
                        if (cx >= 0 && cx < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                            wid36 = this.wid;
                            var1656 = this.collisions[cx + var1639 * this.wid] & 1 != 0;
                        } else {
                            var1656 = true;
                        }
                        if (!var1656) {
                            var1658 = cx + 1;
                            if (cx + 1 >= 0 && cx + 1 < this.wid && cy >= 0 && cy < this.hei) {
                                wid37 = this.wid;
                                var1675 = this.collisions[var1658 + cy * this.wid] & 1 != 0;
                            } else {
                                var1675 = true;
                            }
                            if (!var1675) {
                                var1677 = cx + 1;
                                if (var1677 >= 0 && var1677 < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                                    wid38 = this.wid;
                                    var1696 = this.collisions[var1677 + (cy + 1) * this.wid] & 1 != 0;
                                } else {
                                    var1696 = true;
                                }
                            } else {
                                var1696 = false;
                            }
                            if (var1696 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                                var1705 = cx + 1;
                                var1706 = cy;
                                this.addSpot(7, var1705, var1706);
                                for (d in 0...3) {
                                    var1710 = cx + 1;
                                    var1713 = cy + 1 + d;
                                    if (var1710 >= 0 && var1710 < this.wid && cy + 1 + d >= 0 && cy + 1 + d < this.hei) {
                                        wid39 = this.wid;
                                        var1730 = this.collisions[var1710 + var1713 * this.wid] & 1 != 0;
                                    } else {
                                        var1730 = true;
                                    }
                                    if (!var1730) {
                                        var1732 = cx + 1;
                                        var1735 = cy + 2 + d;
                                        if (var1732 >= 0 && var1732 < this.wid && cy + 2 + d >= 0 && cy + 2 + d < this.hei) {
                                            wid7 = this.wid;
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
                            var1759 = cx - 1;
                            if (cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei) {
                                wid40 = this.wid;
                                var1776 = this.collisions[var1759 + cy * this.wid] & 1 != 0;
                            } else {
                                var1776 = true;
                            }
                            if (!var1776) {
                                var1778 = cx - 1;
                                if (var1778 >= 0 && var1778 < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                                    wid41 = this.wid;
                                    var1797 = this.collisions[var1778 + (cy + 1) * this.wid] & 1 != 0;
                                } else {
                                    var1797 = true;
                                }
                            } else {
                                var1797 = false;
                            }
                            if (var1797 && this.getGroundY(cx, cy + 1) - cy >= 2) {
                                var1806 = cx - 1;
                                var1807 = cy;
                                this.addSpot(8, var1806, var1807);
                                for (d in 0...3) {
                                    var1811 = cx - 1;
                                    var1814 = cy + 1 + d;
                                    if (var1811 >= 0 && var1811 < this.wid && cy + 1 + d >= 0 && cy + 1 + d < this.hei) {
                                        wid42 = this.wid;
                                        var1831 = this.collisions[var1811 + var1814 * this.wid] & 1 != 0;
                                    } else {
                                        var1831 = true;
                                    }
                                    if (!var1831) {
                                        var1833 = cx - 1;
                                        var1836 = cy + 2 + d;
                                        if (var1833 >= 0 && var1833 < this.wid && cy + 2 + d >= 0 && cy + 2 + d < this.hei) {
                                            wid8 = this.wid;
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
                        var1860 = cy + 1;
                        if (cx >= 0 && cx < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                            wid43 = this.wid;
                            var1877 = this.collisions[cx + var1860 * this.wid] & 1 != 0;
                        } else {
                            var1877 = true;
                        }
                        if (var1877) {
                            var1879 = cx - 1;
                            if (cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei) {
                                wid44 = this.wid;
                                var1896 = this.collisions[var1879 + cy * this.wid] & 1 != 0;
                            } else {
                                var1896 = true;
                            }
                            if (var1896) {
                                var1898 = cx - 1;
                                var1900 = cy - 1;
                                if (var1898 >= 0 && var1898 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                                    wid45 = this.wid;
                                    var1917 = this.collisions[var1898 + var1900 * this.wid] & 1 != 0;
                                } else {
                                    var1917 = true;
                                }
                                var1918 = !var1917;
                            } else {
                                var1918 = false;
                            }
                            if (var1918) {
                                if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                                    wid46 = this.wid;
                                    if (this.collisions[cx + cy * this.wid] & 512 == 0) {
                                        var1936 = cx - 1;
                                        var1956 = !(var1936 >= 0 && var1936 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var1936 + (cy - 1) * this.wid] & 512 != 0);
                                    } else {
                                        var1956 = false;
                                    }
                                } else {
                                    var1936 = cx - 1;
                                    var1956 = !(var1936 >= 0 && var1936 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var1936 + (cy - 1) * this.wid] & 512 != 0);
                                }
                            } else {
                                var1956 = false;
                            }
                            if (var1956) {
                                this.addSpot(9, cx, cy);
                            }
                            var1961 = cx + 1;
                            if (cx + 1 >= 0 && cx + 1 < this.wid && cy >= 0 && cy < this.hei) {
                                wid47 = this.wid;
                                var1978 = this.collisions[var1961 + cy * this.wid] & 1 != 0;
                            } else {
                                var1978 = true;
                            }
                            if (var1978) {
                                var1980 = cx + 1;
                                var1982 = cy - 1;
                                if (var1980 >= 0 && var1980 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                                    wid48 = this.wid;
                                    var1999 = this.collisions[var1980 + var1982 * this.wid] & 1 != 0;
                                } else {
                                    var1999 = true;
                                }
                                var2000 = !var1999;
                            } else {
                                var2000 = false;
                            }
                            if (var2000) {
                                if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                                    wid49 = this.wid;
                                    if (this.collisions[cx + cy * this.wid] & 512 == 0) {
                                        var2018 = cx + 1;
                                        var2038 = !(var2018 >= 0 && var2018 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var2018 + (cy - 1) * this.wid] & 512 != 0);
                                    } else {
                                        var2038 = false;
                                    }
                                } else {
                                    var2018 = cx + 1;
                                    var2038 = !(var2018 >= 0 && var2018 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var2018 + (cy - 1) * this.wid] & 512 != 0);
                                }
                            } else {
                                var2038 = false;
                            }
                            if (var2038) {
                                this.addSpot(10, cx, cy);
                            }
                        }
                        var2043 = cy + 1;
                        if (cx >= 0 && cx < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                            wid50 = this.wid;
                            var2060 = this.collisions[cx + var2043 * this.wid] & 1 != 0;
                        } else {
                            var2060 = true;
                        }
                        if (var2060) {
                            var2062 = cx;
                            var2063 = cy;
                            this.addSpot(11, var2062, var2063);
                            var2065 = cy - 1;
                            if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                                wid51 = this.wid;
                                var2082 = this.collisions[cx + var2065 * this.wid] & 1 != 0;
                            } else {
                                var2082 = true;
                            }
                            if (!var2082) {
                                if (cx >= 0 && cx < this.wid && cy - 2 >= 0 && cy - 2 < this.hei) {
                                    wid52 = this.wid;
                                    var2101 = this.collisions[cx + (cy - 2) * this.wid] & 1 != 0;
                                } else {
                                    var2101 = true;
                                }
                            } else {
                                var2101 = false;
                            }
                            if (var2101) {
                                var2103 = cx;
                                var2104 = cy;
                                this.addSpot(16, var2103, var2104);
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
        var var9: Int;
        var cy: Int;
        var var54: Bool;
        var cy1: Int;
        var maxY: Int = 0;
        var var22: Int = (lx - 1 < 0 ? 0 : lx - 1);
        var var23: Int = rx + 2;
        var arg0Wid: Int = this.wid;
        if (arg0Wid < var23) {
            var9 = arg0Wid;
        } else {
            var9 = var23;
        }
        for (cx in var22...var9) {
            cy = this.hei - 1;
            while (maxY < cy) {
                if (cx < 0 || cx >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx + cy * this.wid] & 1 != 0) {
                    var54 = !(cx < 0 || cx >= this.wid || cy - 1 < 0 || cy - 1 >= this.hei || this.collisions[cx + (cy - 1) * this.wid] & 1 != 0);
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
        var var57: Int = rx + 1;
        for (cx1 in lx...var57) {
            cy1 = maxY + Std.int(cast 8);
            this.addSpot(12, cx1, cy1);
            this.addSpot(12, cx1, cy1 + 1);
            this.addSpot(12, cx1, cy1 + 2);
        }
    };
            var sx: Int = -1;
            var wid53: Int = this.wid;
            for (cx in 0...wid53) {
                hei5 = this.hei;
                var2119 = this.hei - 1;
                if (cx >= 0 && cx < this.wid && var2119 >= 0 && var2119 < this.hei) {
                    wid54 = this.wid;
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
        var hei2: Int;
        var var13: Bool;
        var var58: Bool;
        var d: Int;
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            hei2 = this.hei;
            for (cy in 0...hei2) {
                if (this.collisions[cx + cy * this.wid] & 8 != 0) {
                    var13 = cx < 0 || cx >= this.wid || cy - 1 < 0 || cy - 1 >= this.hei || this.collisions[cx + (cy - 1) * this.wid] & 1 != 0;
                } else {
                    var13 = false;
                }
                if (var13) {
                    var58 = !(cx >= 0 && cx < this.wid && cy - 2 >= 0 && cy - 2 < this.hei && this.collisions[cx + (cy - 2) * this.wid] & 512 != 0);
                } else {
                    var58 = false;
                }
                if (var58) {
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
        var cx: Int;
        var cy: Int;
        var mKind: String;
        var var87: Int;
        var h: Int;
        var y: Int;
        var d: Int;
        var collisions2: Array<Int>;
        var var114: Int;
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                cx = r.x + m.cx;
                cy = r.y + m.cy;
                mKind = m.kind;
                switch (mKind) {
                    case "ATDoorOrange", "ATMDoor", "BossDoor", "CardLockedDoor", "KeyLockedDoor", "MoneyDoor", "TimedDoor", "TriggeredDoor", "TwitchDoor":
                        var87 = 4;
                        h = 4;
                    case "Door":
                        var87 = 3;
                        h = 3;
                    default:
                        var87 = 0;
                        h = 0;
                }
                if (var87 > 0) {
                    y = cy - h;
                    while (y >= 0) {
                        if (cx < 0 || cx >= this.wid || y < 0 || y >= this.hei || this.collisions[cx + y * this.wid] & 1 != 0) {
                            break;
                        }
                        d = this.collisions[cx + y * this.wid];
                        d = d | 1;
                        collisions2 = this.collisions;
                        var114 = cx + y * this.wid;
                        collisions2[var114] = d;
                        y--;
                    }
                }
            }
        }
    }

    public function computeCollisionMarkers(): Void {
        var mCustomId: String;
        var colType: ColType;
        var mWidth: Int;
        var mHeight: Int;
        var cx: Int;
        var cy: Int;
        var fromColType2: Int;
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "OverrideColOutside" && r.flags.value & 8 != 0) {
                    mCustomId = m.customId;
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
                    mWidth = m.width;
                    for (xOff in 0...mWidth) {
                        mHeight = m.height;
                        for (yOff in 0...mHeight) {
                            cx = r.x + m.cx + xOff;
                            cy = r.y + m.cy + yOff;
                            fromColType2 = CollisionData.fromColType(colType);
                            this.collisions[cx + cy * this.wid] = fromColType2;
                        }
                    }
                }
            }
        }
    }

    public function initDecoFlags(): Void {
        var cx: Int;
        var hei2: Int;
        var wid2: Int;
        var wid5: Int;
        var wid6: Int;
        var var87: Int;
        var decoGrid2: Array<Int>;
        var wid7: Int;
        var wid8: Int;
        var var117: Int;
        var decoGrid3: Array<Int>;
        var wid9: Int;
        var var134: Int;
        var decoGrid4: Array<Int>;
        var wid10: Int;
        var var151: Int;
        var decoGrid5: Array<Int>;
        var mKind: String;
        var mCx: Int;
        var var276: Int;
        var mCy2: Int;
        var var279: Int;
        var wid11: Int;
        var var282: Int;
        var decoGrid6: Array<Int>;
        var mCx2: Int;
        var var297: Int;
        var mCy3: Int;
        var var300: Int;
        var wid12: Int;
        var var305: Int;
        var decoGrid7: Array<Int>;
        var mCx3: Int;
        var var320: Int;
        var mCy4: Int;
        var var323: Int;
        var wid13: Int;
        var var328: Int;
        var decoGrid8: Array<Int>;
        var mWidth: Int;
        var mHeight: Int;
        var mCx4: Int;
        var var348: Int;
        var mCy: Int;
        var var351: Int;
        var wid14: Int;
        var var354: Int;
        var decoGrid9: Array<Int>;
        var mWidth2: Int;
        var mCx5: Int;
        var var371: Int;
        var mCy5: Int;
        var var374: Int;
        var wid15: Int;
        var var379: Int;
        var decoGrid10: Array<Int>;
        var mCx6: Int;
        var var395: Int;
        var mCy6: Int;
        var var398: Int;
        var wid16: Int;
        var var403: Int;
        var decoGrid11: Array<Int>;
        var mCx7: Int;
        var var419: Int;
        var mCy7: Int;
        var var422: Int;
        var wid17: Int;
        var var427: Int;
        var decoGrid12: Array<Int>;
        var mWidth3: Int;
        var mCx8: Int;
        var var445: Int;
        var mCy8: Int;
        var var448: Int;
        var wid18: Int;
        var var453: Int;
        var decoGrid13: Array<Int>;
        var mCx9: Int;
        var var469: Int;
        var mCy9: Int;
        var var472: Int;
        var wid19: Int;
        var var475: Int;
        var decoGrid14: Array<Int>;
        var mWidth4: Int;
        var mHeight2: Int;
        var mCx10: Int;
        var var495: Int;
        var mCy10: Int;
        var var499: Int;
        var wid20: Int;
        var var502: Int;
        var decoGrid15: Array<Int>;
        var mCx11: Int;
        var var518: Int;
        var mCy11: Int;
        var var522: Int;
        var wid21: Int;
        var var525: Int;
        var decoGrid16: Array<Int>;
        var mCx12: Int;
        var var541: Int;
        var mCy12: Int;
        var var545: Int;
        var wid22: Int;
        var var548: Int;
        var decoGrid17: Array<Int>;
        var mCx13: Int;
        var var564: Int;
        var mCy13: Int;
        var var568: Int;
        var wid23: Int;
        var var571: Int;
        var decoGrid18: Array<Int>;
        var mCx14: Int;
        var var587: Int;
        var mCy14: Int;
        var var591: Int;
        var wid24: Int;
        var var594: Int;
        var decoGrid19: Array<Int>;
        var mCx15: Int;
        var var611: Int;
        var mCy15: Int;
        var var614: Int;
        var wid25: Int;
        var var619: Int;
        var decoGrid20: Array<Int>;
        var mCx16: Int;
        var var634: Int;
        var mCy16: Int;
        var var637: Int;
        var wid26: Int;
        var var642: Int;
        var decoGrid21: Array<Int>;
        var mCx17: Int;
        var var659: Int;
        var mCy17: Int;
        var var662: Int;
        var wid27: Int;
        var var667: Int;
        var decoGrid22: Array<Int>;
        var mWidth5: Int;
        var mHeight3: Int;
        var mCx18: Int;
        var var688: Int;
        var mCy18: Int;
        var var692: Int;
        var wid28: Int;
        var var695: Int;
        var decoGrid23: Array<Int>;
        var mWidth6: Int;
        var var711: Int;
        var mHeight4: Int;
        var var715: Int;
        var mCx19: Int;
        var var721: Int;
        var mCy19: Int;
        var var725: Int;
        var wid29: Int;
        var var730: Int;
        var decoGrid24: Array<Int>;
        var mWidth7: Int;
        var mHeight5: Int;
        var mCx20: Int;
        var var750: Int;
        var mCy20: Int;
        var var754: Int;
        var wid30: Int;
        var var759: Int;
        var decoGrid25: Array<Int>;
        var mWidth8: Int;
        var mHeight6: Int;
        var mCx21: Int;
        var var779: Int;
        var mCy21: Int;
        var var783: Int;
        var wid31: Int;
        var var786: Int;
        var decoGrid26: Array<Int>;
        var mWidth9: Int;
        var mHeight7: Int;
        var mCx22: Int;
        var var806: Int;
        var mCy22: Int;
        var var810: Int;
        var wid32: Int;
        var var813: Int;
        var decoGrid27: Array<Int>;
        var mWidth10: Int;
        var var829: Int;
        var mHeight8: Int;
        var var833: Int;
        var mCx23: Int;
        var var839: Int;
        var mCy23: Int;
        var var843: Int;
        var wid33: Int;
        var var848: Int;
        var decoGrid28: Array<Int>;
        var mWidth11: Int;
        var mHeight9: Int;
        var mCx24: Int;
        var var868: Int;
        var mCy24: Int;
        var var872: Int;
        var wid34: Int;
        var var875: Int;
        var decoGrid29: Array<Int>;
        var cy1: Int;
        var iKind: tool.InventItemKind;
        var var27: String = "";
        var wid35: Int;
        var var912: Int;
        var decoGrid30: Array<Int>;
        var wid36: Int;
        var var929: Int;
        var decoGrid31: Array<Int>;
        var wid37: Int;
        var var974: Int;
        var decoGrid32: Array<Int>;
        var wid38: Int;
        var var991: Int;
        var decoGrid33: Array<Int>;
        var wid39: Int;
        var var1006: Int;
        var decoGrid34: Array<Int>;
        var wid40: Int;
        var var1023: Int;
        var decoGrid35: Array<Int>;
        var hei3: Int;
        var wid42: Int;
        var var29: Bool;
        var var1057: Int;
        var wid43: Int;
        var var32: Bool;
        var var1074: Bool;
        var var1076: Int;
        var wid44: Int;
        var var1093: Bool;
        var var1095: Int;
        var wid45: Int;
        var var33: Bool;
        var wid46: Int;
        var var1123: Int;
        var decoGrid36: Array<Int>;
        var var1137: Int;
        var wid47: Int;
        var var1154: Bool;
        var var1156: Int;
        var wid3: Int;
        var var34: Bool;
        var wid48: Int;
        var var1183: Int;
        var decoGrid37: Array<Int>;
        var rWid: Int;
        var var1205: Int;
        var rHei: Int;
        var var1209: Int;
        var wid49: Int;
        var var1226: Bool;
        var wid50: Int;
        var var1244: Int;
        var wid51: Int;
        var var1261: Bool;
        var wid52: Int;
        var var1280: Bool;
        var wid53: Int;
        var var1290: Int;
        var wid54: Int;
        var bgWall: Bool;
        var rFlags: hxbit.EnumFlagsProxy.EnumFlagsData;
        var transp: Bool;
        var wid55: Int;
        var var1373: Int;
        var decoGrid38: Array<Int>;
        var hei4: Int;
        var wid57: Int;
        var var1393: Int;
        var var1396: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var37: SpotFlags;
        var var1402: Int;
        var wid58: Int;
        var var1412: Int;
        var var1415: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1418: SpotFlags;
        var var1422: Int;
        var var1428: Bool;
        var wid59: Int;
        var var1432: Int;
        var decoGrid39: Array<Int>;
        var wid60: Int;
        var var1461: Bool;
        var wid61: Int;
        var var1464: Int;
        var decoGrid40: Array<Int>;
        var wid62: Int;
        var var1494: Int;
        var wid63: Int;
        var var1511: Bool;
        var wid64: Int;
        var var1530: Bool;
        var wid65: Int;
        var var1533: Int;
        var decoGrid41: Array<Int>;
        var collisions2: Array<Int>;
        var wid66: Int;
        var var1549: Int;
        var wid67: Int;
        var var1563: Int;
        var decoGrid42: Array<Int>;
        var hei5: Int;
        var wid68: Int;
        var var1586: Int;
        var var1596: Bool;
        var wid69: Int;
        var var1599: Int;
        var decoGrid43: Array<Int>;
        var hei6: Int;
        var wid70: Int;
        var wid71: Int;
        var var1633: Int;
        var decoGrid44: Array<Int>;
        var var1646: Int;
        var var1648: Int;
        var var1667: Bool;
        var var1668: Int;
        var var1670: Int;
        var var1671: Array<Int>;
        var var1673: Int;
        var var1684: Int;
        var var1689: Array<Int>;
        var var1690: Int;
        var var1692: Int;
        var var1694: Int;
        var var39: Bool;
        var var1736: Int;
        var var1738: Int;
        var var1739: Array<Int>;
        var var1752: Int;
        var var1769: Bool;
        var var1771: Int;
        var var1781: Int;
        var var41: Bool;
        var var1790: Int;
        var var1792: Int;
        var var1793: Array<Int>;
        var wid72: Int;
        var wid73: Int;
        var var1824: Bool;
        var wid74: Int;
        var var1827: Int;
        var decoGrid45: Array<Int>;
        var var1841: Int;
        var wid75: Int;
        var var1859: Int;
        var wid76: Int;
        var var1876: Bool;
        var wid77: Int;
        var var1895: Bool;
        var wid78: Int;
        var var1898: Int;
        var decoGrid46: Array<Int>;
        var var1912: Int;
        var wid79: Int;
        var var1929: Bool;
        var wid80: Int;
        var var1948: Bool;
        var wid81: Int;
        var var1951: Int;
        var decoGrid47: Array<Int>;
        var var42: Int = this.wid * this.hei;
        var var4: Array<Int> = ([] : Array<Int>);
        if (var42 > 0) {
            var4[var42 - 1] = cast(null, Int);
        }
        this.decoGrid = var4;
        this.parser = new Parser(this.decoGrid, this.wid, this.hei);
        var decoGridLength: Int = this.decoGrid.length;
        for (i1 in 0...decoGridLength) {
            this.decoGrid[i1] = 0;
        }
        var wid4: Int = this.wid;
        for (cx in 0...wid4) {
            hei2 = this.hei;
            for (cy in 0...hei2) {
                wid2 = this.wid;
                if (this.collisions[cx + cy * this.wid] & 16 != 0) {
                    wid5 = this.wid;
                    if (this.collisions[cx + cy * this.wid] & 32 == 0) {
                        wid6 = this.wid;
                        var87 = cx + cy * this.wid;
                        decoGrid2 = this.decoGrid;
                        decoGrid2[var87] = decoGrid2[var87] | 16384;
                        wid7 = this.wid;
                        if (this.collisions[cx + (cy - 1) * this.wid] & 16 == 0) {
                            wid8 = this.wid;
                            var117 = cx + (cy - 1) * this.wid;
                            decoGrid3 = this.decoGrid;
                            decoGrid3[var117] = decoGrid3[var117] | 16384;
                            wid9 = this.wid;
                            var134 = cx + (cy - 1) * this.wid;
                            decoGrid4 = this.decoGrid;
                            decoGrid4[var134] = decoGrid4[var134] | 128;
                            wid10 = this.wid;
                            var151 = cx + (cy - 2) * this.wid;
                            decoGrid5 = this.decoGrid;
                            decoGrid5[var151] = decoGrid5[var151] | 32768;
                        }
                    }
                }
            }
        }
        var r: Room = null;
        for (r_it in this.rooms) {
            r = r_it;
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                mKind = m.kind;
                switch (mKind) {
                    case "ATDoorOrange", "ATMDoor", "BossDoor", "CardLockedDoor", "Door", "KeyLockedDoor":
                        mCx = m.cx;
                        var276 = r.x + m.cx;
                        mCy2 = m.cy;
                        var279 = r.y + m.cy;
                        wid11 = this.wid;
                        var282 = var276 + var279 * this.wid;
                        decoGrid6 = this.decoGrid;
                        decoGrid6[var282] = decoGrid6[var282] | 131072;
                        mCx2 = m.cx;
                        var297 = r.x + m.cx;
                        mCy3 = m.cy;
                        var300 = r.y + m.cy;
                        wid12 = this.wid;
                        var305 = var297 + (var300 - 1) * this.wid;
                        decoGrid7 = this.decoGrid;
                        decoGrid7[var305] = decoGrid7[var305] | 131072;
                        mCx3 = m.cx;
                        var320 = r.x + m.cx;
                        mCy4 = m.cy;
                        var323 = r.y + m.cy;
                        wid13 = this.wid;
                        var328 = var320 + (var323 - 2) * this.wid;
                        decoGrid8 = this.decoGrid;
                        decoGrid8[var328] = decoGrid8[var328] | 131072;
                    case "BreakableGround":
                        mWidth = m.width;
                        for (x in 0...mWidth) {
                            mHeight = m.height;
                            for (y in 0...mHeight) {
                                mCx4 = m.cx;
                                var348 = r.x + m.cx + x;
                                mCy = m.cy;
                                var351 = r.y + m.cy + y;
                                wid14 = this.wid;
                                var354 = var348 + var351 * this.wid;
                                decoGrid9 = this.decoGrid;
                                decoGrid9[var354] = decoGrid9[var354] | 262144;
                            }
                        }
                        mWidth2 = m.width;
                        for (x in 0...mWidth2) {
                            mCx5 = m.cx;
                            var371 = r.x + m.cx + x;
                            mCy5 = m.cy;
                            var374 = r.y + m.cy;
                            wid15 = this.wid;
                            var379 = var371 + (var374 - 1) * this.wid;
                            decoGrid10 = this.decoGrid;
                            decoGrid10[var379] = decoGrid10[var379] | 512;
                            mCx6 = m.cx;
                            var395 = r.x + m.cx + x;
                            mCy6 = m.cy;
                            var398 = r.y + m.cy;
                            wid16 = this.wid;
                            var403 = var395 + (var398 - 1) * this.wid;
                            decoGrid11 = this.decoGrid;
                            decoGrid11[var403] = decoGrid11[var403] | 2;
                            mCx7 = m.cx;
                            var419 = r.x + m.cx + x;
                            mCy7 = m.cy;
                            var422 = r.y + m.cy;
                            wid17 = this.wid;
                            var427 = var419 + (var422 - 1) * this.wid;
                            decoGrid12 = this.decoGrid;
                            decoGrid12[var427] = decoGrid12[var427] | 134217728;
                        }
                    case "BreakableOneWay":
                        mWidth3 = m.width;
                        for (x in 0...mWidth3) {
                            mCx8 = m.cx;
                            var445 = r.x + m.cx + x;
                            mCy8 = m.cy;
                            var448 = r.y + m.cy;
                            wid18 = this.wid;
                            var453 = var445 + (var448 - 1) * this.wid;
                            decoGrid13 = this.decoGrid;
                            decoGrid13[var453] = decoGrid13[var453] | 524288;
                            mCx9 = m.cx;
                            var469 = r.x + m.cx + x;
                            mCy9 = m.cy;
                            var472 = r.y + m.cy;
                            wid19 = this.wid;
                            var475 = var469 + var472 * this.wid;
                            decoGrid14 = this.decoGrid;
                            decoGrid14[var475] = decoGrid14[var475] | 524288;
                        }
                    case "BreakableTile":
                        mWidth4 = m.width;
                        for (x in 0...mWidth4) {
                            mHeight2 = m.height;
                            for (y in 0...mHeight2) {
                                mCx10 = m.cx;
                                var495 = r.x + m.cx + x;
                                mCy10 = m.cy;
                                var499 = r.y + m.cy + y;
                                wid20 = this.wid;
                                var502 = var495 + var499 * this.wid;
                                decoGrid15 = this.decoGrid;
                                decoGrid15[var502] = decoGrid15[var502] | 32;
                                mCx11 = m.cx;
                                var518 = r.x + m.cx + x;
                                mCy11 = m.cy;
                                var522 = r.y + m.cy + y;
                                wid21 = this.wid;
                                var525 = var518 + var522 * this.wid;
                                decoGrid16 = this.decoGrid;
                                decoGrid16[var525] = decoGrid16[var525] | 64;
                                mCx12 = m.cx;
                                var541 = r.x + m.cx + x;
                                mCy12 = m.cy;
                                var545 = r.y + m.cy + y;
                                wid22 = this.wid;
                                var548 = var541 + var545 * this.wid;
                                decoGrid17 = this.decoGrid;
                                decoGrid17[var548] = decoGrid17[var548] | 262144;
                                mCx13 = m.cx;
                                var564 = r.x + m.cx + x;
                                mCy13 = m.cy;
                                var568 = r.y + m.cy + y;
                                wid23 = this.wid;
                                var571 = var564 + var568 * this.wid;
                                decoGrid18 = this.decoGrid;
                                decoGrid18[var571] = decoGrid18[var571] | 2;
                                mCx14 = m.cx;
                                var587 = r.x + m.cx + x;
                                mCy14 = m.cy;
                                var591 = r.y + m.cy + y;
                                wid24 = this.wid;
                                var594 = var587 + var591 * this.wid;
                                decoGrid19 = this.decoGrid;
                                decoGrid19[var594] = decoGrid19[var594] | 268435456;
                            }
                        }
                    case "CarnivorousPlant":
                        mCx15 = m.cx;
                        var611 = r.x + m.cx - 1;
                        mCy15 = m.cy;
                        var614 = r.y + m.cy;
                        wid25 = this.wid;
                        var619 = var611 + (var614 - 1) * this.wid;
                        decoGrid20 = this.decoGrid;
                        decoGrid20[var619] = decoGrid20[var619] | 2;
                        mCx16 = m.cx;
                        var634 = r.x + m.cx;
                        mCy16 = m.cy;
                        var637 = r.y + m.cy;
                        wid26 = this.wid;
                        var642 = var634 + (var637 - 1) * this.wid;
                        decoGrid21 = this.decoGrid;
                        decoGrid21[var642] = decoGrid21[var642] | 2;
                        mCx17 = m.cx;
                        var659 = r.x + m.cx + 1;
                        mCy17 = m.cy;
                        var662 = r.y + m.cy;
                        wid27 = this.wid;
                        var667 = var659 + (var662 - 1) * this.wid;
                        decoGrid22 = this.decoGrid;
                        decoGrid22[var667] = decoGrid22[var667] | 2;
                    case "CustomDeco":
                        if (m.customId != "noHoles") {
                            continue;
                        }
                        mWidth5 = m.width;
                        for (x in 0...mWidth5) {
                            mHeight3 = m.height;
                            for (y in 0...mHeight3) {
                                mCx18 = m.cx;
                                var688 = r.x + m.cx + x;
                                mCy18 = m.cy;
                                var692 = r.y + m.cy + y;
                                wid28 = this.wid;
                                var695 = var688 + var692 * this.wid;
                                decoGrid23 = this.decoGrid;
                                decoGrid23[var695] = decoGrid23[var695] | 32;
                            }
                        }
                    case "FakeBlackWall":
                        mWidth6 = m.width;
                        var711 = m.width + 2;
                        for (x in 0...var711) {
                            mHeight4 = m.height;
                            var715 = m.height + 2;
                            for (y in 0...var715) {
                                mCx19 = m.cx;
                                var721 = r.x + m.cx + x - 1;
                                mCy19 = m.cy;
                                var725 = r.y + m.cy + y;
                                wid29 = this.wid;
                                var730 = var721 + (var725 - 1) * this.wid;
                                decoGrid24 = this.decoGrid;
                                decoGrid24[var730] = decoGrid24[var730] | 268435456;
                            }
                        }
                    case "FlipPF", "UnstablePF":
                        mWidth7 = m.width;
                        for (x in 0...mWidth7) {
                            mHeight5 = m.height;
                            for (y in 0...mHeight5) {
                                mCx20 = m.cx;
                                var750 = r.x + m.cx + x;
                                mCy20 = m.cy;
                                var754 = r.y + m.cy + y;
                                wid30 = this.wid;
                                var759 = var750 + (var754 - 1) * this.wid;
                                decoGrid25 = this.decoGrid;
                                decoGrid25[var759] = decoGrid25[var759] | 524288;
                            }
                        }
                    case "Lava":
                        mWidth8 = m.width;
                        for (x in 0...mWidth8) {
                            mHeight6 = m.height;
                            for (y in 0...mHeight6) {
                                mCx21 = m.cx;
                                var779 = r.x + m.cx + x;
                                mCy21 = m.cy;
                                var783 = r.y + m.cy + y;
                                wid31 = this.wid;
                                var786 = var779 + var783 * this.wid;
                                decoGrid26 = this.decoGrid;
                                decoGrid26[var786] = decoGrid26[var786] | 2;
                            }
                        }
                    case "SecretBlackWall":
                        mWidth9 = m.width;
                        for (x in 0...mWidth9) {
                            mHeight7 = m.height;
                            for (y in 0...mHeight7) {
                                mCx22 = m.cx;
                                var806 = r.x + m.cx + x;
                                mCy22 = m.cy;
                                var810 = r.y + m.cy + y;
                                wid32 = this.wid;
                                var813 = var806 + var810 * this.wid;
                                decoGrid27 = this.decoGrid;
                                decoGrid27[var813] = decoGrid27[var813] | 64;
                            }
                        }
                        mWidth10 = m.width;
                        var829 = m.width + 2;
                        for (x in 0...var829) {
                            mHeight8 = m.height;
                            var833 = m.height + 2;
                            for (y in 0...var833) {
                                mCx23 = m.cx;
                                var839 = r.x + m.cx + x - 1;
                                mCy23 = m.cy;
                                var843 = r.y + m.cy + y;
                                wid33 = this.wid;
                                var848 = var839 + (var843 - 1) * this.wid;
                                decoGrid28 = this.decoGrid;
                                decoGrid28[var848] = decoGrid28[var848] | 268435456;
                            }
                        }
                    case "Water":
                        mWidth11 = m.width;
                        for (x in 0...mWidth11) {
                            mHeight9 = m.height;
                            for (y in 0...mHeight9) {
                                mCx24 = m.cx;
                                var868 = r.x + m.cx + x;
                                mCy24 = m.cy;
                                var872 = r.y + m.cy + y;
                                wid34 = this.wid;
                                var875 = var868 + var872 * this.wid;
                                decoGrid29 = this.decoGrid;
                                decoGrid29[var875] = decoGrid29[var875] | 2097152;
                            }
                        }
                    default:
                        continue;
                }
            }
            for (kind in (cast r.loots : Array<RoomLoot>)) {
                switch ((kind : RoomLoot)) {
                    case FreeItem(enumParam1845, enumParam1844, i, onAltar):
                        cy1 = enumParam1844;
                        cx = enumParam1845;
                        iKind = i.kind;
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
                                wid35 = this.wid;
                                var912 = enumParam1845 + enumParam1844 * this.wid;
                                decoGrid30 = this.decoGrid;
                                decoGrid30[var912] = decoGrid30[var912] | 2;
                                wid36 = this.wid;
                                var929 = enumParam1845 + (enumParam1844 - 1) * this.wid;
                                decoGrid31 = this.decoGrid;
                                decoGrid31[var929] = decoGrid31[var929] | 2;
                            }
                        } else {
                            switch (var27) {
                                case "AnyUp", "BrutalityUp", "QuarterUp", "SurvivalUp", "TacticUp":
                                    wid39 = this.wid;
                                    var1006 = enumParam1845 + enumParam1844 * this.wid;
                                    decoGrid34 = this.decoGrid;
                                    decoGrid34[var1006] = decoGrid34[var1006] | 2;
                                    wid40 = this.wid;
                                    var1023 = enumParam1845 + (enumParam1844 - 1) * this.wid;
                                    decoGrid35 = this.decoGrid;
                                    decoGrid35[var1023] = decoGrid35[var1023] | 2;
                                default:
                                    if (!onAltar) {
                                        continue;
                                    }
                                    wid37 = this.wid;
                                    var974 = enumParam1845 + enumParam1844 * this.wid;
                                    decoGrid32 = this.decoGrid;
                                    decoGrid32[var974] = decoGrid32[var974] | 2;
                                    wid38 = this.wid;
                                    var991 = enumParam1845 + (enumParam1844 - 1) * this.wid;
                                    decoGrid33 = this.decoGrid;
                                    decoGrid33[var991] = decoGrid33[var991] | 2;
                            }
                        }
                    default:
                }
            }
        }
        var wid41: Int = this.wid;
        for (cx1 in 0...wid41) {
            hei3 = this.hei;
            for (cy in 0...hei3) {
                if (cx1 >= 0 && cx1 < this.wid && cy >= 0 && cy < this.hei) {
                    wid42 = this.wid;
                    var29 = this.collisions[cx1 + cy * this.wid] & 1 != 0;
                } else {
                    var29 = true;
                }
                if (!var29) {
                    var1057 = cy + 1;
                    if (cx1 >= 0 && cx1 < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                        wid43 = this.wid;
                        var32 = this.collisions[cx1 + var1057 * this.wid] & 1 != 0;
                    } else {
                        var32 = true;
                    }
                    var1074 = !var32;
                } else {
                    var1074 = false;
                }
                if (var1074) {
                    var1076 = cx1 + 1;
                    if (cx1 + 1 >= 0 && cx1 + 1 < this.wid && cy >= 0 && cy < this.hei) {
                        wid44 = this.wid;
                        var1093 = this.collisions[var1076 + cy * this.wid] & 1 != 0;
                    } else {
                        var1093 = true;
                    }
                    if (!var1093) {
                        var1095 = cx1 + 1;
                        if (var1095 >= 0 && var1095 < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                            wid45 = this.wid;
                            var33 = this.collisions[var1095 + (cy + 1) * this.wid] & 1 != 0;
                        } else {
                            var33 = true;
                        }
                    } else {
                        var33 = false;
                    }
                    if (var33 && this.getGroundY(cx1, cy + 1) - cy >= 2) {
                        wid46 = this.wid;
                        var1123 = cx1 + 1 + cy * this.wid;
                        decoGrid36 = this.decoGrid;
                        decoGrid36[var1123] = decoGrid36[var1123] | 1024;
                    }
                    var1137 = cx1 - 1;
                    if (cx1 - 1 >= 0 && cx1 - 1 < this.wid && cy >= 0 && cy < this.hei) {
                        wid47 = this.wid;
                        var1154 = this.collisions[var1137 + cy * this.wid] & 1 != 0;
                    } else {
                        var1154 = true;
                    }
                    if (!var1154) {
                        var1156 = cx1 - 1;
                        if (var1156 >= 0 && var1156 < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                            wid3 = this.wid;
                            var34 = this.collisions[var1156 + (cy + 1) * this.wid] & 1 != 0;
                        } else {
                            var34 = true;
                        }
                    } else {
                        var34 = false;
                    }
                    if (var34 && this.getGroundY(cx1, cy + 1) - cy >= 2) {
                        wid48 = this.wid;
                        var1183 = cx1 - 1 + cy * this.wid;
                        decoGrid37 = this.decoGrid;
                        decoGrid37[var1183] = decoGrid37[var1183] | 1024;
                    }
                }
            }
        }
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            rWid = r.wid;
            var1205 = r.x + r.wid;
            for (cx in r.x...var1205) {
                rHei = r.hei;
                var1209 = r.y + r.hei;
                for (cy in r.y...var1209) {
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        wid49 = this.wid;
                        var1226 = this.collisions[cx + cy * this.wid] & 225 == 1;
                    } else {
                        var1226 = true;
                    }
                    if (var1226) {
                        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                            wid50 = this.wid;
                            if (this.collisions[cx + cy * this.wid] & 8 != 0) {
                                var1244 = cy + 1;
                                if (cx >= 0 && cx < this.wid && cy + 1 >= 0 && cy + 1 < this.hei) {
                                    wid51 = this.wid;
                                    var1261 = this.collisions[cx + var1244 * this.wid] & 1 != 0;
                                } else {
                                    var1261 = true;
                                }
                                if (var1261) {
                                    if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                                        wid52 = this.wid;
                                        var1280 = this.collisions[cx + (cy - 1) * this.wid] & 512 != 0;
                                    } else {
                                        var1280 = false;
                                    }
                                } else {
                                    var1280 = true;
                                }
                            } else {
                                var1280 = false;
                            }
                        } else {
                            var1280 = false;
                        }
                    } else {
                        var1280 = true;
                    }
                    if (!var1280) {
                        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                            wid53 = this.wid;
                            var1290 = this.decoGrid[cx + cy * this.wid];
                        } else {
                            var1290 = 0;
                        }
                        if (var1290 & 16384 == 0) {
                            if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                                wid54 = this.wid;
                                bgWall = this.collisions[cx + cy * this.wid] & 64 != 0;
                            } else {
                                bgWall = false;
                            }
                        } else {
                            bgWall = true;
                        }
                    } else {
                        bgWall = true;
                    }
                    rFlags = r.flags;
                    if (r.flags.value & 8 != 0 && r.flags.value & 16 == 0) {
                        transp = true;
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
                        wid55 = this.wid;
                        var1373 = cx + cy * this.wid;
                        decoGrid38 = this.decoGrid;
                        decoGrid38[var1373] = decoGrid38[var1373] | 8;
                    }
                }
            }
        }
        var wid56: Int = this.wid;
        for (cx1 in 0...wid56) {
            hei4 = this.hei;
            for (cy1 in 0...hei4) {
                wid57 = this.wid;
                var1393 = cx1 + cy1 * this.wid;
                if (var1393 >= this.fastSpots.length) {
                    var1396 = false;
                } else {
                    fastSpots2 = cast this.fastSpots;
                    var37 = this.fastSpots[var1393];
                    if (var37 != null) {
                        if (31 < 12) {
                            var1402 = var37.high;
                        } else {
                            var1402 = var37.low;
                        }
                        var1396 = var1402 & 1 << 12 != 0;
                    } else {
                        var1396 = false;
                    }
                }
                if (var1396) {
                    wid58 = this.wid;
                    var1412 = cx1 + (cy1 - 1) * this.wid;
                    if (var1412 >= this.fastSpots.length) {
                        var1415 = false;
                    } else {
                        fastSpots3 = cast this.fastSpots;
                        var1418 = this.fastSpots[var1412];
                        if (var1418 != null) {
                            if (31 < 12) {
                                var1422 = var1418.high;
                            } else {
                                var1422 = var1418.low;
                            }
                            var1415 = var1422 & 1 << 12 != 0;
                        } else {
                            var1415 = false;
                        }
                    }
                    var1428 = !var1415;
                } else {
                    var1428 = false;
                }
                if (var1428) {
                    wid59 = this.wid;
                    var1432 = cx1 + cy1 * this.wid;
                    decoGrid39 = this.decoGrid;
                    decoGrid39[var1432] = decoGrid39[var1432] | 67108864;
                }
                if (cx1 >= 0 && cx1 < this.wid && cy1 >= 0 && cy1 < this.hei) {
                    wid60 = this.wid;
                    var1461 = this.collisions[cx1 + cy1 * this.wid] & 225 == 1;
                } else {
                    var1461 = true;
                }
                if (var1461) {
                    wid61 = this.wid;
                    var1464 = cx1 + cy1 * this.wid;
                    decoGrid40 = this.decoGrid;
                    decoGrid40[var1464] = decoGrid40[var1464] | 64;
                    if (cx1 >= 0 && cx1 < this.wid && cy1 >= 0 && cy1 < this.hei) {
                        wid62 = this.wid;
                        if (this.collisions[cx1 + cy1 * this.wid] & 8 != 0) {
                            var1494 = cy1 + 1;
                            if (cx1 >= 0 && cx1 < this.wid && cy1 + 1 >= 0 && cy1 + 1 < this.hei) {
                                wid63 = this.wid;
                                var1511 = this.collisions[cx1 + var1494 * this.wid] & 1 != 0;
                            } else {
                                var1511 = true;
                            }
                            if (var1511) {
                                if (cx1 >= 0 && cx1 < this.wid && cy1 - 1 >= 0 && cy1 - 1 < this.hei) {
                                    wid64 = this.wid;
                                    var1530 = this.collisions[cx1 + (cy1 - 1) * this.wid] & 512 != 0;
                                } else {
                                    var1530 = false;
                                }
                            } else {
                                var1530 = true;
                            }
                        } else {
                            var1530 = false;
                        }
                    } else {
                        var1530 = false;
                    }
                    if (var1530) {
                        wid65 = this.wid;
                        var1533 = cx1 + cy1 * this.wid;
                        decoGrid41 = this.decoGrid;
                        decoGrid41[var1533] = decoGrid41[var1533] | 128;
                    }
                } else {
                    collisions2 = this.collisions;
                    wid66 = this.wid;
                    var1549 = cx1 + cy1 * this.wid;
                    if (collisions2[var1549] & 160 != 0 && collisions2[var1549] & 256 == 0) {
                        wid67 = this.wid;
                        var1563 = cx1 + cy1 * this.wid;
                        decoGrid42 = this.decoGrid;
                        decoGrid42[var1563] = decoGrid42[var1563] | 256;
                    } else {
                        hei5 = this.hei;
                        if (cy1 < this.hei - 1) {
                            wid68 = this.wid;
                            var1586 = this.collisions[cx1 + (cy1 + 1) * this.wid];
                            var1596 = var1586 & 160 != 0 && var1586 & 256 == 0;
                        } else {
                            var1596 = false;
                        }
                        if (var1596) {
                            wid69 = this.wid;
                            var1599 = cx1 + cy1 * this.wid;
                            decoGrid43 = this.decoGrid;
                            decoGrid43[var1599] = decoGrid43[var1599] | 8192;
                        }
                    }
                    hei6 = this.hei;
                    if (cy1 < this.hei - 1 && cx1 >= 0 && cx1 < this.wid && cy1 >= 0 && cy1 < this.hei) {
                        wid70 = this.wid;
                        if (this.collisions[cx1 + cy1 * this.wid] & 512 != 0) {
                            wid71 = this.wid;
                            var1633 = cx1 + cy1 * this.wid;
                            decoGrid44 = this.decoGrid;
                            decoGrid44[var1633] = decoGrid44[var1633] | 1073741824;
                        } else {
                            var1646 = this.hei;
                            var1648 = this.hei - 1;
                            if (cy1 < var1648) {
                                var1667 = cx1 < 0 || cx1 >= this.wid || cy1 + 1 < 0 || cy1 + 1 >= this.hei || this.collisions[cx1 + (cy1 + 1) * this.wid] & 225 == 1;
                            } else {
                                var1667 = false;
                            }
                            if (var1667) {
                                var1668 = this.wid;
                                var1670 = cx1 + cy1 * var1668;
                                var1671 = this.decoGrid;
                                var1673 = var1671[var1670];
                                var1671[var1670] = var1673 | 512;
                                var1684 = cy1 + 1;
                                if (cx1 >= 0 && cx1 < this.wid && cy1 + 1 >= 0 && cy1 + 1 < this.hei) {
                                    var1689 = this.collisions;
                                    var1690 = this.wid;
                                    var1692 = cx1 + var1684 * var1690;
                                    var1694 = var1689[var1692];
                                    if (var1694 & 8 != 0) {
                                        if (cx1 < 0 || cx1 >= this.wid || var1684 + 1 < 0 || var1684 + 1 >= this.hei || this.collisions[cx1 + (var1684 + 1) * this.wid] & 1 != 0) {
                                            var39 = cx1 >= 0 && cx1 < this.wid && var1684 - 1 >= 0 && var1684 - 1 < this.hei && this.collisions[cx1 + (var1684 - 1) * this.wid] & 512 != 0;
                                        } else {
                                            var39 = true;
                                        }
                                    } else {
                                        var39 = false;
                                    }
                                } else {
                                    var39 = false;
                                }
                                if (var39) {
                                    var1736 = this.wid;
                                    var1738 = cx1 + cy1 * var1736;
                                    var1739 = this.decoGrid;
                                    var1739[var1738] = var1739[var1738] | 2048;
                                }
                                var1752 = cy1 + 2;
                                var1769 = cx1 < 0 || cx1 >= this.wid || cy1 + 2 < 0 || cy1 + 2 >= this.hei || this.collisions[cx1 + var1752 * this.wid] & 1 != 0;
                                if (!var1769) {
                                    var1771 = cy1 + 2;
                                    if (cx1 >= 0 && cx1 < this.wid && cy1 + 2 >= 0 && cy1 + 2 < this.hei) {
                                        var1781 = this.decoGrid[cx1 + var1771 * this.wid];
                                    } else {
                                        var1781 = 0;
                                    }
                                    var41 = var1781 & 8 == 0;
                                } else {
                                    var41 = false;
                                }
                                if (var41) {
                                    var1790 = this.wid;
                                    var1792 = cx1 + (cy1 + 1) * var1790;
                                    var1793 = this.decoGrid;
                                    var1793[var1792] = var1793[var1792] | 1048576;
                                }
                            }
                        }
                    } else {
                        var1646 = this.hei;
                        var1648 = this.hei - 1;
                        if (cy1 < var1648) {
                            var1667 = cx1 < 0 || cx1 >= this.wid || cy1 + 1 < 0 || cy1 + 1 >= this.hei || this.collisions[cx1 + (cy1 + 1) * this.wid] & 225 == 1;
                        } else {
                            var1667 = false;
                        }
                        if (var1667) {
                            var1668 = this.wid;
                            var1670 = cx1 + cy1 * var1668;
                            var1671 = this.decoGrid;
                            var1673 = var1671[var1670];
                            var1671[var1670] = var1673 | 512;
                            var1684 = cy1 + 1;
                            if (cx1 >= 0 && cx1 < this.wid && cy1 + 1 >= 0 && cy1 + 1 < this.hei) {
                                var1689 = this.collisions;
                                var1690 = this.wid;
                                var1692 = cx1 + var1684 * var1690;
                                var1694 = var1689[var1692];
                                if (var1694 & 8 != 0) {
                                    if (cx1 < 0 || cx1 >= this.wid || var1684 + 1 < 0 || var1684 + 1 >= this.hei || this.collisions[cx1 + (var1684 + 1) * this.wid] & 1 != 0) {
                                        var39 = cx1 >= 0 && cx1 < this.wid && var1684 - 1 >= 0 && var1684 - 1 < this.hei && this.collisions[cx1 + (var1684 - 1) * this.wid] & 512 != 0;
                                    } else {
                                        var39 = true;
                                    }
                                } else {
                                    var39 = false;
                                }
                            } else {
                                var39 = false;
                            }
                            if (var39) {
                                var1736 = this.wid;
                                var1738 = cx1 + cy1 * var1736;
                                var1739 = this.decoGrid;
                                var1739[var1738] = var1739[var1738] | 2048;
                            }
                            var1752 = cy1 + 2;
                            var1769 = cx1 < 0 || cx1 >= this.wid || cy1 + 2 < 0 || cy1 + 2 >= this.hei || this.collisions[cx1 + var1752 * this.wid] & 1 != 0;
                            if (!var1769) {
                                var1771 = cy1 + 2;
                                if (cx1 >= 0 && cx1 < this.wid && cy1 + 2 >= 0 && cy1 + 2 < this.hei) {
                                    wid72 = this.wid;
                                    var1781 = this.decoGrid[cx1 + var1771 * this.wid];
                                } else {
                                    var1781 = 0;
                                }
                                var41 = var1781 & 8 == 0;
                            } else {
                                var41 = false;
                            }
                            if (var41) {
                                var1790 = this.wid;
                                var1792 = cx1 + (cy1 + 1) * var1790;
                                var1793 = this.decoGrid;
                                var1793[var1792] = var1793[var1792] | 1048576;
                            }
                        }
                    }
                    if (cy1 > 0) {
                        if (cx1 >= 0 && cx1 < this.wid && cy1 - 1 >= 0 && cy1 - 1 < this.hei) {
                            wid73 = this.wid;
                            var1824 = this.collisions[cx1 + (cy1 - 1) * this.wid] & 225 == 1;
                        } else {
                            var1824 = true;
                        }
                    } else {
                        var1824 = false;
                    }
                    if (var1824) {
                        wid74 = this.wid;
                        var1827 = cx1 + cy1 * this.wid;
                        decoGrid45 = this.decoGrid;
                        decoGrid45[var1827] = decoGrid45[var1827] | 4194304;
                        var1841 = cy1 - 1;
                        if (cx1 >= 0 && cx1 < this.wid && cy1 - 1 >= 0 && cy1 - 1 < this.hei) {
                            wid75 = this.wid;
                            if (this.collisions[cx1 + var1841 * this.wid] & 8 != 0) {
                                var1859 = var1841 + 1;
                                if (cx1 >= 0 && cx1 < this.wid && var1841 + 1 >= 0 && var1841 + 1 < this.hei) {
                                    wid76 = this.wid;
                                    var1876 = this.collisions[cx1 + var1859 * this.wid] & 1 != 0;
                                } else {
                                    var1876 = true;
                                }
                                if (var1876) {
                                    if (cx1 >= 0 && cx1 < this.wid && var1841 - 1 >= 0 && var1841 - 1 < this.hei) {
                                        wid77 = this.wid;
                                        var1895 = this.collisions[cx1 + (var1841 - 1) * this.wid] & 512 != 0;
                                    } else {
                                        var1895 = false;
                                    }
                                } else {
                                    var1895 = true;
                                }
                            } else {
                                var1895 = false;
                            }
                        } else {
                            var1895 = false;
                        }
                        if (var1895) {
                            wid78 = this.wid;
                            var1898 = cx1 + cy1 * this.wid;
                            decoGrid46 = this.decoGrid;
                            decoGrid46[var1898] = decoGrid46[var1898] | 4096;
                        }
                    }
                    var1912 = cx1 + 1;
                    if (cx1 + 1 >= 0 && cx1 + 1 < this.wid && cy1 >= 0 && cy1 < this.hei) {
                        wid79 = this.wid;
                        var1929 = this.collisions[var1912 + cy1 * this.wid] & 225 == 1;
                    } else {
                        var1929 = true;
                    }
                    if (!var1929) {
                        if (cx1 - 1 >= 0 && cx1 - 1 < this.wid && cy1 >= 0 && cy1 < this.hei) {
                            wid80 = this.wid;
                            var1948 = this.collisions[cx1 - 1 + cy1 * this.wid] & 225 == 1;
                        } else {
                            var1948 = true;
                        }
                    } else {
                        var1948 = true;
                    }
                    if (var1948) {
                        wid81 = this.wid;
                        var1951 = cx1 + cy1 * this.wid;
                        decoGrid47 = this.decoGrid;
                        decoGrid47[var1951] = decoGrid47[var1951] | 65536;
                    }
                }
            }
        }
    }

    public function parseAllPlatforms(): Void {
        var hei2: Int;
        var var17: Bool;
        var var19: Bool;
        var var118: Int;
        var var120: Int;
        var var135: Bool;
        var var22: Bool;
        var var25: Bool;
        var var27: Bool;
        var var207: Bool;
        var var210: Int;
        var var230: Bool;
        var var236: Int;
        var var24: Bool;
        var var28: SpotFlags;
        var var243: Int;
        var var267: Bool;
        var var291: Int;
        var platformGrid2: Array<Platform>;
        var var294: Int;
        var platformGrid3: Array<Platform>;
        var var303: Int;
        this.platforms = ([] : Array<Platform>);
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            hei2 = this.hei;
            for (cy in 0...hei2) {
                if (!(cx < 0 || cx >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx + cy * this.wid] & 1 != 0)) {
                    var17 = cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[cx + (cy - 1) * this.wid] & 512 != 0;
                } else {
                    var17 = true;
                }
                if (var17) {
                    continue;
                }
                if (cy < this.hei - 1) {
                    var19 = cx < 0 || cx >= this.wid || cy + 1 < 0 || cy + 1 >= this.hei || this.collisions[cx + (cy + 1) * this.wid] & 257 == 1;
                } else {
                    var19 = false;
                }
                if (var19) {
                    if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                        if (this.collisions[cx + cy * this.wid] & 512 == 0) {
                            if (cx - 1 < 0 || cx - 1 >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx - 1 + cy * this.wid] & 257 == 1) {
                                var118 = cx - 1;
                                var120 = cy - 1;
                                var135 = var118 >= 0 && var118 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var118 + var120 * this.wid] & 512 != 0;
                                var22 = var118 >= 0 && var118 < this.wid && var120 + 1 >= 0 && var120 + 1 < this.hei && this.collisions[var118 + (var120 + 1) * this.wid] & 8 != 0;
                                if (var135) {
                                    if (this.collisions[var118 + var120 * this.wid] & 1024 != 0) {
                                        var25 = var118 - 1 >= 0 && var118 - 1 < this.wid && var120 >= 0 && var120 < this.hei && this.collisions[var118 - 1 + var120 * this.wid] & 8 != 0;
                                    } else {
                                        var25 = var118 + 1 >= 0 && var118 + 1 < this.wid && var120 >= 0 && var120 < this.hei && this.collisions[var118 + 1 + var120 * this.wid] & 8 != 0;
                                    }
                                } else {
                                    var25 = false;
                                }
                                var27 = var135 && (var22 || var25);
                                var207 = !var27;
                            } else {
                                var207 = false;
                            }
                            if (!var207) {
                                var210 = cx - 1;
                                var230 = !(var210 < 0 || var210 >= this.wid || cy + 1 < 0 || cy + 1 >= this.hei || this.collisions[var210 + (cy + 1) * this.wid] & 257 == 1);
                            } else {
                                var230 = true;
                            }
                            if (!var230) {
                                var236 = cx - 1 + cy * this.wid;
                                if (var236 >= this.fastSpots.length) {
                                    var24 = false;
                                } else {
                                    var28 = this.fastSpots[var236];
                                    if (var28 != null) {
                                        if (31 < 3) {
                                            var243 = var28.high;
                                        } else {
                                            var243 = var28.low;
                                        }
                                        var24 = var243 & 1 << 3 != 0;
                                    } else {
                                        var24 = false;
                                    }
                                }
                            } else {
                                var24 = true;
                            }
                            if (!var24) {
                                var267 = cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei && this.collisions[cx - 1 + cy * this.wid] & 512 != 0;
                            } else {
                                var267 = true;
                            }
                        } else {
                            var267 = false;
                        }
                    } else {
                        if (cx - 1 < 0 || cx - 1 >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx - 1 + cy * this.wid] & 257 == 1) {
                            var118 = cx - 1;
                            var120 = cy - 1;
                            var135 = var118 >= 0 && var118 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var118 + var120 * this.wid] & 512 != 0;
                            var22 = var118 >= 0 && var118 < this.wid && var120 + 1 >= 0 && var120 + 1 < this.hei && this.collisions[var118 + (var120 + 1) * this.wid] & 8 != 0;
                            if (var135) {
                                if (this.collisions[var118 + var120 * this.wid] & 1024 != 0) {
                                    var25 = var118 - 1 >= 0 && var118 - 1 < this.wid && var120 >= 0 && var120 < this.hei && this.collisions[var118 - 1 + var120 * this.wid] & 8 != 0;
                                } else {
                                    var25 = var118 + 1 >= 0 && var118 + 1 < this.wid && var120 >= 0 && var120 < this.hei && this.collisions[var118 + 1 + var120 * this.wid] & 8 != 0;
                                }
                            } else {
                                var25 = false;
                            }
                            var27 = var135 && (var22 || var25);
                            var207 = !var27;
                        } else {
                            var207 = false;
                        }
                        if (!var207) {
                            var210 = cx - 1;
                            var230 = !(var210 < 0 || var210 >= this.wid || cy + 1 < 0 || cy + 1 >= this.hei || this.collisions[var210 + (cy + 1) * this.wid] & 257 == 1);
                        } else {
                            var230 = true;
                        }
                        if (!var230) {
                            var236 = cx - 1 + cy * this.wid;
                            if (var236 >= this.fastSpots.length) {
                                var24 = false;
                            } else {
                                var28 = this.fastSpots[var236];
                                if (var28 != null) {
                                    if (31 < 3) {
                                        var243 = var28.high;
                                    } else {
                                        var243 = var28.low;
                                    }
                                    var24 = var243 & 1 << 3 != 0;
                                } else {
                                    var24 = false;
                                }
                            }
                        } else {
                            var24 = true;
                        }
                        if (!var24) {
                            var267 = cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei && this.collisions[cx - 1 + cy * this.wid] & 512 != 0;
                        } else {
                            var267 = true;
                        }
                    }
                } else {
                    var267 = false;
                }
                if (var267) {
                    this.platforms.push(this.parsePlatform(cx, cy));
                }
            }
        }
        var platformGridLength: Int = this.platformGrid.length;
        for (i in 0...platformGridLength) {
            this.platformGrid[i] = null;
        }
        for (pf in this.platforms) {
            var291 = pf.left + pf.wid - 1 + 1;
            for (cx in pf.left...var291) {
                platformGrid2 = cast this.platformGrid;
                var294 = cx + (pf.walkY : Int) * this.wid;
                platformGrid2[var294] = pf;
                platformGrid3 = cast this.platformGrid;
                var303 = cx + (pf.walkY + 1) * this.wid;
                platformGrid3[var303] = pf;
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
        var var24: Bool;
        var var184: Bool;
        var var186: Int;
        var var188: Int;
        var var203: Bool;
        var var28: Bool;
        var var31: Bool;
        var var33: Bool;
        var var275: Bool;
        var var278: Int;
        var var298: Bool;
        var var304: Int;
        var var30: Bool;
        var var35: SpotFlags;
        var var311: Int;
        var var335: Bool;
        var var345: Int;
        var platformGrid2: Array<Platform>;
        var var349: Int;
        var var374: Int;
        var platformGrid3: Array<Platform>;
        var var379: Int;
        var platformGrid4: Array<Platform>;
        var var388: Int;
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
        var left: Int = 0;
        var right: Int = 0;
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
        var var16: Int = right + 1;
        for (cx in left...var16) {
            if (!(cx < 0 || cx >= this.wid || doorY < 0 || doorY >= this.hei || this.collisions[cx + doorY * this.wid] & 1 != 0)) {
                if (cx >= 0 && cx < this.wid && doorY >= 0 && doorY < this.hei) {
                    if (this.collisions[cx + doorY * this.wid] & 512 != 0) {
                        continue;
                    }
                }
                if (doorY < this.hei - 1) {
                    if (cx >= 0 && cx < this.wid && doorY + 1 >= 0 && doorY + 1 < this.hei) {
                        var24 = this.collisions[cx + (doorY + 1) * this.wid] & 1 != 0;
                    } else {
                        var24 = true;
                    }
                } else {
                    var24 = false;
                }
                if (var24) {
                    if (cx >= 0 && cx < this.wid && doorY >= 0 && doorY < this.hei) {
                        if (this.collisions[cx + doorY * this.wid] & 512 == 0) {
                            if (cx - 1 >= 0 && cx - 1 < this.wid && doorY >= 0 && doorY < this.hei) {
                                var184 = this.collisions[cx - 1 + doorY * this.wid] & 1 != 0;
                            } else {
                                var184 = true;
                            }
                            if (var184) {
                                var186 = cx - 1;
                                var188 = doorY - 1;
                                var203 = var186 >= 0 && var186 < this.wid && doorY - 1 >= 0 && doorY - 1 < this.hei && this.collisions[var186 + var188 * this.wid] & 512 != 0;
                                var28 = var186 >= 0 && var186 < this.wid && var188 + 1 >= 0 && var188 + 1 < this.hei && this.collisions[var186 + (var188 + 1) * this.wid] & 8 != 0;
                                if (var203) {
                                    if (this.collisions[var186 + var188 * this.wid] & 1024 != 0) {
                                        var31 = var186 - 1 >= 0 && var186 - 1 < this.wid && var188 >= 0 && var188 < this.hei && this.collisions[var186 - 1 + var188 * this.wid] & 8 != 0;
                                    } else {
                                        var31 = var186 + 1 >= 0 && var186 + 1 < this.wid && var188 >= 0 && var188 < this.hei && this.collisions[var186 + 1 + var188 * this.wid] & 8 != 0;
                                    }
                                } else {
                                    var31 = false;
                                }
                                var33 = var203 && (var28 || var31);
                                var275 = !var33;
                            } else {
                                var275 = false;
                            }
                            if (!var275) {
                                var278 = cx - 1;
                                var298 = !(var278 < 0 || var278 >= this.wid || doorY + 1 < 0 || doorY + 1 >= this.hei || this.collisions[var278 + (doorY + 1) * this.wid] & 1 != 0);
                            } else {
                                var298 = true;
                            }
                            if (!var298) {
                                var304 = cx - 1 + doorY * this.wid;
                                if (var304 >= this.fastSpots.length) {
                                    var30 = false;
                                } else {
                                    var35 = this.fastSpots[var304];
                                    if (var35 != null) {
                                        if (31 < 3) {
                                            var311 = var35.high;
                                        } else {
                                            var311 = var35.low;
                                        }
                                        var30 = var311 & 1 << 3 != 0;
                                    } else {
                                        var30 = false;
                                    }
                                }
                            } else {
                                var30 = true;
                            }
                            if (!var30) {
                                var335 = cx - 1 >= 0 && cx - 1 < this.wid && doorY >= 0 && doorY < this.hei && this.collisions[cx - 1 + doorY * this.wid] & 512 != 0;
                            } else {
                                var335 = true;
                            }
                        } else {
                            var335 = false;
                        }
                    } else {
                        if (cx - 1 >= 0 && cx - 1 < this.wid && doorY >= 0 && doorY < this.hei) {
                            var184 = this.collisions[cx - 1 + doorY * this.wid] & 1 != 0;
                        } else {
                            var184 = true;
                        }
                        if (var184) {
                            var186 = cx - 1;
                            var188 = doorY - 1;
                            var203 = var186 >= 0 && var186 < this.wid && doorY - 1 >= 0 && doorY - 1 < this.hei && this.collisions[var186 + var188 * this.wid] & 512 != 0;
                            var28 = var186 >= 0 && var186 < this.wid && var188 + 1 >= 0 && var188 + 1 < this.hei && this.collisions[var186 + (var188 + 1) * this.wid] & 8 != 0;
                            if (var203) {
                                if (this.collisions[var186 + var188 * this.wid] & 1024 != 0) {
                                    var31 = var186 - 1 >= 0 && var186 - 1 < this.wid && var188 >= 0 && var188 < this.hei && this.collisions[var186 - 1 + var188 * this.wid] & 8 != 0;
                                } else {
                                    var31 = var186 + 1 >= 0 && var186 + 1 < this.wid && var188 >= 0 && var188 < this.hei && this.collisions[var186 + 1 + var188 * this.wid] & 8 != 0;
                                }
                            } else {
                                var31 = false;
                            }
                            var33 = var203 && (var28 || var31);
                            var275 = !var33;
                        } else {
                            var275 = false;
                        }
                        if (!var275) {
                            var278 = cx - 1;
                            var298 = !(var278 < 0 || var278 >= this.wid || doorY + 1 < 0 || doorY + 1 >= this.hei || this.collisions[var278 + (doorY + 1) * this.wid] & 1 != 0);
                        } else {
                            var298 = true;
                        }
                        if (!var298) {
                            var304 = cx - 1 + doorY * this.wid;
                            if (var304 >= this.fastSpots.length) {
                                var30 = false;
                            } else {
                                var35 = this.fastSpots[var304];
                                if (var35 != null) {
                                    if (31 < 3) {
                                        var311 = var35.high;
                                    } else {
                                        var311 = var35.low;
                                    }
                                    var30 = var311 & 1 << 3 != 0;
                                } else {
                                    var30 = false;
                                }
                            }
                        } else {
                            var30 = true;
                        }
                        if (!var30) {
                            var335 = cx - 1 >= 0 && cx - 1 < this.wid && doorY >= 0 && doorY < this.hei && this.collisions[cx - 1 + doorY * this.wid] & 512 != 0;
                        } else {
                            var335 = true;
                        }
                    }
                } else {
                    var335 = false;
                }
                if (var335) {
                    newPlatforms.push(this.parsePlatform(cx, doorY));
                }
            }
        }
        var var342: Int = right + 1;
        for (cx in left...var342) {
            var345 = cy + 1;
            for (cy in cy...var345) {
                platformGrid2 = cast this.platformGrid;
                var349 = cx + cy * this.wid;
                platformGrid2[var349] = null;
            }
        }
        var pf: Platform = null;
        for (pf_it in oldPlatforms) {
            pf = pf_it;
            this.platforms.remove(pf);
        }
        for (pf in newPlatforms) {
            this.platforms.push(pf);
            var374 = pf.left + pf.wid - 1 + 1;
            for (cx in pf.left...var374) {
                platformGrid3 = cast this.platformGrid;
                var379 = cx + pf.walkY * this.wid;
                platformGrid3[var379] = pf;
                platformGrid4 = cast this.platformGrid;
                var388 = cx + (pf.walkY + 1) * this.wid;
                platformGrid4[var388] = pf;
            }
        }
        this.updateGroundYrs();
        return true;
    }

    public function hasMobStatue(): Bool {
        var mobs: Array<Data.Level_mobs> = this.infos.mobs;
        var i: Int = 0;
        while (i < mobs.length) {
            var m: { @:optional var maxCombatRoomsBefore: Null<Int>; @:optional var maxDifficulty: Null<Int>; @:optional var maxSpawn: Null<Int>; var minCombatRoomsBefore: Int; var minDifficulty: Int; @:optional var mob: String; @:optional var packSize: Dynamic; @:optional var props: { @:optional var inDoor: Null<Bool>; @:optional var inEgg: Null<Bool>; @:optional var inStone: Null<Bool>; @:optional var minDistBetweenThem: Null<Float>; @:optional var outOfStoneInstantly: Null<Bool>; @:optional var spawnChance: Null<Float>; }; var quantityFactor: Float; @:optional var requiredDepth: Dynamic; @:optional var requiredLevel: String; var singleRoom: Bool; @:optional var singleRoomRatio: Null<Float>; @:optional var spawnWith: Array<Dynamic>; } = mobs[i++];
            if (cast(m.props.inStone, Bool)) {
                return true;
            }
        }
        return false;
    }

    public function hasZoneDecoFlag(f: DecoFlag, cx: Int, cy: Int, width: Int, height: Int, onEveryTile: Bool = false): Bool {
        var var12: Int;
        var var25: Int;
        var var9: Int = cx + width;
        for (x in cx...var9) {
            var12 = cy + height;
            for (y in cy...var12) {
                if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                    var25 = this.decoGrid[x + y * this.wid];
                } else {
                    var25 = 0;
                }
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
        var var10: Int;
        var var23: Int;
        var var7: Int = cx + width;
        for (x in cx...var7) {
            var10 = cy + height;
            for (y in cy...var10) {
                if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                    var23 = this.decoGrid[x + y * this.wid];
                } else {
                    var23 = 0;
                }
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
        var var10: Int;
        var var18: Bool;
        var var7: Int = cx + wid;
        for (x in cx...var7) {
            var10 = cy + hei;
            for (y in cy...var10) {
                if ((x < 0 || x >= this.wid || y < 0 || y >= this.hei || this.collisions[x + y * this.wid] & 1 != 0) == wantedColl) {
                    if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                        if (this.collisions[x + y * this.wid] & 32 == 0) {
                            if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                if (this.collisions[x + y * this.wid] & 64 == 0) {
                                    if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                        if (this.collisions[x + y * this.wid] & 8 != 0) {
                                            if (x < 0 || x >= this.wid || y + 1 < 0 || y + 1 >= this.hei || this.collisions[x + (y + 1) * this.wid] & 1 != 0) {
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
                                        if (x < 0 || x >= this.wid || y + 1 < 0 || y + 1 >= this.hei || this.collisions[x + (y + 1) * this.wid] & 1 != 0) {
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
                            var18 = true;
                        }
                    } else {
                        if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                            if (this.collisions[x + y * this.wid] & 64 == 0) {
                                if (x >= 0 && x < this.wid && y >= 0 && y < this.hei) {
                                    if (this.collisions[x + y * this.wid] & 8 != 0) {
                                        if (x < 0 || x >= this.wid || y + 1 < 0 || y + 1 >= this.hei || this.collisions[x + (y + 1) * this.wid] & 1 != 0) {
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
                                    if (x < 0 || x >= this.wid || y + 1 < 0 || y + 1 >= this.hei || this.collisions[x + (y + 1) * this.wid] & 1 != 0) {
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
        var id: Int;
        if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
            id = this.cellToRoom[cx + cy * this.wid];
        } else {
            id = -1;
        }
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
        (this.spots.get(k) : Array<Dynamic>).push(new tool.CPoint(cx1, cy1));
        if (this.fastSpots[cx1 + cy1 * this.wid] == null) {
            var fastSpots2: Array<SpotFlags> = cast this.fastSpots;
            var var26: Int = cx1 + cy1 * this.wid;
            var spotFlags2: SpotFlags = new SpotFlags();
            fastSpots2[var26] = spotFlags2;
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
            var bad: Bool = cx < 0 || cx >= this.wid || y1 < 0 || y1 >= this.hei || this.collisions[cx + y1 * this.wid] & 1 != 0;
            if (bad) {
                break;
            }
            cy++;
        }
        return cy;
    }

    public function getCeilY(cx: Int, cy: Int, ignoreOneWay: Null<Bool> = false, ignoreFakeCeil: Null<Bool> = true): Int {
        var var39: Int;
        var var14: Bool;
        var hasCollision: Bool;
        var hasFakeCeil: Bool;
        var var18: SpotFlags;
        var var103: Int;
        var var108: Bool;
        var var131: Int;
        var var21: Bool;
        var var198: SpotFlags;
        var var202: Int;
        var var207: Bool;
        if (cx < 0 || cx >= this.wid || cy - 1 < 0 || cy - 1 >= this.hei || this.collisions[cx + (cy - 1) * this.wid] & 1 != 0) {
            if (cast(ignoreOneWay, Bool)) {
                var39 = cy - 1;
                if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                    if (this.collisions[cx + var39 * this.wid] & 8 != 0) {
                        if (cx < 0 || cx >= this.wid || var39 + 1 < 0 || var39 + 1 >= this.hei || this.collisions[cx + (var39 + 1) * this.wid] & 1 != 0) {
                            var14 = cx >= 0 && cx < this.wid && var39 - 1 >= 0 && var39 - 1 < this.hei && this.collisions[cx + (var39 - 1) * this.wid] & 512 != 0;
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
        if (!cast(ignoreFakeCeil, Bool)) {
            var var97: Int = cx + (cy - 1) * this.wid;
            if (var97 >= this.fastSpots.length) {
                hasFakeCeil = false;
            } else {
                var18 = this.fastSpots[var97];
                if (var18 != null) {
                    if (31 < 32) {
                        var103 = var18.high;
                    } else {
                        var103 = var18.low;
                    }
                    var108 = var103 & 1 << 32 != 0;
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
            if (cx < 0 || cx >= this.wid || cy - 1 < 0 || cy - 1 >= this.hei || this.collisions[cx + (cy - 1) * this.wid] & 1 != 0) {
                if (cast(ignoreOneWay, Bool)) {
                    var131 = cy - 1;
                    if (cx >= 0 && cx < this.wid && cy - 1 >= 0 && cy - 1 < this.hei) {
                        if (this.collisions[cx + var131 * this.wid] & 8 != 0) {
                            if (cx < 0 || cx >= this.wid || var131 + 1 < 0 || var131 + 1 >= this.hei || this.collisions[cx + (var131 + 1) * this.wid] & 1 != 0) {
                                var21 = cx >= 0 && cx < this.wid && var131 - 1 >= 0 && var131 - 1 < this.hei && this.collisions[cx + (var131 - 1) * this.wid] & 512 != 0;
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
                var var192: Int = cx + (cy - 1) * this.wid;
                if (var192 >= this.fastSpots.length) {
                    hasFakeCeil = false;
                } else {
                    var198 = this.fastSpots[var192];
                    if (var198 != null) {
                        if (31 < 32) {
                            var202 = var198.high;
                        } else {
                            var202 = var198.low;
                        }
                        var207 = var202 & 1 << 32 != 0;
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
        var var31: Int;
        var var13: Bool;
        while (true) {
            if (cx - 1 < 0 || cx - 1 >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx - 1 + cy * this.wid] & 1 != 0) {
                if (cast(ignoreOneWay, Bool)) {
                    var31 = cx - 1;
                    if (cx - 1 >= 0 && cx - 1 < this.wid && cy >= 0 && cy < this.hei) {
                        if (this.collisions[var31 + cy * this.wid] & 8 != 0) {
                            if (var31 < 0 || var31 >= this.wid || cy + 1 < 0 || cy + 1 >= this.hei || this.collisions[var31 + (cy + 1) * this.wid] & 1 != 0) {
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
        var var31: Int;
        var var13: Bool;
        while (true) {
            if (cx + 1 < 0 || cx + 1 >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx + 1 + cy * this.wid] & 1 != 0) {
                if (cast(ignoreOneWay, Bool)) {
                    var31 = cx + 1;
                    if (cx + 1 >= 0 && cx + 1 < this.wid && cy >= 0 && cy < this.hei) {
                        if (this.collisions[var31 + cy * this.wid] & 8 != 0) {
                            if (var31 < 0 || var31 >= this.wid || cy + 1 < 0 || cy + 1 >= this.hei || this.collisions[var31 + (cy + 1) * this.wid] & 1 != 0) {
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
        var pLMap: LevelMap;
        var pLeft: Int;
        var pWalkY: Int;
        var var31: Int;
        var pLMap2: LevelMap;
        var var38: Int;
        var pWalkY2: Int;
        var var47: Int;
        var var19: Bool;
        var a: Array<Platform> = ([] : Array<Platform>);
        for (p in this.platforms) {
            if (exclusives) {
                pLMap = p.lMap;
                pLeft = p.left;
                pWalkY = p.walkY;
                if (pLeft >= 0 && pLeft < pLMap.wid && pWalkY >= 0 && pWalkY < pLMap.hei) {
                    var31 = pLMap.cellToRoom[pLeft + pWalkY * pLMap.wid];
                } else {
                    var31 = -1;
                }
                if (var31 == rid) {
                    pLMap2 = p.lMap;
                    var38 = p.left + p.wid - 1;
                    pWalkY2 = p.walkY;
                    if (var38 >= 0 && var38 < pLMap2.wid && pWalkY2 >= 0 && pWalkY2 < pLMap2.hei) {
                        var47 = pLMap2.cellToRoom[var38 + pWalkY2 * pLMap2.wid];
                    } else {
                        var47 = -1;
                    }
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
        var pLMap: LevelMap;
        var pLeft: Int;
        var pWalkY: Int;
        var var28: Int;
        var pLMap2: LevelMap;
        var var35: Int;
        var pWalkY2: Int;
        var var44: Int;
        var var18: Bool;
        var n: Int = 0;
        for (p in this.platforms) {
            if (exclusives) {
                pLMap = p.lMap;
                pLeft = p.left;
                pWalkY = p.walkY;
                if (pLeft >= 0 && pLeft < pLMap.wid && pWalkY >= 0 && pWalkY < pLMap.hei) {
                    var28 = pLMap.cellToRoom[pLeft + pWalkY * pLMap.wid];
                } else {
                    var28 = -1;
                }
                if (var28 == rid) {
                    pLMap2 = p.lMap;
                    var35 = p.left + p.wid - 1;
                    pWalkY2 = p.walkY;
                    if (var35 >= 0 && var35 < pLMap2.wid && pWalkY2 >= 0 && pWalkY2 < pLMap2.hei) {
                        var44 = pLMap2.cellToRoom[var35 + pWalkY2 * pLMap2.wid];
                    } else {
                        var44 = -1;
                    }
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
        var dataRoomMarker: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get2: { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; };
        var var47: Int;
        var dataRoomMarker2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get3: { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; };
        var pfOccupationDist3: Null<Int>;
        var pfOccupationDist2: Int;
        var mHeight: Int;
        var dataRoomMarker3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var get4: { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; };
        var pfOccupationDist4: Null<Int>;
        var var63: Int;
        for (r in this.rooms) {
            if (r == null) {
                continue;
            }
            for (m in (cast r.markers : Array<Marker>)) {
                dataRoomMarker = Data.roomMarker;
                byId2 = dataRoomMarker.byId;
                get2 = dataRoomMarker.byId.get(m.kind);
                if (get2.pfOccupationDist != null) {
                    var47 = m.width + cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int);
                    for (dx in -cast((cast Data.roomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).pfOccupationDist, Int)...var47) {
                        dataRoomMarker2 = Data.roomMarker;
                        byId3 = dataRoomMarker2.byId;
                        get3 = dataRoomMarker2.byId.get(m.kind);
                        pfOccupationDist3 = get3.pfOccupationDist;
                        pfOccupationDist2 = cast(get3.pfOccupationDist, Int);
                        mHeight = m.height;
                        dataRoomMarker3 = Data.roomMarker;
                        byId4 = dataRoomMarker3.byId;
                        get4 = dataRoomMarker3.byId.get(m.kind);
                        pfOccupationDist4 = get4.pfOccupationDist;
                        var63 = mHeight + cast(get4.pfOccupationDist, Int);
                        for (dy in -pfOccupationDist2...var63) {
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
        var var38: Bool;
        var var17: Bool;
        var var127: Bool;
        var var148: Bool;
        var var16: Bool;
        var var21: SpotFlags;
        var var158: Int;
        var var164: Bool;
        var var178: Int;
        var var181: Bool;
        var var184: SpotFlags;
        var var188: Int;
        var wid: Int = 1;
        while (true) {
            var var6: Int = cx + wid;
            if (cx + wid >= 0 && cx + wid < this.wid && cy >= 0 && cy < this.hei) {
                var38 = this.collisions[var6 + cy * this.wid] & 257 == 1;
            } else {
                var38 = true;
            }
            if (var38) {
                var var39: Int = cx + wid;
                var var41: Int = cy - 1;
                var var56: Bool = var39 >= 0 && var39 < this.wid && cy - 1 >= 0 && cy - 1 < this.hei && this.collisions[var39 + var41 * this.wid] & 512 != 0;
                var var14: Bool = var39 >= 0 && var39 < this.wid && var41 + 1 >= 0 && var41 + 1 < this.hei && this.collisions[var39 + (var41 + 1) * this.wid] & 8 != 0;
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
            if (var127) {
                var var129: Int = cx + wid;
                var148 = var129 < 0 || var129 >= this.wid || cy + 1 < 0 || cy + 1 >= this.hei || this.collisions[var129 + (cy + 1) * this.wid] & 257 == 1;
            } else {
                var148 = false;
            }
            if (var148) {
                var var153: Int = cx + wid + cy * this.wid;
                if (var153 >= this.fastSpots.length) {
                    var16 = false;
                } else {
                    var21 = this.fastSpots[var153];
                    if (var21 != null) {
                        if (31 < 3) {
                            var158 = var21.high;
                        } else {
                            var158 = var21.low;
                        }
                        var16 = var158 & 1 << 3 != 0;
                    } else {
                        var16 = false;
                    }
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
            var178 = cx2 + pf.walkY * this.wid;
            if (var178 >= this.fastSpots.length) {
                var181 = false;
            } else {
                var184 = this.fastSpots[var178];
                if (var184 != null) {
                    if (31 < 5) {
                        var188 = var184.high;
                    } else {
                        var188 = var184.low;
                    }
                    var181 = var188 & 1 << 5 != 0;
                } else {
                    var181 = false;
                }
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
                p.setPixel(cx, cy, (cx < 0 || cx >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx + cy * this.wid] & 1 != 0 ? -1 : -16777216));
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
        var hei2: Int;
        var hasCol: Bool;
        var var71: Bool;
        var var116: Bool;
        var r: Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }>);
        var curL: { var cx: Int; var cy: Int; var dir: Int; var h: Int; } = null;
        var curR: { var cx: Int; var cy: Int; var dir: Int; var h: Int; } = null;
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            hei2 = this.hei;
            for (cy in 0...hei2) {
                if (visibleCheck) {
                    hasCol = cx < 0 || cx >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx + cy * this.wid] & 225 == 1;
                } else {
                    hasCol = cx < 0 || cx >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx + cy * this.wid] & 1 != 0;
                }
                if (hasCol && visibleCheck) {
                    var71 = !(cx - 1 < 0 || cx - 1 >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx - 1 + cy * this.wid] & 225 == 1);
                } else {
                    var71 = !(cx - 1 < 0 || cx - 1 >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx - 1 + cy * this.wid] & 1 != 0);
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
                if (hasCol && visibleCheck) {
                    var116 = !(cx + 1 < 0 || cx + 1 >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx + 1 + cy * this.wid] & 225 == 1);
                } else {
                    var116 = !(cx + 1 < 0 || cx + 1 >= this.wid || cy < 0 || cy >= this.hei || this.collisions[cx + 1 + cy * this.wid] & 1 != 0);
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
        var sx: Int;
        var all: Int;
        var curSplit: Int;
        var wid2: Int;
        var f: Int;
        var var38: Int;
        var var47: Int;
        var var56: Int;
        var r: Array<DecoPlatform> = ([] : Array<DecoPlatform>);
        var mask: Int = req | excl;
        var hei2: Int = this.hei;
        for (cy in 0...hei2) {
            sx = -1;
            all = 0;
            curSplit = 0;
            wid2 = this.wid;
            for (cx in 0...wid2) {
                f = this.decoGrid[cx + cy * this.wid];
                if (f & mask == req) {
                    if (f & split != curSplit && sx > -1) {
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
        var topSize: Int;
        var botSize: Int;
        var size: Int;
        var aX: Int;
        var var57: Int;
        var var64: Int;
        var t: DecoTransition;
        var var108: Int;
        var var112: Int;
        var var122: Int;
        var t1: DecoTransition;
        var leftSize: Int;
        var rightSize: Int;
        var ltXmin: Int;
        var var232: Int;
        var result: Array<DecoTransition> = ([] : Array<DecoTransition>);
        var leftTransitions: Array<DecoTransition> = ([] : Array<DecoTransition>);
        var rightTransitions: Array<DecoTransition> = ([] : Array<DecoTransition>);
        var segs: Array<Segment> = this.parser.getTransitionSegments(3, innerSel, outerSel);
        var s: Segment = null;
        for (s_it in segs) {
            s = s_it;
            topSize = this.parser.scanTransition(s.a.x, s.a.y, 1, borderSel, innerSel);
            botSize = this.parser.scanTransition(s.a.x, s.b.y, 1, innerSel, borderSel);
            if (topSize < botSize) {
                size = topSize;
            } else {
                size = botSize;
            }
            aX = s.a.x;
            var57 = s.b.y - 1;
            if (aX >= 0 && aX < this.wid && var57 >= 0 && var57 < this.hei) {
                var64 = this.decoGrid[aX + var57 * this.wid];
            } else {
                var64 = 0;
            }
            if (var64 & 131072 != 0 && size > 1) {
                size = 1;
            }
            if (size > 0) {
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
            var108 = s.a.x - 1;
            var112 = s.b.y - 1;
            if (var108 >= 0 && var108 < this.wid && var112 >= 0 && var112 < this.hei) {
                var122 = this.decoGrid[var108 + var112 * this.wid];
            } else {
                var122 = 0;
            }
            if (var122 & 131072 != 0 && size > 1) {
                size = 1;
            }
            if (size > 0) {
                t1 = new DecoTransition(s.a.x - size, s.a.y, size, s.b.y - s.a.y, Direction.Left);
                result.push(t1);
                rightTransitions.push(t1);
            }
        }
        segs = this.parser.getTransitionSegments(2, innerSel, outerSel);
        var s: Segment = null;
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
                    ltXmin = lt.xmin;
                    var232 = rt.xmax - rt.xmin >> 1;
                    rt.xmin = lt.xmax = ltXmin + var232;
                }
            }
        }
        return result;
    }

    public function maxHist(stack: CustomStack, row: Array<Int>, rect: h2d.col.Bounds): Int {
        var var81: Int;
        var var85: Int;
        var var86: Int;
        var var99: Int;
        var var18: Float;
        var var120: Int;
        var var125: Int;
        var maxArea: Int = 0;
        var i: Int = 0;
        while (i < row.length) {
            if (stack.length != 0) {
                if (row[i] < row[stack.v[stack.length - 1]]) {
                    stack.length--;
                    var81 = row[stack.v[stack.length]];
                    var85 = 0;
                    var86 = i;
                    if (stack.length != 0) {
                        var99 = stack.v[stack.length - 1] + 1;
                        var85 = var99;
                        var86 = i - var99;
                    }
                    if (maxArea < var81 * var86) {
                        maxArea = var81 * var86;
                        var18 = -var81 + 1;
                        rect.xMin = var85;
                        rect.yMin = var18;
                        rect.xMax = var85 + var86;
                        rect.yMax = var18 + var81;
                        continue;
                    }
                    continue;
                }
            }
            var var38: Int = i;
            i++;
            if (stack.v.length < stack.length + 1) {
                var var48: Int = stack.v.length * 3 >> 1;
                var var53: Array<Int> = ([] : Array<Int>);
                if (var48 > 0) {
                    var53[var48 - 1] = cast(null, Int);
                }
                (cast var53 : hl.types.ArrayBase).blit(0, cast stack.v, 0, stack.length);
                stack.v = var53;
            }
            var stackV: Array<Int> = stack.v;
            var stackLength: Int = stack.length++;
            stackV[stackLength] = var38;
        }
        while (stack.length != 0) {
            stack.length--;
            var120 = row[stack.v[stack.length]];
            var var124: Int = 0;
            var125 = i;
            if (stack.length != 0) {
                var var138: Int = stack.v[stack.length - 1] + 1;
                var124 = var138;
                var125 = i - var138;
            }
            if (maxArea < var120 * var125) {
                maxArea = var120 * var125;
                var var144: Float = -var120 + 1;
                rect.xMin = var124;
                rect.yMin = var144;
                rect.xMax = var124 + var125;
                rect.yMax = var144 + var120;
            }
        }
        return maxArea;
    }

    public function findBiggestRect(req: Int, excl: Int, tmpStack: CustomStack, tmpRow: Array<Int>, maxRect: h2d.col.Bounds): Int {
        var wid3: Int;
        var var34: Int;
        var area: Int;
        var mask: Int = req | excl;
        var maxArea: Int = 0;
        var tmpRect: h2d.col.Bounds = new h2d.col.Bounds();
        var wid2: Int = this.wid;
        for (cx in 0...wid2) {
            tmpRow[cx] = 0;
        }
        var hei2: Int = this.hei;
        for (cy in 0...hei2) {
            wid3 = this.wid;
            for (cx in 0...wid3) {
                if (cx >= 0 && cx < this.wid && cy >= 0 && cy < this.hei) {
                    var34 = this.decoGrid[cx + cy * this.wid];
                } else {
                    var34 = 0;
                }
                if (var34 & mask == req) {
                    tmpRow[cx] = tmpRow[cx] + 1;
                } else {
                    tmpRow[cx] = 0;
                }
            }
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
        var wid2: Int;
        var var50: Int;
        var var79: Int;
        var decoGrid2: Array<Int>;
        var var82: Int;
        var hei2: Int = this.hei;
        for (var8 in 0...hei2) {
            wid2 = this.wid;
            for (var11 in 0...wid2) {
                if (var11 >= 0 && var11 < this.wid && var8 >= 0 && var8 < this.hei) {
                    var50 = this.decoGrid[var11 + var8 * this.wid];
                }
            }
        }
        excl = excl | 1;
        var result: Array<DecoZone> = ([] : Array<DecoZone>);
        var tmpStack: CustomStack = new CustomStack();
        var wid3: Int = this.wid;
        var var63: Array<Int> = ([] : Array<Int>);
        if (wid3 > 0) {
            var63[wid3 - 1] = cast(null, Int);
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
                    var79 = cx + var34 + (cy + var77) * this.wid;
                    decoGrid2 = this.decoGrid;
                    var82 = 1 << Type.enumIndex(var31);
                    decoGrid2[var79] = decoGrid2[var79] | var82;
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
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var pos10: Int;
        var b10: hl.Bytes;
        var pos11: Int;
        var pos12: Int;
        var out14: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos14: Int;
        var out15: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos15: Int;
        var out16: haxe.io.BytesBuffer;
        var out17: haxe.io.BytesBuffer;
        var pos16: Int;
        var pos17: Int;
        var bytesAlignBuffer: hl.Bytes;
        var pos18: Int;
        var out19: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos20: Int;
        var out20: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos21: Int;
        var out21: haxe.io.BytesBuffer;
        var out29: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos27: Int;
        var out30: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos28: Int;
        var out31: haxe.io.BytesBuffer;
        var fbits: Int;
        var out33: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos30: Int;
        var out34: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos31: Int;
        var out35: haxe.io.BytesBuffer;
        var out36: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos32: Int;
        var out37: haxe.io.BytesBuffer;
        var b28: hl.Bytes;
        var pos33: Int;
        var out38: haxe.io.BytesBuffer;
        var out39: haxe.io.BytesBuffer;
        var b29: hl.Bytes;
        var pos34: Int;
        var out40: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos35: Int;
        var out41: haxe.io.BytesBuffer;
        var out42: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos36: Int;
        var out43: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos37: Int;
        var out44: haxe.io.BytesBuffer;
        var out45: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos38: Int;
        var out46: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos39: Int;
        var out47: haxe.io.BytesBuffer;
        var out49: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos41: Int;
        var out50: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos42: Int;
        var out51: haxe.io.BytesBuffer;
        var out52: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos43: Int;
        var out53: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos44: Int;
        var out54: haxe.io.BytesBuffer;
        var out55: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos45: Int;
        var out56: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos46: Int;
        var out57: haxe.io.BytesBuffer;
        var out58: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos47: Int;
        var out59: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos48: Int;
        var out60: haxe.io.BytesBuffer;
        var out61: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos49: Int;
        var out62: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos50: Int;
        var out63: haxe.io.BytesBuffer;
        var out74: haxe.io.BytesBuffer;
        var b53: hl.Bytes;
        var pos58: Int;
        var out75: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos59: Int;
        var out76: haxe.io.BytesBuffer;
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
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var33;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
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
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var77;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var77);
                @:privateAccess out9.pos += 4;
            }
            for (var111 in collisions2) {
                if (var111 >= 0 && var111 < 128) {
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    b8 = (@:privateAccess out10.b);
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = var111;
                } else {
                    out11 = __ctx.out;
                    if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                        (@:privateAccess out11.__expand(0));
                    }
                    b9 = (@:privateAccess out11.b);
                    pos9 = (@:privateAccess out11.pos);
                    @:privateAccess out11.pos = pos9 + 1;
                    b9[pos9] = 128;
                    out12 = __ctx.out;
                    pos10 = (@:privateAccess out12.pos);
                    if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                        (@:privateAccess out12.__expand(0));
                    }
                    b10 = (@:privateAccess out12.b);
                    pos11 = (@:privateAccess out12.pos);
                    b10.setI32((@:privateAccess out12.pos), var111);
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
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                b12 = (@:privateAccess out14.b);
                pos14 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos14 + 1;
                b12[pos14] = var154;
            } else {
                out15 = __ctx.out;
                if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                    (@:privateAccess out15.__expand(0));
                }
                b13 = (@:privateAccess out15.b);
                pos15 = (@:privateAccess out15.pos);
                @:privateAccess out15.pos = pos15 + 1;
                b13[pos15] = 128;
                out16 = __ctx.out;
                if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                    (@:privateAccess out16.__expand(0));
                }
                (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), var154);
                @:privateAccess out16.pos += 4;
            }
            for (var19 in groundYr2) {
                out17 = __ctx.out;
                pos16 = (@:privateAccess out17.pos);
                if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                    (@:privateAccess out17.__expand(0));
                }
                pos17 = (@:privateAccess out17.pos);
                if ((@:privateAccess out17.pos) & 3 == 0) {
                    (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), var19);
                } else {
                    bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    bytesAlignBuffer.setF32(0, var19);
                    ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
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
                out19 = __ctx.out;
                if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                    (@:privateAccess out19.__expand(0));
                }
                b15 = (@:privateAccess out19.b);
                pos20 = (@:privateAccess out19.pos);
                @:privateAccess out19.pos = pos20 + 1;
                b15[pos20] = var226;
            } else {
                out20 = __ctx.out;
                if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                    (@:privateAccess out20.__expand(0));
                }
                b16 = (@:privateAccess out20.b);
                pos21 = (@:privateAccess out20.pos);
                @:privateAccess out20.pos = pos21 + 1;
                b16[pos21] = 128;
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
                out29 = __ctx.out;
                if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                    (@:privateAccess out29.__expand(0));
                }
                b22 = (@:privateAccess out29.b);
                pos27 = (@:privateAccess out29.pos);
                @:privateAccess out29.pos = pos27 + 1;
                b22[pos27] = var336;
            } else {
                out30 = __ctx.out;
                if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                    (@:privateAccess out30.__expand(0));
                }
                b23 = (@:privateAccess out30.b);
                pos28 = (@:privateAccess out30.pos);
                @:privateAccess out30.pos = pos28 + 1;
                b23[pos28] = 128;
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
                out33 = __ctx.out;
                if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                    (@:privateAccess out33.__expand(0));
                }
                b25 = (@:privateAccess out33.b);
                pos30 = (@:privateAccess out33.pos);
                @:privateAccess out33.pos = pos30 + 1;
                b25[pos30] = var381;
            } else {
                out34 = __ctx.out;
                if ((@:privateAccess out34.pos) == (@:privateAccess out34.size)) {
                    (@:privateAccess out34.__expand(0));
                }
                b26 = (@:privateAccess out34.b);
                pos31 = (@:privateAccess out34.pos);
                @:privateAccess out34.pos = pos31 + 1;
                b26[pos31] = 128;
                out35 = __ctx.out;
                if ((@:privateAccess out35.size) < (@:privateAccess out35.pos) + 4) {
                    (@:privateAccess out35.__expand(0));
                }
                (@:privateAccess out35.b).setI32((@:privateAccess out35.pos), var381);
                @:privateAccess out35.pos += 4;
            }
            var vXMax: Int = v.xMax;
            if (vXMax >= 0 && vXMax < 128) {
                out36 = __ctx.out;
                if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                    (@:privateAccess out36.__expand(0));
                }
                b27 = (@:privateAccess out36.b);
                pos32 = (@:privateAccess out36.pos);
                @:privateAccess out36.pos = pos32 + 1;
                b27[pos32] = vXMax;
            } else {
                out37 = __ctx.out;
                if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                    (@:privateAccess out37.__expand(0));
                }
                b28 = (@:privateAccess out37.b);
                pos33 = (@:privateAccess out37.pos);
                @:privateAccess out37.pos = pos33 + 1;
                b28[pos33] = 128;
                out38 = __ctx.out;
                if ((@:privateAccess out38.size) < (@:privateAccess out38.pos) + 4) {
                    (@:privateAccess out38.__expand(0));
                }
                (@:privateAccess out38.b).setI32((@:privateAccess out38.pos), vXMax);
                @:privateAccess out38.pos += 4;
            }
            var vXMin: Int = v.xMin;
            if (vXMin >= 0 && vXMin < 128) {
                out39 = __ctx.out;
                if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                    (@:privateAccess out39.__expand(0));
                }
                b29 = (@:privateAccess out39.b);
                pos34 = (@:privateAccess out39.pos);
                @:privateAccess out39.pos = pos34 + 1;
                b29[pos34] = vXMin;
            } else {
                out40 = __ctx.out;
                if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                    (@:privateAccess out40.__expand(0));
                }
                b30 = (@:privateAccess out40.b);
                pos35 = (@:privateAccess out40.pos);
                @:privateAccess out40.pos = pos35 + 1;
                b30[pos35] = 128;
                out41 = __ctx.out;
                if ((@:privateAccess out41.size) < (@:privateAccess out41.pos) + 4) {
                    (@:privateAccess out41.__expand(0));
                }
                (@:privateAccess out41.b).setI32((@:privateAccess out41.pos), vXMin);
                @:privateAccess out41.pos += 4;
            }
            var vYMax: Int = v.yMax;
            if (vYMax >= 0 && vYMax < 128) {
                out42 = __ctx.out;
                if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                    (@:privateAccess out42.__expand(0));
                }
                b31 = (@:privateAccess out42.b);
                pos36 = (@:privateAccess out42.pos);
                @:privateAccess out42.pos = pos36 + 1;
                b31[pos36] = vYMax;
            } else {
                out43 = __ctx.out;
                if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                    (@:privateAccess out43.__expand(0));
                }
                b32 = (@:privateAccess out43.b);
                pos37 = (@:privateAccess out43.pos);
                @:privateAccess out43.pos = pos37 + 1;
                b32[pos37] = 128;
                out44 = __ctx.out;
                if ((@:privateAccess out44.size) < (@:privateAccess out44.pos) + 4) {
                    (@:privateAccess out44.__expand(0));
                }
                (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), vYMax);
                @:privateAccess out44.pos += 4;
            }
            var vYMin: Int = v.yMin;
            if (vYMin >= 0 && vYMin < 128) {
                out45 = __ctx.out;
                if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                    (@:privateAccess out45.__expand(0));
                }
                b33 = (@:privateAccess out45.b);
                pos38 = (@:privateAccess out45.pos);
                @:privateAccess out45.pos = pos38 + 1;
                b33[pos38] = vYMin;
            } else {
                out46 = __ctx.out;
                if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                    (@:privateAccess out46.__expand(0));
                }
                b34 = (@:privateAccess out46.b);
                pos39 = (@:privateAccess out46.pos);
                @:privateAccess out46.pos = pos39 + 1;
                b34[pos39] = 128;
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
                out49 = __ctx.out;
                if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                    (@:privateAccess out49.__expand(0));
                }
                b36 = (@:privateAccess out49.b);
                pos41 = (@:privateAccess out49.pos);
                @:privateAccess out49.pos = pos41 + 1;
                b36[pos41] = var546;
            } else {
                out50 = __ctx.out;
                if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                    (@:privateAccess out50.__expand(0));
                }
                b37 = (@:privateAccess out50.b);
                pos42 = (@:privateAccess out50.pos);
                @:privateAccess out50.pos = pos42 + 1;
                b37[pos42] = 128;
                out51 = __ctx.out;
                if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                    (@:privateAccess out51.__expand(0));
                }
                (@:privateAccess out51.b).setI32((@:privateAccess out51.pos), var546);
                @:privateAccess out51.pos += 4;
            }
            var vXMax2: Int = v.xMax;
            if (vXMax2 >= 0 && vXMax2 < 128) {
                out52 = __ctx.out;
                if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                    (@:privateAccess out52.__expand(0));
                }
                b38 = (@:privateAccess out52.b);
                pos43 = (@:privateAccess out52.pos);
                @:privateAccess out52.pos = pos43 + 1;
                b38[pos43] = vXMax2;
            } else {
                out53 = __ctx.out;
                if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                    (@:privateAccess out53.__expand(0));
                }
                b39 = (@:privateAccess out53.b);
                pos44 = (@:privateAccess out53.pos);
                @:privateAccess out53.pos = pos44 + 1;
                b39[pos44] = 128;
                out54 = __ctx.out;
                if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                    (@:privateAccess out54.__expand(0));
                }
                (@:privateAccess out54.b).setI32((@:privateAccess out54.pos), vXMax2);
                @:privateAccess out54.pos += 4;
            }
            var vXMin2: Int = v.xMin;
            if (vXMin2 >= 0 && vXMin2 < 128) {
                out55 = __ctx.out;
                if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                    (@:privateAccess out55.__expand(0));
                }
                b40 = (@:privateAccess out55.b);
                pos45 = (@:privateAccess out55.pos);
                @:privateAccess out55.pos = pos45 + 1;
                b40[pos45] = vXMin2;
            } else {
                out56 = __ctx.out;
                if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                    (@:privateAccess out56.__expand(0));
                }
                b41 = (@:privateAccess out56.b);
                pos46 = (@:privateAccess out56.pos);
                @:privateAccess out56.pos = pos46 + 1;
                b41[pos46] = 128;
                out57 = __ctx.out;
                if ((@:privateAccess out57.size) < (@:privateAccess out57.pos) + 4) {
                    (@:privateAccess out57.__expand(0));
                }
                (@:privateAccess out57.b).setI32((@:privateAccess out57.pos), vXMin2);
                @:privateAccess out57.pos += 4;
            }
            var vYMax2: Int = v.yMax;
            if (vYMax2 >= 0 && vYMax2 < 128) {
                out58 = __ctx.out;
                if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                    (@:privateAccess out58.__expand(0));
                }
                b42 = (@:privateAccess out58.b);
                pos47 = (@:privateAccess out58.pos);
                @:privateAccess out58.pos = pos47 + 1;
                b42[pos47] = vYMax2;
            } else {
                out59 = __ctx.out;
                if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                    (@:privateAccess out59.__expand(0));
                }
                b43 = (@:privateAccess out59.b);
                pos48 = (@:privateAccess out59.pos);
                @:privateAccess out59.pos = pos48 + 1;
                b43[pos48] = 128;
                out60 = __ctx.out;
                if ((@:privateAccess out60.size) < (@:privateAccess out60.pos) + 4) {
                    (@:privateAccess out60.__expand(0));
                }
                (@:privateAccess out60.b).setI32((@:privateAccess out60.pos), vYMax2);
                @:privateAccess out60.pos += 4;
            }
            var vYMin2: Int = v.yMin;
            if (vYMin2 >= 0 && vYMin2 < 128) {
                out61 = __ctx.out;
                if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                    (@:privateAccess out61.__expand(0));
                }
                b44 = (@:privateAccess out61.b);
                pos49 = (@:privateAccess out61.pos);
                @:privateAccess out61.pos = pos49 + 1;
                b44[pos49] = vYMin2;
            } else {
                out62 = __ctx.out;
                if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                    (@:privateAccess out62.__expand(0));
                }
                b45 = (@:privateAccess out62.b);
                pos50 = (@:privateAccess out62.pos);
                @:privateAccess out62.pos = pos50 + 1;
                b45[pos50] = 128;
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
                out74 = __ctx.out;
                if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                    (@:privateAccess out74.__expand(0));
                }
                b53 = (@:privateAccess out74.b);
                pos58 = (@:privateAccess out74.pos);
                @:privateAccess out74.pos = pos58 + 1;
                b53[pos58] = var808;
            } else {
                out75 = __ctx.out;
                if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                    (@:privateAccess out75.__expand(0));
                }
                b54 = (@:privateAccess out75.b);
                pos59 = (@:privateAccess out75.pos);
                @:privateAccess out75.pos = pos59 + 1;
                b54[pos59] = 128;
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
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var8[0] = cast { name: "xMax", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[1] = cast { name: "xMin", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[2] = cast { name: "yMax", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[3] = cast { name: "yMin", opt: false, type: hxbit.PropTypeDesc.PInt };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)));
        schema.fieldsNames.push("dynamicViewportRect");
        var schemaFieldsTypes2: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var88: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var88[0] = cast { name: "xMax", opt: false, type: hxbit.PropTypeDesc.PInt };
        var88[1] = cast { name: "xMin", opt: false, type: hxbit.PropTypeDesc.PInt };
        var88[2] = cast { name: "yMax", opt: false, type: hxbit.PropTypeDesc.PInt };
        var88[3] = cast { name: "yMin", opt: false, type: hxbit.PropTypeDesc.PInt };
        schemaFieldsTypes2.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var88)));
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
        var e0: SpotFlags;
        var var21: Array<Int>;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var95: Int;
        var var97: Int;
        var var27: Array<Float>;
        var e02: Float;
        var var161: Array<Room>;
        var e01: Room;
        var v0: String;
        var xMax: Int;
        var xMin: Int;
        var yMax: Int;
        var yMin: Int;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var42: Int = input2.get(inPos2);
        if (var42 == 128) {
            var42 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var42 == 0) {
            var8 = null;
        } else {
            var var50: Int = var42 - 1;
            var var52: Array<SpotFlags> = ([] : Array<SpotFlags>);
            if (var50 > 0) {
                var52[var50 - 1] = cast null;
            }
            for (var15 in 0...var50) {
                e0 = (cast __ctx.getRef(SpotFlags, SpotFlags.__clid) : SpotFlags);
                var52[var15] = e0;
            }
            var8 = var52;
        }
        this.fastSpots = var8;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var64: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var66: Int = input3.get(inPos3);
        if (var66 == 128) {
            var66 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var66 == 0) {
            var21 = null;
        } else {
            var var76: Int = var66 - 1;
            var var80: Array<Int> = ([] : Array<Int>);
            if (var76 > 0) {
                var80[var76 - 1] = cast(null, Int);
            }
            for (var92 in 0...var76) {
                input4 = __ctx.input;
                inPos4 = __ctx.inPos;
                var95 = inPos4;
                __ctx.inPos = inPos4 + 1;
                var97 = input4.get(inPos4);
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
        var inPos5: Int = __ctx.inPos;
        var var109: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var111: Int = input5.get(inPos5);
        if (var111 == 128) {
            var111 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var111 == 0) {
            var27 = null;
        } else {
            var var121: Int = var111 - 1;
            var var126: Array<Float> = ([] : Array<Float>);
            if (var121 > 0) {
                var126[var121 - 1] = cast(null, Float);
            }
            for (var137 in 0...var121) {
                e02 = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var126[var137] = e02;
            }
            var27 = var126;
        }
        this.groundYr = var27;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var149: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var151: Int = input6.get(inPos6);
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
                e01 = (cast __ctx.getRef(Room, Room.__clid) : Room);
                var161[var168] = e01;
            }
        }
        this.rooms = var161;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var175: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var177: Int = input7.get(inPos7);
        if (var177 == 128) {
            var177 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.wid = var177;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        var var187: Int = inPos8;
        __ctx.inPos = inPos8 + 1;
        var var189: Int = input8.get(inPos8);
        if (var189 == 128) {
            var189 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.hei = var189;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var199: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var201: Int = input9.get(inPos9);
        if (var201 == 128) {
            var201 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var201 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var201 - 1, null);
            __ctx.inPos += var201 - 1;
        }
        this.id = v0;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var218: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var220: Int = input10.get(inPos10);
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
            var inPos11: Int = __ctx.inPos;
            var var231: Int = inPos11;
            __ctx.inPos = inPos11 + 1;
            xMax = input11.get(inPos11);
            if (xMax == 128) {
                xMax = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input12: haxe.io.Bytes = __ctx.input;
            var inPos12: Int = __ctx.inPos;
            var var242: Int = inPos12;
            __ctx.inPos = inPos12 + 1;
            xMin = input12.get(inPos12);
            if (xMin == 128) {
                xMin = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input13: haxe.io.Bytes = __ctx.input;
            var inPos13: Int = __ctx.inPos;
            var var37: Int = inPos13;
            __ctx.inPos = inPos13 + 1;
            yMax = input13.get(inPos13);
            if (yMax == 128) {
                yMax = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input14: haxe.io.Bytes = __ctx.input;
            var inPos14: Int = __ctx.inPos;
            var var39: Int = inPos14;
            __ctx.inPos = inPos14 + 1;
            yMin = input14.get(inPos14);
            if (yMin == 128) {
                yMin = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.viewportRect = { xMax: xMax, xMin: xMin, yMax: yMax, yMin: yMin };
        }
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var272: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var274: Int = input15.get(inPos15);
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
            var inPos16: Int = __ctx.inPos;
            var var286: Int = inPos16;
            __ctx.inPos = inPos16 + 1;
            xMax = input16.get(inPos16);
            if (xMax == 128) {
                xMax = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input17: haxe.io.Bytes = __ctx.input;
            var inPos17: Int = __ctx.inPos;
            var var297: Int = inPos17;
            __ctx.inPos = inPos17 + 1;
            xMin = input17.get(inPos17);
            if (xMin == 128) {
                xMin = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input18: haxe.io.Bytes = __ctx.input;
            var inPos18: Int = __ctx.inPos;
            var var308: Int = inPos18;
            __ctx.inPos = inPos18 + 1;
            yMax = input18.get(inPos18);
            if (yMax == 128) {
                yMax = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input19: haxe.io.Bytes = __ctx.input;
            var inPos19: Int = __ctx.inPos;
            var var319: Int = inPos19;
            __ctx.inPos = inPos19 + 1;
            yMin = input19.get(inPos19);
            if (yMin == 128) {
                yMin = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.dynamicViewportRect = { xMax: xMax, xMin: xMin, yMax: yMax, yMin: yMin };
        }
        var input20: haxe.io.Bytes = __ctx.input;
        var inPos20: Int = __ctx.inPos;
        var var331: Int = inPos20;
        __ctx.inPos = inPos20 + 1;
        var var333: Int = input20.get(inPos20);
        if (var333 == 128) {
            var333 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mobDmgTier = var333;
        var input21: haxe.io.Bytes = __ctx.input;
        var inPos21: Int = __ctx.inPos;
        var var343: Int = inPos21;
        __ctx.inPos = inPos21 + 1;
        var var345: Int = input21.get(inPos21);
        if (var345 == 128) {
            var345 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.mobLifeTier = var345;
        var input22: haxe.io.Bytes = __ctx.input;
        var inPos22: Int = __ctx.inPos;
        var var355: Int = inPos22;
        __ctx.inPos = inPos22 + 1;
        var var357: Int = input22.get(inPos22);
        if (var357 == 128) {
            var357 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lootLevel = var357;
        var input23: haxe.io.Bytes = __ctx.input;
        var inPos23: Int = __ctx.inPos;
        var var367: Int = inPos23;
        __ctx.inPos = inPos23 + 1;
        var var369: Int = input23.get(inPos23);
        if (var369 == 128) {
            var369 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var369 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var369 - 1, null);
            __ctx.inPos += var369 - 1;
        }
        this.forcedBiome = v0;
        var input24: haxe.io.Bytes = __ctx.input;
        var inPos24: Int = __ctx.inPos;
        var var387: Int = inPos24;
        __ctx.inPos = inPos24 + 1;
        var var389: Int = input24.get(inPos24);
        if (var389 == 128) {
            var389 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.seed = var389;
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
