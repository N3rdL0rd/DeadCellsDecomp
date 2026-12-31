// This file has been completely decompiled.
package level.struct;

import level.RoomNode;
import libs.Rand;
import steam.Api;

class SewerShort extends level.LevelStruct {
    public var exits: Array<RoomNode>;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        this.exits = ([] : Array<RoomNode>);
        var createNode: RoomNode = super.createNode(null, "SewerShortEntrance", null, "start");
        var createCross: RoomNode = super.createCross("exitCross");
        createCross.set_parent(createNode);
        super.createExit("T_Roof", null, null, "eRoof").addToList(cast this.exits, null).set_parent(createCross);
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
            tool.DLC.installMaskCacheDirty = false;
        }
        var purple: tool.DLCId = tool.DLCId.Purple;
        switch (purple) {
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
        if (installMaskCacheDirty && cast(story.getNpcProgress(NpcId.AlucardNpc), Int) >= 2) {
            super.createExit("T_DookuCastle", null, null, null).branchBetween("exitCross", "gDepths", null, null).addToList(cast this.exits, null);
        }
        return this.nodes.get("start");
    }

    public override function buildEssentialLoreRooms(): Void {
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
            tool.DLC.installMaskCacheDirty = false;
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
        if (installMaskCacheDirty && this.user.story.getNpcProgress(NpcId.Fisherfish) == 1) {
            var rooms = (cast (cast (Data.loreRoom.all)) : Array<Rows.LoreRoomRow>);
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
        for (exit2 in this.exits) {
            exitIds.push(exit2.uid);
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
            for (item in this.all) {
                if (item.isParentOf(exit, null) && item.spawnDistance > 2) {
                    rooms.push(item);
                }
            }
            var n: RoomNode = super.createNode(null, "TeleportGateKey", null, null).branchBetween((this.rng.arrayPick((cast rooms : Array<Dynamic>)) : RoomNode).uid, "eRoof", null, null).addNpc(NpcId.SewerCreature);
        }
        rooms = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.spawnDistance > 2 && item2.parent != null) {
                rooms.push(item2);
            }
        }
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 1, null, null, 21, rooms);
    }

    public override function addTeleports(): Void {
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch()) {
                roomNodes.push(item);
            }
        }
        var rooms: Array<RoomNode> = roomNodes;
        for (e in rooms) {
            if (e.rType == "Corridor" && e.children.length > 1 && e.calcTypeDistance("Teleport", true) > 1) {
                e.rType = "Teleport";
            }
        }
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (room in rooms) {
            if (room.rType == "CellTreasure") {
                roomNodes2.push(room);
            }
        }
        for (r in roomNodes2) {
            super.createTeleportAfter(r, null);
        }
        var compare = (a: RoomNode, b: RoomNode) -> Reflect.compare(a.spawnDistance, b.spawnDistance);
        rooms.sort(compare);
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
