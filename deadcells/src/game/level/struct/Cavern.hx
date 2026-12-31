// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class Cavern extends level.LevelStruct {
    public var branches: Array<String>;
    public var endNode: RoomNode;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.branches = ([] : Array<String>);
        this.endNode = super.createExit("T_Giant", null, 63, "end");
        var createNode: RoomNode = super.createNode("Entrance", null, 63, "start");
        this.endNode.set_parent(createNode);
        var shopTypes: Array<MerchantType> = [MerchantType.Actives, MerchantType.Actives, MerchantType.Weapons];
        var branches: Array<String> = ["end"];
        super.createNode("Treasure", null, null, null).branchBetween("start", "end", null, null).addToList(null, branches);
        super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast shopTypes : Array<Dynamic>)) }).branchBetween("start", "end", null, null).addToList(null, branches);
        super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast shopTypes : Array<Dynamic>)) }).branchBetween("start", this.rng.arrayPick((cast branches : Array<Dynamic>)), null, null).addToList(null, branches);
        super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast shopTypes : Array<Dynamic>)) }).branchBetween("start", this.rng.arrayPick((cast branches : Array<Dynamic>)), null, null);
        super.createNode("Combat", null, null, null).branchBetween("start", this.rng.arrayPick((cast branches : Array<Dynamic>)), null, null);
        super.createNode("Combat", null, null, null).branchBetween("start", this.rng.arrayPick((cast branches : Array<Dynamic>)), null, null);
        for (node in super.createCursedChestNodes(0.1)) {
            node.branchBetween("start", this.rng.arrayPick((cast branches : Array<Dynamic>)), null, null);
        }
        var userStory: tool.StoryManager = this.user.story;
        var counter: Null<Int> = (userStory.counters.exists("metGardener") ? userStory.counters.get("metGardener") : 0);
        if (counter == 1) {
            this.endNode = super.createCross(null).addBefore(this.endNode, null);
            var sequenceParent = this.endNode;
            super.createExit("T_GardenerStage", null, null, null).set_parent(sequenceParent);
        }
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var self: Cavern = this;
        super.buildSecondaryRooms();
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.children.length == 0 && item != self.endNode && item.rType != "Combat") {
                roomNodes.push(item);
            }
        }
        var deadEnds: Array<RoomNode> = roomNodes;
        for (r in deadEnds) {
            super.createNode("Combat", null, null, null).addBefore(r, null);
        }
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item6 in this.all) {
            if (!item6.isInZBranch() && item6.parent != null && item6.isParentOf(self.endNode, false)) {
                targets.push(item6);
            }
        }
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.all : Array<RoomNode>));
        dh.remove(function(item2: RoomNode) return !(!item2.isInZBranch() && item2.parent != null && item2.isParentOf(self.endNode, null)));
        dh.score(function(element1) return element1.calcDistanceCond((var0) -> var0.group == 63, true) * 2);
        dh.score(function(element2) {
            element2;
            return self.rng.rand();
        });
        var t: RoomNode = dh.getBest();
        if (t != null) {
            super.createNode("Combat", null, 63, null).addBefore(t, null);
        }
        var dh1: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.all : Array<RoomNode>));
        for (i2 in 0...dh1.elementsCount) {
            if (!dh1.all[i2].out) {
                var item3: RoomNode = dh1.all[i2].item;
                flag2 = !(!item3.isInZBranch() && item3.parent != null && item3.isParentOf(self.endNode, null));
            } else {
                flag2 = false;
            }
            if (flag2) {
                dh1.all[i2].out = true;
            }
        }
        dh1.score(function(element1) return element1.calcDistanceCond((var0) -> var0.group == 63, true) * 2);
        dh1.score(function(element2) {
            element2;
            return self.rng.rand();
        });
        t = dh1.getBest();
        if (t != null) {
            super.createNode("Combat", null, 63, null).addBefore(t, null);
        }
        var i: Int = 0;
        var n: Int = 2 + this.rng.random(2);
        while (i < n) {
            i++;
            var dh11: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.all : Array<RoomNode>));
            for (i3 in 0...dh11.elementsCount) {
                if (!dh11.all[i3].out) {
                    var item4: RoomNode = dh11.all[i3].item;
                    flag3 = !(!item4.isInZBranch() && item4.parent != null && !item4.isParentOf(self.endNode, null));
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    dh11.all[i3].out = true;
                }
            }
            dh11.score(function(element1) return element1.calcDistanceCond((var0) -> var0.group == 63, true) * 2);
            dh11.score(function(element2) {
                element2;
                return self.rng.rand();
            });
            t = dh11.getBest();
            if (t != null) {
                super.createNode("Combat", null, 63, null).addBefore(t, null);
            }
        }
        dh = new tool.DecisionHelper<RoomNode>((cast this.all : Array<RoomNode>));
        for (i4 in 0...dh.elementsCount) {
            if (!dh.all[i4].out) {
                var item5: RoomNode = dh.all[i4].item;
                flag4 = !(!item5.isInZBranch() && item5.parent != null && item5.isParentOf(self.endNode, null));
            } else {
                flag4 = false;
            }
            if (flag4) {
                dh.all[i4].out = true;
            }
        }
        dh.score(function(element3) {
            element3;
            return self.rng.rand();
        });
        t = dh.getBest();
        super.createNode(null, "CavVerticalStart", null, null).addBefore(t, null);
        super.createNode("Combat", null, 65, null).addBefore(t, null);
        super.createNode("Combat", null, 65, null).addBefore(t, null);
        super.createNode(null, "CavVerticalEnd", null, null).addBefore(t, null);
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item7 in this.all) {
            if (!item7.isInZBranch() && item7.spawnDistance > 2 && item7.parent != null && item7.group != 63 && item7.group != 65) {
                rooms.push(item7);
            }
        }
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 1, null, null, null, rooms);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 2, null, null, null, rooms);
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 3, null, null, null, rooms);
    }

    public override function addTeleports(): Void {
        var self = this;
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.group == 1 && item.children.length > 1 && (item.rType == "Corridor" || item.rType == "Teleport")) {
                roomNodes.push(item);
            }
        }
        var r: RoomNode = null;
        for (r in roomNodes) {
            if (r.calcDistanceCond((r) -> r.group == 64, true) <= 1) {
                continue;
            }
            r.group = 64;
            r.rType = "Teleport";
        }
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.children.length == 0 && item2 != self.endNode) {
                roomNodes2.push(item2);
            }
        }
        for (r in roomNodes2) {
            super.createTeleportAfter(r, null);
        }
        if (this.endNode.parentDistanceType("Teleport", true) > 1) {
            super.createTeleportBefore(this.endNode, null);
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.parent != null && item.group == 1) {
                targets.push(item);
            }
        }
        var dr: RoomNode = this.rng.arraySplice((cast targets : Array<Dynamic>));
        var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast targets : Array<RoomNode>));
        dh.score(function(element) return dr.calcDistanceCond((var1) -> var1 == element, true));
        var kr: RoomNode = dh.getBest();
        var r: RoomNode;
        if (kr != null && dr != null) {
            r = super.createRunicZDoor(null, super.createNode(null, "ChristmasSkin", null, null), 4, null, 0, null, null);
            r.addBefore(dr, null);
            if (!this.user.itemMeta.hasRevealedItem("PrisonerSanta")) {
                super.createNode(null, "ChristmasSkinKey", null, null).addBefore(kr, null);
            }
        }
        for (r in this.all) {
            if (r.isInZBranch() || r.group != 63 && r.group != 65 && r.group != 64) {
                continue;
            }
            r.addFlag(RoomFlag.Outside);
        }
    }
}
