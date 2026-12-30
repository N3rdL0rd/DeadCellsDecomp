// This file has been completely decompiled.
package level.struct;

import level.RoomFlag;
import level.RoomNode;
import level.struct.Transition;
import libs.Rand;

class T_Queen extends Transition {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.defaultGroup = 104;
        var addFlag2: RoomNode = super.createNode(null, "EntranceUpOutside", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode("Collector", "Collector_UD", null, null).addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        var addFlag4: RoomNode = super.createNode(null, "PerkShop_UD", null, null).addFlag(RoomFlag.Outside);
        addFlag4.set_parent(addFlag3);
        var addFlag5: RoomNode = super.createNode("Healing", "Fountain_UD", null, null).addFlag(RoomFlag.Outside);
        addFlag5.set_parent(addFlag4);
        super.createExit("QueenArena", "Exit_Pulley", null, "exit").addFlag(RoomFlag.Outside).set_parent(addFlag5);
        return super.getId("start");
    }

    public override function createTwitchDoor(): RoomNode {
        return super.createNode("TwitchDoor", null, null, null);
    }

    public override function addTeleports(): Void {
    }

    public override function buildZChallengeDoors(): Void {
    }

    public override function buildEssentialLoreRooms(): Void {
    }
}
