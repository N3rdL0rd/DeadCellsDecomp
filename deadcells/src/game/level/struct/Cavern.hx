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
        var var125: Bool;
        var var225: Bool;
        var var342: Bool;
        var var445: Bool;
        var self: Cavern = this;
        super.buildSecondaryRooms();
        var var4: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var12 in this.all) {
            if (!var12.isInZBranch() && var12.children.length == 0 && var12 != self.endNode && var12.rType != "Combat") {
                var4.push(var12);
            }
        }
        var deadEnds: Array<RoomNode> = var4;
        for (r in deadEnds) {
            super.createNode("Combat", null, null, null).addBefore(r, null);
        }
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var64 in this.all) {
            if (!var64.isInZBranch() && var64.parent != null && var64.isParentOf(self.endNode, false)) {
                targets.push(var64);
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
        for (var205 in 0...dh1.elementsCount) {
            if (!dh1.all[var205].out) {
                var item3: RoomNode = dh1.all[var205].item;
                var225 = !(!item3.isInZBranch() && item3.parent != null && item3.isParentOf(self.endNode, null));
            } else {
                var225 = false;
            }
            if (var225) {
                dh1.all[var205].out = true;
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
        var var319: Int = 2 + this.rng.random(2);
        while (i < var319) {
            i++;
            var dh11: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast this.all : Array<RoomNode>));
            for (var35 in 0...dh11.elementsCount) {
                if (!dh11.all[var35].out) {
                    var item4: RoomNode = dh11.all[var35].item;
                    var342 = !(!item4.isInZBranch() && item4.parent != null && !item4.isParentOf(self.endNode, null));
                } else {
                    var342 = false;
                }
                if (var342) {
                    dh11.all[var35].out = true;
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
        for (var425 in 0...dh.elementsCount) {
            if (!dh.all[var425].out) {
                var item5: RoomNode = dh.all[var425].item;
                var445 = !(!item5.isInZBranch() && item5.parent != null && item5.isParentOf(self.endNode, null));
            } else {
                var445 = false;
            }
            if (var445) {
                dh.all[var425].out = true;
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
        var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast targets : Array<RoomNode>));
        dh.score(function(element1) return dr.calcDistanceCond((var1) -> var1 == element1, true));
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
