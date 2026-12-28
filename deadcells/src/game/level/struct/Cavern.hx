// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;
class Cavern extends level.LevelStruct {
    public var branches: Array<String>;
    public var endNode: RoomNode;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.branches = ([] : Array<String>);
        this.endNode = super.createExit("T_Giant", null, 63, "end");
        var createNode2: RoomNode = super.createNode("Entrance", null, 63, "start");
        this.endNode.set_parent(createNode2);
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
        var var157: Null<Int> = (userStory.counters.exists("metGardener") ? userStory.counters.get("metGardener") : 0);
        if (var157 == 1) {
            this.endNode = super.createCross(null).addBefore(this.endNode, null);
            var sequenceParent = this.endNode;
            super.createExit("T_GardenerStage", null, null, null).set_parent(sequenceParent);
        }
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        var item2: RoomNode;
        var var125: Bool;
        var var143: tool.DecisionHelper.DecisionElement;
        var var168: tool.DecisionHelper.DecisionElement;
        var rng3: Rand;
        var var183: Float;
        var item3: RoomNode;
        var var225: Bool;
        var var243: tool.DecisionHelper.DecisionElement;
        var var272: tool.DecisionHelper.DecisionElement;
        var rng4: Rand;
        var var287: Float;
        var item4: RoomNode;
        var var342: Bool;
        var var360: tool.DecisionHelper.DecisionElement;
        var var388: tool.DecisionHelper.DecisionElement;
        var rng2: Rand;
        var var402: Float;
        var item5: RoomNode;
        var var445: Bool;
        var var463: tool.DecisionHelper.DecisionElement;
        var rng6: Rand;
        var var478: Float;
        super.buildSecondaryRooms();
        var var4: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var12 in this.all) {
            if (!var12.isInZBranch() && var12.children.length == 0 && var12 != this.endNode && var12.rType != "Combat") {
                var4.push(var12);
            }
        }
        for (r in var4) {
            super.createNode("Combat", null, null, null).addBefore(r, null);
        }
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var64 in this.all) {
            if (!var64.isInZBranch() && var64.parent != null && var64.isParentOf(this.endNode, false)) {
                targets.push(var64);
            }
        }
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.all : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var108 in 0...dhElementsCount) {
            if (!dh.all[var108].out) {
                item2 = dh.all[var108].item;
                var125 = !(!item2.isInZBranch() && item2.parent != null && item2.isParentOf(this.endNode, null));
            } else {
                var125 = false;
            }
            if (var125) {
                dh.all[var108].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var134 in 0...dhElementsCount2) {
            if (!dh.all[var134].out) {
                var143 = dh.all[var134];
                var143.score += (dh.all[var134].item : RoomNode).calcDistanceCond((var0) -> var0.group == 63, true) * 2;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var159 in 0...dhElementsCount3) {
            if (!dh.all[var159].out) {
                var168 = dh.all[var159];
                dh.all[var159].item;
                rng3 = this.rng;
                var183 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var183;
                var168.score += ((Std.int(var183) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        var t: RoomNode = dh.getBest();
        if (t != null) {
            super.createNode("Combat", null, 63, null).addBefore(t, null);
        }
        var dh1: tool.DecisionHelper = new tool.DecisionHelper((cast this.all : Array<Dynamic>));
        var dh1ElementsCount: Int = dh1.elementsCount;
        for (var205 in 0...dh1ElementsCount) {
            if (!dh1.all[var205].out) {
                item3 = dh1.all[var205].item;
                var225 = !(!item3.isInZBranch() && item3.parent != null && item3.isParentOf(this.endNode, null));
            } else {
                var225 = false;
            }
            if (var225) {
                dh1.all[var205].out = true;
            }
        }
        var dh1ElementsCount2: Int = dh1.elementsCount;
        for (var234 in 0...dh1ElementsCount2) {
            if (!dh1.all[var234].out) {
                var243 = dh1.all[var234];
                var243.score += (dh1.all[var234].item : RoomNode).calcDistanceCond((var0) -> var0.group == 63, true) * 2;
            }
        }
        var dh1ElementsCount3: Int = dh1.elementsCount;
        for (var263 in 0...dh1ElementsCount3) {
            if (!dh1.all[var263].out) {
                var272 = dh1.all[var263];
                dh1.all[var263].item;
                rng4 = this.rng;
                var287 = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = var287;
                var272.score += ((Std.int(var287) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        t = dh1.getBest();
        if (t != null) {
            super.createNode("Combat", null, 63, null).addBefore(t, null);
        }
        var i: Int = 0;
        var rng5: Rand = this.rng;
        var var312: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = var312;
        var var319: Int = 2 + ((Std.int(var312) & 1073741823) : Int) % 2;
        while (i < var319) {
            i++;
            var dh11: tool.DecisionHelper = new tool.DecisionHelper((cast this.all : Array<Dynamic>));
            var dh11ElementsCount: Int = dh11.elementsCount;
            for (var35 in 0...dh11ElementsCount) {
                if (!dh11.all[var35].out) {
                    item4 = dh11.all[var35].item;
                    var342 = !(!item4.isInZBranch() && item4.parent != null && !item4.isParentOf(this.endNode, null));
                } else {
                    var342 = false;
                }
                if (var342) {
                    dh11.all[var35].out = true;
                }
            }
            var dh11ElementsCount2: Int = dh11.elementsCount;
            for (var351 in 0...dh11ElementsCount2) {
                if (!dh11.all[var351].out) {
                    var360 = dh11.all[var351];
                    var360.score += (dh11.all[var351].item : RoomNode).calcDistanceCond((var0) -> var0.group == 63, true) * 2;
                }
            }
            var dh11ElementsCount3: Int = dh11.elementsCount;
            for (var379 in 0...dh11ElementsCount3) {
                if (!dh11.all[var379].out) {
                    var388 = dh11.all[var379];
                    dh11.all[var379].item;
                    rng2 = this.rng;
                    var402 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var402;
                    var388.score += ((Std.int(var402) & 1073741823) : Int) % 10007 / 10007.0;
                }
            }
            var best: Dynamic = dh11.getBest();
            t = best;
            if (t != null) {
                super.createNode("Combat", null, 63, null).addBefore(t, null);
            }
        }
        dh = new tool.DecisionHelper((cast this.all : Array<Dynamic>));
        var dhElementsCount4: Int = dh.elementsCount;
        for (var425 in 0...dhElementsCount4) {
            if (!dh.all[var425].out) {
                item5 = dh.all[var425].item;
                var445 = !(!item5.isInZBranch() && item5.parent != null && item5.isParentOf(this.endNode, null));
            } else {
                var445 = false;
            }
            if (var445) {
                dh.all[var425].out = true;
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var454 in 0...dhElementsCount5) {
            if (!dh.all[var454].out) {
                var463 = dh.all[var454];
                dh.all[var454].item;
                rng6 = this.rng;
                var478 = (rng6.seed * 16807.0) % 2147483647.0;
                rng6.seed = var478;
                var463.score += ((Std.int(var478) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        t = dh.getBest();
        super.createNode(null, "CavVerticalStart", null, null).addBefore(t, null);
        super.createNode("Combat", null, 65, null).addBefore(t, null);
        super.createNode("Combat", null, 65, null).addBefore(t, null);
        super.createNode(null, "CavVerticalEnd", null, null).addBefore(t, null);
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var526 in this.all) {
            if (!var526.isInZBranch() && var526.spawnDistance > 2 && var526.parent != null && var526.group != 63 && var526.group != 65) {
                rooms.push(var526);
            }
        }
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 1, null, null, null, rooms);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 2, null, null, null, rooms);
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 3, null, null, null, rooms);
    }

    public override function addTeleports(): Void {
        var self = this;
        var var4: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var12 in this.all) {
            if (var12.group == 1 && var12.children.length > 1 && (var12.rType == "Corridor" || var12.rType == "Teleport")) {
                var4.push(var12);
            }
        }
        var r: RoomNode = null;
        for (r in var4) {
            if (r.calcDistanceCond((r) -> r.group == 64, true) <= 1) {
                continue;
            }
            r.group = 64;
            r.rType = "Teleport";
        }
        var var43: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var48 in this.all) {
            if (!var48.isInZBranch() && var48.children.length == 0 && var48 != self.endNode) {
                var43.push(var48);
            }
        }
        for (r in var43) {
            super.createTeleportAfter(r, null);
        }
        if (this.endNode.parentDistanceType("Teleport", true) > 1) {
            super.createTeleportBefore(this.endNode, null);
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isInZBranch() && var10.parent != null && var10.group == 1) {
                targets.push(var10);
            }
        }
        var dr: RoomNode = this.rng.arraySplice((cast targets : Array<Dynamic>));
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast targets : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var44 in 0...dhElementsCount) {
            if (!dh.all[var44].out) {
                var item2: RoomNode;
                item2 = dh.all[var44].item;
                var var57: tool.DecisionHelper.DecisionElement;
                var57 = dh.all[var44];
                var57.score += dr.calcDistanceCond((var1) -> var1 == item2, true);
            }
        }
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
