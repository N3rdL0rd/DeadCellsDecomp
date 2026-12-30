// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class DebugGwen extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode("Entrance", null, null, "start");
        var createNode3: RoomNode = super.createNode(null, "LabSeb", null, "lab");
        createNode3.set_parent(createNode2);
        super.createExit("DebugGwen", null, null, null).set_parent(createNode3);
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
    }
}
