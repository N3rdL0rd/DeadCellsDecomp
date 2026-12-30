// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class DeathArena extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "DAEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode(null, "DAMiddle", null, "boss").addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        super.createExit("T_AfterDeathArena", "DAExit", null, "end").addFlag(RoomFlag.Outside).set_parent(addFlag3);
        return super.getId("start");
    }

    public override function finalize(): Void {
        super.finalize();
        if (this.user != null && this.user.story.getNpcProgress(NpcId.AlucardNpc) == 1) {
            super.getId("boss").npcs.push(NpcId.AlucardNpc);
        }
    }

    public override function addTeleports(): Void {
    }
}
