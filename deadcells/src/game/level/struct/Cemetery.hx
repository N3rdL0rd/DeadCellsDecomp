// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import level.ZDoorContentClue;
import libs.Rand;
import steam.Api;

class Cemetery extends level.LevelStruct {
    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "CemEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode(null, "CemBigCrypt", null, "bigCrypt").addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        super.createNode(null, "CemEnd", null, "end").addFlag(RoomFlag.Outside).set_parent(addFlag3);
        var n1: RoomNode = super.createNode("Combat", null, 41, null).addFlag(RoomFlag.Outside);
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            n1.addBefore(null, "end");
        } else {
            n1.addAfter(null, "start");
        }
        n1 = super.createNode("Combat", null, 42, null).addFlag(RoomFlag.Outside);
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            n1.addBefore(null, "end");
        } else {
            n1.addAfter(null, "start");
        }
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.rType == "Combat" && (item.group == 41 || item.group == 42)) {
                roomNodes.push(item);
            }
        }
        var allCrypts: Array<RoomNode> = roomNodes;
        var c: RoomNode = this.rng.arraySplice((cast allCrypts : Array<Dynamic>));
        n1 = super.createNode(null, "CemBigCryptKey", null, null);
        this.addCryptContent(c, 2, n1, ZDoorContentClue.CKey);
        var nativeArray: hl.NativeArray<{ var c: ZDoorContentClue; var n: RoomNode; }> = new hl.NativeArray<{ var c: ZDoorContentClue; var n: RoomNode; }>(1);
        nativeArray[0] = cast { n: super.createNode("Treasure", null, null, null), c: ZDoorContentClue.CTreasure };
        var contents: Array<{ var c: ZDoorContentClue; var n: RoomNode; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        while (contents.length > 0) {
            if (allCrypts.length <= 0) {
                break;
            }
            var crypt: RoomNode = this.rng.arraySplice((cast allCrypts : Array<Dynamic>));
            var c1: { var c: ZDoorContentClue; var n: RoomNode; } = this.rng.arraySplice((cast contents : Array<Dynamic>));
            var rng5: Rand = this.rng;
            var seed3: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = seed3;
            this.addCryptContent(crypt, ((Std.int(seed3) & 1073741823) : Int) % 2, c1.n, c1.c);
        }
        while (allCrypts.length > 0) {
            c = this.rng.arraySplice((cast allCrypts : Array<Dynamic>));
            var rng6: Rand = this.rng;
            var seed4: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = seed4;
            var n2: Int = ((Std.int(seed4) & 1073741823) : Int) % 3;
            var n: RoomNode = switch (n2) {
                case 0: super.createNode("Combat", null, 8, null);
                case 1: super.createNode("Combat", null, 9, null);
                default: super.createNode("Combat", null, 7, null);
            }
            var rng4: Rand = this.rng;
            var seed5: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = seed5;
            this.addCryptContent(c, ((Std.int(seed5) & 1073741823) : Int) % 2, n, null);
        }
        var canDoCrypt: Bool = this.user.itemMeta.hasPermanentItem("TeleportKey");
        var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty) {
            var installMask: Int = 0;
            var n3: Int = 1;
            for (allEnum in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                    installMask = installMask | n3;
                }
                n3 = n3 << 1;
            }
            tool.DLC.installMask = installMask;
            installMaskCacheDirty = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var fatalFalls: tool.DLCId = tool.DLCId.FatalFalls;
        switch (fatalFalls) {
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
        var canAccessCliff: Bool;
        if (installMaskCacheDirty) {
            var userStory: tool.StoryManager = this.user.story;
            var counter: Null<Int> = (userStory.counters.exists("cliffUnlocked") ? userStory.counters.get("cliffUnlocked") : 0);
            canAccessCliff = counter == 1;
        } else {
            canAccessCliff = false;
        }
        var userStory3: tool.StoryManager = this.user.story;
        var counter2: Null<Int> = (userStory3.counters.exists("cavernDoorOpened") ? userStory3.counters.get("cavernDoorOpened") : 0);
        var heroCanGoToCavern: Bool = counter2 == 1 || pr.Game.ME != null && pr.Game.ME.hero != null && pr.Game.ME.hero.inventory.hasItem("CavernKey");
        var exit: RoomNode;
        if (!canDoCrypt && !canAccessCliff && !heroCanGoToCavern) {
            var id: RoomNode = super.getId("bigCrypt");
            super.createExit("T_ClockTower", null, null, "exit").set_parent(id);
        } else {
            exit = super.createNode("TeleportGate", null, null, null);
            super.createExit("T_Crypt", null, null, "exit").set_parent(exit);
            exit.set_parent(super.getId("bigCrypt"));
        }
        super.createNode("Treasure", null, null, null).branchBetween("bigCrypt", (["exit"] : Array<String>), null, null);
        for (node in super.createCursedChestNodes(1.0)) {
            node.branchBetween("bigCrypt", (["exit"] : Array<String>), null, null);
        }
        super.createNode("Shop", null, null, null).branchBetween("bigCrypt", (["exit"] : Array<String>), null, null);
        super.createExit("T_Cavern", "CemCavernExit", null, null).branchBetween("bigCrypt", (["exit"] : Array<String>), null, "branchCavern");
        var userStory2: tool.StoryManager = this.user.story;
        var counter3: Null<Int> = (userStory2.counters.exists("cliffUnlocked") ? userStory2.counters.get("cliffUnlocked") : 0);
        if (counter3 == 1) {
            super.createExit("T_Cliff", null, null, null).branchBetween("branchCavern", (["exit"] : Array<String>), null, null);
        }
        var rng7: Rand = this.rng;
        var seed6: Float = (rng7.seed * 16807.0) % 2147483647.0;
        rng7.seed = seed6;
        if (((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
            super.createNode("Treasure", null, null, null).branchOrAddBetween(this.rng, "bigCrypt", (["exit"] : Array<String>), 4);
        }
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (item2.rType != "CursedTreasure" && item2.rType != "Treasure") {
                continue;
            }
            roomNodes2.push(item2);
        }
        var treasures: Array<RoomNode> = roomNodes2;
        exit = super.getId("exit");
        for (r in treasures) {
            if (!r.isParentOf(exit, null)) {
                super.createNode("BreakableGroundGate", null, null, null).addBefore(r, null);
            }
        }
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        var lv = this;
        super.buildSecondaryRooms();
        var entrance: RoomNode = super.getId("bigCrypt");
        var exit: RoomNode = super.getId("exit");
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.flags & 8 == 0 && !item.isInZBranch() && item.hasParent(entrance, null)) {
                roomNodes.push(item);
            }
        }
        var dungeon: Array<RoomNode> = roomNodes;
        var brancheEnds: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in dungeon) {
            if (item2 != exit && !item2.isParentOf(exit, null)) {
                brancheEnds.push(item2);
            }
        }
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast brancheEnds : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBetween("bigCrypt", "exit", null);
        super.createNode("Combat", null, null, null).addBetween("bigCrypt", "exit", null);
        super.createNode("Combat", null, 11, null).addBetween("bigCrypt", "exit", null);
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.33) {
            super.createNode("Combat", null, 8, null).addBefore(this.rng.arrayPick((cast brancheEnds : Array<Dynamic>)), null);
        }
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
            super.createNode("Combat", null, 9, null).addBefore(this.rng.arrayPick((cast brancheEnds : Array<Dynamic>)), null);
        }
        super.createNode("Trap_2", null, 13, null).addBefore(this.rng.arrayPick((cast dungeon : Array<Dynamic>)), null);
        super.createNode("Trap_2", null, 13, null).addBefore(this.rng.arrayPick((cast dungeon : Array<Dynamic>)), null);
        super.createNode("Trap_2", null, 13, null).addBefore(this.rng.arrayPick((cast dungeon : Array<Dynamic>)), null);
        var outs: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item3 in this.all) {
            if (item3.isParentOf(lv.getId("end"), null) && item3.parent != null) {
                outs.push(item3);
            }
        }
        super.createNode("Combat", null, 10, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arrayPick((cast outs : Array<Dynamic>)), null);
        var rng4: Rand = this.rng;
        var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = seed3;
        if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.75) {
            super.createNode("Combat", null, 10, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arrayPick((cast outs : Array<Dynamic>)), null);
        }
        var rng5: Rand = this.rng;
        var seed4: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = seed4;
        if (((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 < 0.15) {
            super.createNode("Combat", null, 10, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arrayPick((cast outs : Array<Dynamic>)), null);
        }
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 1, null, null, null, dungeon);
        super.createRunicZDoor(null, super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Heals }), 2, null, null, null, dungeon);
        super.createRunicZDoor(null, super.createNode("CellTreasure", null, null, null), 3, null, null, null, dungeon);
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 4, null, 0, null, dungeon);
        if (!this.user.itemMeta.hasRevealedItem("P_EasierCurse")) {
            var sRooms: Array<RoomNode> = ([] : Array<RoomNode>);
            for (item4 in dungeon) {
                if (item4.parent != null && item4.spawnDistance >= 4) {
                    sRooms.push(item4);
                }
            }
            var sn: RoomNode = super.createNode(null, "RoseKeyConverter", null, null).addBefore(this.rng.arrayPick((cast sRooms : Array<Dynamic>)), null);
        }
    }

    public function addCryptContent(entrance: RoomNode, combatRooms: Int, content: RoomNode, clue: ZDoorContentClue): Void {
        var n: RoomNode = super.createNode("Corridor", null, 43, null);
        n.addGenData({ specificBiome: "CemeteryInt" });
        var i: Int = 0;
        while (i < combatRooms) {
            i++;
            var rng2: Rand = this.rng;
            var seed: Float = rng2.seed;
            var seed3: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed3;
            var node: RoomNode = (((Std.int(seed3) & 1073741823) : Int) % 100 < 90 ? super.createNode("Combat", null, null, null) : super.createNode("Trap_1", null, 13, null));
            node.set_parent(n);
            n = node;
        }
        var rng3: Rand = this.rng;
        var seed4: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed4;
        if (((Std.int(seed4) & 1073741823) : Int) % 100 < 40) {
            var createNode2: RoomNode = super.createNode("Trap_1", null, 13, null);
            createNode2.set_parent(n);
            n = createNode2;
        }
        if (content != null) {
            content.set_parent(n);
            while (n.children.length > 0) {
                var nChildren: Array<RoomNode>;
                nChildren = cast n.children;
                n = n.children[0];
            }
        }
        if (n.parent != null) {
            var createNode3: RoomNode = super.createNode("EntranceTeleport", null, null, null);
            createNode3.set_parent(n);
            n = createNode3;
        }
        entrance.addZChild(n.getRoot(), clue);
    }

    public override function finalize(): Void {
        for (r in this.all) {
            if (r.parent == null || r.flags & 8 == 0) {
                continue;
            }
            r.setConstraint(LinkConstraint.HorizontalLevelDirOnly);
        }
        if (!this.user.itemMeta.hasRevealedItem("ShopCategories")) {
            var bigCrypt: RoomNode = super.getId("bigCrypt");
            var dungeon: Array<RoomNode> = ([] : Array<RoomNode>);
            for (item in this.all) {
                if (item.rType == "Combat" && item.flags & 8 == 0 && !item.isInZBranch() && item.hasParent(bigCrypt, null)) {
                    dungeon.push(item);
                }
            }
            var keyRoom: RoomNode = this.rng.arrayPick((cast dungeon : Array<Dynamic>));
            if (keyRoom.genData != null) {
                keyRoom.genData.itemInWall = "CemSecretKey";
            } else {
                keyRoom.addGenData({ itemInWall: "CemSecretKey" });
            }
        }
    }

    public override function addTeleports(): Void {
        var nodes: Array<RoomNode> = [];
        for (n_it in this.all) {
            if (!n_it.isInZBranch()) {
                nodes.push(n_it);
            }
        }
        nodes.sort((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        var n: RoomNode = null;
        for (n_it in nodes) {
            n = n_it;
            if (n.flags & 8 == 0 && n.rType == "Corridor" && n.calcTypeDistance("Teleport", false) > 1) {
                n.rType = "Teleport";
            }
        }
        for (n_it in nodes) {
            n = n_it;
            if (n.flags & 8 == 0 && n.children.length == 0 && n.calcTypeDistance("Teleport", false) > 1) {
                super.createTeleportAfter(n, null);
            }
        }
        for (n_it in nodes) {
            n = n_it;
            if (n.flags & 8 == 0 && n.spawnDistance > 1 && n.parent != null && n.calcTypeDistance("Teleport", true) > 3) {
                super.createNode("Teleport", null, null, null).addBefore(n, null);
            }
        }
        super.createNode("Teleport", null, 40, null).addFlag(RoomFlag.Outside).addAfter(super.getId("start"), null);
        super.createNode("Teleport", null, 40, null).addFlag(RoomFlag.Outside).addBefore(super.getId("end"), null);
        super.createNode("Teleport", null, 40, null).addFlag(RoomFlag.Outside).addBefore(super.getId("bigCrypt"), null);
        for (n_it in nodes) {
            n = n_it;
            if (n.flags & 8 != 0 && n.parent != null && n.calcTypeDistance("Teleport", true) > 2) {
                super.createNode("Teleport", null, 40, null).addFlag(RoomFlag.Outside).addBefore(n, null);
            }
        }
    }
}
