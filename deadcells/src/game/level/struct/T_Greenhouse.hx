// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Transition;
import libs.Rand;

class T_Greenhouse extends Transition {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        {
        var createNode2: RoomNode = super.createNode("Entrance", null, 80, "start");
        var createNode3: RoomNode = super.createNode("Collector", null, null, null);
        createNode3.set_parent(createNode2);
        var addGenData2: RoomNode = super.createNode(null, "PerkShop", null, null).addGenData({ maxPerks: 1 });
        addGenData2.set_parent(createNode3);
        var createNode4: RoomNode = super.createNode("Healing", null, null, null);
        createNode4.set_parent(addGenData2);
        {
            var exitNode: RoomNode = super.createExit(this.lInfos.transitionTo, "Exit_LR", null, "exit");
            exitNode.set_parent(createNode4);
        }
        }
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }
}
