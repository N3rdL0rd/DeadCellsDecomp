// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class DebugSeb extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "BasicEntrance_R", null, "start");
        var createNode3: RoomNode = super.createNode(null, "LabSeb", null, "lab");
        createNode3.set_parent(createNode2);
        var createNode4: RoomNode = super.createNode(null, "DebugArmory", null, "debugArmory");
        createNode4.set_parent(createNode3);
        super.createExit("DebugSeb", null, null, "exit").set_parent(createNode4);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
        var checkedSelf: level.LevelStruct = this;
        super.createNode("Teleport", null, null, null).addBefore(null, "exit");
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.parent != null && item.parent != checkedSelf.getId("start")) {
                roomNodes.push(item);
            }
        }
        var targets: Array<RoomNode> = roomNodes;
        for (r in targets) {
            if (r.calcTypeDistance("Teleport", true) >= 2) {
                super.createTeleportBefore(r, null);
            }
        }
    }

    public override function buildSecondaryRooms(): Void {
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
        super.createNode("Combat", null, null, null).addBefore(null, "exit");
    }
}
