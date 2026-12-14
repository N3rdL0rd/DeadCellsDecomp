// This file has been completely decompiled.
package level.struct;

import level.MerchantType;
import level.RoomNode;
import libs.Rand;
import steam.Api;

class Ossuary extends level.LevelStruct {
    public var longCpt: Int;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        this.longCpt = 2;
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var createNode2: RoomNode = super.createNode(null, "OssEntrance", null, "start");
        super.createExit("T_Bridge", null, null, "mainExit").set_parent(createNode2);
        var node: RoomNode = null;
        for (node_it in super.createCursedChestNodes(1.0)) {
            node = node_it;
            node.setUID("mainTreasure");
            node.branchBetween("start", "mainExit", null, null);
        }
        super.createNode("BuyableTreasure", null, null, null).addBetween("start", "mainExit", null);
        super.createNode("Shop", null, null, "shop1").addGenData(cast { forcedMerchantType: MerchantType.Weapons }).branchBetween("start", (["mainExit", "mainTreasure"] : Array<String>), null, null);
        super.createNode("Shop", null, null, "shop2").addGenData(cast { forcedMerchantType: MerchantType.Actives }).branchBetween("start", (["mainExit", "mainTreasure"] : Array<String>), null, null);
        for (node in super.createCursedChestNodes(0.1)) {
            node.addBetween("start", "mainExit", null);
        }
        var rng2: Rand = this.rng;
        var var99: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var99;
        if (((Std.int(var99) & 1073741823) : Int) % 10007 / 10007.0 < 0.3) {
            super.createNode("Treasure", null, null, null).addBetween("start", (["mainExit", "mainTreasure"] : Array<String>), null);
        }
        if (!this.user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
            super.createNode(null, "OssBoss", null, "ossBoss").branchBetween("start", "mainExit", null, null);
        }
        return this.nodes.get("start");
    }

    public override function createCross(id: String): RoomNode {
        var longCpt2: Int = this.longCpt;
        this.longCpt = longCpt2 - 1;
        if (longCpt2 > 0) {
            return super.createNode("Corridor", null, 3, id);
        }
        return super.createCross(id);
    }

    public override function _createTeleport(ref: RoomNode, group: Null<Int>): RoomNode {
        var var4: Null<Int>;
        var longCpt2: Int = this.longCpt;
        this.longCpt = longCpt2 - 1;
        if (longCpt2 > 0) {
            var4 = 3;
        } else {
            var4 = group;
        }
        return super._createTeleport(ref, var4);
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
        var var85: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var85;
        if (((Std.int(var85) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            super.addRooms("Combat", null, 8, 1, "start", ends, null);
        } else {
            super.addRooms("Combat", null, 9, 1, "start", ends, null);
        }
        super.createNode("Combat", null, 23, null).addBefore(null, "mainExit");
        super.addRooms("Combat", null, 23, 3, "start", "mainExit", null);
        super.createNode("Combat", null, 23, null).branchBetween("start", "mainExit", null, null);
        var i: Int = 0;
        var rng3: Rand = this.rng;
        var var140: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var140;
        var var145: Int = 5 + ((Std.int(var140) & 1073741823) : Int) % 2;
        while (i < var145) {
            i++;
            super.createNode("Corridor", null, 24, null).addBetween("start", ends, null);
        }
        super.createNode("Combat", null, 23, null).addAfter(null, "start");
        super.addRooms("Combat", null, 11, 1, "start", "mainExit", null);
        super.addRooms("Combat", null, 12, 1, "start", "mainExit", null);
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var188 in this.all) {
            if (!var188.isInZBranch() && var188.parent != null) {
                rooms.push(var188);
            }
        }
        super.createRunicZDoor(null, super.createNode("Shop", null, null, null).addGenData(cast { forcedMerchantType: MerchantType.Heals }), 1, null, null, 23, rooms);
        super.createRunicZDoor(null, super.createNode("Treasure", null, null, null), 2, null, 0, 23, rooms);
        var sRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var223 in this.all) {
            if (!var223.isInZBranch() && var223.parent != null && var223.spawnDistance >= 4) {
                sRooms.push(var223);
            }
        }
        var sn: RoomNode = super.createNode(null, "OssSecret", null, null).addBefore(this.rng.arrayPick((cast sRooms : Array<Dynamic>)), null);
        super.createNode("Corridor", null, 3, null).addBefore(sn, null);
        var story: tool.StoryManager = pr.Game.ME.user.story;
        var var249: Bool = tool.DLC.installMaskCacheDirty;
        if (var249) {
            var var250: Int = 0;
            var var251: Int = 1;
            for (var44 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var44))) {
                    var250 = var250 | var251;
                }
                var251 = var251 << 1;
            }
            tool.DLC.installMask = var250;
            var249 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var265: Int = Type.enumIndex(tool.DLCId.Purple);
        switch (var265) {
            case 0:
                var249 = tool.DLC.installMask & 1 != 0;
            case 1:
                var249 = tool.DLC.installMask & 2 != 0;
            case 2:
                var249 = tool.DLC.installMask & 4 != 0;
            case 3:
                var249 = tool.DLC.installMask & 8 != 0;
            case 4:
                var249 = tool.DLC.installMask & 16 != 0;
        }
        if (var249 && cast(story.getNpcProgress(NpcId.AlucardNpc), Int) >= 2) {
            var parentNode: RoomNode = super.getId("mainExit").parent;
            var cross: RoomNode = this.createCross(null).addBefore(parentNode, null);
            var deathCombat: RoomNode = super.createNode("Combat", null, 23, null);
            deathCombat.set_parent(cross);
            var deathExit: RoomNode = super.createExit("T_DeathArena", null, null, null);
            deathExit.set_parent(deathCombat);
        }
    }
}
