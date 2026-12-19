// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;
import steam.Api;

class PrisonCourtyard extends level.LevelStruct {
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "CEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createExit("T_Roof", "CEndExit", null, "eRoof").addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        var createNode2: RoomNode = super.createNode(null, "CTeleportGate", null, null);
        createNode2.set_parent(addFlag3);
        super.createExit("T_Ossuary", "COssuaryExit", null, "eOss").set_parent(createNode2);
        super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Weapons }).branchBetween("start", "eRoof", null, null);
        super.createNode("Shop", null, null, "shop2").addGenData({ forcedMerchantType: MerchantType.Actives }).branchBetween("start", "eRoof", null, null);
        super.createNode("TeleportGate", null, null, null).addBefore(null, "shop2");
        super.createNode("MultiTreasure", null, 2, null).addFlag(RoomFlag.Outside).addBetween("start", "eRoof", 2);
        var rng2: Rand = this.rng;
        var var109: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var109;
        if (((Std.int(var109) & 1073741823) : Int) % 10007 / 10007.0 < 0.3) {
            super.createNode("HealPotion", null, 35, null).addFlag(RoomFlag.Outside).addBetween("start", "eRoof", null);
        }
        for (node in super.createCursedChestNodes(0.1)) {
            node.group = 35;
            node.addFlag(RoomFlag.Outside).addBetween("start", "eRoof", null);
        }
        var rng3: Rand = this.rng;
        var var143: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var143;
        if (((Std.int(var143) & 1073741823) : Int) % 10007 / 10007.0 < 0.2) {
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
        var var215: Null<Int> = (userStory.counters.exists("greenhouseReached") ? userStory.counters.get("greenhouseReached") : 0);
        var hasFlag: Bool = var215 == 1;
        var var34: Bool = tool.DLC.installMaskCacheDirty;
        if (var34) {
            var var218: Int = 0;
            var var219: Int = 1;
            for (var40 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var40))) {
                    var218 = var218 | var219;
                }
                var219 = var219 << 1;
            }
            tool.DLC.installMask = var218;
            var34 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var232: tool.DLCId = tool.DLCId.BadSeed;
        switch (var232) {
            case RiseOfTheGiant:
                var34 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                var34 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                var34 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                var34 = tool.DLC.installMask & 8 != 0;
            case Purple:
                var34 = tool.DLC.installMask & 16 != 0;
        
        }
        if (var34 && hasFlag) {
            var f: RoomNode = super.createExit("T_Swamp", null, null, null).branchBetween("cliff", "eRoof", null, null);
            super.createNode("TeleportGate", null, null, null).addBefore(f, null);
        }
        var exit: RoomNode = super.getId("eRoof");
        var undergrounds: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var284 in this.all) {
            if (var284 != exit && !var284.isInZBranch() && !var284.isParentOf(exit, null) && !var284.hasParent(exit, null)) {
                undergrounds.push(var284);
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
        for (var12 in this.all) {
            if (var12.parent != null && var12 != exit && !var12.isInZBranch() && var12.isParentOf(exit, null) && var12.children.length > 1) {
                mains.push(var12);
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
        var var126: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var130 in this.all) {
            if (var130.rType == "Combat" && var130.flags & 8 != 0) {
                var126.push(var130);
            }
        }
        var cRooms: Array<RoomNode> = var126;
        var i: Int = 0;
        var rng2: Rand = this.rng;
        var var143: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var143;
        var var149: Int = 2 + ((Std.int(var143) & 1073741823) : Int) % 2;
        while (i < var149) {
            i++;
            super.createNode("Trap_1", null, 35, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast cRooms : Array<Dynamic>)), null);
        }
        var var25: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var169 in this.all) {
            if (var169 != exit && !var169.isInZBranch() && !var169.isParentOf(exit, null) && !var169.hasParent(exit, null)) {
                var25.push(var169);
            }
        }
        var branches: Array<RoomNode> = var25;
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        super.createNode("Combat", null, null, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        super.createNode("Combat", null, 11, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        i = 0;
        var rng3: Rand = this.rng;
        var var217: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var217;
        var var224: Int = 2 + ((Std.int(var217) & 1073741823) : Int) % 2;
        while (i < var224) {
            i++;
            super.createNode("Trap_1", null, 13, null).addBefore(this.rng.arrayPick((cast branches : Array<Dynamic>)), null);
        }
    }

    public override function addTeleports(): Void {
        var exit: RoomNode = super.getId("eRoof");
        var var4: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var12 in this.all) {
            if (!var12.isInZBranch()) {
                var4.push(var12);
            }
        }
        var rooms: Array<RoomNode> = var4;
        for (e in rooms) {
            if (e.rType == "Corridor" && e.isParentOf(exit, null) && e.children.length > 1 && e.calcTypeDistance("Teleport", true) > 1) {
                e.rType = "Teleport";
            }
        }
        var outRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var55 in this.all) {
            if (!var55.isInZBranch() && var55.parent != null && var55.isParentOf(exit, null)) {
                outRooms.push(var55);
            }
        }
        if (!this.user.itemMeta.hasRevealedItem("ExplosiveCrossBow") || !this.user.itemMeta.hasRevealedItem("P_EasierCurse")) {
            super.createNode(null, "CSecretStomp", null, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast outRooms : Array<Dynamic>)), null);
            super.createNode(null, "CSecretWallJump", null, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast outRooms : Array<Dynamic>)), null);
            super.createNode(null, "CSecretFlower", null, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast outRooms : Array<Dynamic>)), null);
        }
        super.createNode(null, "CSecretHouse", null, null).addFlag(RoomFlag.Outside).addBefore(this.rng.arraySplice((cast outRooms : Array<Dynamic>)), null);
        var var20: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var121 in rooms) {
            if (var121.flags & 8 == 0 && (var121.rType == "WallJumpGate" || var121.rType == "LadderGate" || var121.rType == "TeleportGate" || var121.rType == "BreakableGroundGate")) {
                var20.push(var121);
            }
        }
        for (r in var20) {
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
        var var184: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var189 in rooms) {
            if (!var189.isInZBranch() && var189.flags & 8 != 0) {
                var184.push(var189);
            }
        }
        var nodes: Array<RoomNode> = var184;
        var var31: ((Dynamic, Dynamic) -> Int) = (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null ? null : (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        nodes.sort(var31);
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
