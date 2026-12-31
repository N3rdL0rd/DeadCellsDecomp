// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;
import libs.RandList;

class PrisonRoof extends level.LevelStruct {
    public var exitInBranch: Bool;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        this.exitInBranch = ((Std.int(seed) & 1073741823) : Int) % 100 < 70;
        if (this.user.itemMeta.hasPermanentItem("CustomKey")) {
            super.createNode(null, "RoofEntrance", null, "start").addFlag(RoomFlag.Outside);
        } else {
            var addFlag: RoomNode = super.createNode(null, "RoofEntrance", null, "entrance").addFlag(RoomFlag.Outside);
            super.createNode(null, "RoofMiniBoss", null, "start").addFlag(RoomFlag.Outside).set_parent(addFlag);
        }
        if (this.exitInBranch) {
            var rlist: RandList = new RandList(this.rng.random, cast null);
            if (!this.user.itemMeta.hasRevealedItem("StunningGrenade")) {
                rlist.add("RoofEndSubRoom", 2);
            }
            if (!this.user.itemMeta.hasRevealedItem("PreciseBow")) {
                rlist.add("RoofEndBridge", 2);
            }
            rlist.add("RoofEndNothing", 2);
            super.createNode(null, rlist.draw(null), null, "end").addFlag(RoomFlag.Outside).addAfter(null, "start");
        } else {
            super.createExit("T_Bridge", "RoofEndExit", null, "end").addFlag(RoomFlag.Outside).addAfter(null, "start");
        }
        var rng4: Rand = this.rng;
        var seed2: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = seed2;
        if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.4) {
            super.createNode(null, "RoofSecret", null, null).addFlag(RoomFlag.Outside).addBetween("start", "end", null);
        }
        super.createNode("Treasure", null, null, null).branchBetween("start", "end", null, "crossTreasure");
        super.createNode("Shop", null, null, null).branchBetween("crossTreasure", "end", null, null);
        var chestNodes: Array<RoomNode> = super.createCursedChestNodes(0.1);
        if (chestNodes.length == 0) {
            chestNodes.push(super.createNode("Treasure", null, null, null));
        }
        for (node in chestNodes) {
            node.set_parent(super.createNode("BreakableGroundGate", null, null, null).branchBetween("crossTreasure", "end", null, null));
        }
        if (this.exitInBranch) {
            super.createExit("T_Bridge", "RoofInnerExit", null, "innerExit").branchBetween("start", "end", 2, null);
            var e: RoomNode = super.getId("innerExit");
            var rng3: Rand = this.rng;
            var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
            for (item in this.all) {
                if (!item.isInZBranch() && e.hasParent(item, false) && item.parent != null) {
                    roomNodes.push(item);
                }
            }
            var r: RoomNode = rng3.arrayPick((cast roomNodes : Array<Dynamic>));
            if (r == null) {
                r = e;
            }
            super.createNode(null, "RoofInnerExitClue", null, null).addFlag(RoomFlag.Outside).addBefore(r, null);
        }
        if (this.nodes.exists("entrance")) {
            return super.getId("entrance");
        }
        return super.getId("start");
    }

    public override function addLoreRoom(lore: Rows.LoreRoomRow, overrideStructMode: Null<Int>): Void {
        if (overrideStructMode != null && lore.structMode == 0) {
            overrideStructMode = 1;
        }
        super.addLoreRoom(lore, overrideStructMode);
    }

    public override function buildSecondaryRooms(): Void {
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.flags & 8 == 0 && item.children.length == 0) {
                roomNodes.push(item);
            }
        }
        var branchEnds: Array<RoomNode> = roomNodes;
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchEnds : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchEnds : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchEnds : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchEnds : Array<Dynamic>)), null);
        var isAfterBreakableGroundGate: ((RoomNode) -> Bool) = null;
        var fn: ((RoomNode) -> Bool) = function(room: RoomNode): Bool {
        if (room.rType == "BreakableGroundGate") {
            return true;
        }
        if (room.parent == null) {
            return false;
        }
        return isAfterBreakableGroundGate(room.parent);
    };
        isAfterBreakableGroundGate = fn;
        var beholderBranches: Array<RoomNode> = ([] : Array<RoomNode>);
        for (branchEnd in branchEnds) {
            if (!isAfterBreakableGroundGate(branchEnd)) {
                beholderBranches.push(branchEnd);
            }
        }
        super.createRunicZDoor(null, super.createExit("T_BeholderPit", null, null, null), 3, null, 0, null, null).addBefore(this.rng.arrayPick((cast beholderBranches : Array<Dynamic>)), null);
        var i: Int = 0;
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        var n2: Int = 1 + ((Std.int(seed) & 1073741823) : Int) % 2;
        while (i < n2) {
            i++;
            var n: RoomNode = super.createNode("Combat", null, null, null).branchBetween("start", "end", null, null);
            super.createNode("Teleport", null, null, null).addAfter(n, null);
        }
        var all: Array<RoomNode> = super.addRooms("Combat", null, 17, (this.exitInBranch ? 6 : 5), "start", "end", null);
        for (r in all) {
            r.addFlag(RoomFlag.Outside);
        }
        if (this.exitInBranch) {
            super.createNode("Combat", null, null, null).addBefore(null, "innerExit");
        }
        var exit: RoomNode = (this.exitInBranch ? super.getId("innerExit") : null);
        var ends: Array<RoomNode> = ([] : Array<RoomNode>);
        for (branchEnd2 in branchEnds) {
            if (!branchEnd2.hasParent(exit, true)) {
                ends.push(branchEnd2);
            }
        }
        var arrayPick: RoomNode = this.rng.arrayPick((cast ends : Array<Dynamic>));
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        var createNode: RoomNode = super.createNode((((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? "TeleportGate" : "WallJumpGate"), null, null, null);
        createNode.set_parent(arrayPick);
        super.createNode("Combat", null, null, null).set_parent(createNode);
    }

    public override function buildTriggeredDoors(cRooms: Array<RoomNode>): Void {
        super.buildTriggeredDoors(cRooms);
        var cRooms1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (cRoom in cRooms) {
            if (cRoom.flags & 8 == 0 && cRoom.flags & 16 == 0) {
                cRooms1.push(cRoom);
            }
        }
        var flag: Bool;
        if (cRooms1.length > 0) {
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            flag = ((Std.int(seed) & 1073741823) : Int) % 100 < 40;
        } else {
            flag = false;
        }
        if (flag) {
            (this.rng.arrayPick((cast cRooms1 : Array<Dynamic>)) : RoomNode).group = 4;
        }
    }

    public override function addTeleports(): Void {
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.flags & 8 == 0 && item.children.length == 0) {
                roomNodes.push(item);
            }
        }
        var branchEnds: Array<RoomNode> = roomNodes;
        for (n in branchEnds) {
            if (n.calcTypeDistance("Teleport", true) >= 2) {
                if (n.rType == "Combat") {
                    super.createTeleportAfter(n, null);
                } else {
                    super.createTeleportBefore(n, null);
                }
            }
        }
        var end: RoomNode = super.getId("end");
        var gates: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && (item2.rType == "LadderGate" || item2.rType == "TeleportGate" || item2.rType == "BreakableGroundGate" || item2.rType == "WallJumpGate" || item2.rType == "TimedDoor")) {
                gates.push(item2);
            }
        }
        if (this.exitInBranch) {
            super.createTeleportAfter(super.getId("innerExit"), null);
        } else {
            super.createTeleportBefore(super.getId("end"), null);
        }
    }

    public override function finalize(): Void {
        var end: RoomNode = super.getId("end");
        var r: RoomNode = null;
        for (r_it in this.all) {
            r = r_it;
            if (r.isParentOf(end, null) && (r.rType == "Corridor" || r.rType == "Teleport")) {
                r.group = 17;
                r.addFlag(RoomFlag.Outside);
                if (r.rType == "Corridor" && r.calcTypeDistance("Teleport", false) >= 2) {
                    r.rType = "Teleport";
                }
            }
        }
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.flags & 8 != 0 && item.parent != null && item.children.length > 1) {
                roomNodes.push(item);
            }
        }
        var targets: Array<RoomNode> = roomNodes;
        var r: RoomNode = null;
        for (r_it in targets) {
            r = r_it;
            super.createNode("Corridor", null, 18, null).addBefore(r, null).addFlag(RoomFlag.Outside);
        }
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.flags & 8 != 0 && item2.parent != null && item2.parent.children.length > 1 && item2.group != 18) {
                roomNodes2.push(item2);
            }
        }
        targets = roomNodes2;
        var r: RoomNode = null;
        for (r_it in targets) {
            r = r_it;
            var rng: Rand;
            rng = this.rng;
            var seed: Float;
            seed = rng.seed;
            var seed3: Float;
            seed3 = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed3;
            if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.75) {
                super.createNode("Corridor", null, 18, null).addBefore(r, null).addFlag(RoomFlag.Outside);
            }
        }
        var branchRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item3 in this.all) {
            if (!item3.isInZBranch() && item3.parent != null && item3.flags & 8 == 0 && item3.parent.flags & 8 == 0 && !item3.hasParentType("TimedDoor")) {
                branchRooms.push(item3);
            }
        }
        super.createRunicZDoor(null, super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Heals }), 2, null, null, null, branchRooms);
        if (!this.user.itemMeta.hasRevealedItem("P_EasierCurse")) {
            var sRooms: Array<RoomNode> = ([] : Array<RoomNode>);
            for (item4 in this.all) {
                if (!item4.isInZBranch() && item4.parent != null && item4.spawnDistance >= 4 && item4.flags & 8 == 0 && item4.parent.flags & 8 == 0) {
                    sRooms.push(item4);
                }
            }
            var sn: RoomNode = super.createNode(null, "RoseKeyConverterRoof", null, null).addBefore(this.rng.arrayPick((cast sRooms : Array<Dynamic>)), null);
        }
        for (r in this.all) {
            if (!r.isInZBranch() && r.parent != null) {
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
}
