// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class BeholderPit extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode("Entrance", null, null, "start");
        var createNode3: RoomNode = super.createNode(null, "BossBeholder", null, "end");
        createNode3.set_parent(createNode2);
        var createExit2: RoomNode = super.createExit("T_AncientTemple", "BossBeholderExit", null, null);
        createExit2.set_parent(createNode3);
        super.createExit("T_Cemetery", null, null, null).set_parent(createExit2);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
