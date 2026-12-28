// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import level.ZDoorContentClue;
import libs.Rand;
import libs.misc.Lib;
import steam.Api;

class StiltVillage extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "SVEntrance", null, "start");
        var createNode3: RoomNode = super.createNode(null, "SVMidGate", null, "mid");
        createNode3.set_parent(createNode2);
        super.createExit("T_ClockTower", "SVEnd", null, "end").set_parent(createNode3);
        var pos: Array<RoomNode> = [super.getId("mid"), super.getId("end")];
        Lib.shuffleArray((cast pos : Array<Dynamic>), this.rng.random);
        this.createLargeBuildingBefore(this.rng.arraySplice((cast pos : Array<Dynamic>)), 1, super.createNode("Combat", null, 31, null));
        this.createLargeBuildingBefore(this.rng.arraySplice((cast pos : Array<Dynamic>)), 0, super.createNode("Treasure", null, 31, null));
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var84 in this.all) {
            if (var84.group == 28 || var84.uid == "end") {
                targets.push(var84);
            }
        }
        super.createNode("Combat", null, 27, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        var var23: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var110 in this.all) {
            if (var110.rType == "Combat" && (var110.group == 28 || var110.group == 29 || var110.group == 30 || var110.group == 31 || var110.group == 27)) {
                var23.push(var110);
            }
        }
        var allZDoors: Array<RoomNode> = var23;
        var mid: RoomNode = super.getId("mid");
        var before: Array<RoomNode> = ([] : Array<RoomNode>);
        var beforeSource: Array<RoomNode> = var23;
        for (var133 in beforeSource) {
            if (mid.spawnDistance >= var133.spawnDistance) {
                before.push(var133);
            }
        }
        var r: RoomNode = this.rng.arrayPick((cast before : Array<Dynamic>));
        allZDoors.remove(r);
        this.addBuildingContent(r, 1, super.createNode(null, "SVInteriorKey1", null, null), ZDoorContentClue.CKey);
        var after: Array<RoomNode> = ([] : Array<RoomNode>);
        var afterSource: Array<RoomNode> = allZDoors;
        for (var154 in afterSource) {
            if (mid.spawnDistance < var154.spawnDistance) {
                after.push(var154);
            }
        }
        var r2: RoomNode = this.rng.arraySplice((cast after : Array<Dynamic>));
        allZDoors.remove(r2);
        this.addBuildingContent(r2, 1, super.createNode(null, "SVInteriorKey2", null, null), ZDoorContentClue.CKey);
        var r3: RoomNode = this.rng.arraySplice((cast after : Array<Dynamic>));
        allZDoors.remove(r3);
        var n: RoomNode = super.createNode("TeleportGate", null, 32, null);
        super.createExit("T_Crypt", "SVInteriorExit", null, null).set_parent(n);
        this.addBuildingContent(r3, 0, n, ZDoorContentClue.CExit);
        var userStory: tool.StoryManager = this.user.story;
        var var190: Null<Int> = (userStory.counters.exists("cliffUnlocked") ? userStory.counters.get("cliffUnlocked") : 0);
        if (var190 == 1) {
            n = super.createCross(null).addBefore(n, null);
            var cliffExit: RoomNode = super.createNode(null, "SVInteriorKeyDoor", null, null);
            cliffExit.set_parent(n);
            var createExit2: RoomNode = super.createExit("T_Cliff", null, null, null);
            createExit2.set_parent(cliffExit);
            super.createNode("EntranceTeleport", null, null, null).set_parent(createExit2);
        }
        this.addBuildingContent(this.rng.arraySplice((cast allZDoors : Array<Dynamic>)), 2, super.createNode("MultiTreasure", null, null, null), ZDoorContentClue.CTreasure);
        this.addBuildingContent(this.rng.arraySplice((cast allZDoors : Array<Dynamic>)), 0, super.createNode("Shop", null, null, null), ZDoorContentClue.CShop);
        this.addBuildingContent(this.rng.arraySplice((cast allZDoors : Array<Dynamic>)), 0, super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Heals }), ZDoorContentClue.CShop);
        for (node in super.createCursedChestNodes(0.1)) {
            var zRoom: RoomNode;
            zRoom = this.rng.arraySplice((cast allZDoors : Array<Dynamic>));
            if (zRoom != null) {
                this.addBuildingContent(zRoom, 1, node, ZDoorContentClue.CCursed);
            }
        }
        return this.nodes.get("start");
    }

    public function createLargeBuildingBefore(tr: RoomNode, innerWid: Int, topContent: RoomNode): Void {
        var parts: Array<RoomNode> = ([] : Array<RoomNode>);
        super.createNode("Combat", null, 28, null).addBefore(tr, null).addToList(parts, null);
        var i: Int = 0;
        while (i < innerWid) {
            i++;
            super.createNode("Combat", null, 30, null).addBefore(tr, null).addToList(parts, null);
        }
        super.createNode("Combat", null, 29, null).addBefore(tr, null).addToList(parts, null);
        if (topContent != null) {
            topContent.setConstraint(LinkConstraint.UpOnly).branchTo(this.rng.arraySplice((cast parts : Array<Dynamic>)), null);
        }
        super.createNode("Teleport", null, 31, null).setConstraint(LinkConstraint.UpOnly).branchTo(this.rng.arraySplice((cast parts : Array<Dynamic>)), null);
        if (parts.length >= 2) {
            super.createNode("Teleport", null, 31, null).setConstraint(LinkConstraint.UpOnly).branchTo(this.rng.arraySplice((cast parts : Array<Dynamic>)), null);
        }
    }

    public override function buildSecondaryRooms(): Void {
        var structure = this;
        var targets: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var11 in this.all) {
            if (!var11.isInZBranch() && var11.parent != null && (var11.group == 28 || var11.group == 27 || var11 == structure.getId("end"))) {
                targets.push(var11);
            }
        }
        super.createRunicZDoor(27, super.createNode("Treasure", null, null, null), 1, null, null, null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
    }

    public function addBuildingContent(bn: RoomNode, combatRooms: Int, content: RoomNode, clue: ZDoorContentClue): Void {
        var contents: Array<RoomNode> = [content];
        var n: RoomNode = content;
        while (n.children.length > 0) {
            var nChildren: Array<RoomNode> = cast n.children;
            var var12: RoomNode = n.children[0];
            n = var12;
            contents.push(n);
        }
        var goingUp: Bool;
        if (bn.group != 27) {
            var rng2: Rand = this.rng;
            var var38: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var38;
            goingUp = ((Std.int(var38) & 1073741823) : Int) % 100 < 50;
        } else {
            goingUp = false;
        }
        if (content != null) {
            if (contents[contents.length - 1].rType == "Exit") {
                goingUp = false;
            }
        }
        var var21: Null<Int> = (goingUp ? 34 : 33);
        n = super.createNode("Corridor", null, var21, null);
        n.addGenData({ specificBiome: "StiltVillageInt" });
        bn.addZChild(n, clue);
        while (combatRooms > 0) {
            var createNode2: RoomNode = super.createNode("Combat", null, 32, null);
            createNode2.set_parent(n);
            n = createNode2;
            combatRooms--;
        }
        if (content != null) {
            content.set_parent(n);
            while (n.children.length > 0) {
                var nChildren2: Array<RoomNode>;
                nChildren2 = cast n.children;
                n = n.children[0];
            }
        }
        if (n.countParents() > 2) {
            var n1: RoomNode = super.createNode("EntranceTeleport", null, null, null);
            n1.set_parent(n);
        }
    }

    public override function addTeleports(): Void {
        var structure = this;
        super.createNode(null, "SVTeleportSkyBridge", null, null).addBefore(super.getId("mid"), null);
        var exit: RoomNode = super.getId("end");
        var var9: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var26 in this.all) {
            if (!var26.isInZBranch() && var26.parent != structure.getId("start") && (var26.group == 27 && var26.rType == "Combat" || var26.group == 28 || var26.rType == "Exit")) {
                var9.push(var26);
            }
        }
        var groundRooms: Array<RoomNode> = var9;
        for (r in groundRooms) {
            super.createNode("Teleport", null, 27, null).addBefore(r, null);
        }
    }

    public override function getOutsideLoreRoomSpot(): RoomNode {
        var all: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var8 in this.all) {
            if (var8.parent != null && !var8.isInZBranch() && var8.group != 30 && var8.group != 31 && var8.group != 29 && (var8.forcedTemplate == null || var8.forcedTemplate.id != "SVMidGate") && (var8.forcedTemplate == null || var8.forcedTemplate.id != "SVTeleportSkyBridge")) {
                all.push(var8);
            }
        }
        return this.rng.arrayPick((cast all : Array<Dynamic>));
    }

    public override function getInsideLoreRoomSpot(): RoomNode {
        var rng2: Rand = this.rng;
        var var2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var9 in this.all) {
            if (var9.parent != null && !var9.isZRoot && var9.isInZBranch() && !var9.hasParentMetaGate(false)) {
                var2.push(var9);
            }
        }
        return rng2.arrayPick((cast var2 : Array<Dynamic>));
    }

    public override function finalize(): Void {
        super.finalize();
        for (r in this.all) {
            if (!r.isInZBranch()) {
                r.addFlag(RoomFlag.Outside);
            }
        }
    }

    public override function buildEssentialLoreRooms(): Void {
        var var73: Null<Int>;
        var var76: Bool;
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
            tool.DLC.installMaskCacheDirty = var2;
        }
        var var36: tool.DLCId = tool.DLCId.TheQueenAndTheSea;
        switch (var36) {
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
        if (var2 && cast(this.user.story.getNpcProgress(NpcId.Fisherfish), Int) >= 2) {
            var userStory: tool.StoryManager = this.user.story;
            if (userStory.counters.exists("seenStaphyCine")) {
                var73 = userStory.counters.get("seenStaphyCine");
            } else {
                var73 = 0;
            }
            var76 = var73 != 1;
        } else {
            var76 = false;
        }
        if (var76) {
            var all: Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }> = cast Data.loreRoom.all;
            var i: Int = 0;
            while (i < all.length) {
                var r = all[i++];
                if (r.room == "StilltStaphy") {
                    this.addLoreRoom(r, null);
                }
            }
        }
    }

    public override function buildLoreRooms(): Void {
        this.buildEssentialLoreRooms();
        super.buildLoreRooms();
    }

    public override function addLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }, overrideStructMode: Null<Int>): Void {
        var var11: RoomNode;
        var target: RoomNode;
        var structMode: Null<Int>;
        var group2: Int = (lore : Data.LoreRoom).room.group;
        switch (group2) {
            case 52:
                var11 = this.getInsideLoreRoomSpot();
                target = var11;
            case 53:
                var11 = this.getOutsideLoreRoomSpot();
                target = var11;
            default:
                throw 'Unsupported loreRoom group ${(lore : Data.LoreRoom).room.group} for ${lore.room}';
        }
        if (var11 == null) {
            throw 'No target for lore room ${lore.room} in ${this.lInfos.id}';
        }
        if (overrideStructMode == null) {
            structMode = lore.structMode;
        } else {
            structMode = overrideStructMode;
        }
        var isOut: Bool = (lore : Data.LoreRoom).room.group == 53;
        var lr: RoomNode = super.createNode(null, lore.room, null, null);
        if (structMode == 2 && isOut) {
            var entrance: RoomNode = super.createNode(null, "SVLoreHouse", null, null).addFlag(RoomFlag.Outside).addBefore(target, null);
            var exit: RoomNode = super.createNode("GenericZDoor", null, null, null);
            lr.set_parent(exit);
            entrance.addZChild(exit, null);
        } else {
            super.addLoreRoom(lore, overrideStructMode);
        }
    }
}
