// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class DebugDamien extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        super.createNode(null, "TU_BasicEntrance", 86, "start").addFlag(RoomFlag.Outside);
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
    }

    public override function addTeleports(): Void {
    }
}
