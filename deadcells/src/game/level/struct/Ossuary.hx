// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;
import steam.Api;

class Ossuary extends level.LevelStruct {
    public var longCpt: Int;

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        this.longCpt = 2;
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode: RoomNode = super.createNode(null, "OssEntrance", null, "start");
        super.createExit("T_Bridge", null, null, "mainExit").set_parent(createNode);
        var node: RoomNode = null;
        for (node_it in super.createCursedChestNodes(1.0)) {
            node = node_it;
            node.setUID("mainTreasure");
            node.branchBetween("start", "mainExit", null, null);
        }
        super.createNode("BuyableTreasure", null, null, null).addBetween("start", "mainExit", null);
        super.createNode("Shop", null, null, "shop1").addGenData({ forcedMerchantType: MerchantType.Weapons }).branchBetween("start", (["mainExit", "mainTreasure"] : Array<String>), null, null);
        super.createNode("Shop", null, null, "shop2").addGenData({ forcedMerchantType: MerchantType.Actives }).branchBetween("start", (["mainExit", "mainTreasure"] : Array<String>), null, null);
        for (node in super.createCursedChestNodes(0.1)) {
            node.addBetween("start", "mainExit", null);
        }
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.3) {
            super.createNode("Treasure", null, null, null).addBetween("start", (["mainExit", "mainTreasure"] : Array<String>), null);
        }
        if (!this.user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
            super.createNode(null, "OssBoss", null, "ossBoss").branchBetween("start", "mainExit", null, null);
        }
        return this.nodes.get("start");
    }

    public override function createCross(id: String): RoomNode {
        if (this.longCpt-- > 0) {
            return super.createNode("Corridor", null, 3, id);
        }
        return super.createCross(id);
    }

    public override function _createTeleport(ref: RoomNode, group: Null<Int>): RoomNode {
        var group2: Null<Int> = (this.longCpt-- > 0 ? 3 : group);
        return super._createTeleport(ref, group2);
    }

    public override function buildSecondaryRooms(): Void {
        var ends: Array<String> = ["mainExit", "mainTreasure", "shop1", "shop2"];
        if (!this.user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
            ends.push("ossBoss");
        }
        super.createNode("Combat", null, 23, null).branchBetween("start", ends, null, null);
        super.createNode("Combat", null, 23, null).branchBetween("start", ends, null, null);
        super.addRooms("Combat", null, 7, 1, "start", ends, null);
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            super.addRooms("Combat", null, 8, 1, "start", ends, null);
        } else {
            super.addRooms("Combat", null, 9, 1, "start", ends, null);
        }
        super.createNode("Combat", null, 23, null).addBefore(null, "mainExit");
        super.addRooms("Combat", null, 23, 3, "start", "mainExit", null);
        super.createNode("Combat", null, 23, null).branchBetween("start", "mainExit", null, null);
        var i: Int = 0;
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        var n: Int = 5 + ((Std.int(seed2) & 1073741823) : Int) % 2;
        while (i < n) {
            i++;
            super.createNode("Corridor", null, 24, null).addBetween("start", ends, null);
        }
        super.createNode("Combat", null, 23, null).addAfter(null, "start");
        super.addRooms("Combat", null, 11, 1, "start", "mainExit", null);
        super.addRooms("Combat", null, 12, 1, "start", "mainExit", null);
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.parent != null) {
                rooms.push(item);
            }
        }
        super.createRunicZDoor(null, super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Heals }), 1, null, null, 23, rooms);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 2, null, 0, 23, rooms);
        var sRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.parent != null && item2.spawnDistance >= 4) {
                sRooms.push(item2);
            }
        }
        var sn: RoomNode = super.createNode(null, "OssSecret", null, null).addBefore(this.rng.arrayPick((cast sRooms : Array<Dynamic>)), null);
        super.createNode("Corridor", null, 3, null).addBefore(sn, null);
        var story: tool.StoryManager = pr.Game.ME.user.story;
        var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty) {
            var installMask: Int = 0;
            var n2: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n2;
                }
                n2 = n2 << 1;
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
            var parentNode: RoomNode = super.getId("mainExit").parent;
            var cross: RoomNode = this.createCross(null).addBefore(parentNode, null);
            var deathCombat: RoomNode = super.createNode("Combat", null, 23, null);
            deathCombat.set_parent(cross);
            var deathExit: RoomNode = super.createExit("T_DeathArena", null, null, null);
            deathExit.set_parent(deathCombat);
        }
    }
}
