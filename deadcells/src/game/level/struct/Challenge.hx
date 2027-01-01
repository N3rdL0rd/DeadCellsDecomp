// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class Challenge extends level.LevelStruct {
    public function new(user: User, level: Data.Level, rng: Rand) {
        super(user, level, rng);
    }

    public override function buildMainRooms(): RoomNode {
        if (this.lInfos.id != Data.LevelKind.Challenge) {
            throw this.lInfos.id.toString() + " is not handled a challenge level";
        }
        var createNode2: RoomNode = super.createNode(null, "SL_Entrance", null, "start");
        var createNode3: RoomNode = super.createNode("SubLevelTreasure", null, 14, "treasure");
        createNode3.set_parent(createNode2);
        super.createNode(null, "SL_Exit", 14, "end").set_parent(createNode3);
        var i: Int = 0;
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var n: Int = 5 + ((Std.int(seed) & 1073741823) : Int) % 2;
        while (i < n) {
            i++;
            super.createNode("Trap_3", null, 13, null).addBetween("treasure", "end", null);
        }
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
