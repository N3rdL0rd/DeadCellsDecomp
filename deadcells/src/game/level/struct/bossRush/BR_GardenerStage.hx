// This file has been completely decompiled.
package level.struct.bossRush;

import level.RoomFlag;
import level.RoomNode;
import level.struct.bossRush.BR_Struct;
import libs.Rand;

class BR_GardenerStage extends BR_Struct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "BR_GardenerEntrance", null, "start").addFlag(RoomFlag.Outside);
        var createNode2: RoomNode = super.createNode(null, "BR_GardenerBossCorridor", null, "corridor");
        createNode2.set_parent(addFlag2);
        var addFlag3: RoomNode = createNode2.addFlag(RoomFlag.Outside);
        var createNode3: RoomNode = super.createNode(null, "BR_BossGardener", null, "boss");
        createNode3.set_parent(addFlag3);
        createNode3.addFlag(RoomFlag.Outside).addFlag(RoomFlag.Holes);
        super.createExitAfter("BR_GardenerExit", this.nodes.get("boss"), null).addFlag(RoomFlag.Outside);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
