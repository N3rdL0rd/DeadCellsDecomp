// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class Observatory extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "ObsvEntrance", null, "start").addFlag(RoomFlag.Outside);
        super.createNode(null, "BossCollector1", null, "end").addFlag(RoomFlag.Outside).set_parent(addFlag2);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
