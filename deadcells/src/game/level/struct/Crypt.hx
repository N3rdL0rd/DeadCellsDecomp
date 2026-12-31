// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;
import libs.misc.Lib;

class Crypt extends level.LevelStruct {
    public var branches: Array<String>;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode: RoomNode = super.createNode("Entrance", null, 44, "start");
        super.createExit("T_TopClockTower", null, null, "exit").set_parent(createNode);
        var userStory: tool.StoryManager = this.user.story;
        var counter: Null<Int> = (userStory.counters.exists("giantKilled") ? userStory.counters.get("giantKilled") : 0);
        if (counter == 1) {
            var id: RoomNode = super.getId("exit");
            super.createRunicZDoor(null, super.createExit("T_Giant", null, null, null), 2, null, 0, null, null).set_parent(id);
        }
        super.getId("start").npcs.push(NpcId.CryptDemon);
        this.branches = ["exit"];
        super.createNode("MultiTreasure", null, null, null).branchBetween("start", "exit", null, null).addToList(null, cast this.branches);
        var shopTypes: Array<MerchantType> = [MerchantType.Weapons, MerchantType.Actives];
        super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast shopTypes : Array<Dynamic>)) }).branchBetween("start", this.branches, null, null).addToList(null, cast this.branches);
        var branchBetween: RoomNode = super.createNode("WallJumpGate", null, null, null).branchBetween("start", "exit", null, null);
        super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast shopTypes : Array<Dynamic>)) }).set_parent(branchBetween);
        var exit: RoomNode = super.getId("exit");
        var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.all : Array<RoomNode>));
        dh.remove(function(element1) return element1.isInZBranch() || element1.parent == null || element1.children.length == 0 || !element1.isParentOf(exit, null));
        dh.score(function(element2) return element2.calcDistanceCond((var0) -> var0.rType == "Entrance" || var0.rType == "Exit" || var0.rType == "Special", true));
        super.createNode(null, "CryptMidDoor", null, "midDoor").addBefore(dh.getBest(), null);
        var addBefore2: RoomNode = super.createNode("Corridor", null, null, "crossKey1").addBefore(super.getId("midDoor"), null);
        super.createNode("Special", null, 45, "key1").addToList(null, cast this.branches).set_parent(addBefore2);
        for (node in super.createCursedChestNodes(1.0)) {
            node.addBetween("start", "crossKey1", null).addToList(null, cast this.branches);
        }
        exit = super.getId("exit");
        super.createNode(null, "CryptEndDoor", null, "endDoor").addBefore(exit, null);
        var addBefore3: RoomNode = super.createNode("Corridor", null, null, "crossKey2").addBefore(super.getId("endDoor"), null);
        super.createNode("Special", null, 45, "key2").addToList(null, cast this.branches).set_parent(addBefore3);
        return this.nodes.get("start");
    }

    public function addRoomsForCrypt(type: String, templateId: String, group: Null<Int>, num: Int, start: String, ends: Dynamic, minSpawnDist: Null<Int> = 0): Array<RoomNode> {
        var self: level.struct.Crypt = this;
        if (num <= 0) {
            return ([] : Array<RoomNode>);
        }
        var out: Array<RoomNode> = ([] : Array<RoomNode>);
        var targets: Array<RoomNode> = super.listBetween(start, ends, minSpawnDist);
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (target in targets) {
            if (target != self.getId("midDoor")) {
                roomNodes.push(target);
            }
        }
        targets = roomNodes;
        Lib.shuffleArray((cast targets : Array<Dynamic>), this.rng.random);
        for (i in 0...num) {
            out.push(super.createNode(type, templateId, group, null).addBefore(targets[i % (targets.length : Int)], null));
        }
        return out;
    }

    public override function buildSecondaryRooms(): Void {
        var exit: RoomNode = super.getId("exit");
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            this.addRoomsForCrypt("Combat", null, 9, 1, "start", this.branches, null);
        } else {
            this.addRoomsForCrypt("Combat", null, 8, 1, "start", this.branches, null);
        }
        this.addRoomsForCrypt("Trap_2", null, 13, 2, "start", this.branches, null);
        super.createNode("Combat", null, null, null).addBefore(null, "key1");
        super.createNode("Combat", null, null, null).addBefore(null, "key2");
        var branchRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item != exit && !item.isParentOf(exit, null)) {
                branchRooms.push(item);
            }
        }
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchRooms : Array<Dynamic>)), null);
        this.addRoomsForCrypt("Combat", null, 44, 2, "start", "exit", null);
        this.addRoomsForCrypt("Combat", null, 11, 1, "start", "exit", null);
        var rng4: Rand = this.rng;
        var seed2: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = seed2;
        if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.33) {
            this.addRoomsForCrypt("Combat", null, 12, 1, "start", "exit", null);
        }
        var rng3: Rand = this.rng;
        var seed3: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed3;
        if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
            this.addRoomsForCrypt("Combat", null, 11, 1, "start", "exit", null);
        }
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.spawnDistance > 2 && item2.parent != null) {
                rooms.push(item2);
            }
        }
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 2, null, 0, null, rooms);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 3, null, 1, null, rooms);
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 4, null, 1, null, rooms);
        for (node in super.createCursedChestNodes(0.1)) {
            node.addBefore(null, "key1");
        }
        if (!this.user.itemMeta.hasRevealedItem("P_EasierCurse")) {
            var sRooms: Array<RoomNode> = ([] : Array<RoomNode>);
            for (item3 in this.all) {
                if (!item3.isInZBranch() && item3.parent != null && item3.spawnDistance >= 4) {
                    sRooms.push(item3);
                }
            }
            var sn: RoomNode = super.createNode(null, "RoseKeyConverter", null, null).addBefore(this.rng.arrayPick((cast sRooms : Array<Dynamic>)), null);
        }
    }

    public override function addTeleports(): Void {
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.children.length == 0) {
                roomNodes.push(item);
            }
        }
        var r: RoomNode = null;
        for (r_it in roomNodes) {
            r = r_it;
            if (r.calcTypeDistance("Teleport", false) > 1) {
                super.createTeleportBefore(r, null);
            }
        }
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.rType == "Corridor") {
                roomNodes2.push(item2);
            }
        }
        var r2: RoomNode = null;
        for (r_it2 in roomNodes2) {
            r2 = r_it2;
            if (r2.calcTypeDistance("Teleport", false) > 1) {
                r2.rType = "Teleport";
            }
        }
        var roomNodes3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item3 in this.all) {
            if (!item3.isInZBranch() && item3.parent != null) {
                roomNodes3.push(item3);
            }
        }
        var rooms: Array<RoomNode> = roomNodes3;
        var fn: ((RoomNode, RoomNode) -> Int) = (function(a: RoomNode, b: RoomNode): Int {
            return Reflect.compare(a.spawnDistance, b.spawnDistance);
        });
        rooms.sort(fn);
        for (r3 in rooms) {
            if (r3.calcTypeDistance("Teleport", true) <= 2) {
                continue;
            }
            super.createTeleportBefore(r3, null);
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.parent != null && item.children.length > 0 && item.rType != "TimedDoor" && !item.hasParentType("TimedDoor")) {
                roomNodes.push(item);
            }
        }
        var rooms: Array<RoomNode> = roomNodes;
        var i: Int = 0;
        while (i < 5) {
            i++;
            if (rooms.length == 0) {
                break;
            }
            super.createNode("TeleportGate", null, null, null).addBefore(this.rng.arraySplice((cast rooms : Array<Dynamic>)), null);
        }
        if (!this.user.itemMeta.hasPermanentItem("ExploKey")) {
            var exit: RoomNode = super.getId("exit");
            var cross: RoomNode = (exit.parent.children.length == 1 && (exit.parent.rType == "Corridor" || exit.parent.rType == "Teleport") ? exit.parent : super.createNode("Corridor", null, null, null).addBefore(exit, null));
            var n: RoomNode = super.createNode(null, "CryptBoss", null, null);
            n.set_parent(cross);
            super.createTeleportAfter(n, null);
        }
    }
}
