// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class CustomOutside extends level.LevelStruct {
    public static var CUSTOM_ROOM_ID: String = null;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        super.createNode(null, "OutsideEntrance", null, "start").addFlag(RoomFlag.Outside);
        if (CustomOutside.CUSTOM_ROOM_ID != null) {
            var id: RoomNode = super.getId("start");
            super.createNode(null, CustomOutside.CUSTOM_ROOM_ID, null, null).addFlag(RoomFlag.Outside).set_parent(id);
        }
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
