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

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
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
        var self: Bank = this;
        var r: RoomNode;
        this.initUniqueSpecialRooms();
        var i: Int = 0;
        var n: Int = Std.int(this.combatRoomCount * (0.15 + this.rng.rand() * 0.1));
        while (i < n) {
            i++;
            var outsideRoomChance2: Float = this.outsideRoomChance;
            if (this.rng.rand() < (outsideRoomChance2 < 0.0 ? 0.0 : (outsideRoomChance2 > 1.0 ? 1.0 : outsideRoomChance2))) {
                r = super.createNode("Combat", null, 107, null).addBetween("startFloor1", "crossFloor1", null);
            } else {
                r = super.createNode("Combat", null, 108, null).addBetween("startFloor1", "crossFloor1", null).addFlag(RoomFlag.Outside);
            }
            if (this.rng.rand() < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        var createNode2: RoomNode = super.createNode("CursedTreasure", null, null, null);
        var rng10: Rand = this.rng;
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (!item.isInZBranch() && item.hasParent(self.getId("startFloor1"), null) && item.rType != "Shop" && item.rType != "Special" && item.rType != "Teleport") {
                roomNodes.push(item);
            }
        }
        r = createNode2.branchTo(rng10.arraySplice((cast roomNodes : Array<Dynamic>)), null);
        if (this.rng.rand() < 0.5) {
            super.createTeleportBefore(r, null);
        } else {
            super.createTeleportAfter(r, null);
        }
        var roll: Int = this.rng.random(4);
        var n2: Int = this.firstFloorAdditionalRooms - roll;
        this.firstFloorAdditionalRooms = (n2 < 0 ? 0 : (n2 > 3 ? 3 : n2));
        i = 0;
        var n3: Int = roll + 1;
        while (i < n3) {
            i++;
            var outsideRoomChance3: Float = this.outsideRoomChance;
            if (this.rng.rand() < (outsideRoomChance3 < 0.0 ? 0.0 : (outsideRoomChance3 > 1.0 ? 1.0 : outsideRoomChance3))) {
                r = super.createNode("Combat", null, 107, null).addBetween("crossFloor1", "floor1End", null);
            } else {
                r = super.createNode("Combat", null, 108, null).addBetween("crossFloor1", "floor1End", null).addFlag(RoomFlag.Outside);
            }
            if (this.rng.rand() < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        i = 0;
        var n4: Int = this.firstFloorAdditionalRooms + 1;
        while (i < n4) {
            i++;
            var outsideRoomChance4: Float = this.outsideRoomChance;
            if (this.rng.rand() < (outsideRoomChance4 < 0.0 ? 0.0 : (outsideRoomChance4 > 1.0 ? 1.0 : outsideRoomChance4))) {
                r = super.createNode("Combat", null, 107, null).addBetween("crossFloor1", "keycardFloor2", null);
            } else {
                r = super.createNode("Combat", null, 108, null).addBetween("crossFloor1", "keycardFloor2", null).addFlag(RoomFlag.Outside);
            }
            if (this.rng.rand() < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        i = 0;
        var n5: Int = Std.int(this.combatRoomCount * (0.3 + this.rng.rand() * 0.04999999999999999));
        var n6: Int = n5 + this.rng.random(2);
        while (i < n6) {
            i++;
            var outsideRoomChance5: Float = this.outsideRoomChance;
            if (this.rng.rand() < (outsideRoomChance5 < 0.0 ? 0.0 : (outsideRoomChance5 > 1.0 ? 1.0 : outsideRoomChance5))) {
                r = super.createNode("Combat", null, 107, null).addAfter(null, "startFloor2");
            } else {
                r = super.createNode("Combat", null, 108, null).addAfter(null, "startFloor2").addFlag(RoomFlag.Outside);
            }
            this.tryAddUniqueRoom("startFloor2", "floor2End");
            if (this.rng.rand() < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        if (this.rng.rand() < 0.25) {
            super.createNode("Combat", null, 107, null).addBetween("startFloor2", "floor2End", null);
        }
        i = 0;
        var n7: Int = Std.int(this.combatRoomCount * (0.2 + this.rng.rand() * 0.09999999999999998));
        while (i < n7) {
            i++;
            var outsideRoomChance6: Float = this.outsideRoomChance;
            if (this.rng.rand() < (outsideRoomChance6 < 0.0 ? 0.0 : (outsideRoomChance6 > 1.0 ? 1.0 : outsideRoomChance6))) {
                r = super.createNode("Combat", null, 107, null).addAfter(null, "startFloor3");
            } else {
                r = super.createNode("Combat", null, 108, null).addAfter(null, "startFloor3").addFlag(RoomFlag.Outside);
            }
            this.tryAddUniqueRoom("startFloor3", null);
            if (this.rng.rand() < 0.7) {
                r.setConstraint(LinkConstraint.NeverLeft);
            }
        }
        var createNode3: RoomNode = super.createNode(null, "MI_Entrance", 111, "MI_start");
        var rng21: Rand = this.rng;
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (!item2.isInZBranch() && item2.hasParent(self.getId("startFloor3"), null) && item2.rType != "Shop" && item2.rType != "Special" && item2.rType != "Teleport") {
                roomNodes2.push(item2);
            }
        }
        this.miStart = createNode3.branchTo(rng21.arraySplice((cast roomNodes2 : Array<Dynamic>)), null);
        super.createNode("Treasure", "MI_Treasure", 111, "MI_treasure").addAfter(null, "MI_start").addFlag(RoomFlag.DarkRoom);
        super.createNode(null, "MI_Exit", 111, "MI_end").addAfter(null, "MI_treasure").addFlag(RoomFlag.DarkRoom);
        super.createTeleportBefore(this.miStart, null);
        this.buildChallengeRoom();
        i = 0;
        var n8: Int = Std.int(this.combatRoomCount * 0.35);
        while (i < n8) {
            i++;
            r = super.createNode("Combat", null, 107, null).addAfter(null, "startFloor4");
            this.tryAddUniqueRoom("startFloor4", null, true);
        }
        var n9: Int = 2 + this.rng.random(3);
        super.createNode("Combat", null, 11, null).addBetween("startFloor" + n9, "floor" + n9 + "End", null);
        var shopRand: Float = this.rng.rand();
        if (shopRand < 0.33) {
            super.createNode("ShopMimic", null, null, "shopFloor1").addBefore(null, "floor1End");
            super.createNode("Shop", null, null, "shopFloor2").branchBetween("startFloor2", "floor2End", null, "crossFloor2Shop");
            var addGenData2: RoomNode = super.createNode("Shop", null, null, "shopFloor3").addGenData({ forcedMerchantType: MerchantType.Heals });
            var rng9: Rand = this.rng;
            var roomNodes3: Array<RoomNode> = ([] : Array<RoomNode>);
            for (item3 in this.all) {
                if (!item3.isInZBranch() && item3.hasParent(self.getId("startFloor4"), null) && item3.rType != "Shop" && item3.rType != "Special" && item3.rType != "Teleport") {
                    roomNodes3.push(item3);
                }
            }
            addGenData2.branchTo(rng9.arraySplice((cast roomNodes3 : Array<Dynamic>)), null);
        } else {
            if (shopRand < 0.66) {
                super.createNode("Shop", null, null, "shopFloor1").addBefore(null, "floor1End");
                super.createNode("ShopMimic", null, null, "shopFloor2").branchBetween("startFloor2", "floor2End", null, "crossFloor2Shop");
                var addGenData3: RoomNode = super.createNode("Shop", null, null, "shopFloor3").addGenData({ forcedMerchantType: MerchantType.Heals });
                var rng24: Rand = this.rng;
                var roomNodes4: Array<RoomNode> = ([] : Array<RoomNode>);
                for (item4 in this.all) {
                    if (!item4.isInZBranch() && item4.hasParent(self.getId("startFloor4"), null) && item4.rType != "Shop" && item4.rType != "Special" && item4.rType != "Teleport") {
                        roomNodes4.push(item4);
                    }
                }
                addGenData3.branchTo(rng24.arraySplice((cast roomNodes4 : Array<Dynamic>)), null);
            } else {
                super.createNode("Shop", null, null, "shopFloor1").addBefore(null, "floor1End");
                super.createNode("Shop", null, null, "shopFloor2").branchBetween("startFloor2", "floor2End", null, "crossFloor2Shop");
                var addGenData4: RoomNode = super.createNode("ShopMimic", null, null, "shopFloor3").addGenData({ forcedMerchantType: MerchantType.Heals });
                var rng25: Rand = this.rng;
                var roomNodes5: Array<RoomNode> = ([] : Array<RoomNode>);
                for (item5 in this.all) {
                    if (!item5.isInZBranch() && item5.hasParent(self.getId("startFloor4"), null) && item5.rType != "Shop" && item5.rType != "Special" && item5.rType != "Teleport") {
                        roomNodes5.push(item5);
                    }
                }
                addGenData4.branchTo(rng25.arraySplice((cast roomNodes5 : Array<Dynamic>)), null);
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
        var uniqueRoomChance: Float = this.uniqueRoomChance;
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < (uniqueRoomChance < 0.0 ? 0.0 : (uniqueRoomChance > 1.0 ? 1.0 : uniqueRoomChance))) {
            var rng3: Rand = this.rng;
            var uniqueSpecialRoomsLength: Int = this.uniqueSpecialRooms.length;
            var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed2;
            var pickedRoom: String = this.uniqueSpecialRooms[((Std.int(seed2) & 1073741823) : Int) % uniqueSpecialRoomsLength];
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
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var n: Int = 7 + ((Std.int(seed) & 1073741823) : Int) % 2;
        while (i < n) {
            i++;
            super.createNode("Trap_1", null, 111, null).addBetween("MI_start", "MI_treasure", null).addFlag(RoomFlag.DarkRoom);
        }
        super.createNode("Trap_2", null, 111, null).addBetween("MI_start", "MI_treasure", null).addFlag(RoomFlag.DarkRoom);
    }

    public override function addTeleports(): Void {
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            var temp: level.struct.Bank = this;
            if (!item.isInZBranch() && item.parent != null && item.parent != temp.getId("start") && item.parent != temp.getId("hub") && item.parent != temp.getId("end") && !item.hasParent(temp.miStart, null)) {
                roomNodes.push(item);
            }
        }
        var targets: Array<RoomNode> = roomNodes;
        for (r in targets) {
            if (r.calcTypeDistance("Teleport", true) > 2) {
                super.createTeleportBefore(r, null);
            }
        }
    }

    public override function getInsideLoreRoomSpot(): RoomNode {
        var self = this;
        var rng: Rand = this.rng;
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (self.allowLoreRoomBefore(item) && !item.isInZBranch() && item.flags & 8 == 0 && item.parent != null && item.parent != super.getId("hub") && item.parent.flags & 512 == 0 && item.spawnDistance >= 3) {
                roomNodes.push(item);
            }
        }
        return rng.arrayPick((cast roomNodes : Array<Dynamic>));
    }

    public override function allowLoreRoomBefore(r: RoomNode): Bool {
        return r.group != 111;
    }

    public function buildExits(): Void {
        super.createExit("T_Bank", "BankExitDoor", null, "end").addAfter(null, "startFloor2");
    }
}
