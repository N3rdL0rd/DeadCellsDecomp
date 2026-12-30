// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Transition;
import libs.Rand;

class T_DeathArena extends Transition {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.defaultGroup = 118;
        var createNode2: RoomNode = super.createNode(null, "EntranceReverseToUp", null, "start");
        var createNode3: RoomNode = super.createNode("Collector", "DookuArenaCollector", null, null);
        createNode3.set_parent(createNode2);
        var createNode4: RoomNode = super.createNode(null, "DookuArenaPerkShop", null, null);
        createNode4.set_parent(createNode3);
        var createNode5: RoomNode = super.createNode("Healing", "DookuArenaFountain", null, null);
        createNode5.set_parent(createNode4);
        super.createExit("DookuArena", "ExitDeathArenaLeft", null, "exit").set_parent(createNode5);
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }

    public override function buildZChallengeDoors(): Void {
    }

    public override function buildEssentialLoreRooms(): Void {
    }
}
