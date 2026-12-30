// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Scoring;
import libs.Rand;

class S_SewerShort extends Scoring {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildSecondaryRooms(): Void {
        var rng2: Rand = this.rng;
        var var18: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var18;
        var var9: Null<Int> = (((Std.int(var18) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? 6 : 7);
        super.addRooms("Combat", null, var9, 1, "start", this.exits, null);
        var rng3: Rand = this.rng;
        var var33: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var33;
        var var45: Null<Int> = (((Std.int(var33) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? 6 : 7);
        super.addRooms("Combat", null, var45, 1, "start", this.exits, null);
        super.addRooms("Combat", null, 21, 3, "start", this.exits, null);
        super.addRooms("Combat", null, 19, 1, "start", this.exits, null);
        super.addRooms("Combat", null, null, 5, "start", this.exits, null);
        super.buildSecondaryRooms();
    }

    public override function addTeleports(): Void {
        super.addTeleports();
        this.all.sort((a: RoomNode, b: RoomNode) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        for (n in this.all) {
            if (n.parent != null) {
                if (n.spawnDistance > 1) {
                    if (n.parent.group == 19 && n.parent.calcTypeDistance("Teleport", true) > 1) {
                        super.createNode("Teleport", null, null, null).addBefore(n, null);
                    }
                    if (n.group == 19 && n.parent.calcTypeDistance("Teleport", true) > 1) {
                        super.createNode("Teleport", null, null, null).addBefore(n, null);
                    }
                }
            }
        }
    }
}
