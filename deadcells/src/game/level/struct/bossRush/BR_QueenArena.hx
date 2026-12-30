// This file has been completely decompiled.
package level.struct.bossRush;

import level.RoomFlag;
import level.RoomNode;
import level.struct.bossRush.BR_Struct;
import libs.Rand;

class BR_QueenArena extends BR_Struct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var entrance: RoomNode = super.createNode(null, "BR_QueenArenaEntrance", null, null).addFlag(RoomFlag.Outside);
        super.createExitAfter("BR_QueenArenaExit", entrance, null);
        return entrance;
    }

    public override function addTeleports(): Void {
    }
}
