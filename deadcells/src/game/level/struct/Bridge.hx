// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class Bridge extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "BridgeEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode(null, "BridgeMiddle", null, "boss").addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        super.createExit("T_AfterBridge", "BridgeExit", null, "end").addFlag(RoomFlag.Outside).set_parent(addFlag3);
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }
}
