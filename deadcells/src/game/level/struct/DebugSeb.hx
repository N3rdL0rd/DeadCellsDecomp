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
        var var9: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var23 in this.all) {
            if (!var23.isInZBranch() && var23.parent != null && var23.parent != checkedSelf.getId("start")) {
                var9.push(var23);
            }
        }
        var targets: Array<RoomNode> = var9;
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
