// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;
import libs.misc.Lib;
class Crypt extends level.LevelStruct {
    public var branches: Array<String>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode("Entrance", null, 44, "start");
        super.createExit("T_TopClockTower", null, null, "exit").set_parent(createNode2);
        var userStory: tool.StoryManager = this.user.story;
        var var50: Null<Int>;
        if (userStory.counters.exists("giantKilled")) {
            var50 = userStory.counters.get("giantKilled");
        } else {
            var50 = 0;
        }
        if (var50 == 1) {
            var id: RoomNode = super.getId("exit");
            super.createRunicZDoor(null, super.createExit("T_Giant", null, null, null), 2, null, 0, null, null).set_parent(id);
        }
        super.getId("start").npcs.push(NpcId.CryptDemon);
        this.branches = ["exit"];
        super.createNode("MultiTreasure", null, null, null).branchBetween("start", "exit", null, null).addToList(null, cast this.branches);
        var shopTypes: Array<MerchantType> = [MerchantType.Weapons, MerchantType.Actives];
        super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast shopTypes : Array<Dynamic>)) }).branchBetween("start", this.branches, null, null).addToList(null, cast this.branches);
        var branchBetween2: RoomNode = super.createNode("WallJumpGate", null, null, null).branchBetween("start", "exit", null, null);
        super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: this.rng.arraySplice((cast shopTypes : Array<Dynamic>)) }).set_parent(branchBetween2);
        var exit: RoomNode = super.getId("exit");
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.all : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var32 in 0...dhElementsCount) {
            var var149: Bool;
            if (!dh.all[var32].out) {
                var item2: RoomNode;
                item2 = dh.all[var32].item;
                var149 = item2.isInZBranch() || item2.parent == null || item2.children.length == 0 || !item2.isParentOf(exit, null);
            } else {
                var149 = false;
            }
            if (var149) {
                dh.all[var32].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var158 in 0...dhElementsCount2) {
            if (!dh.all[var158].out) {
                var var167: tool.DecisionHelper.DecisionElement;
                var167 = dh.all[var158];
                var167.score += (dh.all[var158].item : RoomNode).calcDistanceCond((var0) -> var0.rType == "Entrance" || var0.rType == "Exit" || var0.rType == "Special", true);
            }
        }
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
        if (num <= 0) {
            return ([] : Array<RoomNode>);
        }
        var out: Array<RoomNode> = ([] : Array<RoomNode>);
        var targets: Array<RoomNode> = super.listBetween(start, ends, minSpawnDist);
        var var18: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var21 in targets) {
            if (var21 != super.getId("midDoor")) {
                var18.push(var21);
            }
        }
        targets = var18;
        Lib.shuffleArray((cast targets : Array<Dynamic>), this.rng.random);
        for (i in 0...num) {
            out.push(super.createNode(type, templateId, group, null).addBefore(targets[i % (targets.length : Int)], null));
        }
        return out;
    }

    public override function buildSecondaryRooms(): Void {
        var exit: RoomNode = super.getId("exit");
        var rng2: Rand = this.rng;
        var var42: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var42;
        if (((Std.int(var42) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            this.addRoomsForCrypt("Combat", null, 9, 1, "start", this.branches, null);
        } else {
            this.addRoomsForCrypt("Combat", null, 8, 1, "start", this.branches, null);
        }
        this.addRoomsForCrypt("Trap_2", null, 13, 2, "start", this.branches, null);
        super.createNode("Combat", null, null, null).addBefore(null, "key1");
        super.createNode("Combat", null, null, null).addBefore(null, "key2");
        var branchRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var88 in this.all) {
            if (!var88.isInZBranch() && var88 != exit && !var88.isParentOf(exit, null)) {
                branchRooms.push(var88);
            }
        }
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branchRooms : Array<Dynamic>)), null);
        this.addRoomsForCrypt("Combat", null, 44, 2, "start", "exit", null);
        this.addRoomsForCrypt("Combat", null, 11, 1, "start", "exit", null);
        var rng4: Rand = this.rng;
        var var122: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var122;
        if (((Std.int(var122) & 1073741823) : Int) % 10007 / 10007.0 < 0.33) {
            this.addRoomsForCrypt("Combat", null, 12, 1, "start", "exit", null);
        }
        var rng3: Rand = this.rng;
        var var144: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var144;
        if (((Std.int(var144) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
            this.addRoomsForCrypt("Combat", null, 11, 1, "start", "exit", null);
        }
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var168 in this.all) {
            if (!var168.isInZBranch() && var168.spawnDistance > 2 && var168.parent != null) {
                rooms.push(var168);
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
            for (var226 in this.all) {
                if (!var226.isInZBranch() && var226.parent != null && var226.spawnDistance >= 4) {
                    sRooms.push(var226);
                }
            }
            var sn: RoomNode = super.createNode(null, "RoseKeyConverter", null, null).addBefore(this.rng.arrayPick((cast sRooms : Array<Dynamic>)), null);
        }
    }

    public override function addTeleports(): Void {
        var var3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var11 in this.all) {
            if (!var11.isInZBranch() && var11.children.length == 0) {
                var3.push(var11);
            }
        }
        var r: RoomNode = null;
        for (r_it in var3) {
            r = r_it;
            if (r.calcTypeDistance("Teleport", false) > 1) {
                super.createTeleportBefore(r, null);
            }
        }
        var var37: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var42 in this.all) {
            if (!var42.isInZBranch() && var42.rType == "Corridor") {
                var37.push(var42);
            }
        }
        var r: RoomNode = null;
        for (r_it in var37) {
            r = r_it;
            if (r.calcTypeDistance("Teleport", false) > 1) {
                r.rType = "Teleport";
            }
        }
        var var61: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var66 in this.all) {
            if (!var66.isInZBranch() && var66.parent != null) {
                var61.push(var66);
            }
        }
        var rooms: Array<RoomNode> = var61;
        var var19: ((Dynamic, Dynamic) -> Int);
        if (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null) {
            var19 = null;
        } else {
            var19 = (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance);
        }
        rooms.sort(var19);
        for (r in rooms) {
            if (r.calcTypeDistance("Teleport", true) <= 2) {
                continue;
            }
            super.createTeleportBefore(r, null);
        }
    }

    public override function finalize(): Void {
        super.finalize();
        var var2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isInZBranch() && var10.parent != null && var10.children.length > 0 && var10.rType != "TimedDoor" && !var10.hasParentType("TimedDoor")) {
                var2.push(var10);
            }
        }
        var rooms: Array<RoomNode> = var2;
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
            var cross: RoomNode;
            if (exit.parent.children.length == 1 && (exit.parent.rType == "Corridor" || exit.parent.rType == "Teleport")) {
                cross = exit.parent;
            } else {
                cross = super.createNode("Corridor", null, null, null).addBefore(exit, null);
            }
            var n: RoomNode = super.createNode(null, "CryptBoss", null, null);
            n.set_parent(cross);
            super.createTeleportAfter(n, null);
        }
    }
}
