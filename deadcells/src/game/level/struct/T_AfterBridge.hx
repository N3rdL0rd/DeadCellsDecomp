// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Transition;
import libs.Rand;

class T_AfterBridge extends Transition {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode("Entrance", null, null, "start");
        var createNode3: RoomNode = super.createNode("Collector", null, null, null);
        createNode3.set_parent(createNode2);
        var createNode4: RoomNode = super.createNode(null, "PerkShop", null, null);
        createNode4.set_parent(createNode3);
        var createNode5: RoomNode = super.createNode("Healing", null, null, null);
        createNode5.set_parent(createNode4);
        var createCross: RoomNode = this.createCross("exitCross");
        createCross.set_parent(createNode5);
        var createExit: RoomNode = super.createExit("Tumulus", "TU_TransitionExit", null, null);
        createExit.set_parent(createCross);
        super.createExit("StiltVillage", null, null, "exit").set_parent(createExit);
        var id: RoomNode = super.getId("exitCross");
        super.createNode("WallJumpGate", null, null, "gate").set_parent(id);
        var id2: RoomNode = super.getId("gate");
        super.createExit("AncientTemple", null, null, null).set_parent(id2);
        return super.getId("start");
    }

    public override function createCross(id: String): RoomNode {
        return super.createNode("Corridor", null, 25, id);
    }

    public override function addTeleports(): Void {
    }
}
