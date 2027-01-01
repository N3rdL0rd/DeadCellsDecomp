// This file has been completely decompiled.
package level.struct.bossRush;

import level.RoomFlag;
import level.RoomNode;
import level.struct.bossRush.BR_Struct;
import libs.Rand;

class BR_DookuArena extends BR_Struct {
    public function new(user: User, level: Data.Level, rng: Rand) {
        super(user, level, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag: RoomNode = super.createNode(null, "BR_DookuArenaEntrance", null, "start").addFlag(RoomFlag.Outside);
        super.createNode(null, "BR_DookuArena", null, "boss").addFlag(RoomFlag.Outside).addFlag(RoomFlag.NoCritters).set_parent(addFlag);
        if (pr.Game.ME != null && pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.currentBossRushData.bossData.bossId == Data.MobKind.Dooku) {
            super.createExitAfter("BR_DookuArenaExit", super.getId("boss"), "exit").addFlag(RoomFlag.NoCritters);
        } else {
            super.createExitAfter("BR_DookuBeastArena", super.getId("boss"), "boss2").addFlag(RoomFlag.Outside).addFlag(RoomFlag.NoCritters);
        }
        return super.getId("start");
    }

    public override function addTeleports(): Void {
    }
}
