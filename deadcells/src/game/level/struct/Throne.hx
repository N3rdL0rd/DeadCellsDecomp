// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import level.ZDoorContentClue;
import level.ZDoorType;
import libs.Rand;

class Throne extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "BossKingsHandEntrance", null, "start").addFlag(RoomFlag.Outside);
        super.createNode(null, "BossKingsHandArena", null, "boss").addFlag(RoomFlag.Outside).set_parent(addFlag2);
        var n: RoomNode = super.createNode(null, "BossKingsHandThrone", null, null).addGenData({ zDoorType: ZDoorType.BossRune(5) }).addFlag(RoomFlag.Outside);
        var start: RoomNode = super.createNode(null, "GenericZDoor_LR", null, null).addGenData({ zDoorType: ZDoorType.BossRune(5) });
        super.createExit("T_Astrolab", "Exit_LR", null, null).set_parent(start);
        n.addZChild(start, ZDoorContentClue.CExit);
        n.set_parent(this.nodes.get("boss"));
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
