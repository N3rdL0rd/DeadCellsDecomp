// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class Swamp extends level.LevelStruct {
    public var trees: Array<RoomNode>;
    public var treeIds: Array<Int>;
    public var exitTreeId: Int;
    public var branchCrosses: haxe.ds.IntMap<Array<Dynamic>>;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.addCorridorsBeforeRunicZDoors = false;
        var first: RoomNode = super.createNode(null, "SwEntrance", null, null);
        super.createNode(null, "SwEntranceTransition", null, "start").addFlag(RoomFlag.Outside).set_parent(first);
        this.trees = ([] : Array<RoomNode>);
        var tpl: String = "SwToUpCorridor0";
        this.trees.push(super.createNode(null, tpl, null, "tree" + 0).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.LeftOnly).addAfter(null, "start"));
        tpl = "SwToUpCorridor2";
        this.trees.push(super.createNode(null, tpl, null, "tree" + 1).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.LeftOnly).addAfter(null, "start"));
        tpl = "SwToUpCorridor1";
        this.trees.push(super.createNode(null, tpl, null, "tree" + 2).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.LeftOnly).addAfter(null, "start"));
        for (tree in this.trees) {
            super.createNode("Combat", null, 71, null).addFlag(RoomFlag.Outside).addBefore(tree, null);
        }
        var buildBigTree: ((Int) -> RoomNode) = function(id: Int): RoomNode {
        var tree: RoomNode = this.trees[id];
        tree.setConstraint(LinkConstraint.DownOnly);
        var tp: RoomNode = tree.parent;
        tp.rType = "Teleport";
        tp.group = 73;
        tp.flags = tp.flags & -9;
        tp.setConstraint(LinkConstraint.LeftOnly);
        this.createNode("Combat", null, 73, "treeCross" + (id + 1)).setConstraint(LinkConstraint.UpOnly).addBefore(tp, null);
        return this.createNode("Combat", null, 73, "treeCross" + id).setConstraint(LinkConstraint.LeftOnly).addAfter(tp, null);
    };
        buildBigTree(1);
        var treeIds: Array<Int> = ([] : Array<Int>);
        for (i in 0...this.trees.length) {
            treeIds.push(i);
        }
        this.treeIds = treeIds;
        this.branchCrosses = new haxe.ds.IntMap<Array<Dynamic>>();
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        this.exitTreeId = ((Std.int(seed) & 1073741823) : Int) % 2;
        this.createBranch(super.createExit("T_SwampHeart", null, null, "exit"), this.exitTreeId);
        for (node in super.createCursedChestNodes(1.0)) {
            this.createBranch(node);
        }
        this.createBranch(super.createNode("Shop", null, null, null));
        var chestNodes: Array<RoomNode> = super.createCursedChestNodes(0.1);
        if (chestNodes.length == 0) {
            chestNodes.push(super.createNode("Treasure", null, null, null));
        }
        for (node in chestNodes) {
            node.set_parent(super.createNode("BreakableGroundGate", null, null, null));
            this.createBranch(node.parent);
        }
        return first;
    }

    public function getEnds(node: RoomNode, ends: Array<String>, checkAnyway: Bool = false): Void {
        var childrenLength: Int = node.children.length;
        var child: RoomNode;
        switch (childrenLength) {
            case 0:
                ends.push(node.uid);
            case 1:
                child = node.children[0];
                if (child.rType == "Teleport") {
                    ends.push(node.uid);
                } else {
                    this.getEnds(child, ends);
                }
            default:
                if (checkAnyway) {
                    var n: Int;
                    n = 0;
                    var nodeChildren: Array<RoomNode>;
                    nodeChildren = cast node.children;
                    while (true) {
                        if (n >= nodeChildren.length) {
                            break;
                        }
                        child = nodeChildren[n];
                        n++;
                        this.getEnds(child, ends);
                    }
                }
        }
    }

    public function createBranch(room: RoomNode, treeId: Int = -1): Void {
        if (treeId < 0) {
            if (this.treeIds.length == 0) {
                var rng2: Rand;
                rng2 = this.rng;
                var seed: Float;
                seed = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed;
                treeId = 1 + ((Std.int(seed) & 1073741823) : Int) % 2;
            } else {
                treeId = (this.rng.arraySplice((cast this.treeIds : Array<Dynamic>)) : Null<Int>);
            }
        } else {
            this.treeIds.remove(treeId);
        }
        var cross: RoomNode;
        if ((cast this.branchCrosses : haxe.ds.IntMap<Array<RoomNode>>).get(treeId) != null) {
            cross = this.rng.arrayPick((cast this.branchCrosses : haxe.ds.IntMap<Array<RoomNode>>).get(treeId));
            var ends: Array<String> = ([] : Array<String>);
            this.getEnds(cross, ends, true);
            room.branchBetween(cross.uid, ends, null, null);
            (cast this.branchCrosses : haxe.ds.IntMap<Array<RoomNode>>).get(treeId).push(room.parent);
            if (ends.length <= 1) {
                (cast this.branchCrosses : haxe.ds.IntMap<Array<RoomNode>>).get(treeId).remove(cross);
            }
        } else {
            var treeTop: RoomNode;
            if (this.nodes.exists("treeTop" + treeId)) {
                treeTop = super.getId("treeTop" + treeId);
                var rng3: Rand;
                rng3 = this.rng;
                var roomNodes: Array<RoomNode>;
                roomNodes = ([] : Array<RoomNode>);
                for (item in this.all) {
                    if (item.children.length == 0 && !item.isInZBranch() && treeTop.isParentOf(item, null)) {
                        roomNodes.push(item);
                    }
                }
                var branch: RoomNode;
                branch = rng3.arrayPick((cast roomNodes : Array<Dynamic>));
                while (true) {
                    if (branch.rType != "Exit" && branch.group != 52 || branch.parent == treeTop) {
                        break;
                    }
                    branch = branch.parent;
                }
                cross = super.createNode("Corridor", null, 1, null);
                cross.addBetween(treeTop.uid, branch.uid, null);
                room.set_parent(cross);
                if (cross.parent == treeTop) {
                    var leftOnly: LinkConstraint = (treeId % 2 == 1 || treeId == 0 ? LinkConstraint.LeftOnly : LinkConstraint.RightOnly);
                    cross.setConstraint(leftOnly);
                } else {
                    cross.setConstraint(LinkConstraint.NeverDown);
                }
                var roomNodes2: Array<RoomNode>;
                roomNodes2 = [cross];
                this.branchCrosses.set(treeId, roomNodes2);
            } else {
                cross = super.createNode("Combat", null, 73, "treeTop" + treeId).setConstraint(LinkConstraint.UpOnly);
                room.addAfter(cross, null).setConstraint((treeId % 2 == 1 || treeId == 0 ? LinkConstraint.LeftOnly : LinkConstraint.RightOnly));
                var treeCross: RoomNode = (treeId > 0 ? super.getId("treeCross" + treeId) : this.trees[treeId]);
                cross.set_parent(treeCross);
            }
        }
    }

    public override function buildSecondaryRooms(): Void {
    var ids: Array<Int> = ([] : Array<Int>);
    for (i in 0...4) {
        var treeTop: RoomNode;
        if (ids.length == 0) {
            var newIds: Array<Int> = ([] : Array<Int>);
            for (i in 0...this.trees.length) {
                if (this.nodes.exists("treeTop" + i)) {
                    newIds.push(i);
                }
            }
            ids = newIds;
        }
        var id: Null<Int> = this.rng.arraySplice((cast ids : Array<Dynamic>));
        treeTop = super.getId("treeTop" + id);
        var rng3: Rand = this.rng;
        var ends: Array<RoomNode> = ([] : Array<RoomNode>);
        for (node in this.all) {
            if (node.children.length == 0 && treeTop.isParentOf(node, null)) {
                ends.push(node);
            }
        }
        var branch: RoomNode = rng3.arrayPick((cast ends : Array<Dynamic>));
        var room: RoomNode = super.createNode("Combat", null, 1, null).addBetween(treeTop.uid, branch.uid, null);
        if (room.parent == treeTop) {
            room.setConstraint((cast(id, Int) : Int) % 2 != 1 && id != 0 ? LinkConstraint.RightOnly : LinkConstraint.LeftOnly);
        }
    }
    var count: Int;
    if (this.treeIds.length > 0) {
        count = 2;
    } else {
        var rng4: Rand = this.rng;
        var seed: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = seed;
        count = 1 + ((Std.int(seed) & 1073741823) : Int) % 2;
    }
    for (i in 0...count) {
        this.createBranch(super.createNode("Combat", null, null, null));
    }
    var rng5: Rand = this.rng;
    var seed2: Float = (rng5.seed * 16807.0) % 2147483647.0;
    rng5.seed = seed2;
    if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.4) {
        var rng2: Rand = this.rng;
        var candidates: Array<RoomNode> = ([] : Array<RoomNode>);
        for (node in this.all) {
            if (node.rType == "Combat" && node.group == 1 && node.children.length > 0) {
                candidates.push(node);
            }
        }
        (rng2.arrayPick((cast candidates : Array<Dynamic>)) : RoomNode).group = 11;
    }
    for (i in 0...this.trees.length) {
        if (i % 2 == 1) {
            super.createNode("Combat", null, 73, null).setConstraint(LinkConstraint.VerticalOnly).addBefore(this.trees[i], null);
            super.createNode("Combat", null, 73, null).setConstraint(LinkConstraint.VerticalOnly).addBefore(this.trees[i], null);
            super.createNode("Combat", null, 73, null).setConstraint(LinkConstraint.VerticalOnly).addBefore(this.trees[i], null);
        }
    }
    for (i in 0...this.trees.length) {
        if (i % 2 == 0) {
            super.createNode("Combat", null, 73, null).setConstraint(LinkConstraint.VerticalOnly).addAfter(this.trees[i], null);
        }
    }
}

    public override function addTeleports(): Void {
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.children.length == 0) {
                roomNodes.push(item);
            }
        }
        var branches: Array<RoomNode> = roomNodes;
        var room: RoomNode = null;
        for (room_it in branches) {
            room = room_it;
            var tp: RoomNode;
            tp = super.createNode("Teleport", null, null, null);
            var addAfter: ((RoomNode, String) -> RoomNode) = (room.rType == "Combat" ? tp.addAfter : tp.addBefore);
            addAfter(room, null);
            if (room.parentLinkConstraint != LinkConstraint.LeftOnly && room.parentLinkConstraint != LinkConstraint.RightOnly) {
                continue;
            }
            tp.setConstraint(room.parentLinkConstraint);
        }
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (item2.rType == "Corridor" && item2.group == 1 && item2.children.length > 1) {
                roomNodes2.push(item2);
            }
        }
        var crosses: Array<RoomNode> = roomNodes2;
        for (room in crosses) {
            room.rType = (room.calcTypeDistance("Teleport", false) >= 2 ? "Teleport" : "Combat");
        }
    }

    public override function finalize(): Void {
        var parent: RoomNode;
        for (r in this.all) {
            if (r.children.length == 0 && r.parent.group != 73) {
                r.setConstraint(LinkConstraint.NeverDown);
                parent = r.parent;
                while (parent != null) {
                    if (parent.parent == null || parent.parent.group == 73) {
                        break;
                    }
                    parent.setConstraint(LinkConstraint.NeverDown);
                    parent = parent.parent;
                }
            }
        }
        var branchRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.rType == "Combat" && item.group == 1 && item.children.length < 2) {
                branchRooms.push(item);
            }
        }
        var runicDoor: RoomNode = super.createRunicZDoor(null, super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Heals }), 2, null, null, null, [this.rng.arraySplice((cast branchRooms : Array<Dynamic>))]);
        if (runicDoor.parent.group == 73) {
            var parentUid: String = runicDoor.parent.uid;
            switch (parentUid) {
                case "treeTop0", "treeTop1", "treeTop3":
                    runicDoor.setConstraint(LinkConstraint.LeftOnly);
                case "treeTop2", "treeTop4":
                    runicDoor.setConstraint(LinkConstraint.RightOnly);
            }
        }
        super.createNode(null, "SwampAltar", null, "swampAltar").addBefore(super.getId("exit"), null);
        super.getId("swampAltar").npcs.push(NpcId.TickPriest);
    }

    public override function addLoreRoom(lore: Rows.LoreRoomRow, overrideStructMode: Null<Int>): Void {
        if (lore.room == "SwampPipe") {
            var rng: Rand = this.rng;
            var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
            for (item in this.all) {
                if (item.group == 73 && item.rType == "Combat" && item.children.length == 1 && item.parent.group == 72) {
                    roomNodes.push(item);
                }
            }
            var room: RoomNode = rng.arrayPick((cast roomNodes : Array<Dynamic>));
            room.forceTemplate(lore.room).addFlag(RoomFlag.Outside);
        } else {
            var corridor: RoomNode = super.createNode("Teleport", null, 1, null).setConstraint(LinkConstraint.NeverDown);
            super.createNode(null, lore.room, null, null).addAfter(corridor, null);
            this.createBranch(corridor);
        }
    }
}
