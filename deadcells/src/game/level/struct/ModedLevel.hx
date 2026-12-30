// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;

class ModedLevel extends level.LevelStruct {
    public static var nextLevel: String = "";

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
        var scriptManager: tool.mod.script.ScriptManager = tool.mod.script.ScriptManager.get_instance();
        scriptManager.initLevelStruct(this);
    }

    public override function buildMainRooms(): RoomNode {
        var scriptManager: tool.mod.script.ScriptManager = tool.mod.script.ScriptManager.get_instance();
        var startNode: RoomNode;
        if (scriptManager.doesOverrideStructure()) {
            scriptManager.struct.callBuildMainRooms();
            startNode = this.nodes.get("start");
            if (startNode == null || startNode.rType != "Entrance") {
                throw "You have to create a RoomNode with type \"Entrance\" named \"start\".";
            }
        } else {
            startNode = super.createNode("Entrance", null, null, "start");
            super.createExit("PrisonCourtyard", null, null, "exit").set_parent(startNode);
            return this.nodes.get("start");
        }
        return startNode;
    }

    public override function buildSecondaryRooms(): Void {
        if (!tool.mod.script.ScriptManager.get_instance().struct.callBuildSecondaryRooms()) {
            super.buildSecondaryRooms();
        }
    }

    public override function buildTriggeredDoors(_combatRooms: Array<RoomNode>): Void {
        if (!tool.mod.script.ScriptManager.get_instance().struct.callBuildTriggeredDoors(_combatRooms)) {
            super.buildTriggeredDoors(_combatRooms);
        }
    }

    public override function buildTimedDoors(): Void {
        if (!tool.mod.script.ScriptManager.get_instance().struct.callBuildTimedDoors()) {
            super.buildTimedDoors();
        }
    }

    public override function addTeleports(): Void {
        if (!tool.mod.script.ScriptManager.get_instance().struct.callAddTeleports()) {
            super.addTeleports();
        }
    }

    public override function finalize(): Void {
        if (!tool.mod.script.ScriptManager.get_instance().struct.callFinalize()) {
            super.finalize();
        }
        var scriptManager: tool.mod.script.ScriptManager = tool.mod.script.ScriptManager.get_instance();
        scriptManager.releaseLevelStruct();
    }
}
