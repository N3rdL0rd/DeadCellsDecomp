// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class DookuArena extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "ArenaEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode(null, "DookuArena", null, "boss").addFlag(RoomFlag.Outside).addFlag(RoomFlag.NoCritters);
        addFlag3.set_parent(addFlag2);
        super.createNode(null, "DookuBeastArena", null, "boss2").addFlag(RoomFlag.Outside).addFlag(RoomFlag.NoCritters).set_parent(addFlag3);
        return super.getId("start");
    }

    public override function finalize(): Void {
        super.finalize();
        if (pr.Game.ME != null && pr.Game.ME.isBossRush()) {
            return;
        }
        var var28: Bool;
        if (this.user != null && cast(this.user.story.getNpcProgress(NpcId.AlucardNpc), Int) >= 4) {
            var userStory: tool.StoryManager = this.user.story;
            var var25: Null<Int> = (userStory.counters.exists("killedDookuBeast") ? userStory.counters.get("killedDookuBeast") : 0);
            var28 = var25 != 1;
        } else {
            var28 = false;
        }
        if (var28) {
            super.getId("start").npcs.push(NpcId.AlucardNpc);
            if (this.user.story.getNpcProgress(NpcId.RichterNpc) == 2) {
                super.getId("start").npcs.push(NpcId.RichterNpc);
            }
        }
    }

    public override function addTeleports(): Void {
    }
}
