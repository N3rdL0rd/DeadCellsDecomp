// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Transition;
import libs.Rand;

class T_BoatDock extends Transition {
    public function new(user: User, level: Data.Level, rng: Rand) {
        super(user, level, rng);
    }

    public override function buildMainRooms(): RoomNode {
        {
        var createNode2: RoomNode = super.createNode(null, "EntranceDown", null, "start");
        var createNode3: RoomNode = super.createNode("Collector", null, null, null);
        createNode3.set_parent(createNode2);
        {
            var exitNode: RoomNode = super.createExit(this.lInfos.transitionToId.toString(), "Exit_LR", null, "exit");
            exitNode.set_parent(createNode3);
        }
        }
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }
}
