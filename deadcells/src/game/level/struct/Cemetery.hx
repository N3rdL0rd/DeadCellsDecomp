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
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "CemEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode(null, "CemBigCrypt", null, "bigCrypt").addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        super.createNode(null, "CemEnd", null, "end").addFlag(RoomFlag.Outside).set_parent(addFlag3);
        var n1: RoomNode = super.createNode("Combat", null, 41, null).addFlag(RoomFlag.Outside);
        var rng2: Rand = this.rng;
        var var80: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var80;
        if (((Std.int(var80) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            n1.addBefore(null, "end");
        } else {
            n1.addAfter(null, "start");
        }
        n1 = super.createNode("Combat", null, 42, null).addFlag(RoomFlag.Outside);
        var rng3: Rand = this.rng;
        var var105: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var105;
        if (((Std.int(var105) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            n1.addBefore(null, "end");
        } else {
            n1.addAfter(null, "start");
        }
        var var22: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var123 in this.all) {
            if (var123.rType == "Combat" && (var123.group == 41 || var123.group == 42)) {
                var22.push(var123);
            }
        }
        var allCrypts: Array<RoomNode> = var22;
        var c: RoomNode = this.rng.arraySplice((cast allCrypts : Array<Dynamic>));
        n1 = super.createNode(null, "CemBigCryptKey", null, null);
        this.addCryptContent(c, 2, n1, ZDoorContentClue.CKey);
        var var140: hl.NativeArray<{ var c: ZDoorContentClue; var n: RoomNode; }> = new hl.NativeArray<{ var c: ZDoorContentClue; var n: RoomNode; }>(1);
        var140[0] = cast { n: super.createNode("Treasure", null, null, null), c: ZDoorContentClue.CTreasure };
        var contents: Array<{ var c: ZDoorContentClue; var n: RoomNode; }> = cast hl.types.ArrayObj.alloc(var140);
        while (contents.length > 0) {
            if (allCrypts.length <= 0) {
                break;
            }
            var crypt: RoomNode = this.rng.arraySplice((cast allCrypts : Array<Dynamic>));
            var c1: { var c: ZDoorContentClue; var n: RoomNode; } = this.rng.arraySplice((cast contents : Array<Dynamic>));
            var rng5: Rand = this.rng;
            var var162: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var162;
            this.addCryptContent(crypt, ((Std.int(var162) & 1073741823) : Int) % 2, c1.n, c1.c);
        }
        while (allCrypts.length > 0) {
            c = this.rng.arraySplice((cast allCrypts : Array<Dynamic>));
            var rng6: Rand = this.rng;
            var var179: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var179;
            var var184: Int = ((Std.int(var179) & 1073741823) : Int) % 3;
            var n: RoomNode = switch (var184) {
                case 0: super.createNode("Combat", null, 8, null);
                case 1: super.createNode("Combat", null, 9, null);
                default: super.createNode("Combat", null, 7, null);
            }
            var rng4: Rand = this.rng;
            var var206: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var206;
            this.addCryptContent(c, ((Std.int(var206) & 1073741823) : Int) % 2, n, null);
        }
        var canDoCrypt: Bool = this.user.itemMeta.hasPermanentItem("TeleportKey");
        var var39: Bool = tool.DLC.installMaskCacheDirty;
        if (var39) {
            var var214: Int = 0;
            var var215: Int = 1;
            for (var45 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var45))) {
                    var214 = var214 | var215;
                }
                var215 = var215 << 1;
            }
            tool.DLC.installMask = var214;
            var39 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var228: Int = Type.enumIndex(tool.DLCId.FatalFalls);
        switch (var228) {
            case 0:
                var39 = tool.DLC.installMask & 1 != 0;
            case 1:
                var39 = tool.DLC.installMask & 2 != 0;
            case 2:
                var39 = tool.DLC.installMask & 4 != 0;
            case 3:
                var39 = tool.DLC.installMask & 8 != 0;
            case 4:
                var39 = tool.DLC.installMask & 16 != 0;
        }
        var canAccessCliff: Bool;
        if (var39) {
            var userStory: tool.StoryManager = this.user.story;
            var var263: Null<Int>;
            if (userStory.counters.exists("cliffUnlocked")) {
                var263 = userStory.counters.get("cliffUnlocked");
            } else {
                var263 = 0;
            }
            canAccessCliff = var263 == 1;
        } else {
            canAccessCliff = false;
        }
        var userStory3: tool.StoryManager = this.user.story;
        var var276: Null<Int>;
        if (userStory3.counters.exists("cavernDoorOpened")) {
            var276 = userStory3.counters.get("cavernDoorOpened");
        } else {
            var276 = 0;
        }
        var heroCanGoToCavern: Bool = var276 == 1 || pr.Game.ME != null && pr.Game.ME.hero != null && pr.Game.ME.hero.inventory.hasItem("CavernKey");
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
        var var374: Null<Int>;
        if (userStory2.counters.exists("cliffUnlocked")) {
            var374 = userStory2.counters.get("cliffUnlocked");
        } else {
            var374 = 0;
        }
        if (var374 == 1) {
            super.createExit("T_Cliff", null, null, null).branchBetween("branchCavern", (["exit"] : Array<String>), null, null);
        }
        var rng7: Rand = this.rng;
        var var398: Float = (rng7.seed * 16807.0) % 2147483647.0;
        rng7.seed = var398;
        if (((Std.int(var398) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
            super.createNode("Treasure", null, null, null).branchOrAddBetween(this.rng, "bigCrypt", (["exit"] : Array<String>), 4);
        }
        var var427: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var432 in this.all) {
            if (var432.rType != "CursedTreasure" && var432.rType != "Treasure") {
                continue;
            }
            var427.push(var432);
        }
        var treasures: Array<RoomNode> = var427;
        exit = super.getId("exit");
        for (r in treasures) {
            if (!r.isParentOf(exit, null)) {
                super.createNode("BreakableGroundGate", null, null, null).addBefore(r, null);
            }
        }
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        super.buildSecondaryRooms();
        var entrance: RoomNode = super.getId("bigCrypt");
        var exit: RoomNode = super.getId("exit");
        var var6: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var14 in this.all) {
            if (var14.flags & 8 == 0 && !var14.isInZBranch() && var14.hasParent(entrance, null)) {
                var6.push(var14);
            }
        }
        var dungeon: Array<RoomNode> = var6;
        var brancheEnds: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var64 in dungeon) {
            if (var64 != exit && !var64.isParentOf(exit, null)) {
                brancheEnds.push(var64);
            }
        }
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast brancheEnds : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBetween("bigCrypt", "exit", null);
        super.createNode("Combat", null, null, null).addBetween("bigCrypt", "exit", null);
        super.createNode("Combat", null, 11, null).addBetween("bigCrypt", "exit", null);
        var rng2: Rand = this.rng;
        var var106: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var106;
        if (((Std.int(var106) & 1073741823) : Int) % 10007 / 10007.0 < 0.33) {
            super.createNode("Combat", null, 8, null).addBefore(this.rng.arrayPick((cast brancheEnds : Array<Dynamic>)), null);
        }
        var rng3: Rand = this.rng;
        var var131: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var131;
        if (((Std.int(var131) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
            super.createNode("Combat", null, 9, null).addBefore(this.rng.arrayPick((cast brancheEnds : Array<Dynamic>)), null);
        }
        super.createNode("Trap_2", null, 13, null).addBefore(this.rng.arrayPick((cast dungeon : Array<Dynamic>)), null);
        super.createNode("Trap_2", null, 13, null).addBefore(this.rng.arrayPick((cast dungeon : Array<Dynamic>)), null);
        super.createNode("Trap_2", null, 13, null).addBefore(this.rng.arrayPick((cast dungeon : Array<Dynamic>)), null);
        var outs: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var193 in this.all) {
            if (var193.isParentOf(super.getId("end"), null) && var193.parent != null) {
                outs.push(var193);
            }
        }
        super.createNode("Combat", null, 10, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arrayPick((cast outs : Array<Dynamic>)), null);
        var rng4: Rand = this.rng;
        var var219: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var219;
        if (((Std.int(var219) & 1073741823) : Int) % 10007 / 10007.0 < 0.75) {
            super.createNode("Combat", null, 10, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arrayPick((cast outs : Array<Dynamic>)), null);
        }
        var rng5: Rand = this.rng;
        var var246: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = var246;
        if (((Std.int(var246) & 1073741823) : Int) % 10007 / 10007.0 < 0.15) {
            super.createNode("Combat", null, 10, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arrayPick((cast outs : Array<Dynamic>)), null);
        }
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 1, null, null, null, dungeon);
        super.createRunicZDoor(null, super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Heals }), 2, null, null, null, dungeon);
        super.createRunicZDoor(null, super.createNode("CellTreasure", null, null, null), 3, null, null, null, dungeon);
        super.createRunicZDoor(null, super.createNode("MultiTreasure", null, null, null), 4, null, 0, null, dungeon);
        if (!this.user.itemMeta.hasRevealedItem("P_EasierCurse")) {
            var sRooms: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var319 in dungeon) {
                if (var319.parent != null && var319.spawnDistance >= 4) {
                    sRooms.push(var319);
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
            var seed2: Float = rng2.seed;
            var var28: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var28;
            var var37: RoomNode;
            if (((Std.int(var28) & 1073741823) : Int) % 100 < 90) {
                var37 = super.createNode("Combat", null, null, null);
            } else {
                var37 = super.createNode("Trap_1", null, 13, null);
            }
            var37.set_parent(n);
            n = var37;
        }
        var rng3: Rand = this.rng;
        var var48: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var48;
        if (((Std.int(var48) & 1073741823) : Int) % 100 < 40) {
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
            for (var35 in this.all) {
                if (var35.rType == "Combat" && var35.flags & 8 == 0 && !var35.isInZBranch() && var35.hasParent(bigCrypt, null)) {
                    dungeon.push(var35);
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
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (!var10.isInZBranch()) {
                var1.push(var10);
            }
        }
        var nodes: Array<RoomNode> = var1;
        var var15: ((Dynamic, Dynamic) -> Int);
        if (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null) {
            var15 = null;
        } else {
            var15 = (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance);
        }
        nodes.sort(var15);
        var n: RoomNode = null;
        for (n_it in nodes) {
            n = n_it;
            if (n.flags & 8 == 0 && n.rType == "Corridor" && n.calcTypeDistance("Teleport", false) > 1) {
                n.rType = "Teleport";
            }
        }
        var n: RoomNode = null;
        for (n_it in nodes) {
            n = n_it;
            if (n.flags & 8 == 0 && n.children.length == 0 && n.calcTypeDistance("Teleport", false) > 1) {
                super.createTeleportAfter(n, null);
            }
        }
        var n: RoomNode = null;
        for (n_it in nodes) {
            n = n_it;
            if (n.flags & 8 == 0 && n.spawnDistance > 1 && n.parent != null && n.calcTypeDistance("Teleport", true) > 3) {
                super.createNode("Teleport", null, null, null).addBefore(n, null);
            }
        }
        super.createNode("Teleport", null, 40, null).addFlag(RoomFlag.Outside).addAfter(super.getId("start"), null);
        super.createNode("Teleport", null, 40, null).addFlag(RoomFlag.Outside).addBefore(super.getId("end"), null);
        super.createNode("Teleport", null, 40, null).addFlag(RoomFlag.Outside).addBefore(super.getId("bigCrypt"), null);
        for (n in nodes) {
            if (n.flags & 8 != 0 && n.parent != null && n.calcTypeDistance("Teleport", true) > 2) {
                super.createNode("Teleport", null, 40, null).addFlag(RoomFlag.Outside).addBefore(n, null);
            }
        }
    }
}
