// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;
class PurpleGarden extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public function solvedBridgeEnigma(): Bool {
        var var4: Null<Int>;
        if (this.user != null) {
            var userStory: tool.StoryManager = this.user.story;
            if (userStory.counters.exists("activatedGardenBridge")) {
                var4 = userStory.counters.get("activatedGardenBridge");
            } else {
                var4 = 0;
            }
        } else {
            return false;
        }
        return var4 == 1;
    }

    public override function buildMainRooms(): RoomNode {
        var start: RoomNode = super.createNode(null, "PGEntrance", null, "start").addFlag(RoomFlag.Outside);
        var exit: RoomNode = super.createExit("T_DookuCastle", "PGExit", null, "exit").addFlag(RoomFlag.Outside).addAfter(start, null);
        var bridge: RoomNode = super.createNode(null, "PGBridge", null, "bridge").addFlag(RoomFlag.Outside).addAfter(start, null);
        super.createNode(null, "PGSwamp", null, null).addFlag(RoomFlag.Outside).addBefore(bridge, null);
        var node: RoomNode = this.addFirstCombatPlateauAfter(bridge, 4);
        super.createNode("Teleport", null, 114, null).addFlag(RoomFlag.Outside).addAfter(bridge, null);
        var towerTop: RoomNode = this.buildTowerAfter(node, 4);
        this.addSecondCombatPlateauAfter(towerTop, 3);
        return start;
    }

    public override function buildSecondaryRooms(): Void {
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var13 in super.listBetween("bridge", "towerBase", null)) {
            if (var13.rType == "Combat") {
                var1.push(var13);
            }
        }
        var firstPlateauNodes: Array<RoomNode> = var1;
        var var12: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var32 in super.listBetween("towerBase", "towerTop", null)) {
            if (var32.rType == "Combat") {
                var12.push(var32);
            }
        }
        var towerNodes: Array<RoomNode> = var12;
        var secondPlateauNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var47 in super.listBetween("towerTop", "exit", null)) {
            if (var47.rType == "Combat") {
                secondPlateauNodes.push(var47);
            }
        }
        this.addBridgeEnigma();
        this.addMerchants(towerNodes, secondPlateauNodes);
        this.addTreasures(firstPlateauNodes, secondPlateauNodes);
        this.addFixedLoot();
        this.addCursedChest(towerNodes);
        this.buildGardenLoreRooms();
        this.addSecondaryExits();
    }

    public function addSecondaryExits(): Void {
        var story: tool.StoryManager = pr.Game.ME.user.story;
        if (cast(story.getNpcProgress(NpcId.AlucardNpc), Int) < 2) {
            return;
        }
        super.createExit("T_PrisonCorrupt", null, null, null).addAfter(null, "wallJumpGateShopTp");
        var undergroundNode: RoomNode = this.getAvailableUndergroundNode(true, true);
        var tpGate: RoomNode = super.createNode("TeleportGate", null, null, null);
        super.createExit("T_Ossuary", null, null, null).addAfter(tpGate, null);
        tpGate.set_parent(undergroundNode);
    }

    public function addFirstCombatPlateauAfter(startNode: RoomNode, number: Int): RoomNode {
        var node: RoomNode = startNode;
        var i: Int = 0;
        while (i < number) {
            i++;
            var addAfter2: RoomNode = super.createNode("Combat", null, 114, null).addFlag(RoomFlag.Outside).addAfter(node, null);
            node = addAfter2.setConstraint(LinkConstraint.RightOnly);
        }
        return node;
    }

    public function addSecondCombatPlateauAfter(startNode: RoomNode, number: Int): RoomNode {
        var node: RoomNode = startNode;
        var placedFountain: Bool = false;
        for (i in 0...number) {
            var addAfter2: RoomNode;
            addAfter2 = super.createNode("Combat", null, 115, null).addFlag(RoomFlag.Outside).addAfter(node, null);
            var combatNode: RoomNode;
            combatNode = addAfter2.setConstraint(LinkConstraint.RightOnly);
            node = combatNode;
            if (!placedFountain && i >= number / 2.0 - 1.0) {
                placedFountain = true;
                node = super.createNode(null, "PGFountain", null, null).addFlag(RoomFlag.Outside).addAfter(combatNode, null);
            } else {
                if (i % 2 == 0) {
                    node = super.createNode("Teleport", null, 114, null).addFlag(RoomFlag.Outside).addAfter(combatNode, null);
                }
            }
        }
        return node;
    }

    public function buildTowerAfter(startNode: RoomNode, stages: Int): RoomNode {
        var towerNode: RoomNode = super.createNode("Teleport", null, 116, "towerBase").addAfter(startNode, null).setConstraint(LinkConstraint.RightOnly);
        for (i in 0...stages) {
            var addAfter2: RoomNode;
            addAfter2 = super.createNode("Combat", null, 116, null).addAfter(towerNode, null);
            towerNode = addAfter2;
            if (i % 2 == 0) {
                towerNode = super.createNode("Corridor", null, 116, null).addAfter(towerNode, null);
            }
        }
        var addAfter3: RoomNode = super.createNode("Teleport", null, 116, "towerTop").addFlag(RoomFlag.Outside).addAfter(towerNode, null);
        towerNode = addAfter3.setConstraint(LinkConstraint.UpOnly);
        return towerNode;
    }

    public function addBridgeEnigma(): Void {
        var bridge: RoomNode = this.nodes.get("bridge");
        var overBridge: RoomNode = super.createNode(null, "PGOverBridge", null, null).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.UpOnly).branchTo(bridge, null);
        if (this.solvedBridgeEnigma()) {
            return;
        }
        var zStart: RoomNode = super.createNode("GenericZDoor", null, null, null);
        var node: RoomNode = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.UpOnly).addAfter(zStart, null);
        node = super.createNode("Combat", null, null, null).setConstraint(LinkConstraint.UpOnly).addAfter(node, null);
        var zEnd: RoomNode = super.createNode("GenericZDoor", null, null, null).setConstraint(LinkConstraint.UpOnly).addAfter(node, null);
        bridge.addZChild(zStart, null);
        var id2: RoomNode = overBridge.struct.getId(zEnd.uid);
        var overBridgeStruct: level.LevelStruct = overBridge.struct;
        var zLinkId2: Int = overBridgeStruct.zLinkId++;
        overBridge.zLinks.push({ id: zLinkId2, dest: id2, doorId: null, contentClue: null });
        id2.zLinks.push({ id: zLinkId2, dest: overBridge, doorId: null, contentClue: null });
    }

    public function addMerchants(towerNodes: Array<RoomNode>, secondPlateauNodes: Array<RoomNode>): Void {
        this.powerTowerMerchant(towerNodes);
        this.weaponTowerMerchant(towerNodes);
        this.powerBuildingMerchant(secondPlateauNodes);
    }

    public function addTreasures(firstPlateauNodes: Array<RoomNode>, secondPlateauNodes: Array<RoomNode>): Void {
        this.gardenTreasure(firstPlateauNodes);
        var rng2: Rand = this.rng;
        var var23: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var23;
        if (((Std.int(var23) & 1073741823) : Int) % 10007 / 10007.0 < 0.2) {
            this.buildingTreasure(secondPlateauNodes);
        }
        var i: Int = 0;
        var secondPlateauNodesLength: Int = secondPlateauNodes.length;
        while (i < secondPlateauNodesLength) {
            i++;
            var otherBranchNode: RoomNode = this.rng.arraySplice((cast secondPlateauNodes : Array<Dynamic>));
            super.createNode("Combat", null, 115, null).branchTo(otherBranchNode, null).setConstraint(LinkConstraint.DownOnly);
        }
    }

    public function addFixedLoot(): Void {
        var rng2: Rand = this.rng;
        var var15: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var15;
        if (((Std.int(var15) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
            super.createNode("Combat", null, 6, null).branchBetween("powerShopBranchEntrance", "powerShop", null, null);
        }
        this.addChainAltar();
    }

    public function addChainAltar(): Void {
        var parentNode: RoomNode = this.getAvailableUndergroundNode();
        var altarNode: RoomNode = super.createNode("MultiTreasure", null, 1, null);
        super.createRunicZDoor(null, altarNode, 4, null, null, null, null).branchTo(parentNode, null);
    }

    public function addCursedChest(towerNodes: Array<RoomNode>): Void {
        for (node in super.createCursedChestNodes(0.1)) {
            node.group = 1;
            var towerNode: RoomNode;
            towerNode = this.rng.arraySplice((cast towerNodes : Array<Dynamic>));
            if (towerNode != null) {
                node.branchTo(towerNode, null);
            }
        }
    }

    public function powerTowerMerchant(towerNodes: Array<RoomNode>): Void {
        var towerNode: RoomNode = this.rng.arraySplice((cast towerNodes : Array<Dynamic>));
        var powerShop: RoomNode = super.createNode("Shop", null, null, "powerShop").branchTo(towerNode, null);
        var node: RoomNode = powerShop;
        powerShop.addGenData({ forcedMerchantType: MerchantType.Actives });
        super.createNode("Teleport", null, null, null).addAfter(powerShop, null);
        node = super.createNode("Combat", null, null, null).addBefore(powerShop, null);
        node = super.createNode("Combat", null, null, null).addBefore(node, null);
        node = super.createNode("Teleport", null, null, "powerShopBranchEntrance").addBefore(node, null);
        node.setConstraint(LinkConstraint.RightOnly);
    }

    public function weaponTowerMerchant(towerNodes: Array<RoomNode>): Void {
        var towerNode: RoomNode = this.rng.arraySplice((cast towerNodes : Array<Dynamic>));
        var node: RoomNode = super.createNode("WallJumpGate", null, null, null).branchTo(towerNode, null);
        super.createNode("Teleport", null, null, null).addBefore(node, null);
        var shop: RoomNode = super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Weapons }).addAfter(node, null);
        super.createNode("Teleport", null, null, "wallJumpGateShopTp").addAfter(shop, null);
    }

    public function powerBuildingMerchant(secondPlateauNodes: Array<RoomNode>): Void {
        var building: RoomNode = this.rng.arraySplice((cast secondPlateauNodes : Array<Dynamic>));
        var node: RoomNode = super.createNode("Combat", null, 115, null).branchTo(building, null).setConstraint(LinkConstraint.DownOnly);
        var merchant: RoomNode = super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Actives });
        var door: RoomNode = super.createRunicZDoor(null, merchant, 2, null, null, null, null).addAfter(node, null);
        super.createNode("Teleport", null, null, null).addAfter(door, null);
    }

    public function gardenTreasure(firstPlateauNodes: Array<RoomNode>): Void {
        var node: RoomNode = this.rng.arrayPick((cast firstPlateauNodes : Array<Dynamic>));
        var treasure: RoomNode = super.createNode("Treasure", null, null, null);
        super.createRunicZDoor(114, treasure, 3, null, null, null, null).addFlag(RoomFlag.Outside).addAfter(node, null);
    }

    public function buildingTreasure(secondPlateauNodes: Array<RoomNode>): Void {
        var treasureBranchNode: RoomNode = this.rng.arraySplice((cast secondPlateauNodes : Array<Dynamic>));
        var node: RoomNode = super.createNode("Combat", null, 115, null).branchTo(treasureBranchNode, null).setConstraint(LinkConstraint.DownOnly);
        super.createNode("Treasure", null, null, null).addAfter(node, null);
    }

    public function getAvailableUndergroundNode(prioritizeFarthest: Bool = false, getBest: Bool = false): RoomNode {
        var var5: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var17 in super.listBetween("towerTop", "exit", null)) {
            if (var17.rType == "Combat") {
                var5.push(var17);
            }
        }
        var secondPlateauNodes: Array<RoomNode> = var5;
        var undergroundNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (node in secondPlateauNodes) {
            for (child in node.children) {
                if (child.parentLinkConstraint == LinkConstraint.DownOnly && child.children.length < 2) {
                    undergroundNodes.push(child);
                }
            }
        }
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast undergroundNodes : Array<Dynamic>));
        var distanceScoreMul: Int = -1;
        if (prioritizeFarthest) {
            distanceScoreMul = 1;
        }
        var dhElementsCount: Int = dh.elementsCount;
        for (var60 in 0...dhElementsCount) {
            if (!dh.all[var60].out) {
                var item2: RoomNode;
                item2 = dh.all[var60].item;
                var var73: tool.DecisionHelper.DecisionElement<Dynamic>;
                var73 = dh.all[var60];
                var73.score += distanceScoreMul * item2.spawnDistance - 2 * item2.children.length;
            }
        }
        if (getBest) {
            return dh.getBest();
        }
        var rngRange: ((Float, Float, Null<Bool>) -> Float) = this.rng.range;
        var var36: ((Float, Float, ?Null<Bool>) -> Float) = (rngRange == null ? null : (a0, a1, ?a2) -> rngRange(a0, a1, a2));
        return dh.getScoredRandom(var36);
    }

    public override function buildEliteRooms(): Void {
        if (!super.shouldBuildEliteRoom(this.rng)) {
            return;
        }
        var firstPlateauNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var15 in super.listBetween("bridge", "towerBase", null)) {
            if (var15.rType == "Combat") {
                firstPlateauNodes.push(var15);
            }
        }
        var n: RoomNode = this.rng.arrayPick((cast firstPlateauNodes : Array<Dynamic>));
        if (n != null) {
            super.createNode("EliteJail", null, 114, null).addFlag(RoomFlag.Outside).addBefore(n, null);
        }
    }

    public function buildGardenLoreRooms(): Void {
        var towerTop: RoomNode = super.getId("towerTop");
        super.createNode(null, "PGTowerTopLore", null, "towerTopLore").addFlag(RoomFlag.Outside).branchTo(towerTop, null).setConstraint(LinkConstraint.LeftOnly);
        var towerBase: RoomNode = super.getId("towerBase");
        if (this.user != null && (this.user.story.getNpcProgress(NpcId.AlucardNpc) == 0 || !this.user.itemMeta.hasRevealedItem("AlucardShield"))) {
            super.createNode(null, "AlucardIntroRoom", null, "alucardIntroRoom").branchTo(towerBase, null);
        }
        if (this.user != null && (!this.user.itemMeta.hasRevealedItem("SpawnCat") || !this.user.itemMeta.hasRevealedItem("Maria"))) {
            var parentNode: RoomNode = this.getAvailableUndergroundNode();
            super.createNode(null, "MariaRoom", null, null).branchTo(parentNode, null);
        }
    }

    public override function finalize(): Void {
        super.finalize();
        if (this.user != null && this.user.story.getNpcProgress(NpcId.AlucardNpc) == 0) {
            super.getId("alucardIntroRoom").npcs.push(NpcId.AlucardNpc);
        }
    }

    public override function addTeleports(): Void {
    }
}
