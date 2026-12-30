// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class RichterCastle extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "RichterEntrance", null, "start");
        super.createNode(null, "Richter_00_Castle", null, "main").set_parent(createNode2);
        var exit: RoomNode = super.getId("main");
        exit.addZChild(super.createExit("DookuCastleHard", "RichterMedusaRoom", null, "exit"), null);
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }

    public override function finalize(): Void {
        super.finalize();
        super.getId("main").npcs.push(NpcId.AlucardNpc);
    }
}
