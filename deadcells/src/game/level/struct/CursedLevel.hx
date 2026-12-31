// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class CursedLevel extends level.LevelStruct {
    public function new(user: User, level: Rows.LevelRow2, rng: Rand) {
        super(user, level, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var entrance: String = this.getEntranceRoomKind();
        var createNode2: RoomNode = super.createNode(null, entrance, null, "entrance");
        var createNode3: RoomNode = super.createNode("CursedTreasure", null, 15, null);
        createNode3.set_parent(createNode2);
        var createNode5: RoomNode = super.createNode("Teleport", null, null, null);
        createNode5.set_parent(createNode3);
        var node: RoomNode = createNode5;
        var combatCount: Int = 9;
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var shopIndex: Int = 3 + ((Std.int(seed) & 1073741823) : Int) % 4;
        var nextCombatCount: Int = combatCount + 1;
        for (i in 0...nextCombatCount) {
            if (i == shopIndex) {
                var createNode4: RoomNode;
                createNode4 = super.createNode("Teleport", null, null, null);
                createNode4.set_parent(node);
                node = createNode4;
            }
            var createNode6: RoomNode;
            createNode6 = super.createNode((i == shopIndex ? "Shop" : "Combat"), null, 1, null);
            createNode6.set_parent(node);
            node = createNode6;
        }
        var createNode7: RoomNode = super.createNode("Teleport", null, null, null);
        createNode7.set_parent(node);
        node = super.createNode(null, "PrisonDepthsEndTreasure", null, null);
        node.set_parent(createNode7);
        var exit: String = this.getExitLevelKind();
        var zExit: String = this.getZExitLevelKind();
        var createRunicZDoor: RoomNode = super.createRunicZDoor(null, super.createExit(zExit, null, null, null), 1, null, 0, null, null);
        createRunicZDoor.set_parent(node);
        var exit2: RoomNode = super.createExit(exit, null, null, "exit");
        exit2.set_parent(createRunicZDoor);
        this.finalizeCursedLevel();
        return this.nodes.get("entrance");
    }

    public function getEntranceRoomKind(): String {
        throw "Not implemented";
    }

    public function getExitLevelKind(): String {
        throw "Not implemented";
    }

    public function getZExitLevelKind(): String {
        throw "Not implemented";
    }

    public function finalizeCursedLevel(): Void {
    }

    public override function buildLoreRooms(): Void {
    }

    public override function addTeleports(): Void {
    }

    public override function buildEliteRooms(): Void {
    }
}
