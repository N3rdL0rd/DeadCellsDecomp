// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.RoomNode;
import libs.Rand;

class DebugMat extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "BasicEntrance_R", null, "start");
        var setConstraint2: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.LeftOnly);
        setConstraint2.set_parent(createNode2);
        var setConstraint3: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.UpOnly);
        setConstraint3.set_parent(setConstraint2);
        var setConstraint4: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.RightOnly);
        setConstraint4.set_parent(setConstraint3);
        var setConstraint5: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.DownOnly);
        setConstraint5.set_parent(setConstraint4);
        var setConstraint6: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.LeftOnly);
        setConstraint6.set_parent(setConstraint5);
        var setConstraint7: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.UpOnly);
        setConstraint7.set_parent(setConstraint6);
        var setConstraint8: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.RightOnly);
        setConstraint8.set_parent(setConstraint7);
        var setConstraint9: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.DownOnly);
        setConstraint9.set_parent(setConstraint8);
        var setConstraint10: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.LeftOnly);
        setConstraint10.set_parent(setConstraint9);
        var setConstraint11: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.UpOnly);
        setConstraint11.set_parent(setConstraint10);
        var setConstraint12: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.RightOnly);
        setConstraint12.set_parent(setConstraint11);
        var setConstraint13: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.DownOnly);
        setConstraint13.set_parent(setConstraint12);
        super.createExit("DebugMat", null, null, null).set_parent(setConstraint13);
        return this.nodes.get("start");
    }
}
