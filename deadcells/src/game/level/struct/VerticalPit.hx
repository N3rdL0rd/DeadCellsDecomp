// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class VerticalPit extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode("Entrance", null, null, "start");
        super.createExit("T_Giant", null, null, "end").set_parent(createNode2);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
