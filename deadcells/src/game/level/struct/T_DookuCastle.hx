// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Transition;
import libs.Rand;

class T_DookuCastle extends Transition {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "BasicEntrance_R_Large", null, "start");
        var createCross2: RoomNode = super.createCross("richterCross");
        createCross2.set_parent(createNode2);
        var createNode3: RoomNode = super.createNode("Collector", null, null, null);
        createNode3.set_parent(createCross2);
        var createNode4: RoomNode = super.createNode(null, "PerkShop", null, null);
        createNode4.set_parent(createNode3);
        var createNode5: RoomNode = super.createNode("Healing", null, null, null);
        createNode5.set_parent(createNode4);
        super.createExit("DookuCastle", "Exit_LR", null, "exit").set_parent(createNode5);
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }
}
