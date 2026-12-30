// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.T_DookuCastle;
import libs.Rand;

class T_DookuCastleHard extends T_DookuCastle {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "BasicEntrance_R_Large", null, "start");
        var createNode3: RoomNode = super.createNode("Collector", null, null, null);
        createNode3.set_parent(createNode2);
        var createNode4: RoomNode = super.createNode(null, "PerkShop", null, null);
        createNode4.set_parent(createNode3);
        var createNode5: RoomNode = super.createNode("Healing", null, null, null);
        createNode5.set_parent(createNode4);
        super.createExit("DookuCastleHard", "Exit_LR", null, "exit").set_parent(createNode5);
        return super.getId("start");
    }
}
