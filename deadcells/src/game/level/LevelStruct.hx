// This file has been completely decompiled.
package level;

import level.RoomFlag;
import level.RoomNode;
import level.ZDoorContentClue;
import level.ZDoorType;
import level.struct.AncientTemple;
import level.struct.Astrolab;
import level.struct.Bank;
import level.struct.BeholderPit;
import level.struct.BoatDock;
import level.struct.Bridge;
import level.struct.Castle;
import level.struct.Cemetery;
import level.struct.Challenge;
import level.struct.Custom;
import level.struct.CustomOutside;
import level.struct.DeathArena;
import level.struct.DebugDamien;
import level.struct.DebugGwen;
import level.struct.DebugMat;
import level.struct.DebugRTC;
import level.struct.DebugSeb;
import level.struct.DebugSkool;
import level.struct.DebugTipyx;
import level.struct.Distillery;
import level.struct.DookuArena;
import level.struct.DookuCastle;
import level.struct.DookuCastleHard;
import level.struct.GardenerStage;
import level.struct.Giant;
import level.struct.IllegalLevel;
import level.struct.LabArt;
import level.struct.Lighthouse;
import level.struct.ModedLevel;
import level.struct.Observatory;
import level.struct.Ossuary;
import level.struct.PrisonCorrupt;
import level.struct.PrisonCourtyard;
import level.struct.PrisonDepths;
import level.struct.PrisonRoof;
import level.struct.PrisonRoofCorrupt;
import level.struct.PrisonStart;
import level.struct.QueenArena;
import level.struct.RichterCastle;
import level.struct.S_AncientTemple;
import level.struct.S_Castle;
import level.struct.S_Ossuary;
import level.struct.S_PrisonDepths;
import level.struct.S_PrisonStart;
import level.struct.S_SewerDepths;
import level.struct.S_SewerShort;
import level.struct.SewerShort;
import level.struct.Shipwreck;
import level.struct.StiltVillage;
import level.struct.Swamp;
import level.struct.SwampHeart;
import level.struct.T_AfterBridge;
import level.struct.T_AfterDeathArena;
import level.struct.T_AfterSwamp;
import level.struct.T_AfterTumulus;
import level.struct.T_AncientTemple;
import level.struct.T_Astrolab;
import level.struct.T_Bank;
import level.struct.T_BeholderPit;
import level.struct.T_BoatDock;
import level.struct.T_Bridge;
import level.struct.T_Castle;
import level.struct.T_Cavern;
import level.struct.T_Cemetery;
import level.struct.T_Cliff;
import level.struct.T_ClockTower;
import level.struct.T_Courtyard;
import level.struct.T_Crypt;
import level.struct.T_DeathArena;
import level.struct.T_Distillery;
import level.struct.T_DookuArena;
import level.struct.T_DookuCastle;
import level.struct.T_DookuCastleHard;
import level.struct.T_GardenerStage;
import level.struct.T_Giant;
import level.struct.T_Greenhouse;
import level.struct.T_Lighthouse;
import level.struct.T_Observatory;
import level.struct.T_Ossuary;
import level.struct.T_OssuaryAfterPrison;
import level.struct.T_PrisonCorrupt;
import level.struct.T_PrisonDepths;
import level.struct.T_PurpleGarden;
import level.struct.T_Queen;
import level.struct.T_Roof;
import level.struct.T_RoofAfterPrison;
import level.struct.T_SewerDepths;
import level.struct.T_SewerDepthsAfterPrison;
import level.struct.T_SewerShort;
import level.struct.T_Swamp;
import level.struct.T_SwampAfterPrison;
import level.struct.T_SwampHeart;
import level.struct.T_Throne;
import level.struct.T_TopClockTower;
import level.struct.T_Tumulus;
import level.struct.Throne;
import level.struct.TopClockTower;
import level.struct.TrainingDojo;
import level.struct.Tumulus;
import level.struct.VerticalPit;
import level.struct.bossRush.BR_BeholderPit;
import level.struct.bossRush.BR_Bridge;
import level.struct.bossRush.BR_DeathArena;
import level.struct.bossRush.BR_DookuArena;
import level.struct.bossRush.BR_GardenerStage;
import level.struct.bossRush.BR_Giant;
import level.struct.bossRush.BR_HUB;
import level.struct.bossRush.BR_Lighthouse;
import level.struct.bossRush.BR_QueenArena;
import level.struct.bossRush.BR_SwampHeart;
import level.struct.bossRush.BR_Throne;
import level.struct.bossRush.BR_TopClockTower;
import libs.Rand;
import libs.RandList;
import libs.StdUtils.ArrayStd;
import libs.misc.Lib;
class LevelStruct {
    public var user: User;
    public var lInfos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
    public var rng: Rand;
    public var nodes: haxe.ds.StringMap<RoomNode>;
    public var all: Array<RoomNode>;
    public var zLinkId: Int;
    public var defaultGroup: Int;
    public var addCorridorsBeforeRunicZDoors: Bool;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        this.addCorridorsBeforeRunicZDoors = true;
        this.zLinkId = 0;
        this.user = user;
        this.lInfos = level_;
        this.rng = rng;
        this.nodes = new haxe.ds.StringMap<RoomNode>();
        this.all = ([] : Array<RoomNode>);
        this.defaultGroup = 1;
    }

    public static function get(user: User, l: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand): level.LevelStruct {
        var s: level.LevelStruct = cast null;
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            var lId: String = l.id;
            switch (lId) {
                case "BeholderPit":
                    return new BR_BeholderPit(user, l, rng);
                case "BossRushHUB":
                    return new BR_HUB(user, l, rng);
                case "Bridge":
                    return new BR_Bridge(user, l, rng);
                case "DeathArena":
                    return new BR_DeathArena(user, l, rng);
                case "DookuArena":
                    return new BR_DookuArena(user, l, rng);
                case "GardenerStage":
                    return new BR_GardenerStage(user, l, rng);
                case "Giant":
                    return new BR_Giant(user, l, rng);
                case "Lighthouse":
                    return new BR_Lighthouse(user, l, rng);
                case "QueenArena":
                    return new BR_QueenArena(user, l, rng);
                case "SwampHeart":
                    return new BR_SwampHeart(user, l, rng);
                case "Throne":
                    return new BR_Throne(user, l, rng);
                case "TopClockTower":
                    return new BR_TopClockTower(user, l, rng);
            }
            throw "Unhandled boss stage " + l.id + " in BossRush mode";
        }
        var lId2: String = l.id;
        switch (lId2) {
            case "AncientTemple":
                s = new AncientTemple(user, l, rng);
            case "Astrolab":
                s = new Astrolab(user, l, rng);
            case "Bank":
                s = new Bank(user, l, rng);
            case "BeholderPit":
                s = new BeholderPit(user, l, rng);
            case "BoatDock":
                s = new BoatDock(user, l, rng);
            case "BossRushHUB":
                throw "Should not load BossRush level outside BossRush mode";
            case "Bridge":
                s = new Bridge(user, l, rng);
            case "Castle":
                s = new Castle(user, l, rng);
            case "Cavern":
                s = new level.struct.Cavern(user, l, rng);
            case "Cemetery":
                s = new Cemetery(user, l, rng);
            case "Challenge":
                s = new Challenge(user, l, rng);
            case "Cliff":
                s = new level.struct.Cliff(user, l, rng);
            case "ClockTower":
                s = new level.struct.ClockTower(user, l, rng);
            case "Crypt":
                s = new level.struct.Crypt(user, l, rng);
            case "Custom":
                s = new Custom(user, l, rng);
            case "CustomOutside":
                s = new CustomOutside(user, l, rng);
            case "DeathArena":
                s = new DeathArena(user, l, rng);
            case "DebugDamien":
                s = new DebugDamien(user, l, rng);
            case "DebugGwen":
                s = new DebugGwen(user, l, rng);
            case "DebugMat":
                s = new DebugMat(user, l, rng);
            case "DebugRTC":
                s = new DebugRTC(user, l, rng);
            case "DebugSeb":
                s = new DebugSeb(user, l, rng);
            case "DebugSkool":
                s = new DebugSkool(user, l, rng);
            case "DebugThomas":
                s = new Bridge(user, l, rng);
            case "DebugTipyx":
                s = new DebugTipyx(user, l, rng);
            case "Distillery":
                s = new Distillery(user, l, rng);
            case "DookuArena":
                s = new DookuArena(user, l, rng);
            case "DookuCastle":
                s = new DookuCastle(user, l, rng);
            case "DookuCastleHard":
                s = new DookuCastleHard(user, l, rng);
            case "GardenerStage":
                s = new GardenerStage(user, l, rng);
            case "Giant":
                s = new Giant(user, l, rng);
            case "Greenhouse":
                s = new level.struct.Greenhouse(user, l, rng);
            case "IllegalLevel":
                s = new IllegalLevel(user, l, rng);
            case "LabArt":
                s = new LabArt(user, l, rng);
            case "Lighthouse":
                s = new Lighthouse(user, l, rng);
            case "ModedLevel":
                s = new ModedLevel(user, l, rng);
            case "Observatory":
                s = new Observatory(user, l, rng);
            case "Ossuary":
                s = new Ossuary(user, l, rng);
            case "PrisonCorrupt":
                s = new PrisonCorrupt(user, l, rng);
            case "PrisonCourtyard":
                s = new PrisonCourtyard(user, l, rng);
            case "PrisonDepths":
                s = new PrisonDepths(user, l, rng);
            case "PrisonRoof":
                s = new PrisonRoof(user, l, rng);
            case "PrisonRoofCorrupt":
                s = new PrisonRoofCorrupt(user, l, rng);
            case "PrisonStart":
                s = new PrisonStart(user, l, rng);
            case "PurpleGarden":
                s = new level.struct.PurpleGarden(user, l, rng);
            case "QueenArena":
                s = new QueenArena(user, l, rng);
            case "RichterCastle":
                s = new RichterCastle(user, l, rng);
            case "S_AncientTemple":
                s = new S_AncientTemple(user, l, rng);
            case "S_AncientTempleAlt":
                s = new S_AncientTemple(user, l, rng);
            case "S_Castle":
                s = new S_Castle(user, l, rng);
            case "S_Ossuary":
                s = new S_Ossuary(user, l, rng);
            case "S_PrisonDepths":
                s = new S_PrisonDepths(user, l, rng);
            case "S_PrisonStart":
                s = new S_PrisonStart(user, l, rng);
            case "S_SewerDepths":
                s = new S_SewerDepths(user, l, rng);
            case "S_SewerShort":
                s = new S_SewerShort(user, l, rng);
            case "SewerDepths":
                s = new level.struct.SewerDepths(user, l, rng);
            case "SewerShort":
                s = new SewerShort(user, l, rng);
            case "Shipwreck":
                s = new Shipwreck(user, l, rng);
            case "StiltVillage":
                s = new StiltVillage(user, l, rng);
            case "Swamp":
                s = new Swamp(user, l, rng);
            case "SwampHeart":
                s = new SwampHeart(user, l, rng);
            case "T_AfterBridge":
                s = new T_AfterBridge(user, l, rng);
            case "T_AfterDeathArena":
                s = new T_AfterDeathArena(user, l, rng);
            case "T_AfterSwamp":
                s = new T_AfterSwamp(user, l, rng);
            case "T_AfterTumulus":
                s = new T_AfterTumulus(user, l, rng);
            case "T_AncientTemple":
                s = new T_AncientTemple(user, l, rng);
            case "T_Astrolab":
                s = new T_Astrolab(user, l, rng);
            case "T_Bank":
                s = new T_Bank(user, l, rng);
            case "T_BeholderPit":
                s = new T_BeholderPit(user, l, rng);
            case "T_BoatDock":
                s = new T_BoatDock(user, l, rng);
            case "T_Bridge":
                s = new T_Bridge(user, l, rng);
            case "T_Castle":
                s = new T_Castle(user, l, rng);
            case "T_Cavern":
                s = new T_Cavern(user, l, rng);
            case "T_Cemetery":
                s = new T_Cemetery(user, l, rng);
            case "T_Cliff":
                s = new T_Cliff(user, l, rng);
            case "T_ClockTower":
                s = new T_ClockTower(user, l, rng);
            case "T_Courtyard":
                s = new T_Courtyard(user, l, rng);
            case "T_Crypt":
                s = new T_Crypt(user, l, rng);
            case "T_DeathArena":
                s = new T_DeathArena(user, l, rng);
            case "T_Distillery":
                s = new T_Distillery(user, l, rng);
            case "T_DookuArena":
                s = new T_DookuArena(user, l, rng);
            case "T_DookuCastle":
                s = new T_DookuCastle(user, l, rng);
            case "T_DookuCastleHard":
                s = new T_DookuCastleHard(user, l, rng);
            case "T_GardenerStage":
                s = new T_GardenerStage(user, l, rng);
            case "T_Giant":
                s = new T_Giant(user, l, rng);
            case "T_Greenhouse":
                s = new T_Greenhouse(user, l, rng);
            case "T_Lighthouse":
                s = new T_Lighthouse(user, l, rng);
            case "T_Observatory":
                s = new T_Observatory(user, l, rng);
            case "T_Ossuary":
                s = new T_Ossuary(user, l, rng);
            case "T_OssuaryAfterPrison":
                s = new T_OssuaryAfterPrison(user, l, rng);
            case "T_PrisonCorrupt":
                s = new T_PrisonCorrupt(user, l, rng);
            case "T_PrisonDepths":
                s = new T_PrisonDepths(user, l, rng);
            case "T_PurpleGarden":
                s = new T_PurpleGarden(user, l, rng);
            case "T_Queen":
                s = new T_Queen(user, l, rng);
            case "T_Roof":
                s = new T_Roof(user, l, rng);
            case "T_RoofAfterPrison":
                s = new T_RoofAfterPrison(user, l, rng);
            case "T_SewerDepths":
                s = new T_SewerDepths(user, l, rng);
            case "T_SewerDepthsAfterPrison":
                s = new T_SewerDepthsAfterPrison(user, l, rng);
            case "T_SewerShort":
                s = new T_SewerShort(user, l, rng);
            case "T_Swamp":
                s = new T_Swamp(user, l, rng);
            case "T_SwampAfterPrison":
                s = new T_SwampAfterPrison(user, l, rng);
            case "T_SwampHeart":
                s = new T_SwampHeart(user, l, rng);
            case "T_Throne":
                s = new T_Throne(user, l, rng);
            case "T_ThroneAfterDistillery":
                s = new T_Throne(user, l, rng);
            case "T_ThroneAfterGiant":
                s = new T_Throne(user, l, rng);
            case "T_TopClockTower":
                s = new T_TopClockTower(user, l, rng);
            case "T_Tumulus":
                s = new T_Tumulus(user, l, rng);
            case "Throne":
                s = new Throne(user, l, rng);
            case "TopClockTower":
                s = new TopClockTower(user, l, rng);
            case "TrainingDojo":
                s = new TrainingDojo(user, l, rng);
            case "Tumulus":
                s = new Tumulus(user, l, rng);
            case "VerticalPit":
                s = new VerticalPit(user, l, rng);
        }
        return s;
    }

    public function createNode(type: String, templateId: String, group: Null<Int>, id: String): RoomNode {
        if (type == null && templateId == null) {
            throw "Need at least type or templateId in createNode()";
        }
        if (type != null) {
            var n1: RoomNode = new RoomNode(type, group != null ? group : this.defaultGroup, this, id);
            return n1;
        } else {
            var t: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; } = Data.room.byId.get(templateId);
            var n2: RoomNode = new RoomNode(t.type, t.group, this, id);
            n2.forceTemplate(templateId);
            return n2;
        }
    }

    public function createExit(dest: String, templateId: String, group: Null<Int>, id: String): RoomNode {
        if (pr.Game.ME.nextLevelOverridenExit != null && pr.Game.ME.nextLevelOverridenExit.exists(dest)) {
            var _newExitMap: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; } = pr.Game.ME.nextLevelOverridenExit.get(dest);
            var _newLvl: String = null;
            var _newId: String = "";
            var ex: { function hasNext(): Bool; function next(): String; } = _newExitMap.keys();
            while (ex.hasNext()) {
                var ex1: String;
                ex1 = ex.next();
                _newLvl = ex1;
                _newId = _newExitMap.get(ex1);
            }
            var var15: String = (_newId == "" ? id : _newId);
            _newId = var15;
            if (_newLvl != null) {
                var moddedExit: RoomNode = (templateId != null ? this.createNode(null, templateId, null, _newId) : this.createNode("Exit", null, group, _newId));
                moddedExit.setExit(_newLvl);
                pr.Game.ME.nextLevelOverridenExit.remove(dest);
                return moddedExit;
            }
        }
        var n: RoomNode;
        if (templateId != null) {
            n = this.createNode(null, templateId, null, id);
        } else {
            var var37: String = (id == null ? dest : id);
            n = this.createNode("Exit", null, group, var37);
        }
        n.setExit(dest);
        return n;
    }

    public function getId(id: String): RoomNode {
        var e: RoomNode = this.nodes.get(id);
        if (e == null) {
            throw "Node " + id + " not found";
        }
        return e;
    }

    public function listBetween(start: String, ends: Dynamic, minSpawnDist: Null<Int> = 0): Array<RoomNode> {
        var s: RoomNode = this.getId(start);
        var a: Array<RoomNode> = ([] : Array<RoomNode>);
        var ends1: Array<Dynamic> = (Std.is(ends, String) ? [ends] : ends);
        for (end in ends1) {
            var var6: String = (end == null ? null : Std.string(end));
            var e: RoomNode;
            e = this.getId(var6);
            if (e == s) {
                var var31: String;
                var31 = "Start and end are the same room. Start id " + start + " - end id ";
                var var32: String = (end == null ? null : Std.string(end));
                throw var31 + var32;
            }
            while (e != s) {
                var p: RoomNode;
                p = e.parent;
                if (p == null) {
                    var var35: String;
                    var35 = start + " is not a parent of ";
                    var var36: String = (end == null ? null : Std.string(end));
                    throw var35 + var36;
                }
                var indexOf2: Int;
                indexOf2 = a.indexOf(e, null);
                if (indexOf2 < 0 && e.spawnDistance >= cast(minSpawnDist, Int)) {
                    a.push(e);
                }
                e = p;
            }
        }
        return a;
    }

    public function addRooms(type: String, templateId: String, group: Null<Int>, num: Int, start: String, ends: Dynamic, minSpawnDist: Null<Int> = 0): Array<RoomNode> {
        if (num <= 0) {
            return ([] : Array<RoomNode>);
        }
        var out: Array<RoomNode> = ([] : Array<RoomNode>);
        var a: Array<RoomNode> = this.listBetween(start, ends, minSpawnDist);
        Lib.shuffleArray((cast a : Array<Dynamic>), this.rng.random);
        for (i in 0...num) {
            out.push(this.createNode(type, templateId, group, null).addBefore(a[i % (a.length : Int)], null));
        }
        return out;
    }

    public function createCross(id: String): RoomNode {
        return this.createNode("Corridor", null, this.defaultGroup, id);
    }

    public function createZChallengeAfter(r: RoomNode, needCross: Bool, type: String, templateId: String, group: Null<Int>): Void {
        var door: RoomNode;
        var c: RoomNode;
        if (r == null) {
            throw "Null target room in createZChallengeAfter()";
        }
        var doors: Array<RoomNode> = ([] : Array<RoomNode>);
        if (type == null && templateId == null && group == null) {
            templateId = "GenericZDoor_LR";
        }
        if (type == null && templateId == null && group != null) {
            type = "Combat";
        }
        if (this.lInfos.props.timedDoor != null) {
            door = this.createNode(type, templateId, group, null).addToList(doors, null);
            door.addGenData({ zDoorType: ZDoorType.Timed(cast(this.lInfos.props.timedDoor, Float)) });
            var n1001: RoomNode = this.createNode(null, "BaseZChallengeTreasure", null, null);
            this.createNode("MultiTreasure", null, null, null).addGenData({ timedMultiTreasure: true }).set_parent(n1001);
            this.addZChallengeContent(door, n1001);
        }
        if (this.lInfos.props.perfectKillsDoor != null) {
            door = this.createNode(type, templateId, group, null).addToList(doors, null);
            var n: Int = Std.int(cast(this.lInfos.props.perfectKillsDoor, Float) * Std.int(cast 60));
            door.addGenData({ zDoorType: ZDoorType.PerfectKills(n) });
            var n1: RoomNode = this.createNode(null, "BaseZChallengeTreasure", null, null);
            this.createNode("MultiTreasure", null, null, null).addGenData({ killsMultiTreasure: true }).set_parent(n1);
            this.addZChallengeContent(door, n1);
        }
        if (doors.length > 0) {
            if (needCross) {
                c = this.createCross(null);
                c.addAfter(r, null);
                doors[0].set_parent(c);
            } else {
                doors[0].addAfter(r, null);
            }
            var doorsLength: Int = doors.length;
            for (i in 1...doorsLength) {
                doors[i].addAfter(doors[i - 1], null);
            }
        }
    }

    public function addZChallengeContent(entrance: RoomNode, contentFirstRoom: RoomNode): Void {
        var n: RoomNode = this.createNode(null, "InsideZDoor_R", null, null);
        contentFirstRoom.set_parent(n);
        var count: Int = 1;
        while (n.children.length > 0) {
            var nChildren: Array<RoomNode> = cast n.children;
            var var21: RoomNode = n.children[0];
            n = var21;
            count++;
        }
        if (count > 2) {
            var createNode2: RoomNode = this.createNode("EntranceTeleport", null, null, null);
            createNode2.set_parent(n);
            n = createNode2;
        }
        entrance.addZChild(n.getRoot(), null);
    }

    public function createCursedChestNodes(baseChance: Float): Array<RoomNode> {
        var spawnMul: Int = 1;
        var bonusChance: Float = 0.0;
        if (this.user != null && this.user.game != null) {
            spawnMul = this.user.game.cursedChestsSpawnMul;
            bonusChance = this.user.game.cursedChestsBonusChance;
        }
        var chance: Float = baseChance + bonusChance;
        var nodes: Array<RoomNode> = ([] : Array<RoomNode>);
        var i: Int = 0;
        while (i < spawnMul) {
            i++;
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var var32: Float;
            var32 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var32;
            if (((Std.int(var32) & 1073741823) : Int) % 10007 / 10007.0 < (chance < 0.0 ? 0.0 : (chance > 1.0 ? 1.0 : chance))) {
                nodes.push(this.createNode("CursedTreasure", null, null, null));
            }
        }
        return nodes;
    }

    public function createTimedBranch(timedDoor: Null<Float>): RoomNode {
        var door: RoomNode;
        if (this.lInfos.props.timedDoor == null && timedDoor == null) {
            throw "Missing timed-door timer in CDB";
        }
        if (timedDoor != null) {
            door = this.createNode("TimedDoor", null, null, "timed").addGenData({ mins: timedDoor });
        } else {
            door = this.createNode("TimedDoor", null, null, "timed").addGenData({ mins: this.lInfos.props.timedDoor });
        }
        var timedTreasure: RoomNode = this.createNode("TimedTreasure", null, null, null);
        timedTreasure.set_parent(door);
        var r: RoomNode = this.createNode("MultiTreasure", null, null, null).addGenData({ timedMultiTreasure: true });
        r.set_parent(timedTreasure);
        if (this.lInfos.group != 1) {
            var teleport: RoomNode = this.createNode("Teleport", null, null, null);
            teleport.set_parent(r);
        }
        return door;
    }

    public function createTimedBranchBefore(n: RoomNode, timedDoor: Null<Float>): RoomNode {
        if (n == null) {
            throw "Null room parameter";
        }
        var cross: RoomNode = this.createCross(null).addBefore(n, null);
        this.createTimedBranch(timedDoor).set_parent(cross);
        return cross;
    }

    public function createTeleportAfter(ref: RoomNode, group: Null<Int>): RoomNode {
        return this._createTeleport(ref, group).addAfter(ref, null);
    }

    public function createTeleportBefore(ref: RoomNode, group: Null<Int>): RoomNode {
        return this._createTeleport(ref, group).addBefore(ref, null);
    }

    public function _createTeleport(ref: RoomNode, group: Null<Int>): RoomNode {
        var var17: Bool;
        var var52: Bool;
        var n: RoomNode = this.createNode("Teleport", null, group, null);
        if (ref.flags & 8 != 0) {
            var var6: Null<Int> = 15;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            if (var6 != null) {
                var17 = lInfosFlagsProps.genFlags & 1 << cast(var6, Int) != 0;
            } else {
                if (null != null) {
                    var17 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var17 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            var17 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var17 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var52 = !var17;
        } else {
            var52 = false;
        }
        if (var52) {
            n.addFlag(RoomFlag.Outside);
        }
        return n;
    }

    public function addTeleports(): Void {
        var var2: Null<Int> = 12;
        var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
        var var10: Bool;
        if (var2 != null) {
            var10 = lInfosFlagsProps.genFlags & 1 << cast(var2, Int) != 0;
        } else {
            if (null != null) {
                var10 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var10 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var10 = lInfosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var10 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var10) {
            return;
        }
        var var15: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var20 in this.all) {
            if (!var20.isInZBranch()) {
                var15.push(var20);
            }
        }
        var sorted: Array<RoomNode> = var15;
        var var23: ((Dynamic, Dynamic) -> Int) = (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null ? null : (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        sorted.sort(var23);
        var n: RoomNode = null;
        for (n_it in sorted) {
            n = n_it;
            if (n.children.length > 1 && n.rType == "Corridor" && n.calcTypeDistance("Teleport", false) > 1) {
                n.rType = "Teleport";
            }
        }
        var n: RoomNode = null;
        for (n_it in sorted) {
            n = n_it;
            if (n.calcTypeDistance("Teleport", true) > 2) {
                var nRType: String;
                nRType = n.rType;
                switch (nRType) {
                    case "ATInterRoom", "AncientTempleCells", "AncientTempleSwitch", "BankEntrance", "BossRushTreasure", "BuyableTreasure", "BuyableCellBonus", "CellTreasure", "TimedTreasure", "EliteJail", "EntranceTeleport", "GenericZDoor", "Lore", "NoScrollsParent", "ScoreDoor", "ScoringTreasure", "Special", "SpecialPauseGameTime", "SubTeleport", "Teleport", "TimedDoor", "TubeEntrance", "TwitchDoor":
                        continue;
                    case "BasicKeyDoor", "BreakableGroundGate", "LadderGate", "TeleportGate", "WallJumpGate":
                        if (n.parent == null) {
                            continue;
                        }
                        this.createTeleportBefore(n, null);
                    case "Boss":
                        if (n.parent == null) {
                            continue;
                        }
                        this.createTeleportBefore(n, null);
                    case "HealPotion":
                        this.createTeleportAfter(n, null);
                    case "BlueGate", "ImmortalityShrine", "MetaBreakableGroundKey", "MetaLadderKey", "MetaTeleportKey", "MetaWallJumpKey":
                        if (n.parent == null) {
                            continue;
                        }
                        this.createTeleportBefore(n, null);
                    case "Blacksmith", "Collector", "CursedTreasure", "Exit", "Healing", "MultiTreasure", "Shop", "ShopMimic", "SmallBlacksmith", "SubLevelTreasure", "Treasure":
                        if (n.parent == null) {
                            continue;
                        }
                        this.createTeleportBefore(n, null);
                    case "Combat", "Corridor", "Entrance", "FlaskRoom", "Trap_1", "Trap_2", "Trap_3", "Trap_Chall":
                        if (n.children.length != 0) {
                            continue;
                        }
                        this.createTeleportAfter(n, null);
                    default:
                        continue;
                }
            }
        }
        for (n in sorted) {
            if (n.calcTypeDistance("Teleport", true) > 2 && n.parent != null && n.rType != "FlaskRoom") {
                this.createTeleportBefore(n, null);
            }
        }
    }

    public function canGenerateThisLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }): Bool {
        return !(lore.rarity != 4 && this.user.story.wasLoreRoomGeneratedRecently(lore.room) || lore.onlyUseOnce && this.user.story.hasEverVisitedLoreRoom(lore.room) || lore.requiredLore != null && !this.user.story.hasEverVisitedLoreRoom(lore.requiredLore)) && (lore.rarity == 4 || (lore : Data.LoreRoom).requiredMeta == null || this.user.itemMeta.hasPermanentItem(lore.requiredMeta));
    }

    public function pickRandomLoreRoom(a: Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>): { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; } {
        var rlist: RandList = new RandList(this.rng.random, cast null);
        var var8: Int = 0;
        while (var8 < a.length) {
            var var9: Int = var8;
            var e: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; } = a[var8];
            var8++;
            if (!tool.StoryManager.DEBUG_LORE && !this.canGenerateThisLoreRoom(e)) {
                continue;
            }
            var proba: Int;
            var var93: Int;
            if (tool.StoryManager.DEBUG_LORE) {
                var9 = e.rarity;
                var var91: Int;
                switch (var9) {
                    case 0:
                        proba = 1;
                        var91 = proba;
                    case 1:
                        proba = 1;
                        var91 = proba;
                    case 2:
                        proba = 1;
                        var91 = proba;
                    case 3:
                        proba = 0;
                        var91 = proba;
                    case 4:
                        proba = 0;
                        var91 = proba;
                    default:
                        var91 = var9;
                }
                var93 = var91;
            } else {
                var eRarity: Int = e.rarity;
                var var92: Int;
                switch (eRarity) {
                    case 0:
                        proba = 100;
                        var92 = proba;
                    case 1:
                        proba = 25;
                        var92 = proba;
                    case 2:
                        proba = 3;
                        var92 = proba;
                    case 3:
                        proba = 0;
                        var92 = proba;
                    case 4:
                        proba = 0;
                        var92 = proba;
                    default:
                        var92 = var9;
                }
                var93 = var92;
            }
            rlist.add(cast e, var93);
        }
        var out: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; } = rlist.draw(null);
        return out;
    }

    public function getOutsideLoreRoomSpot(): RoomNode {
        var self = this;
        var rng2: Rand = this.rng;
        var var3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (self.allowLoreRoomBefore(var10) && !var10.isInZBranch() && var10.flags & 8 != 0 && var10.parent != null && var10.spawnDistance >= 3) {
                var3.push(var10);
            }
        }
        return rng2.arrayPick((cast var3 : Array<Dynamic>));
    }

    public function getInsideLoreRoomSpot(): RoomNode {
        var self = this;
        var rng2: Rand = this.rng;
        var var3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (self.allowLoreRoomBefore(var10) && !var10.isInZBranch() && var10.flags & 8 == 0 && var10.parent != null && var10.spawnDistance >= 3) {
                var3.push(var10);
            }
        }
        return rng2.arrayPick((cast var3 : Array<Dynamic>));
    }

    public function allowLoreRoomBefore(r: RoomNode): Bool {
        return true;
    }

    public function addLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }, overrideStructMode: Null<Int>): Void {
        var var11: RoomNode;
        var target: RoomNode;
        var structMode: Null<Int>;
        var cross: RoomNode;
        var entrance: RoomNode;
        var exit: RoomNode;
        var group2: Int = (lore : Data.LoreRoom).room.group;
        switch (group2) {
            case 52:
                var11 = this.getInsideLoreRoomSpot();
                target = var11;
            case 53:
                var11 = this.getOutsideLoreRoomSpot();
                target = var11;
            default:
                throw 'Unsupported loreRoom group ${(lore : Data.LoreRoom).room.group} for ${lore.room}';
        }
        if (var11 == null) {
            throw 'No target for lore room ${lore.room} in ${this.lInfos.id}';
        }
        if (overrideStructMode == null) {
            structMode = lore.structMode;
        } else {
            structMode = overrideStructMode;
        }
        var isOut: Bool = (lore : Data.LoreRoom).room.group == 53;
        var lr: RoomNode = this.createNode(null, lore.room, null, null);
        if (structMode == 3) {
            var structList: Array<Int> = [0, 1];
            structMode = (cast ArrayStd.shuffle((cast structList : Array<Dynamic>), null) : Array<Int>).pop();
        }
        if (structMode != null) {
            var var62: Int = cast(structMode, Int);
            switch (var62) {
                case 0:
                    if (isOut) {
                        lr.addBefore(target, null).addFlag(RoomFlag.Outside);
                    } else {
                        cross = this.createCross(null).addBefore(target, null);
                        lr.set_parent(cross);
                        if (isOut) {
                            lr.addFlag(RoomFlag.Outside);
                        }
                    }
                case 1:
                    lr.addBefore(target, null);
                    if (isOut) {
                        lr.addFlag(RoomFlag.Outside);
                    }
                case 2:
                    if (isOut) {
                        entrance = this.createNode("GenericZDoor", null, 53, null).addFlag(RoomFlag.Outside).addBefore(target, null);
                        exit = this.createNode("GenericZDoor", null, null, null);
                        lr.set_parent(exit);
                        entrance.addZChild(exit, null);
                    } else {
                        entrance = this.createNode("GenericZDoor", null, null, null).addBefore(target, null);
                        exit = this.createNode("GenericZDoor", null, null, null);
                        lr.set_parent(exit);
                        entrance.addZChild(exit, null);
                    }
            }
        }
    }

    public function buildEssentialLoreRooms(): Void {
    }

    public function buildLoreRooms(): Void {
        var all: Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }> = ([] : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>);
        var e: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; } = null;
        for (e_it in (cast (cast (Data.loreRoom.all)) : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>)) {
            e = e_it;
            if (e.rarity != 3 && e.status == 3) {
                for (l in (cast e.levels : Array<{ var level: String; }>)) {
                    if (this.lInfos.id == l.level) {
                        all.push(e);
                    }
                }
            }
        }
        for (e in all) {
            if (e.rarity != 4 || !tool.StoryManager.DEBUG_LORE && !this.canGenerateThisLoreRoom(e)) {
                continue;
            }
            this.addLoreRoom(e, null);
        }
        var l1: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; } = this.pickRandomLoreRoom(all);
        if (l1 != null) {
            this.addLoreRoom(l1, null);
        }
        var var95: Bool;
        if (this.user != null && this.user.game != null && this.user.game.spawnMimicInNextLevel && !this.user.game.get_isInSubMode()) {
            var var28: Null<Int> = 0;
            var lInfosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lInfos.flagsProps;
            var var31: Bool;
            if (null != null) {
                var31 = lInfosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var31 = lInfosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var31 = lInfosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var28 != null) {
                            var31 = lInfosFlagsProps.metaFlags & 1 << cast(var28, Int) != 0;
                        } else {
                            var31 = null == null || lInfosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var95 = !var31;
        } else {
            var95 = false;
        }
        if (var95) {
            var var99: Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }> = ([] : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>);
            for (var15 in (cast (cast (Data.loreRoom.all)) : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>)) {
                var id2: String;
                id2 = (var15 : Data.LoreRoom).room.id;
                if (id2 == "MimicEscapedRoom") {
                    var99.push(var15);
                }
            }
            this.tryAddLoreRoom((cast var99[0]));
        }
    }

    public function tryAddLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<{ var level: String; }>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }): Void {
        var structure = this;
        var var4: Array<{ var level: String; }> = ([] : Array<{ var level: String; }>);
        for (var11 in lore.levels) {
            if (var11.level == structure.lInfos.id) {
                var4.push(var11);
            }
        }
        if (var4.length > 0) {
            try {
                this.addLoreRoom((cast lore), null);
            } catch (var12:Dynamic) {
                var var24 = var12 == null ? null : Std.string(var12);
                tool.log.LogUtils.logError(var24, cast { fileName: "src/level/LevelStruct.hx", lineNumber: 776, className: "level.LevelStruct", methodName: "tryAddLoreRoom" });
            }
        }
    }

    public function shouldBuildEliteRoom(rseed: Rand): Bool {
        var var17: Float = (rseed.seed * 16807.0) % 2147483647.0;
        rseed.seed = var17;
        if (!(((Std.int(var17) & 1073741823) : Int) % 10007 / 10007.0 < this.lInfos.eliteRoomChance)) {
            return this.user != null && this.user.game != null && this.user.game.canSpawnEvents() && !this.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this.user.game.hero.hasBlueprint("SlayTheSpire") && this.user.game.hero.inventory.countItemKind("STSEliteKey") <= 0 && this.lInfos.eliteRoomChance > 0.0;
        }
        return true;
    }

    public function removeEliteRoomBefore(rn: RoomNode): Bool {
        return rn.isInZBranch() || rn.spawnDistance < 2 || rn.parent == null || rn.flags & 8 != 0;
    }

    public function buildEliteRooms(): Void {
        var rseed: Rand = this.rng;
        if (!this.shouldBuildEliteRoom(rseed)) {
            return;
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.all : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var11 in 0...dhElementsCount) {
            if (!dh.all[var11].out) {
                if (this.removeEliteRoomBefore(dh.all[var11].item)) {
                    dh.all[var11].out = true;
                }
            }
        }
        var n: RoomNode = dh.getRemainingRandom(rseed.random);
        if (n != null) {
            this.createNode("EliteJail", null, null, null).addBefore(n, null);
        }
    }

    public function createRunicZDoor(zDoorGroup: Null<Int>, content: RoomNode, neededRunes: Int, clue: ZDoorContentClue, combatRooms: Null<Int>, combatGroup: Null<Int>, beforeTargets: Array<RoomNode>): RoomNode {
        var cross: RoomNode;
        var i: Int;
        var createNode3: RoomNode;
        var createNode4: RoomNode;
        var var116: Int;
        var createNode5: RoomNode;
        var createNode6: RoomNode;
        var var182: tool.DecisionHelper.DecisionElement;
        var var206: tool.DecisionHelper.DecisionElement;
        var rng2: Rand;
        var var221: Float;
        if (combatRooms == null) {
            var rlist: RandList = new RandList(this.rng.random, cast null);
            rlist.add(0, 15);
            rlist.add(1, 8);
            rlist.add(2, 1);
            combatRooms = rlist.draw(null);
        }
        if (clue == null) {
            if (content.searchChildren("Shop") != null || content.searchChildren("ShopMimic") != null) {
                clue = ZDoorContentClue.CShop;
            }
            if (content.searchChildren("Treasure") != null) {
                clue = ZDoorContentClue.CTreasure;
            }
            if (content.searchChildren("CursedTreasure") != null) {
                clue = ZDoorContentClue.CCursed;
            }
            if (content.searchChildren("Exit") != null) {
                clue = ZDoorContentClue.CExit;
            }
        }
        var n: RoomNode = this.createNode("GenericZDoor", null, zDoorGroup, null).addGenData({ zDoorType: ZDoorType.BossRune(neededRunes) });
        var start: RoomNode = this.createNode("GenericZDoor", null, null, null).addGenData({ zDoorType: ZDoorType.BossRune(neededRunes) });
        if (this.lInfos.id == "Cemetery") {
            start.addGenData({ specificBiome: "CemeteryInt" });
        } else {
            if (this.lInfos.id == "StiltVillage") {
                start.addGenData({ specificBiome: "StiltVillageInt" });
            }
        }
        var sub: RoomNode = start;
        if (combatRooms == null) {
            var createNode2: RoomNode = this.createNode("Corridor", null, null, null);
            createNode2.set_parent(start);
            cross = createNode2;
            sub = cross;
            i = 0;
            var var98: Int = cast(combatRooms, Int) - 1;
            while (i < var98) {
                i++;
                createNode3 = this.createNode("Combat", null, combatGroup, null);
                createNode3.set_parent(sub);
                sub = createNode3;
            }
            this.createNode("Combat", null, combatGroup, null).set_parent(cross);
        } else {
            var var107: Int = cast(combatRooms, Int);
            switch (var107) {
                case 0:
                case 1:
                    createNode6 = this.createNode("Combat", null, combatGroup, null);
                    createNode6.set_parent(start);
                    sub = createNode6;
                default:
                    createNode4 = this.createNode("Corridor", null, null, null);
                    createNode4.set_parent(start);
                    cross = createNode4;
                    sub = cross;
                    i = 0;
                    var116 = cast(combatRooms, Int) - 1;
                    while (i < var116) {
                        i++;
                        createNode5 = this.createNode("Combat", null, combatGroup, null);
                        createNode5.set_parent(sub);
                        sub = createNode5;
                    }
                    this.createNode("Combat", null, combatGroup, null).set_parent(cross);
            }
        }
        content.set_parent(sub);
        sub = content;
        while (sub.children.length > 0) {
            var subChildren: Array<RoomNode> = cast sub.children;
            sub = sub.children[0];
        }
        if (cast(combatRooms, Int) > 0) {
            var sub1: RoomNode = this.createNode("EntranceTeleport", null, null, null);
            sub1.set_parent(sub);
        }
        n.addZChild(start, clue);
        if (beforeTargets != null && beforeTargets.length > 0) {
            var dh: tool.DecisionHelper = new tool.DecisionHelper((cast beforeTargets : Array<Dynamic>));
            var dhElementsCount: Int = dh.elementsCount;
            for (var153 in 0...dhElementsCount) {
                if (!dh.all[var153].out) {
                    if ((dh.all[var153].item : RoomNode).parent == null) {
                        dh.all[var153].out = true;
                    }
                }
            }
            var dhElementsCount2: Int = dh.elementsCount;
            for (var173 in 0...dhElementsCount2) {
                if (!dh.all[var173].out) {
                    var182 = dh.all[var173];
                    var182.score += ((dh.all[var173].item : RoomNode).calcTypeDistance("GenericZDoor", true) <= 3 ? -5.0 : 0.0);
                }
            }
            var dhElementsCount3: Int = dh.elementsCount;
            for (var197 in 0...dhElementsCount3) {
                if (!dh.all[var197].out) {
                    var206 = dh.all[var197];
                    dh.all[var197].item;
                    rng2 = this.rng;
                    var221 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var221;
                    var206.score += ((Std.int(var221) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var t: RoomNode = dh.getBest();
            if (t != null) {
                n.addBefore(t, null);
                if (this.addCorridorsBeforeRunicZDoors) {
                    this.createCross(null).addBefore(n, null);
                }
            }
        }
        return n;
    }

    public function buildMainRooms(): RoomNode {
        this.createNode("Entrance", null, null, "start");
        this.createNode("Exit", null, null, "end").addAfter(null, "start");
        this.addRooms("Combat", null, null, 3, "start", "end", null);
        return this.nodes.get("start");
    }

    public function buildSecondaryRooms(): Void {
    }

    public function buildTimedDoors(): Void {
    }

    public function buildZChallengeDoors(): Void {
    }

    public function buildTriggeredDoors(combatRooms: Array<RoomNode>): Void {
    }

    public function finalize(): Void {
    }

    public function applyDifficulty(): Void {
        if (this.user.br_exitsLocked()) {
            var var4: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var11 in this.all) {
                if (var11.rType == "Exit") {
                    var4.push(var11);
                }
            }
            var exits: Array<RoomNode> = var4;
            if (exits.length > 1) {
                var n: Int;
                n = 1;
                while (n > 0) {
                    if (exits.length <= 0) {
                        break;
                    }
                    (this.rng.arraySplice((cast exits : Array<Dynamic>)) : RoomNode).addGenData({ locked: true });
                    n--;
                }
            }
        }
    }
}
