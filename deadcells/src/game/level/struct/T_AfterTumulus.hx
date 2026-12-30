// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Transition;
import libs.Rand;

class T_AfterTumulus extends Transition {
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
        var createCross2: RoomNode = this.createCross("exitCross");
        createCross2.set_parent(createNode5);
        super.createExit("ClockTower", "TU_TransitionExit", null, "elevatorExit").set_parent(createCross2);
        var id: RoomNode = super.getId("exitCross");
        super.createNode("TeleportGate", null, null, "gate").set_parent(id);
        var id2: RoomNode = super.getId("gate");
        super.createExit("Crypt", null, null, null).set_parent(id2);
        return super.getId("start");
    }

    public override function createCross(id: String): RoomNode {
        return super.createNode("Corridor", null, 25, id);
    }

    public override function addTeleports(): Void {
    }
}
