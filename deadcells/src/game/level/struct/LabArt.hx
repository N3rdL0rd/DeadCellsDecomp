// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class LabArt extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "BasicEntrance_R", null, "start");
        var createNode3: RoomNode = super.createNode(null, "LabArt", null, "lab");
        createNode3.set_parent(createNode2);
        super.createExit("LabArt", null, null, "exit").set_parent(createNode3);
        return this.nodes.get("start");
    }
}
