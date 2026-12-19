// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;
class SewerDepths extends level.LevelStruct {
    public var branches: Array<String>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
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
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isInZBranch()) {
                var1.push(var10);
            }
        }
        var rooms: Array<RoomNode> = var1;
        var r: RoomNode = null;
        for (r_it in rooms) {
            r = r_it;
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
        var var20: ((Dynamic, Dynamic) -> Int) = (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null ? null : (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        rooms.sort(var20);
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
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast sTargets : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var57 in 0...dhElementsCount) {
            if (!dh.all[var57].out) {
                var var64: tool.DecisionHelper.DecisionElement;
                var64 = dh.all[var57];
                var64.score += (dh.all[var57].item : RoomNode).calcDistanceCond((var0) -> var0.forcedTemplate != null && var0.forcedTemplate.id == "SewerSecret", true) * 2;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var79 in 0...dhElementsCount2) {
            if (!dh.all[var79].out) {
                var var88: tool.DecisionHelper.DecisionElement;
                var88 = dh.all[var79];
                dh.all[var79].item;
                var rng2: Rand;
                rng2 = this.rng;
                var var103: Float;
                var103 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var103;
                var88.score += ((Std.int(var103) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        super.createNode(null, "SewerSecret2", null, null).addBefore(dh.getBest(), null);
        dh = new tool.DecisionHelper((cast sTargets : Array<Dynamic>));
        var dhElementsCount3: Int = dh.elementsCount;
        for (var123 in 0...dhElementsCount3) {
            if (!dh.all[var123].out) {
                var var132: tool.DecisionHelper.DecisionElement;
                var132 = dh.all[var123];
                var132.score += (dh.all[var123].item : RoomNode).calcDistanceCond(__anon_33554, true) * 2;
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var152 in 0...dhElementsCount4) {
            if (!dh.all[var152].out) {
                var var161: tool.DecisionHelper.DecisionElement;
                var161 = dh.all[var152];
                dh.all[var152].item;
                var rng3: Rand;
                rng3 = this.rng;
                var var176: Float;
                var176 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var176;
                var161.score += ((Std.int(var176) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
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
