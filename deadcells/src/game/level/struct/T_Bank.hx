// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import level.struct.Transition;
import libs.Rand;

class T_Bank extends Transition {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "BasicEntrance_R", null, "start");
        var createNode3: RoomNode = super.createNode("Collector", null, null, null);
        createNode3.set_parent(createNode2);
        var createNode4: RoomNode = super.createNode(null, "PerkShop", null, null);
        createNode4.set_parent(createNode3);
        var createNode5: RoomNode = super.createNode("Healing", null, null, null);
        createNode5.set_parent(createNode4);
        this.createCross("exitCross").set_parent(createNode5);
        this.getNextLevels();
        return super.getId("start");
    }

    public override function createCross(id: String): RoomNode {
        return super.createNode("Corridor", null, 25, id);
    }

    public function getNextLevels(): Void {
        var nextLevels: Array<String> = tool.BankTool.getTransitionsFromBank();
        for (levelId in nextLevels) {
            if (!this.nodes.exists(levelId) && this.user.userStats.hasSeenLevel(levelId)) {
                super.createExit(levelId, null, null, null).addAfter(null, "exitCross");
            }
        }
    }

    public override function addTeleports(): Void {
    }
}
