// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import libs.Rand;

class Bank extends level.LevelStruct {
    public var miStart: RoomNode;
    public var uniqueSpecialRooms: Array<String>;
    public var uniqueRoomChance: Float;
    public var outsideRoomChance: Float;
    public var combatRoomCount: Int;
    public var firstFloorAdditionalRooms: Int;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        this.firstFloorAdditionalRooms = 3;
        this.combatRoomCount = 10;
        this.outsideRoomChance = 0.7;
        this.uniqueRoomChance = 0.0;
        this.uniqueSpecialRooms = ([] : Array<String>);
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var hub: RoomNode = super.createNode(null, "BankElevatorHub", null, "hub").addFlag(RoomFlag.Outside);
        var createNode2: RoomNode = super.createNode(null, "BankEntranceFall", null, "start");
        var createNode3: RoomNode = super.createNode(null, "BankEntranceCounter", null, "keycardFloor1");
        createNode3.set_parent(createNode2);
        var createNode4: RoomNode = super.createNode(null, "Teleport_LR1", null, null);
        createNode4.set_parent(createNode3);
        hub.set_parent(createNode4);
        super.createNode(null, "BankKeycardDoor_Floor1", null, "entryFloor1").set_parent(hub);
        super.createNode(null, "BankKeycardDoor_Floor2", null, "entryFloor2").set_parent(hub);
        super.createNode(null, "BankKeycardDoor_Floor3", null, "entryFloor3").set_parent(hub);
        super.createNode(null, "BankMoneyDoor_Floor4", null, "entryFloor4").set_parent(hub);
        super.createNode("Teleport", null, 107, "startFloor" + 1).addFlag(RoomFlag.Outside).addAfter(null, "entryFloor" + 1);
        super.createNode("Teleport", null, 107, "startFloor" + 2).addFlag(RoomFlag.Outside).addAfter(null, "entryFloor" + 2);
        super.createNode("Teleport", null, 107, "startFloor" + 3).addFlag(RoomFlag.Outside).addAfter(null, "entryFloor" + 3);
        super.createNode("Teleport", null, 107, "startFloor" + 4).addFlag(RoomFlag.Outside).addAfter(null, "entryFloor" + 4);
        this.buildExits();
        super.createNode("Teleport", null, null, "floor1End").addAfter(null, "startFloor1");
        super.createNode("Teleport", null, null, "floor3End").addAfter(null, "startFloor3");
        super.createNode("MultiTreasure", null, null, "floor4End").addAfter(null, "startFloor4");
        super.createNode("Special", null, 109, "keycardFloor2").branchBetween("startFloor1", "floor1End", null, "crossFloor1");
        super.createNode("Special", null, 110, "floor2End").addAfter(null, "startFloor2");
        return this.nodes.get("start");
    }

    public override function buildSecondaryRooms(): Void {
        var r: RoomNode;
        var var104: Float;
        var var211: Float;
        var var269: Float;
        var var352: Float;
        var var455: Float;
        var addGenData3: RoomNode;
        var rng24: Rand;
        var var666: Array<RoomNode>;
        var addGenData4: RoomNode;
        var rng25: Rand;
        var var722: Array<RoomNode>;
        this.initUniqueSpecialRooms();
        var i: Int = 0;
        var rng2: Rand = this.rng;
        var var62: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var62;
        var var74: Int = Std.int(this.combatRoomCount * (0.15 + ((Std.int(var62) & 1073741823) : Int) % 10007 / 10007.0 * 0.1));
        while (i < var74) {
            i++;
            var outsideRoomChance2: Float = this.outsideRoomChance;
            var rng3: Rand = this.rng;
            var seed2: Float = rng3.seed;
            var var78: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var78;
            if (((Std.int(var78) & 1073741823) : Int) % 10007 / 10007.0 < (outsideRoomChance2 < 0.0 ? 0.0 : (outsideRoomChance2 > 1.0 ? 1.0 : outsideRoomChance2))) {
                r = super.createNode("Combat", null, 107, null).addBetween("startFloor1", "crossFloor1", null);
            } else {
                r = super.createNode("Combat", null, 108, null).addBetween("startFloor1", "crossFloor1", null).addFlag(RoomFlag.Outside);
            }
            var rng4: Rand = this.rng;
            var seed3: Float = rng4.seed;
            var104 = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var104;
            if (((Std.int(var104) & 1073741823) : Int) % 10007 / 10007.0 < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        var createNode2: RoomNode = super.createNode("CursedTreasure", null, null, null);
        var rng10: Rand = this.rng;
        var var29: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var123 in this.all) {
            if (!var123.isInZBranch() && var123.hasParent(super.getId("startFloor1"), null) && var123.rType != "Shop" && var123.rType != "Special" && var123.rType != "Teleport") {
                var29.push(var123);
            }
        }
        r = createNode2.branchTo(rng10.arraySplice((cast var29 : Array<Dynamic>)), null);
        var rng11: Rand = this.rng;
        var var140: Float = (rng11.seed * 16807.0) % 2147483647.0;
        rng11.seed = var140;
        if (((Std.int(var140) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
            super.createTeleportBefore(r, null);
        } else {
            super.createTeleportAfter(r, null);
        }
        var rng12: Rand = this.rng;
        var var159: Float = (rng12.seed * 16807.0) % 2147483647.0;
        rng12.seed = var159;
        var var164: Int = ((Std.int(var159) & 1073741823) : Int) % 4;
        var var166: Int = this.firstFloorAdditionalRooms - var164;
        this.firstFloorAdditionalRooms = (var166 < 0 ? 0 : (var166 > 3 ? 3 : var166));
        i = 0;
        var var171: Int = var164 + 1;
        while (i < var171) {
            i++;
            var outsideRoomChance3: Float = this.outsideRoomChance;
            var rng5: Rand = this.rng;
            var seed4: Float = rng5.seed;
            var var177: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var177;
            if (((Std.int(var177) & 1073741823) : Int) % 10007 / 10007.0 < (outsideRoomChance3 < 0.0 ? 0.0 : (outsideRoomChance3 > 1.0 ? 1.0 : outsideRoomChance3))) {
                r = super.createNode("Combat", null, 107, null).addBetween("crossFloor1", "floor1End", null);
            } else {
                r = super.createNode("Combat", null, 108, null).addBetween("crossFloor1", "floor1End", null).addFlag(RoomFlag.Outside);
            }
            var rng6: Rand = this.rng;
            var seed5: Float = rng6.seed;
            var211 = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var211;
            if (((Std.int(var211) & 1073741823) : Int) % 10007 / 10007.0 < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        i = 0;
        var var225: Int = this.firstFloorAdditionalRooms + 1;
        while (i < var225) {
            i++;
            var outsideRoomChance4: Float = this.outsideRoomChance;
            var rng13: Rand = this.rng;
            var seed6: Float = rng13.seed;
            var var232: Float = (rng13.seed * 16807.0) % 2147483647.0;
            rng13.seed = var232;
            if (((Std.int(var232) & 1073741823) : Int) % 10007 / 10007.0 < (outsideRoomChance4 < 0.0 ? 0.0 : (outsideRoomChance4 > 1.0 ? 1.0 : outsideRoomChance4))) {
                r = super.createNode("Combat", null, 107, null).addBetween("crossFloor1", "keycardFloor2", null);
            } else {
                r = super.createNode("Combat", null, 108, null).addBetween("crossFloor1", "keycardFloor2", null).addFlag(RoomFlag.Outside);
            }
            var rng14: Rand = this.rng;
            var seed7: Float = rng14.seed;
            var269 = (rng14.seed * 16807.0) % 2147483647.0;
            rng14.seed = var269;
            if (((Std.int(var269) & 1073741823) : Int) % 10007 / 10007.0 < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        i = 0;
        var rng15: Rand = this.rng;
        var var286: Float = (rng15.seed * 16807.0) % 2147483647.0;
        rng15.seed = var286;
        var var302: Int = Std.int(this.combatRoomCount * (0.3 + ((Std.int(var286) & 1073741823) : Int) % 10007 / 10007.0 * 0.04999999999999999));
        var rng16: Rand = this.rng;
        var var308: Float = (rng16.seed * 16807.0) % 2147483647.0;
        rng16.seed = var308;
        var var314: Int = var302 + ((Std.int(var308) & 1073741823) : Int) % 2;
        while (i < var314) {
            i++;
            var outsideRoomChance5: Float = this.outsideRoomChance;
            var rng7: Rand = this.rng;
            var seed8: Float = rng7.seed;
            var var319: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = var319;
            if (((Std.int(var319) & 1073741823) : Int) % 10007 / 10007.0 < (outsideRoomChance5 < 0.0 ? 0.0 : (outsideRoomChance5 > 1.0 ? 1.0 : outsideRoomChance5))) {
                r = super.createNode("Combat", null, 107, null).addAfter(null, "startFloor2");
            } else {
                r = super.createNode("Combat", null, 108, null).addAfter(null, "startFloor2").addFlag(RoomFlag.Outside);
            }
            this.tryAddUniqueRoom("startFloor2", "floor2End");
            var rng8: Rand = this.rng;
            var seed9: Float = rng8.seed;
            var352 = (rng8.seed * 16807.0) % 2147483647.0;
            rng8.seed = var352;
            if (((Std.int(var352) & 1073741823) : Int) % 10007 / 10007.0 < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        var rng17: Rand = this.rng;
        var var369: Float = (rng17.seed * 16807.0) % 2147483647.0;
        rng17.seed = var369;
        if (((Std.int(var369) & 1073741823) : Int) % 10007 / 10007.0 < 0.25) {
            super.createNode("Combat", null, 107, null).addBetween("startFloor2", "floor2End", null);
        }
        i = 0;
        var rng18: Rand = this.rng;
        var var394: Float = (rng18.seed * 16807.0) % 2147483647.0;
        rng18.seed = var394;
        var var410: Int = Std.int(this.combatRoomCount * (0.2 + ((Std.int(var394) & 1073741823) : Int) % 10007 / 10007.0 * 0.09999999999999998));
        while (i < var410) {
            i++;
            var outsideRoomChance6: Float = this.outsideRoomChance;
            var rng19: Rand = this.rng;
            var seed10: Float = rng19.seed;
            var var417: Float = (rng19.seed * 16807.0) % 2147483647.0;
            rng19.seed = var417;
            if (((Std.int(var417) & 1073741823) : Int) % 10007 / 10007.0 < (outsideRoomChance6 < 0.0 ? 0.0 : (outsideRoomChance6 > 1.0 ? 1.0 : outsideRoomChance6))) {
                r = super.createNode("Combat", null, 107, null).addAfter(null, "startFloor3");
            } else {
                r = super.createNode("Combat", null, 108, null).addAfter(null, "startFloor3").addFlag(RoomFlag.Outside);
            }
            this.tryAddUniqueRoom("startFloor3", null);
            var rng20: Rand = this.rng;
            var seed11: Float = rng20.seed;
            var455 = (rng20.seed * 16807.0) % 2147483647.0;
            rng20.seed = var455;
            if (((Std.int(var455) & 1073741823) : Int) % 10007 / 10007.0 < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        var createNode3: RoomNode = super.createNode(null, "MI_Entrance", 111, "MI_start");
        var rng21: Rand = this.rng;
        var var477: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var481 in this.all) {
            if (!var481.isInZBranch() && var481.hasParent(super.getId("startFloor3"), null) && var481.rType != "Shop" && var481.rType != "Special" && var481.rType != "Teleport") {
                var477.push(var481);
            }
        }
        this.miStart = createNode3.branchTo(rng21.arraySplice((cast var477 : Array<Dynamic>)), null);
        super.createNode("Treasure", "MI_Treasure", 111, "MI_treasure").addAfter(null, "MI_start").addFlag(RoomFlag.DarkRoom);
        super.createNode(null, "MI_Exit", 111, "MI_end").addAfter(null, "MI_treasure").addFlag(RoomFlag.DarkRoom);
        super.createTeleportBefore(this.miStart, null);
        this.buildChallengeRoom();
        i = 0;
        var var526: Int = Std.int(this.combatRoomCount * 0.35);
        while (i < var526) {
            i++;
            r = super.createNode("Combat", null, 107, null).addAfter(null, "startFloor4");
            this.tryAddUniqueRoom("startFloor4", null, true);
        }
        var rng22: Rand = this.rng;
        var var543: Float = (rng22.seed * 16807.0) % 2147483647.0;
        rng22.seed = var543;
        var var550: Int = 2 + ((Std.int(var543) & 1073741823) : Int) % 3;
        super.createNode("Combat", null, 11, null).addBetween("startFloor" + var550, "floor" + var550 + "End", null);
        var rng23: Rand = this.rng;
        var var576: Float = (rng23.seed * 16807.0) % 2147483647.0;
        rng23.seed = var576;
        var shopRand: Float = ((Std.int(var576) & 1073741823) : Int) % 10007 / 10007.0;
        if (shopRand < 0.33) {
            super.createNode("ShopMimic", null, null, "shopFloor1").addBefore(null, "floor1End");
            super.createNode("Shop", null, null, "shopFloor2").branchBetween("startFloor2", "floor2End", null, "crossFloor2Shop");
            var addGenData2: RoomNode = super.createNode("Shop", null, null, "shopFloor3").addGenData({ forcedMerchantType: MerchantType.Heals });
            var rng9: Rand = this.rng;
            var var612: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var616 in this.all) {
                if (!var616.isInZBranch() && var616.hasParent(super.getId("startFloor4"), null) && var616.rType != "Shop" && var616.rType != "Special" && var616.rType != "Teleport") {
                    var612.push(var616);
                }
            }
            addGenData2.branchTo(rng9.arraySplice((cast var612 : Array<Dynamic>)), null);
        } else {
            if (shopRand < 0.66) {
                super.createNode("Shop", null, null, "shopFloor1").addBefore(null, "floor1End");
                super.createNode("ShopMimic", null, null, "shopFloor2").branchBetween("startFloor2", "floor2End", null, "crossFloor2Shop");
                addGenData3 = super.createNode("Shop", null, null, "shopFloor3").addGenData({ forcedMerchantType: MerchantType.Heals });
                rng24 = this.rng;
                var666 = ([] : Array<RoomNode>);
                for (var671 in this.all) {
                    if (!var671.isInZBranch() && var671.hasParent(super.getId("startFloor4"), null) && var671.rType != "Shop" && var671.rType != "Special" && var671.rType != "Teleport") {
                        var666.push(var671);
                    }
                }
                addGenData3.branchTo(rng24.arraySplice((cast var666 : Array<Dynamic>)), null);
            } else {
                super.createNode("Shop", null, null, "shopFloor1").addBefore(null, "floor1End");
                super.createNode("Shop", null, null, "shopFloor2").branchBetween("startFloor2", "floor2End", null, "crossFloor2Shop");
                addGenData4 = super.createNode("ShopMimic", null, null, "shopFloor3").addGenData({ forcedMerchantType: MerchantType.Heals });
                rng25 = this.rng;
                var722 = ([] : Array<RoomNode>);
                for (var727 in this.all) {
                    if (!var727.isInZBranch() && var727.hasParent(super.getId("startFloor4"), null) && var727.rType != "Shop" && var727.rType != "Special" && var727.rType != "Teleport") {
                        var722.push(var727);
                    }
                }
                addGenData4.branchTo(rng25.arraySplice((cast var722 : Array<Dynamic>)), null);
            }
        }
    }

    public function initUniqueSpecialRooms(): Void {
        this.uniqueSpecialRooms.push("BankSpecial1");
        this.uniqueSpecialRooms.push("BankSpecial3");
        this.uniqueSpecialRooms.push("BankSpecial4");
        this.uniqueSpecialRooms.push("BankSpecial5");
    }

    public function tryAddUniqueRoom(afterNode: String, between: String, higherChanceToSpawn: Bool = false): Void {
        if (this.uniqueSpecialRooms.length <= 0) {
            return;
        }
        var uniqueRoomChance2: Float = this.uniqueRoomChance;
        var rng2: Rand = this.rng;
        var var28: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var28;
        if (((Std.int(var28) & 1073741823) : Int) % 10007 / 10007.0 < (uniqueRoomChance2 < 0.0 ? 0.0 : (uniqueRoomChance2 > 1.0 ? 1.0 : uniqueRoomChance2))) {
            var rng3: Rand = this.rng;
            var uniqueSpecialRoomsLength: Int = this.uniqueSpecialRooms.length;
            var var44: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var44;
            var pickedRoom: String = this.uniqueSpecialRooms[((Std.int(var44) & 1073741823) : Int) % uniqueSpecialRoomsLength];
            if (between == null) {
                super.createNode(null, pickedRoom, null, null).addAfter(null, afterNode);
            } else {
                super.createNode(null, pickedRoom, null, null).addBetween(afterNode, between, null);
            }
            this.uniqueSpecialRooms.remove(pickedRoom);
            this.uniqueRoomChance = 0.0;
        } else {
            this.uniqueRoomChance += (higherChanceToSpawn ? 0.35 : 0.06);
        }
    }

    public function buildChallengeRoom(): Void {
        var i: Int = 0;
        var rng2: Rand = this.rng;
        var var17: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var17;
        var var21: Int = 7 + ((Std.int(var17) & 1073741823) : Int) % 2;
        while (i < var21) {
            i++;
            super.createNode("Trap_1", null, 111, null).addBetween("MI_start", "MI_treasure", null).addFlag(RoomFlag.DarkRoom);
        }
        super.createNode("Trap_2", null, 111, null).addBetween("MI_start", "MI_treasure", null).addFlag(RoomFlag.DarkRoom);
    }

    public override function addTeleports(): Void {
        var var3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            var temp: level.struct.Bank = this;
            if (!var10.isInZBranch() && var10.parent != null && var10.parent != temp.getId("start") && var10.parent != temp.getId("hub") && var10.parent != temp.getId("end") && !var10.hasParent(temp.miStart, null)) {
                var3.push(var10);
            }
        }
        var targets: Array<RoomNode> = var3;
        for (r in targets) {
            if (r.calcTypeDistance("Teleport", true) > 2) {
                super.createTeleportBefore(r, null);
            }
        }
    }

    public override function getInsideLoreRoomSpot(): RoomNode {
        var self = this;
        var rng2: Rand = this.rng;
        var var3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (self.allowLoreRoomBefore(var10) && !var10.isInZBranch() && var10.flags & 8 == 0 && var10.parent != null && var10.parent != super.getId("hub") && var10.parent.flags & 512 == 0 && var10.spawnDistance >= 3) {
                var3.push(var10);
            }
        }
        return rng2.arrayPick((cast var3 : Array<Dynamic>));
    }

    public override function allowLoreRoomBefore(r: RoomNode): Bool {
        return r.group != 111;
    }

    public function buildExits(): Void {
        super.createExit("T_Bank", "BankExitDoor", null, "end").addAfter(null, "startFloor2");
    }
}
