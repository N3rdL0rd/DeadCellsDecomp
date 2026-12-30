// This file has been completely decompiled.
package level.struct.bossRush;

import level.RoomFlag;
import level.RoomNode;
import level.ZDoorType;
import libs.Rand;

class BR_Struct extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public function createExitAfter(type: String = "BR_Exit", node: RoomNode, id: String): RoomNode {
        if (pr.Game.ME != null && pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.shouldHaveZDoorAfterBoss()) {
            var zDoor: RoomNode = super.createNode(null, type, null, id);
            zDoor.set_parent(node);
            if (node.flags & 8 != 0) {
                zDoor.addFlag(RoomFlag.Outside);
            }
            if (cast(pr.Game.ME.bossRush.currentBossRushData.bossData.props.teleportExit, Bool)) {
                zDoor.addGenData({ zDoorType: ZDoorType.BossRushTeleport });
            }
            var start: RoomNode = super.createNode(null, "GenericZDoor_LR", null, null).addGenData({ specificBiome: "BossRushZone", zDoorLock: true });
            var perkNode: RoomNode = super.createNode(null, "BossRushPerk", null, null).addAfter(start, null);
            super.createExit(pr.Game.ME.bossRush.getNextLevelId(), "Exit_LR", null, null).addAfter(perkNode, null);
            zDoor.addZChild(start, null);
            return zDoor;
        }
        var exit: RoomNode = super.createExit(pr.Game.ME.bossRush.getNextLevelId(), type, null, id);
        exit.set_parent(node);
        if (node.flags & 8 != 0) {
            exit.addFlag(RoomFlag.Outside);
        }
        return exit;
    }
}
