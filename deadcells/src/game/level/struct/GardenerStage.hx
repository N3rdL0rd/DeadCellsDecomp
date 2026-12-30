// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class GardenerStage extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "CL_BossEntrance", null, "start").addFlag(RoomFlag.Outside);
        var createNode2: RoomNode = super.createNode(null, "GardenerBossCorridor", null, "corridor");
        createNode2.set_parent(addFlag2);
        var addFlag3: RoomNode = createNode2.addFlag(RoomFlag.Outside);
        var createNode3: RoomNode = super.createNode(null, "BossGardener", null, "boss");
        createNode3.set_parent(addFlag3);
        var addFlag4: RoomNode = createNode3.addFlag(RoomFlag.Outside).addFlag(RoomFlag.Holes);
        var createExit2: RoomNode = super.createExit("T_Castle", "GardenerExit", null, "exit");
        createExit2.set_parent(addFlag4);
        createExit2.addFlag(RoomFlag.Outside);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
