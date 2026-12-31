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
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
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
        for (item in this.all) {
            if (item.group == 28 || item.uid == "end") {
                targets.push(item);
            }
        }
        super.createNode("Combat", null, 27, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (item2.rType == "Combat" && (item2.group == 28 || item2.group == 29 || item2.group == 30 || item2.group == 31 || item2.group == 27)) {
                roomNodes.push(item2);
            }
        }
        var allZDoors: Array<RoomNode> = roomNodes;
        var mid: RoomNode = super.getId("mid");
        var before: Array<RoomNode> = ([] : Array<RoomNode>);
        var beforeSource: Array<RoomNode> = roomNodes;
        for (item3 in beforeSource) {
            if (mid.spawnDistance >= item3.spawnDistance) {
                before.push(item3);
            }
        }
        var r: RoomNode = this.rng.arrayPick((cast before : Array<Dynamic>));
        allZDoors.remove(r);
        this.addBuildingContent(r, 1, super.createNode(null, "SVInteriorKey1", null, null), ZDoorContentClue.CKey);
        var after: Array<RoomNode> = ([] : Array<RoomNode>);
        var afterSource: Array<RoomNode> = allZDoors;
        for (item4 in afterSource) {
            if (mid.spawnDistance < item4.spawnDistance) {
                after.push(item4);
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
        var counter: Null<Int> = (userStory.counters.exists("cliffUnlocked") ? userStory.counters.get("cliffUnlocked") : 0);
        if (counter == 1) {
            n = super.createCross(null).addBefore(n, null);
            var cliffExit: RoomNode = super.createNode(null, "SVInteriorKeyDoor", null, null);
            cliffExit.set_parent(n);
            var createExit: RoomNode = super.createExit("T_Cliff", null, null, null);
            createExit.set_parent(cliffExit);
            super.createNode("EntranceTeleport", null, null, null).set_parent(createExit);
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
        for (item in this.all) {
            if (!item.isInZBranch() && item.parent != null && (item.group == 28 || item.group == 27 || item == structure.getId("end"))) {
                targets.push(item);
            }
        }
        super.createRunicZDoor(27, super.createNode("Treasure", null, null, null), 1, null, null, null, null).addBefore(this.rng.arrayPick((cast targets : Array<Dynamic>)), null);
    }

    public function addBuildingContent(bn: RoomNode, combatRooms: Int, content: RoomNode, clue: ZDoorContentClue): Void {
        var contents: Array<RoomNode> = [content];
        var n: RoomNode = content;
        while (n.children.length > 0) {
            var nChildren: Array<RoomNode> = cast n.children;
            var children: RoomNode = n.children[0];
            n = children;
            contents.push(n);
        }
        var goingUp: Bool;
        if (bn.group != 27) {
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            goingUp = ((Std.int(seed) & 1073741823) : Int) % 100 < 50;
        } else {
            goingUp = false;
        }
        if (content != null) {
            if (contents[contents.length - 1].rType == "Exit") {
                goingUp = false;
            }
        }
        var n2: Null<Int> = (goingUp ? 34 : 33);
        n = super.createNode("Corridor", null, n2, null);
        n.addGenData({ specificBiome: "StiltVillageInt" });
        bn.addZChild(n, clue);
        while (combatRooms > 0) {
            var createNode: RoomNode = super.createNode("Combat", null, 32, null);
            createNode.set_parent(n);
            n = createNode;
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
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.parent != structure.getId("start") && (item.group == 27 && item.rType == "Combat" || item.group == 28 || item.rType == "Exit")) {
                roomNodes.push(item);
            }
        }
        var groundRooms: Array<RoomNode> = roomNodes;
        for (r in groundRooms) {
            super.createNode("Teleport", null, 27, null).addBefore(r, null);
        }
    }

    public override function getOutsideLoreRoomSpot(): RoomNode {
        var all: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.parent != null && !item.isInZBranch() && item.group != 30 && item.group != 31 && item.group != 29 && (item.forcedTemplate == null || item.forcedTemplate.id != "SVMidGate") && (item.forcedTemplate == null || item.forcedTemplate.id != "SVTeleportSkyBridge")) {
                all.push(item);
            }
        }
        return this.rng.arrayPick((cast all : Array<Dynamic>));
    }

    public override function getInsideLoreRoomSpot(): RoomNode {
        var rng: Rand = this.rng;
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.parent != null && !item.isZRoot && item.isInZBranch() && !item.hasParentMetaGate(false)) {
                roomNodes.push(item);
            }
        }
        return rng.arrayPick((cast roomNodes : Array<Dynamic>));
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
        var counter: Null<Int>;
        var flag: Bool;
        var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty) {
            var installMask: Int = 0;
            var n: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n;
                }
                n = n << 1;
            }
            tool.DLC.installMask = installMask;
            installMaskCacheDirty = false;
            tool.DLC.installMaskCacheDirty = installMaskCacheDirty;
        }
        var theQueenAndTheSea: tool.DLCId = tool.DLCId.TheQueenAndTheSea;
        switch (theQueenAndTheSea) {
            case RiseOfTheGiant:
                installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
            case Purple:
                installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
        }
        if (installMaskCacheDirty && cast(this.user.story.getNpcProgress(NpcId.Fisherfish), Int) >= 2) {
            var userStory: tool.StoryManager = this.user.story;
            if (userStory.counters.exists("seenStaphyCine")) {
                counter = userStory.counters.get("seenStaphyCine");
            } else {
                counter = 0;
            }
            flag = counter != 1;
        } else {
            flag = false;
        }
        if (flag) {
            var all: Array<Rows.LoreRoomRow> = cast Data.loreRoom.all;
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

    public override function addLoreRoom(lore: Rows.LoreRoomRow, overrideStructMode: Null<Int>): Void {
        var insideLoreRoomSpot: RoomNode;
        var target: RoomNode;
        var structMode: Null<Int>;
        var group: Int = (lore : Data.LoreRoom).room.group;
        switch (group) {
            case 52:
                insideLoreRoomSpot = this.getInsideLoreRoomSpot();
                target = insideLoreRoomSpot;
            case 53:
                insideLoreRoomSpot = this.getOutsideLoreRoomSpot();
                target = insideLoreRoomSpot;
            default:
                throw 'Unsupported loreRoom group ${(lore : Data.LoreRoom).room.group} for ${lore.room}';
        }
        if (insideLoreRoomSpot == null) {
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
