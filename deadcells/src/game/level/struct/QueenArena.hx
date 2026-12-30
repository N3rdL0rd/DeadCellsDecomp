// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class QueenArena extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        super.createNode(null, "QueenArenaV2", null, "boss").addFlag(RoomFlag.Outside);
        return super.getId("boss");
    }

    public override function addTeleports(): Void {
    }
}
