// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;
class SewerDepths extends level.LevelStruct {
    public var branches: Array<String>;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.addCorridorsBeforeRunicZDoors = false;
        this.branches = ([] : Array<String>);
        var createNode2: RoomNode = super.createNode(null, "SewerDepthsEntrance", null, "start");
        super.createExit("T_BeholderPit", "ExitLiftUp", null, "exit").set_parent(createNode2);
        var shopTypes: Array<MerchantType> = [MerchantType.Weapons, MerchantType.Actives];
        super.createNode("Shop", null, null, "shop1").branchBetween("start", "exit", null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast shopTypes : Array<Dynamic>)) }).addToList(null, cast this.branches);
        super.createNode("Shop", null, null, "shop2").branchBetween("start", "exit", null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast shopTypes : Array<Dynamic>)) }).addToList(null, cast this.branches);
        var rng3: Rand = this.rng;
        var var76: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var76;
        if (((Std.int(var76) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            super.createNode("HealPotion", null, null, null).addBetween("start", "exit", null);
        }
        super.createNode("Treasure", null, null, "mainTreasure").branchBetween("start", "exit", 2, null).addToList(null, cast this.branches);
        var rng2: Rand = this.rng;
        var var111: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var111;
        if (((Std.int(var111) & 1073741823) : Int) % 10007 / 10007.0 < 0.3) {
            super.createNode("BuyableTreasure", null, null, null).branchOrAddBetween(this.rng, "start", "exit", null);
        }
        for (node in super.createCursedChestNodes(0.1)) {
            node.branchOrAddBetween(this.rng, "start", "exit", null);
        }
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        var branchesOrExit: Array<String> = cast this.branches.concat(["exit"]);
        super.addRooms("Combat", null, 21, 1, "start", this.branches, null);
        super.addRooms("Combat", null, 19, 2, "start", "exit", null);
        super.addRooms("Combat", null, 8, 1, "start", "exit", null);
        super.addRooms("Combat", null, 9, 1, "start", "exit", null);
        super.addRooms("Trap_1", null, 13, 1, "start", this.branches, null);
        super.addRooms("Trap_2", null, 13, 3, "start", "exit", null);
        super.addRooms("Combat", null, 6, 1, "start", branchesOrExit, null);
        var rng2: Rand = this.rng;
        var var88: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var88;
        if (((Std.int(var88) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            super.addRooms("Combat", null, 6, 1, "start", branchesOrExit, null);
        }
        var rng3: Rand = this.rng;
        var var108: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var108;
        if (((Std.int(var108) & 1073741823) : Int) % 10007 / 10007.0 < 0.6) {
            super.addRooms("Combat", null, 7, 1, "start", branchesOrExit, null);
        }
        super.addRooms("Combat", null, 11, 1, "start", this.branches, null);
        super.addRooms("Combat", null, 12, 1, "start", branchesOrExit, null);
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var22 in this.all) {
            if (!var22.isInZBranch() && var22.spawnDistance > 2 && var22.parent != null) {
                rooms.push(var22);
            }
        }
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 2, null, null, 21, rooms);
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 4, null, null, 21, rooms);
    }

    public override function addTeleports(): Void {
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isInZBranch()) {
                rooms.push(var10);
            }
        }
        var r: RoomNode = null;
        for (r in rooms) {
            if (r.children.length == 0 && r.calcTypeDistance("Teleport", true) > 1) {
                super.createTeleportAfter(r, null);
            }
        }
        for (e in rooms) {
            if (e.rType == "Corridor" && e.children.length > 1 && e.calcTypeDistance("Teleport", true) > 1) {
                e.rType = "Teleport";
            }
        }
        var var53: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var56 in rooms) {
            if (var56.rType == "CellTreasure") {
                var53.push(var56);
            }
        }
        for (r in var53) {
            super.createTeleportAfter(r, null);
        }
        rooms.sort((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        for (n in rooms) {
            if (n.parent != null && n.spawnDistance > 1 && !n.hasParentType("TimedDoor")) {
                if (n.calcTypeDistance("Teleport", true) > 2) {
                    super.createNode("Teleport", null, null, null).addBefore(n, null);
                }
                if (n.rType == "Combat" && n.parent.rType != "Teleport") {
                    super.createNode("Teleport", null, null, null).addBefore(n, null);
                }
            }
        }
    }

    public override function allowLoreRoomBefore(r: RoomNode): Bool {
        return (r.forcedTemplate == null || r.forcedTemplate.id != "SewerDepthsEndItems") && (r.forcedTemplate == null || r.forcedTemplate.id != "SewerDepthsEndSpecial") && super.allowLoreRoomBefore(r);
    }

    public override function finalize(): Void {
        super.finalize();
        var exit: RoomNode = super.getId("exit");
        var var5: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var13 in this.all) {
            if (var13.spawnDistance >= 4 && !var13.isInZBranch() && var13.parent != null && var13.children.length > 0 && var13 != exit) {
                var5.push(var13);
            }
        }
        var sTargets: Array<RoomNode> = var5;
        var t: RoomNode = this.rng.arraySplice((cast sTargets : Array<Dynamic>));
        super.createNode(null, "SewerSecret", null, null).addBefore(t, null);
        super.createNode("Corridor", null, null, null).addBefore(t, null);
        var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast sTargets : Array<RoomNode>));
        dh.score(function(element1) return element1.calcDistanceCond((var0) -> var0.forcedTemplate != null && var0.forcedTemplate.id == "SewerSecret", true) * 2);
        dh.score(function(element2) {
            element2;
            var rng2: Rand = this.rng;
            var var103: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var103;
            return ((Std.int(var103) & 1073741823) : Int) % 10007 / 10007.0;
        });
        super.createNode(null, "SewerSecret2", null, null).addBefore(dh.getBest(), null);
        dh = new tool.DecisionHelper<RoomNode>((cast sTargets : Array<RoomNode>));
        dh.score(function(element3) return element3.calcDistanceCond(__anon_33554, true) * 2);
        dh.score(function(element4) {
            element4;
            var rng3: Rand = this.rng;
            var var176: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var176;
            return ((Std.int(var176) & 1073741823) : Int) % 10007 / 10007.0;
        });
        super.createNode(null, "HomonculusLabyrinth", null, null).addBefore(dh.getBest(), null);
        super.createNode(null, "SewerDepthsEndItems", null, null).addBefore(super.getId("exit"), null);
        super.createNode(null, "SewerDepthsEndItems", null, null).addBefore(super.getId("exit"), null);
        super.createNode(null, "SewerDepthsEndItems", null, null).addBefore(super.getId("exit"), null);
        super.createNode(null, "SewerDepthsEndSpecial", null, null).addBefore(super.getId("exit"), null);
        var i: Int = 0;
        for (n in this.all) {
            if (i % 2 == 0 && n.rType == "Teleport" && n.group == 1 && n.children.length > 0) {
                n.group = 20;
            }
            i++;
        }
    }

    public static function __anon_33554(var0: RoomNode): Bool {
        if (var0.forcedTemplate != null && var0.forcedTemplate.id == "SewerSecret") {
            return true;
        }
        return var0.forcedTemplate != null && var0.forcedTemplate.id == "SewerSecret2";
    }
}
