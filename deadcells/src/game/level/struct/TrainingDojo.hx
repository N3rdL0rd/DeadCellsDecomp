// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import level.ZDoorType;
import libs.Rand;

class TrainingDojo extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var spoilerDoor: RoomNode = super.createNode(null, "GenericZDoor_LR", null, null).addGenData({ zDoorType: ZDoorType.BossRune(5), specificBiome: "Observatory" });
        super.createNode(null, "TrainingSpoilerCorridor", null, null).addAfter(spoilerDoor, null);
        var queenDoor: RoomNode = super.createNode(null, "TrainingQueenCorridor", null, null).addGenData({ zDoorType: ZDoorType.BossRune(0), specificBiome: "LighthouseBottom" }).addFlag(RoomFlag.Outside);
        var dookuBeastDoor: RoomNode = super.createNode(null, "TrainingDookuBeastCorridor", null, null).addGenData({ zDoorType: ZDoorType.BossRune(0), specificBiome: "DookuCastle" }).addFlag(RoomFlag.Outside);
        var createNode2: RoomNode = super.createNode(null, "TrainingEntrance", null, "start");
        var createNode3: RoomNode = super.createNode(null, "TrainingArmory", null, "armory");
        createNode3.set_parent(createNode2);
        super.createNode(null, "TrainingDojoDoor", null, "mobsDoor").set_parent(createNode3);
        var id: RoomNode = super.getId("mobsDoor");
        var bossRoom: RoomNode = super.createNode(null, "TrainingBossCorridor", null, "bossRoom");
        bossRoom.set_parent(id);
        super.createNode(null, "TrainingBossCorridorQueen", null, "bossQueenRoom").set_parent(bossRoom);
        super.createNode(null, "TrainingBossCorridorDookuBeast", null, "bossDookuBeastRoom").set_parent(bossRoom);
        var zDojoDoor: RoomNode = super.createNode(null, "TrainingDojoDoor", null, null).addGenData({ forcePauseTimer: true, zDoorType: ZDoorType.TrainingArena });
        super.createNode(null, "TrainingDojoTransition", null, "mobsRoom").addGenData({ forcePauseTimer: true }).addAfter(zDojoDoor, null);
        super.getId("mobsDoor").addGenData({ forcePauseTimer: true, zDoorType: ZDoorType.TrainingArena }).addZChild(zDojoDoor, null);
        super.getId("bossRoom").addGenData({ zDoorType: ZDoorType.BossRune(5) }).addZChild(spoilerDoor, null);
        super.getId("bossQueenRoom").addGenData({ zDoorType: ZDoorType.BossRune(0) }).addZChild(queenDoor, null);
        super.getId("bossDookuBeastRoom").addGenData({ zDoorType: ZDoorType.BossRune(0) }).addZChild(dookuBeastDoor, null);
        var mobsRoom: RoomNode = super.getId("mobsRoom");
        super.createNode(null, "TrainingDojoBig", null, null).set_parent(mobsRoom);
        super.createNode(null, "TrainingDojoClassic", null, null).set_parent(mobsRoom);
        super.createNode(null, "TrainingDojoLong", null, null).set_parent(mobsRoom);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }

    public override function finalize(): Void {
        super.finalize();
        super.getId("start").npcs.push(NpcId.TrainingKnight);
        super.getId("mobsRoom").npcs.push(NpcId.TrainingKnight);
    }
}
