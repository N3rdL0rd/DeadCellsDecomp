// This file has been completely decompiled.
package level.struct.bossRush;

import level.RoomFlag;
import level.RoomNode;
import level.struct.bossRush.BR_Struct;
import libs.Rand;

class BR_Bridge extends BR_Struct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "BR_BridgeEntrance", null, "start").addFlag(RoomFlag.Outside);
        super.createNode(null, "BR_BridgeMiddle", null, "boss").addFlag(RoomFlag.Outside).set_parent(addFlag2);
        super.createExitAfter("BR_BridgeExit", this.nodes.get("boss"), null).addFlag(RoomFlag.Outside);
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }
}
