// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class Custom extends level.LevelStruct {
    public static var CUSTOM_ROOM_ID: String = null;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        super.createNode("Entrance", null, null, "start");
        if (Custom.CUSTOM_ROOM_ID != null) {
            var id: RoomNode = super.getId("start");
            var createNode2: RoomNode = super.createNode("Corridor", null, null, null);
            createNode2.set_parent(id);
            super.createNode(null, Custom.CUSTOM_ROOM_ID, null, null).set_parent(createNode2);
        }
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
