// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import level.ZDoorType;
import libs.Rand;

class TrainingDojo extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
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
