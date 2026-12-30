// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class Lighthouse extends level.LevelStruct {
    public var combats: Array<RoomNode>;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.combats = ([] : Array<RoomNode>);
        if (pr.Game.ME != null && (pr.Game.ME.isTraining() || pr.Game.ME.isBossRush())) {
            var addToList2: RoomNode = super.createNode(null, "LH_TrainingCorridorToEntrance", null, "start").addFlag(RoomFlag.Outside).addToList(cast this.combats, null);
            super.createExit("T_Queen", "LH_TopDoor", null, "exit").addFlag(RoomFlag.Outside).set_parent(addToList2);
            super.createNode(null, "LH_TrainingBossRoom", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
            return this.nodes.get("start");
        }
        var addToList3: RoomNode = super.createNode(null, "LH_CorridorToEntrance", null, "start").addFlag(RoomFlag.Outside).addToList(cast this.combats, null);
        super.createExit("T_Queen", "LH_TopDoor", null, "exit").addFlag(RoomFlag.Outside).set_parent(addToList3);
        super.createNode(null, "LH_CorridorToEntrance2", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Entrance", null, "startLighthouse").addFlag(RoomFlag.Outside).addBefore(null, "exit");
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Combat12", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonSurvivalBossRoom", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonTactic", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Combat9", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Combat12", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonTacticBossRoom", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonBrutal", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_Combat12", 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode("Combat", null, 105, null).addFlag(RoomFlag.Outside).addBefore(null, "exit").addToList(cast this.combats, null);
        super.createNode(null, "LH_AmazonBrutalBossRoom", 105, null).addBefore(null, "exit").addFlag(RoomFlag.Outside);
        return this.nodes.get("start");
    }

    public override function finalize(): Void {
        if (pr.Game.ME == null || !pr.Game.ME.isTraining() && !pr.Game.ME.isBossRush()) {
            var roomUnder: RoomNode = super.createNode(null, "LH_AmazonSurvival", 105, null).addFlag(RoomFlag.Outside);
            roomUnder.set_parent(this.nodes.get("startLighthouse"));
        }
        for (c in this.combats) {
            if (c.rType != "Entrance" && c.rType != "Corridor") {
                c.setConstraint(LinkConstraint.UpOnly);
            } else {
                c.setConstraint(LinkConstraint.HorizontalOnly);
            }
        }
    }
}
