// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class DebugRTC extends level.LevelStruct {
    public static var forcedBiome: String = "CemeteryInt";
    public static var forcedRoom: String = null;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var node: RoomNode = super.createNode(null, "BasicEntrance_R", null, "start");
        node.addGenData({ specificBiome: DebugRTC.forcedBiome });
        var node2: RoomNode = DebugRTC.forcedRoom == null ? super.createNode(null, "RoomRTC", null, null) : super.createNode(null, DebugRTC.forcedRoom, null, null);
        node2.addGenData({ specificBiome: DebugRTC.forcedBiome });
        node2.set_parent(node);
        return this.nodes.get("start");
    }

    public override function addTeleports(): Void {
    }
}
