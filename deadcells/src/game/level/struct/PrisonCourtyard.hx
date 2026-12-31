// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;
import steam.Api;

class PrisonCourtyard extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "CEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createExit("T_Roof", "CEndExit", null, "eRoof").addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        var createNode: RoomNode = super.createNode(null, "CTeleportGate", null, null);
        createNode.set_parent(addFlag3);
        super.createExit("T_Ossuary", "COssuaryExit", null, "eOss").set_parent(createNode);
        super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Weapons }).branchBetween("start", "eRoof", null, null);
        super.createNode("Shop", null, null, "shop2").addGenData({ forcedMerchantType: MerchantType.Actives }).branchBetween("start", "eRoof", null, null);
        super.createNode("TeleportGate", null, null, null).addBefore(null, "shop2");
        super.createNode("MultiTreasure", null, 2, null).addFlag(RoomFlag.Outside).addBetween("start", "eRoof", 2);
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.3) {
            super.createNode("HealPotion", null, 35, null).addFlag(RoomFlag.Outside).addBetween("start", "eRoof", null);
        }
        for (node in super.createCursedChestNodes(0.1)) {
            node.group = 35;
            node.addFlag(RoomFlag.Outside).addBetween("start", "eRoof", null);
        }
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.2) {
            super.createNode("Treasure", null, null, null).branchBetween("start", "eRoof", null, null);
        }
        if (this.user.itemMeta.hasPermanentItem("LadderKey")) {
            super.createNode(null, "CLadderGateDone", null, "cliff").addFlag(RoomFlag.Outside).addBetween("start", "eRoof", 2);
        } else {
            super.createNode(null, "CLadderGate", null, "cliff").addFlag(RoomFlag.Outside).addBetween("start", "eRoof", 3).addZChild(super.createNode(null, "CLadderGateKey", null, null), null);
        }
        var e: RoomNode = super.createExit("T_PrisonDepths", null, null, null).branchBetween("cliff", "eRoof", null, null);
        super.createNode("WallJumpGate", null, null, null).addBefore(e, null);
        var userStory: tool.StoryManager = this.user.story;
        var counter: Null<Int> = (userStory.counters.exists("greenhouseReached") ? userStory.counters.get("greenhouseReached") : 0);
        var hasFlag: Bool = counter == 1;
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
        var badSeed: tool.DLCId = tool.DLCId.BadSeed;
        switch (badSeed) {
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
        if (installMaskCacheDirty && hasFlag) {
            var f: RoomNode = super.createExit("T_Swamp", null, null, null).branchBetween("cliff", "eRoof", null, null);
            super.createNode("TeleportGate", null, null, null).addBefore(f, null);
        }
        var exit: RoomNode = super.getId("eRoof");
        var undergrounds: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item != exit && !item.isInZBranch() && !item.isParentOf(exit, null) && !item.hasParent(exit, null)) {
                undergrounds.push(item);
            }
        }
        super.createRunicZDoor(null, super.createNode("Shop", null, null, null), 1, null, null, null, undergrounds);
        super.createRunicZDoor(null, super.createNode("CellTreasure", null, null, null), 2, null, null, null, undergrounds);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 3, null, null, null, undergrounds);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 4, null, null, null, undergrounds);
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        var exit: RoomNode = super.getId("eRoof");
        var mains: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.parent != null && item != exit && !item.isInZBranch() && item.isParentOf(exit, null) && item.children.length > 1) {
                mains.push(item);
            }
        }
        var mainsCopy: Array<RoomNode> = cast mains.copy();
        if (mainsCopy.length == 0) {
            mainsCopy = cast mains.copy();
        }
        super.createNode("Combat", null, 35, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast mainsCopy : Array<Dynamic>)), null);
        if (mainsCopy.length == 0) {
            mainsCopy = cast mains.copy();
        }
        super.createNode("Combat", null, 35, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast mainsCopy : Array<Dynamic>)), null);
        if (mainsCopy.length == 0) {
            mainsCopy = cast mains.copy();
        }
        super.createNode("Combat", null, 35, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast mainsCopy : Array<Dynamic>)), null);
        if (mainsCopy.length == 0) {
            mainsCopy = cast mains.copy();
        }
        super.createNode("Combat", null, 35, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast mainsCopy : Array<Dynamic>)), null);
        super.createNode("Combat", null, 35, null).addFlag(RoomFlag.Outside).addBefore(null, "eRoof");
        super.createNode("Combat", null, 10, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arrayPick((cast mains : Array<Dynamic>)), null);
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (item2.rType == "Combat" && item2.flags & 8 != 0) {
                roomNodes.push(item2);
            }
        }
        var cRooms: Array<RoomNode> = roomNodes;
        var i: Int = 0;
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        var n: Int = 2 + ((Std.int(seed) & 1073741823) : Int) % 2;
        while (i < n) {
            i++;
            super.createNode("Trap_1", null, 35, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast cRooms : Array<Dynamic>)), null);
        }
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item3 in this.all) {
            if (item3 != exit && !item3.isInZBranch() && !item3.isParentOf(exit, null) && !item3.hasParent(exit, null)) {
                roomNodes2.push(item3);
            }
        }
        var branches: Array<RoomNode> = roomNodes2;
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        super.createNode("Combat", null, 11, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        i = 0;
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        var n2: Int = 2 + ((Std.int(seed2) & 1073741823) : Int) % 2;
        while (i < n2) {
            i++;
            super.createNode("Trap_1", null, 13, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        }
    }

    public override function addTeleports(): Void {
        var exit: RoomNode = super.getId("eRoof");
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch()) {
                roomNodes.push(item);
            }
        }
        var rooms: Array<RoomNode> = roomNodes;
        for (e in rooms) {
            if (e.rType == "Corridor" && e.isParentOf(exit, null) && e.children.length > 1 && e.calcTypeDistance("Teleport", true) > 1) {
                e.rType = "Teleport";
            }
        }
        var outRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.parent != null && item2.isParentOf(exit, null)) {
                outRooms.push(item2);
            }
        }
        if (!this.user.itemMeta.hasRevealedItem("ExplosiveCrossBow") || !this.user.itemMeta.hasRevealedItem("P_EasierCurse")) {
            super.createNode(null, "CSecretStomp", null, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast outRooms : Array<Dynamic>)), null);
            super.createNode(null, "CSecretWallJump", null, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast outRooms : Array<Dynamic>)), null);
            super.createNode(null, "CSecretFlower", null, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast outRooms : Array<Dynamic>)), null);
        }
        super.createNode(null, "CSecretHouse", null, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast outRooms : Array<Dynamic>)), null);
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (room in rooms) {
            if (room.flags & 8 == 0 && (room.rType == "WallJumpGate" || room.rType == "LadderGate" || room.rType == "TeleportGate" || room.rType == "BreakableGroundGate")) {
                roomNodes2.push(room);
            }
        }
        for (r in roomNodes2) {
            if (r.calcTypeDistance("Teleport", false) > 1) {
                super.createTeleportBefore(r, null);
            }
        }
        var n: RoomNode = null;
        for (n_it in rooms) {
            n = n_it;
            if (n.children.length == 0 && n != super.getId("eOss") && n.calcTypeDistance("Teleport", true) > 1) {
                super.createNode("Teleport", null, null, null).addAfter(n, null);
            }
        }
        if (exit.parent.rType != "Teleport") {
            super.createNode("Teleport", null, 35, null).addFlag(RoomFlag.Outside).addBefore(exit, null);
        }
        var roomNodes3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (room2 in rooms) {
            if (!room2.isInZBranch() && room2.flags & 8 != 0) {
                roomNodes3.push(room2);
            }
        }
        var nodes: Array<RoomNode> = roomNodes3;
        nodes.sort((function(a: RoomNode, b: RoomNode): Int {
            return Reflect.compare(a.spawnDistance, b.spawnDistance);
        } : ((Dynamic, Dynamic) -> Int)));
        for (n in nodes) {
            if (n.spawnDistance > 1 && n.parent != null && n.calcTypeDistance("Teleport", true) > 2) {
                if (n.flags & 8 != 0) {
                    super.createNode("Teleport", null, 35, null).addFlag(RoomFlag.Outside).addBefore(n, null);
                } else {
                    super.createNode("Teleport", null, null, null).addBefore(n, null);
                }
            }
        }
    }

    public override function allowLoreRoomBefore(r: RoomNode): Bool {
        return r.group != 37;
    }

    public override function finalize(): Void {
        var exit: RoomNode = super.getId("eRoof");
        var r: RoomNode = null;
        for (r_it in this.all) {
            r = r_it;
            if (r.rType != "Corridor" && r.rType != "Teleport" || !r.isParentOf(exit, null)) {
                continue;
            }
            r.group = 35;
            r.addFlag(RoomFlag.Outside);
        }
        var r: RoomNode = null;
        for (r_it in this.all.copy()) {
            r = r_it;
            if (r != exit && !r.isInZBranch() && !r.isParentOf(exit, null) && r.parent != null && r.parent.isParentOf(exit, null)) {
                super.createNode("Corridor", null, 37, null).addBefore(r, null);
            }
        }
        for (n in this.all) {
            if (n.rType == "Corridor" && n.flags & 8 != 0 && n.children.length > 1) {
                n.rType = "Combat";
                n.group = 36;
            }
        }
        for (r in this.all) {
            if (r.parent == null || r.flags & 8 == 0) {
                continue;
            }
            r.setConstraint(LinkConstraint.HorizontalLevelDirOnly);
            r.childPriority = 1;
        }
    }
}
