// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Transition;
import libs.Rand;

class T_Throne extends Transition {
    public function new(user: User, level: Data.Level, rng: Rand) {
        super(user, level, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var startNode: RoomNode = super.createNode(null, "EntranceDown", null, "start");
        if (this.lInfos.id == Data.LevelKind.T_ThroneAfterGiant) {
            var createNode2: RoomNode = super.createNode(null, "GiveTwoScrolls", null, null);
            createNode2.set_parent(startNode);
            startNode = createNode2;
        }
        {
        var createNode3: RoomNode = super.createNode("Collector", null, null, null);
        createNode3.set_parent(startNode);
        var createNode4: RoomNode = super.createNode(null, "PerkShop", null, null);
        createNode4.set_parent(createNode3);
        var createNode5: RoomNode = super.createNode("Healing", null, null, null);
        createNode5.set_parent(createNode4);
        {
            var exitNode: RoomNode = super.createExit(this.lInfos.transitionToId.toString(), "Exit_LR", null, "exit");
            exitNode.set_parent(createNode5);
        }
        }
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }
}
