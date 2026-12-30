// This file has been completely decompiled.
package level.struct;

import level.struct.Scoring;
import libs.Rand;

class S_AncientTemple extends Scoring {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildSecondaryRooms(): Void {
        var rng2: Rand = this.rng;
        var var20: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var20;
        var var10: Null<Int> = (((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? 6 : 7);
        super.addRooms("Combat", null, var10, 1, "start", this.exits, null);
        var rng3: Rand = this.rng;
        var var35: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var35;
        var var47: Null<Int> = (((Std.int(var35) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? 6 : 7);
        super.addRooms("Combat", null, var47, 1, "start", this.exits, null);
        var rng4: Rand = this.rng;
        var var58: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var58;
        var var70: Null<Int> = (((Std.int(var58) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? 6 : 7);
        super.addRooms("Combat", null, var70, 1, "start", this.exits, null);
        super.addRooms("Combat", null, 49, 5, "start", this.exits, null);
        super.addRooms("Combat", null, null, 5, "start", this.exits, null);
        super.buildSecondaryRooms();
    }
}
