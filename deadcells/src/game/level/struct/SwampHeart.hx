// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class SwampHeart extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "SHEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode(null, "SHMiddle", null, "boss").addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        super.createExit("T_AfterSwamp", "SHExit", null, "end").addFlag(RoomFlag.Outside).set_parent(addFlag3);
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }
}
