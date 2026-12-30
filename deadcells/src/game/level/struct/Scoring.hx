// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;
import libs.RandList;

class Scoring extends level.LevelStruct {
    public var exits: Array<String>;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        this.exits = ([] : Array<String>);
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "ScoreEntrance", null, "start");
        super.createNode(null, "EndScoringBossRoom", null, "endScoreBoss").set_parent(createNode2);
        super.getId("start").genData.altarItemGroup = 4;
        var branchs: Array<Array<RoomNode>> = [];
        var rlistCursedChest: RandList = new RandList(this.rng.random, cast null);
        rlistCursedChest.add(1, 150);
        rlistCursedChest.add(2, 50);
        rlistCursedChest.add(3, 5);
        branchs.push([super.createNode("Treasure", null, null, null)]);
        branchs.push([super.createNode("Treasure", null, null, null)]);
        branchs.push([super.createNode(null, "EliteJail1", null, null)]);
        var nCursedChest: Null<Int> = rlistCursedChest.draw(null);
        (this.rng.arrayPick((cast branchs : Array<Dynamic>)) : Array<RoomNode>).push(super.createNode("CursedTreasure", null, null, null));
        nCursedChest--;
        if (nCursedChest > 0) {
            branchs.push([super.createNode("CursedTreasure", null, null, null)]);
        } else {
            branchs.push([super.createNode("Treasure", null, null, null)]);
        }
        nCursedChest--;
        if (nCursedChest > 0) {
            branchs.push([super.createNode("CursedTreasure", null, null, null)]);
        } else {
            branchs.push([super.createNode("Treasure", null, null, null)]);
        }
        nCursedChest--;
        while (branchs.length > 0) {
            var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.all : Array<RoomNode>));
            dh.remove(function(element1) return element1.parent == null);
            var pn: RoomNode = dh.getRemainingRandom(this.rng.random);
            var b: Array<RoomNode> = this.rng.arraySplice((cast branchs : Array<Dynamic>));
            var first: Bool = true;
            while (b.length > 0) {
                var n: RoomNode = b.shift();
                if (first) {
                    n.branchBetween("start", pn.uid, null, null);
                } else {
                    n.addAfter(pn, null);
                }
                pn = n;
                first = false;
            }
        }
        this.exits = ([] : Array<String>);
        for (n1 in this.all) {
            if (n1.parent != null && n1.children.length == 0) {
                this.exits.push(n1.uid);
            }
        }
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        super.buildSecondaryRooms();
        for (e in this.exits) {
            var p: RoomNode;
            p = super.getId(e).parent;
            if (p.rType != "Combat") {
                super.createNode("Combat", null, null, null).addBefore(super.getId(e), null);
            }
        }
    }

    public override function addTeleports(): Void {
        var sorted: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isZRoot) {
                sorted.push(var10);
            }
        }
        sorted.sort(cast ((a: RoomNode, b: RoomNode) -> Reflect.compare(a.spawnDistance, b.spawnDistance)));
        for (n in sorted) {
            if (n.children.length > 1 && n.rType == "Corridor" && n.calcTypeDistance("Teleport", false) > 1) {
                n.rType = "Teleport";
            }
        }
        var e: { function hasNext(): Bool; function next(): RoomNode; } = this.nodes.iterator();
        while (e.hasNext()) {
            var e1: RoomNode;
            e1 = e.next();
            if (e1.uid != "endScoreBoss" && e1.rType != "Teleport" && e1.calcTypeDistance("Teleport", true) > 1 && e1.children.length == 0) {
                super.createTeleportAfter(e1, null);
            }
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var owner102 = this.rng;
        var var32: Float = (owner102.seed * 16807.0) % 2147483647.0;
        owner102.seed = var32;
        var nChoiceTreasure: Int = 2 + ((Std.int(var32) & 1073741823) : Int) % 2;
        var i: Int = 0;
        while (i < nChoiceTreasure) {
            i++;
            var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.all : Array<RoomNode>));
            dh.remove(function(element1) return element1.parent == null || element1.children.length == 0);
            dh.remove(function(element2) return element2.hasParentType("Boss") || element2.hasParentType("BasicKeyDoor"));
            dh.remove(function(element3) return element3.calcTypeDistance("ScoringTreasure", true) < 3);
            var pn: RoomNode = dh.getRemainingRandom(this.rng.random);
            if (pn != null) {
                super.createNode("ScoringTreasure", null, null, null).addBefore(pn, null);
            }
        }
        if (super.getId("endScoreBoss").calcTypeDistance("Teleport", true) > 1) {
            super.createNode("Teleport", null, null, null).addBefore(null, "endScoreBoss");
        }
        super.getId("start").npcs.push(NpcId.ScoringGuy);
    }
}
