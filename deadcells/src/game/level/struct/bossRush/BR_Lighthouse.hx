// This file has been completely decompiled.
package level.struct.bossRush;

import level.RoomFlag;
import level.RoomNode;
import level.struct.bossRush.BR_Struct;
import libs.Rand;

class BR_Lighthouse extends BR_Struct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var start: RoomNode = super.createNode(null, "BR_LH_TrainingCorridorToEntrance", null, "start").addFlag(RoomFlag.Outside);
        var brDifficulty: tool.bossRush.BossRushModeDifficulty = pr.Game.ME.bossRush.difficulty;
        var bossRoom: RoomNode = (brDifficulty == tool.bossRush.BossRushModeDifficulty.Hard ? super.createNode(null, "BR_LH_TrainingBossRoom_Hard", 105, null).addAfter(start, null).addFlag(RoomFlag.Outside) : super.createNode(null, "BR_LH_TrainingBossRoom_Normal", 105, null).addAfter(start, null).addFlag(RoomFlag.Outside));
        super.createExitAfter("BR_LH_TopDoor", bossRoom, null).addFlag(RoomFlag.Outside);
        return start;
    }
}
