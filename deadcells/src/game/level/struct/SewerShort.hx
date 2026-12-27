// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;
import steam.Api;

class SewerShort extends level.LevelStruct {
    public var exits: Array<RoomNode>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.exits = ([] : Array<RoomNode>);
        var createNode2: RoomNode = super.createNode(null, "SewerShortEntrance", null, "start");
        var createCross2: RoomNode = super.createCross("exitCross");
        createCross2.set_parent(createNode2);
        super.createExit("T_Roof", null, null, "eRoof").addToList(cast this.exits, null).set_parent(createCross2);
        var id: RoomNode = super.getId("exitCross");
        super.createExit("T_SewerDepths", null, null, "eDepths").addToList(cast this.exits, null).set_parent(id);
        super.createNode("BreakableGroundGate", null, null, "gDepths").addBefore(null, "eDepths");
        super.createNode("Treasure", null, null, null).branchBetween("exitCross", (["gDepths", "eRoof"] : Array<String>), null, null);
        super.createNode("MultiTreasure", null, null, null).addBetween("start", "eRoof", 2);
        super.createNode("BuyableTreasure", null, null, null).branchOrAddBetween(this.rng, "exitCross", (["gDepths", "eRoof"] : Array<String>), 3);
        for (node in super.createCursedChestNodes(0.1)) {
            node.branchOrAddBetween(this.rng, "exitCross", (["gDepths", "eRoof"] : Array<String>), 3);
        }
        super.createNode("Shop", null, null, null).branchOrAddBetween(this.rng, "exitCross", (["gDepths", "eRoof"] : Array<String>), 2);
        var e: RoomNode = super.createExit("T_PrisonCorrupt", null, null, null).branchBetween("exitCross", "eRoof", null, null).addToList(cast this.exits, null);
        super.createNode("WallJumpGate", null, null, null).addBefore(e, null);
        var story: tool.StoryManager = pr.Game.ME.user.story;
        var var23: Bool = tool.DLC.installMaskCacheDirty;
        if (var23) {
            var var157: Int = 0;
            var var158: Int = 1;
            for (var29 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var29))) {
                    var157 = var157 | var158;
                }
                var158 = var158 << 1;
            }
            tool.DLC.installMask = var157;
            var23 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var171: tool.DLCId = tool.DLCId.Purple;
        switch (var171) {
            case RiseOfTheGiant:
                var23 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var23 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var23 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var23 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var23 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var23 && cast(story.getNpcProgress(NpcId.AlucardNpc), Int) >= 2) {
            super.createExit("T_DookuCastle", null, null, null).branchBetween("exitCross", "gDepths", null, null).addToList(cast this.exits, null);
        }
        return this.nodes.get("start");
    }

    public override function buildEssentialLoreRooms(): Void {
        var var2: Bool = tool.DLC.installMaskCacheDirty;
        if (var2) {
            var var4: Int = 0;
            var var5: Int = 1;
            for (var12 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var12))) {
                    var4 = var4 | var5;
                }
                var5 = var5 << 1;
            }
            tool.DLC.installMask = var4;
            var2 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var34: tool.DLCId = tool.DLCId.TheQueenAndTheSea;
        switch (var34) {
            case RiseOfTheGiant:
                var2 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var2 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var2 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var2 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var2 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var2 && this.user.story.getNpcProgress(NpcId.Fisherfish) == 1) {
            var rooms = (cast (cast (Data.loreRoom.all)) : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>);
            var i: Int = 0;
            while (i < rooms.length) {
                var r = rooms[i++];
                if (r.room == "SewersFisherman") {
                    super.addLoreRoom(r, null);
                }
            }
        }
    }

    public override function buildLoreRooms(): Void {
        this.buildEssentialLoreRooms();
        super.buildLoreRooms();
    }

    public override function buildSecondaryRooms(): Void {
        var exitIds: Array<String> = ([] : Array<String>);
        for (var10 in this.exits) {
            exitIds.push(var10.uid);
        }
        super.addRooms("Combat", null, 19, 2, "start", "exitCross", null);
        super.addRooms("Combat", null, 21, 1, "start", "exitCross", null);
        super.addRooms("Combat", null, 21, 2, "exitCross", exitIds, null);
        super.addRooms("Combat", null, 19, 1, "exitCross", exitIds, null);
        super.addRooms("Combat", null, 6, 1, "start", exitIds, null);
        super.addRooms("Combat", null, 7, 1, "start", exitIds, null);
        super.addRooms("Combat", null, 8, 1, "start", exitIds, null);
        super.addRooms("Combat", null, 11, 1, "start", "exitCross", null);
        var rooms: Array<RoomNode>;
        if (!this.user.itemMeta.hasPermanentItem("TeleportKey")) {
            var exit: RoomNode = super.getId("eRoof");
            rooms = ([] : Array<RoomNode>);
            for (var13 in this.all) {
                if (var13.isParentOf(exit, null) && var13.spawnDistance > 2) {
                    rooms.push(var13);
                }
            }
            var n: RoomNode = super.createNode(null, "TeleportGateKey", null, null).branchBetween((this.rng.arrayPick((cast rooms : Array<Dynamic>)) : RoomNode).uid, "eRoof", null, null).addNpc(NpcId.SewerCreature);
        }
        rooms = ([] : Array<RoomNode>);
        for (var126 in this.all) {
            if (!var126.isInZBranch() && var126.spawnDistance > 2 && var126.parent != null) {
                rooms.push(var126);
            }
        }
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 1, null, null, 21, rooms);
    }

    public override function addTeleports(): Void {
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isInZBranch()) {
                var1.push(var10);
            }
        }
        var rooms: Array<RoomNode> = var1;
        for (e in rooms) {
            if (e.rType == "Corridor" && e.children.length > 1 && e.calcTypeDistance("Teleport", true) > 1) {
                e.rType = "Teleport";
            }
        }
        var var41: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var44 in rooms) {
            if (var44.rType == "CellTreasure") {
                var41.push(var44);
            }
        }
        for (r in var41) {
            super.createTeleportAfter(r, null);
        }
        var var20 = (a: RoomNode, b: RoomNode) -> Reflect.compare(a.spawnDistance, b.spawnDistance);
        rooms.sort(var20);
        for (n in rooms) {
            if (n.parent == null || n.spawnDistance <= 1 || n.hasParentType("TimedDoor")) {
                continue;
            }
            if (n.calcTypeDistance("Teleport", true) > 2) {
                super.createNode("Teleport", null, null, null).addBefore(n, null);
            }
            if (n.rType == "Combat" && n.parent.rType != "Teleport") {
                super.createNode("Teleport", null, null, null).addBefore(n, null);
            }
        }
    }

    public override function allowLoreRoomBefore(r: RoomNode): Bool {
        if (super.allowLoreRoomBefore(r)) {
            return !r.hasParentMetaGate(false);
        }
        return false;
    }

    public override function finalize(): Void {
        super.finalize();
        var n: RoomNode;
        if (!this.user.itemMeta.hasPermanentItem("TeleportKey") && this.user.story.getNpcProgress(NpcId.SewerCreature) == 0) {
            n = super.createNode(null, "SewerCreature", null, "afterEntranceCreature").addAfter(null, "start");
            n.npcs.push(NpcId.SewerCreature);
        }
        n = super.createNode(null, "SewerCreature", null, "afterBattleCreature");
        n.npcs.push(NpcId.SewerCreature);
        n.addBetween("start", "eRoof", 5);
    }
}
