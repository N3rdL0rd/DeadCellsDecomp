// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class PrisonRoofCorrupt extends level.LevelStruct {
    public var exitInBranch: Bool;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var rng2: Rand = this.rng;
        var var18: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var18;
        this.exitInBranch = ((Std.int(var18) & 1073741823) : Int) % 100 < 80;
        super.createNode(null, "RCEntrance", null, "start").addFlag(RoomFlag.Outside);
        super.createNode(null, "RoofEndNothing", null, "exit").addFlag(RoomFlag.Outside).addAfter(null, "start");
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        super.buildSecondaryRooms();
        super.createNode("Combat", null, 69, null).addFlag(RoomFlag.Outside).addBefore(super.getId("exit"), null);
        super.createNode("Combat", null, 69, null).addFlag(RoomFlag.Outside).addBefore(super.getId("exit"), null);
        super.createNode("Combat", null, 69, null).addFlag(RoomFlag.Outside).addBefore(super.getId("exit"), null);
    }

    public override function addTeleports(): Void {
    }

    public override function finalize(): Void {
        for (r in this.all) {
            if (r.parent == null) {
                continue;
            }
            if (r.flags & 8 != 0) {
                r.childPriority = 1;
                r.setConstraint(LinkConstraint.HorizontalLevelDirOnly);
            } else {
                if (r.parent.flags & 8 != 0) {
                    r.setConstraint(LinkConstraint.VerticalOnly);
                }
            }
        }
    }
}
