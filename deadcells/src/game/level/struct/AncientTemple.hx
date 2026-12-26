// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;

class AncientTemple extends level.LevelStruct {
    public var branches: Array<String>;
    public var mainCombats: Array<RoomNode>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        this.mainCombats = ([] : Array<RoomNode>);
        this.branches = ([] : Array<String>);
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "AncientEntrance", null, "start");
        var createNode3: RoomNode = super.createNode("AncientTempleSwitch", null, 49, "end");
        createNode3.set_parent(createNode2);
        createNode3.addToList(null, cast this.branches);
        var n: RoomNode = null;
        for (n_it in super.addRooms("Combat", null, 49, 1, "start", "end", null)) {
            n = n_it;
            this.mainCombats.push(n);
        }
        for (n in super.addRooms("Combat", null, null, 2, "start", "end", null)) {
            this.mainCombats.push(n);
        }
        var cryptExit: RoomNode = super.createNode("TeleportGate", null, null, null);
        super.createExit("T_Crypt", null, null, "eCrypt").set_parent(cryptExit);
        this.createExitBranch(cryptExit);
        this.createExitBranch(super.createExit("T_ClockTower", null, null, "eClock"));
        var userStory: tool.StoryManager = this.user.story;
        var var80: Null<Int> = (userStory.counters.exists("giantKilled") ? userStory.counters.get("giantKilled") : 0);
        if (var80 == 1) {
            var rng2: Rand = this.rng;
            var var86: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var86;
            var r: RoomNode = (((Std.int(var86) & 1073741823) : Int) % 2 == 0 ? super.getId("eCrypt") : super.getId("eClock"));
            super.createRunicZDoor(null, super.createExit("T_Cavern", null, null, null), 2, null, 0, null, null).set_parent(r);
        }
        super.createNode("Shop", null, null, "shop1").addGenData({ forcedMerchantType: MerchantType.Weapons }).branchOrAddBetween(this.rng, "start", "eCrypt", 2);
        super.createNode("Shop", null, null, "shop2").addGenData({ forcedMerchantType: MerchantType.Actives }).branchOrAddBetween(this.rng, "start", "eClock", 2);
        super.createNode("Treasure", null, 49, null).branchOrAddBetween(this.rng, "start", "eCrypt", 2);
        var node: RoomNode = null;
        for (node_it in super.createCursedChestNodes(1.0)) {
            node = node_it;
            node.branchOrAddBetween(this.rng, "start", "eClock", 2);
        }
        for (node in super.createCursedChestNodes(0.1)) {
            node.branchOrAddBetween(this.rng, "start", "eCrypt", 2);
        }
        return this.nodes.get("start");
    }

    public function createExitBranch(end: RoomNode): Void {
        var start: RoomNode = this.rng.arraySplice((cast this.mainCombats : Array<Dynamic>));
        var rng2: Rand = this.rng;
        var var26: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var26;
        if (((Std.int(var26) & 1073741823) : Int) % 100 < 60) {
            super.createNode(null, "AncientCells", null, null).set_parent(start);
        }
        start = super.createCross(null).addAfter(start, null);
        var interRoom: RoomNode = super.createNode(null, "InterRoom", null, "inter_" + end.uid);
        interRoom.set_parent(start);
        end.addAfter(interRoom, null);
        end.addToList(null, cast this.branches);
        super.addRooms("Combat", null, 50, 2, interRoom.uid, ([end.uid] : Array<String>), null);
    }

    public override function buildSecondaryRooms(): Void {
        if (!this.user.itemMeta.hasPermanentItem("WallJumpKey")) {
            super.createNode("MetaWallJumpKey", null, 49, null).addBefore(null, "end");
        }
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var28 in this.all) {
            if (!var28.isInZBranch() && var28.spawnDistance > 2 && var28.parent != null) {
                rooms.push(var28);
            }
        }
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 2, null, null, null, rooms);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 3, null, null, null, rooms);
    }

    public override function addTeleports(): Void {
        for (b in this.branches) {
            super.createTeleportAfter(super.getId(b), null);
        }
        super.createTeleportAfter(super.getId("start"), null);
        var var26: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var29 in this.all) {
            if (var29.rType == "ATInterRoom") {
                var26.push(var29);
            }
        }
        var r: RoomNode = null;
        for (r_it in var26) {
            r = r_it;
            super.createTeleportAfter(r, null);
        }
        var var43: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var48 in this.all) {
            if (!var48.isInZBranch() && var48.parent != null && var48.hasParentType("ATInterRoom")) {
                var43.push(var48);
            }
        }
        var targets: Array<RoomNode> = var43;
        var var18: ((Dynamic, Dynamic) -> Int) = (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null ? null : (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        targets.sort(var18);
        for (r in targets) {
            if (r.calcTypeDistance("Teleport", true) >= 3) {
                super.createTeleportBefore(r, null);
            }
        }
    }

    public override function buildEssentialLoreRooms(): Void {
        var rooms = (cast (cast (Data.loreRoom.all)) : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>);
        var i = 0;
        while (i < rooms.length) {
            var r = rooms[i++];
            var var18: Bool;
            if (r.room == "PortableDoorLore" && this.canGenerateThisLoreRoom(r)) {
                var rng2: Rand;
                rng2 = this.rng;
                var var24: Float;
                var24 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var24;
                var18 = ((Std.int(var24) & 1073741823) : Int) % 10007 / 10007.0 < 0.36;
            } else {
                var18 = false;
            }
            if (var18) {
                super.addLoreRoom(r, null);
            }
        }
    }

    public override function canGenerateThisLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }): Bool {
        return (lore.room != "PortableDoorLore" || pr.Game.ME == null || !pr.Game.ME.user.itemMeta.hasRevealedItem("PortableDoor")) && super.canGenerateThisLoreRoom(lore);
    }

    public override function finalize(): Void {
        super.finalize();
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (var10.parent != null && var10.children.length > 0 && var10.spawnDistance >= 3 && var10.rType == "Teleport" && var10.hasParentType("Teleport")) {
                targets.push(var10);
            }
        }
        var n: RoomNode = super.createNode(null, "AncientPit", null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        super.createTeleportBefore(n, null);
    }
}
