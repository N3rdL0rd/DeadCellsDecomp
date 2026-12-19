// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;

class Shipwreck extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode("Entrance", null, null, "start");
        var createNode3: RoomNode = super.createNode("Corridor", null, 102, null);
        createNode3.set_parent(createNode2);
        var createNode4: RoomNode = super.createNode("Corridor", null, 102, null);
        createNode4.set_parent(createNode3);
        super.createExit("T_Lighthouse", null, null, "mainExit").set_parent(createNode4);
        super.addRooms("Combat", null, 101, 6, "start", "mainExit", null);
        var node: RoomNode = super.createNode("Treasure", null, null, "mainTreasure1").branchBetween("start", "mainExit", 3, "cross1");
        node = super.createNode("Treasure", null, null, "mainTreasure2").branchBetween("start", "mainExit", 3, "cross2");
        super.createNode("Shop", null, null, "shop1").addGenData({ forcedMerchantType: MerchantType.Weapons }).branchBetween("start", (["mainExit", "mainTreasure1", "mainTreasure2"] : Array<String>), null, "cross3");
        super.createNode("Shop", null, null, "shop2").addGenData({ forcedMerchantType: MerchantType.Actives }).branchBetween("start", (["mainExit", "mainTreasure1", "mainTreasure2"] : Array<String>), null, "cross4");
        if (!this.user.itemMeta.hasUnlockedItem("Trident")) {
            if (Std.random(2) == 1) {
                super.createNode(null, "SW_TridentKey", null, "tridentKey").addBetween("start", "mainExit", 3);
            } else {
                super.createNode(null, "SW_TridentKey", null, "tridentKey").branchBetween("start", "mainExit", 3, null);
            }
        }
        return this.nodes.get("start");
    }

    public override function createCross(id: String): RoomNode {
        return super.createNode("Corridor", null, 101, id);
    }

    public override function buildSecondaryRooms(): Void {
        super.addRooms("Combat", null, 101, 2, "cross1", "mainTreasure1", null);
        super.addRooms("Combat", null, 101, 2, "cross2", "mainTreasure2", null);
        super.addRooms("Corridor", null, 101, 1, "cross1", "mainTreasure1", null);
        super.addRooms("Corridor", null, 101, 1, "cross2", "mainTreasure2", null);
        super.addRooms("Combat", null, 101, 2, "cross3", "shop1", null);
        super.addRooms("Combat", null, 101, 2, "cross4", "shop2", null);
        super.createNode("BreakableGroundGate", null, null, null).addBefore(null, "mainTreasure1");
        super.createNode("WallJumpGate", null, null, null).addBefore(null, "mainTreasure2");
        super.createNode("Teleport", null, 101, null).addAfter(null, "start");
        super.createNode("Corridor", null, 101, null).addAfter(null, "start");
        super.createNode(null, "SW_Intro", null, null).addAfter(null, "start");
        super.createNode(null, "SW_Diorama", null, null).addAfter(null, "start");
        super.createNode("Teleport", null, 101, null).addBefore(null, "mainExit");
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var132 in this.all) {
            if (!var132.isInZBranch() && var132.spawnDistance > 2 && var132.parent != null) {
                rooms.push(var132);
            }
        }
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 2, null, 0, null, rooms);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 3, null, 1, null, rooms);
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 4, null, 1, null, rooms);
    }

    public override function addTeleports(): Void {
        super.addTeleports();
        var var2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (var10.parent != null && var10.children.length > 0 && !var10.isInZBranch() && var10.calcTypeDistance("Teleport", true) > 1) {
                var2.push(var10);
            }
        }
        var targets: Array<RoomNode> = var2;
        for (r in targets) {
            var rChildren: Array<RoomNode>;
            rChildren = cast r.children;
            if (r.children[0].rType == "Combat") {
                super.createTeleportAfter(r, null);
            } else {
                if (r.parent.rType == "Combat") {
                    super.createTeleportBefore(r, null);
                }
            }
        }
    }

    public override function canGenerateThisLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }): Bool {
        if (lore.room == "ShipwreckTridentRoom") {
            if (super.canGenerateThisLoreRoom(lore)) {
                return !this.user.itemMeta.hasUnlockedItem("Trident");
            }
            return false;
        }
        return super.canGenerateThisLoreRoom(lore);
    }

    public override function buildEssentialLoreRooms(): Void {
        var rooms: Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }> = cast (cast (Data.loreRoom.all));
        var i: Int = 0;
        while (i < rooms.length) {
            var r = rooms[i++];
            if (r.room == "ShipwreckTridentRoom" && this.canGenerateThisLoreRoom(r)) {
                super.addLoreRoom(r, null);
            }
        }
    }
}
