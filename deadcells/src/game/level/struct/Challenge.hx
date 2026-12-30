// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class Challenge extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        if (this.lInfos.id != "Challenge") {
            throw this.lInfos.id + " is not handled a challenge level";
        }
        var createNode2: RoomNode = super.createNode(null, "SL_Entrance", null, "start");
        var createNode3: RoomNode = super.createNode("SubLevelTreasure", null, 14, "treasure");
        createNode3.set_parent(createNode2);
        super.createNode(null, "SL_Exit", 14, "end").set_parent(createNode3);
        var i: Int = 0;
        var rng2: Rand = this.rng;
        var var37: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var37;
        var var41: Int = 5 + ((Std.int(var37) & 1073741823) : Int) % 2;
        while (i < var41) {
            i++;
            super.createNode("Trap_3", null, 13, null).addBetween("treasure", "end", null);
        }
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
