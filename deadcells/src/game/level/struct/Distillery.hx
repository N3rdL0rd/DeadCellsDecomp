// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomNode;
import libs.Rand;

class Distillery extends level.LevelStruct {
    public var hub: RoomNode;
    public var branches: Array<String>;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.branches = ([] : Array<String>);
        var start: RoomNode = super.createNode(null, "DistEntrance", null, null);
        var intro: RoomNode = super.createNode(null, "DistIntro", null, null).addAfter(start, null);
        var cross: RoomNode = super.createNode(null, "DistCross", null, null).addAfter(intro, null).setConstraint(LinkConstraint.HorizontalOnly);
        this.hub = super.createNode(null, "DistHub", null, null).addAfter(cross, null).setConstraint(LinkConstraint.HorizontalOnly);
        super.createNode("Combat", null, 84, null).addBefore(this.hub, null).setConstraint(LinkConstraint.HorizontalOnly);
        super.createNode(null, "DistLongCorridor", null, null).addBefore(this.hub, null).setConstraint(LinkConstraint.HorizontalOnly);
        var launcherBranch: RoomNode = super.createNode("Combat", null, 84, null).setConstraint(LinkConstraint.VerticalOnly);
        var createNode2: RoomNode = super.createNode("Corridor", null, 83, null);
        createNode2.set_parent(launcherBranch);
        super.createNode(null, "DistLauncher", null, "launcher").set_parent(createNode2);
        launcherBranch.set_parent(cross);
        var createBranch: RoomNode = this.createBranch(super.createNode("Corridor", null, 83, null));
        var createNode3: RoomNode = super.createNode(null, "DistCorridorBreakableWall", null, null);
        createNode3.set_parent(createBranch);
        super.createNode(null, "DistKey", null, "key").set_parent(createNode3);
        this.createBranch(super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Actives }));
        this.createBranch(super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Weapons }));
        for (node in super.createCursedChestNodes(0.05)) {
            this.createBranch(node);
        }
        var n: RoomNode = this.createBranch(super.createNode("Treasure", null, null, null), true);
        super.createNode("WallJumpGate", null, null, null).addBefore(n, null);
        var n1: RoomNode = this.createBranch(super.createNode("Treasure", null, null, null), true);
        super.createNode("BreakableGroundGate", null, null, null).addBefore(n1, null);
        var lock: RoomNode = super.createNode("Combat", null, 81, null).setConstraint(LinkConstraint.HorizontalOnly);
        lock.set_parent(this.hub);
        var createNode4: RoomNode = super.createNode("Combat", null, 84, null);
        createNode4.set_parent(lock);
        var createNode5: RoomNode = super.createNode("Special", null, 82, null);
        createNode5.set_parent(createNode4);
        super.createExit("T_ThroneAfterDistillery", null, 1, "exit").setConstraint(LinkConstraint.HorizontalOnly).set_parent(createNode5);
        if (this.user.userStats.getReachedBiomeCount("Lighthouse") > 0) {
            var id: RoomNode = super.getId("exit");
            var createNode6: RoomNode = super.createNode("Combat", null, 84, null);
            createNode6.set_parent(id);
            super.createExit("T_Lighthouse", null, 1, "exitLighthouse").setConstraint(LinkConstraint.HorizontalOnly).set_parent(createNode6);
        }
        return start;
    }

    public function createBranch(node: RoomNode, forceSubBranch: Bool = false): RoomNode {
        if (!forceSubBranch && this.hub.children.length < 4) {
            node.set_parent(this.hub);
        } else {
            var child: RoomNode = this.rng.arrayPick((cast this.hub.children : Array<Dynamic>));
            var cross: RoomNode = super.createCross(null);
            cross.rType = "Corridor";
            node.addAfter(cross, null);
            cross.addBetween(this.hub.uid, child.uid, null);
        }
        if (!forceSubBranch) {
            this.branches.push(node.uid);
        }
        return node;
    }

    public override function buildSecondaryRooms(): Void {
        var metaList: Array<Int> = [7, 9, 8];
        super.addRooms("Combat", null, this.rng.arraySplice((cast metaList : Array<Dynamic>)), 1, this.hub.uid, this.branches, null);
        super.addRooms("Combat", null, this.rng.arraySplice((cast metaList : Array<Dynamic>)), 1, this.hub.uid, this.branches, null);
        super.addRooms("Combat", null, 11, 1, this.hub.uid, this.branches, null);
        super.addRooms("Combat", null, 12, 1, this.hub.uid, this.branches, null);
        var branchesCopy: Array<String> = cast this.branches.copy();
        var branchesLength: Int = this.branches.length;
        if (branchesLength == 0) {
            this.branches = branchesCopy.copy();
        }
        super.createNode("Combat", null, 84, null).addBetween(this.hub.uid, (this.rng.arraySplice((cast this.branches : Array<Dynamic>)) : String), null);
        var branchesLength2: Int = this.branches.length;
        if (branchesLength2 == 0) {
            this.branches = branchesCopy.copy();
        }
        super.createNode("Combat", null, 84, null).addBetween(this.hub.uid, (this.rng.arraySplice((cast this.branches : Array<Dynamic>)) : String), null);
        var branchesLength3: Int = this.branches.length;
        if (branchesLength3 == 0) {
            this.branches = branchesCopy.copy();
        }
        super.createNode("Combat", null, 84, null).addBetween(this.hub.uid, (this.rng.arraySplice((cast this.branches : Array<Dynamic>)) : String), null);
        var branchesLength4: Int = this.branches.length;
        if (branchesLength4 == 0) {
            this.branches = branchesCopy.copy();
        }
        super.createNode("Combat", null, 84, null).addBetween(this.hub.uid, (this.rng.arraySplice((cast this.branches : Array<Dynamic>)) : String), null);
    }

    public override function addTeleports(): Void {
        super.createTeleportBefore(super.getId("exit"), null);
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.children.length == 0 && item.rType != "Exit") {
                roomNodes.push(item);
            }
        }
        for (room in roomNodes) {
            super.createTeleportAfter(room, null);
        }
    }

    public override function finalize(): Void {
        for (cross in this.all) {
            if (cross.rType == "Corridor" && cross.children.length > 1 && cross.calcTypeDistance("Teleport", false) >= 2) {
                cross.rType = "Teleport";
            }
        }
    }
}
