// This file has been completely decompiled.
package level.struct;

import level.struct.Scoring;
import libs.Rand;

class S_Ossuary extends Scoring {
    public function new(user: User, level: Rows.LevelRow2, rng: Rand) {
        super(user, level, rng);
    }

    public override function buildSecondaryRooms(): Void {
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var group: Null<Int> = (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? 6 : 7);
        super.addRooms("Combat", null, group, 1, "start", this.exits, null);
        super.addRooms("Combat", null, 23, 4, "start", this.exits, null);
        super.addRooms("Combat", null, null, 6, "start", this.exits, null);
        super.buildSecondaryRooms();
    }
}
