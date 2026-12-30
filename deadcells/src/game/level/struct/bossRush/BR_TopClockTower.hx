// This file has been completely decompiled.
package level.struct.bossRush;

import level.RoomNode;
import level.struct.bossRush.BR_Struct;
import libs.Rand;

class BR_TopClockTower extends BR_Struct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode("Entrance", null, null, "start");
        super.createNode(null, "BR_BossTimeKeeper", null, "end").set_parent(createNode2);
        super.createExitAfter(null, this.nodes.get("end"), null);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
