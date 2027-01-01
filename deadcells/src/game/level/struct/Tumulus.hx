// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import level.ZDoorContentClue;
import level.ZDoorType;
import libs.Rand;
import libs.RandDeck;
import libs.RandList;

class Tumulus extends level.LevelStruct {
    public function new(user: User, level: Data.Level, rng: Rand) {
        super(user, level, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var addFlag2: RoomNode = super.createNode(null, "TU_BasicEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode(null, "TU_LastTeleport", null, "end").addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        var createExit: RoomNode = super.createExit("T_AfterTumulus", "TU_ElevatorExit", null, "exitCrypt");
        createExit.set_parent(addFlag3);
        super.createExit("T_Cliff", "TU_CliffExit", null, "exitCliff").set_parent(createExit);
        var counter: Int = 0;
        super.createNode("Combat", null, 89, "rock" + counter++).addFlag(RoomFlag.Outside).addBefore(super.getId("end"), null);
        this.createLargeBuildingBefore(super.getId("end"), counter++, true);
        this.createBuildingBefore(super.getId("end"), counter++, true);
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var arenaFirst: Bool = (Std.int(seed) & 1073741823) % 10007 / 10007.0 < 0.5;
        var id3: RoomNode = super.getId("rockR1");
        super.createNode("Combat", null, (arenaFirst ? 90 : 89), "rock" + counter++).addFlag(RoomFlag.Outside).set_parent(id3);
        var temp: RoomNode = super.createNode("Combat", null, (!arenaFirst ? 90 : 89), "rock" + counter++).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.LeftOnly);
        temp.set_parent(super.getId("rockL1"));
        return this.nodes.get("start");
    }

    public function createBuildingBefore(tr: RoomNode, counter: Int, withZDoor: Bool): Void {
        var parts: Array<RoomNode> = ([] : Array<RoomNode>);
        var group: Null<Int> = (withZDoor ? 87 : 86);
        super.createNode("Combat", null, group, "rockL" + counter).addFlag(RoomFlag.Outside).addGenData({ shouldBeFlipped: false }).addBefore(tr, null).addToList(parts, null);
        var group2: Null<Int> = (withZDoor ? 87 : 86);
        super.createNode("Combat", null, group2, "rockR" + counter).addFlag(RoomFlag.Outside).addGenData({ shouldBeFlipped: true }).addBefore(tr, null).addToList(parts, null).setConstraint(LinkConstraint.RightOnly).setChildPriority(2);
    }

    public function createLargeBuildingBefore(tr: RoomNode, counter: Int, withZDoor: Bool): Void {
        var parts: Array<RoomNode> = ([] : Array<RoomNode>);
        var group: Null<Int> = (withZDoor ? 87 : 86);
        super.createNode("Combat", null, group, "rockL" + counter).addFlag(RoomFlag.Outside).addGenData({ shouldBeFlipped: false }).addBefore(tr, null).addToList(parts, null);
        super.createNode("Combat", null, 88, "rockM" + counter).addFlag(RoomFlag.Outside).addBefore(tr, null).addToList(parts, null);
        var group2: Null<Int> = (withZDoor ? 87 : 86);
        super.createNode("Combat", null, group2, "rockR" + counter).addFlag(RoomFlag.Outside).addGenData({ shouldBeFlipped: true }).addBefore(tr, null).addToList(parts, null).setConstraint(LinkConstraint.RightOnly).setChildPriority(2);
    }

    public function replaceByRunicZDoor(roomToFill: RoomNode, content: RoomNode, neededRunes: Int, clue: ZDoorContentClue, combatRooms: Null<Int>, combatGroup: Null<Int>): RoomNode {
        if (combatRooms == null) {
            var rlist: RandList<Int> = new RandList(this.rng.random, cast null);
            rlist.add(0, 15);
            rlist.add(1, 8);
            rlist.add(2, 1);
            combatRooms = rlist.draw(null);
        }
        if (clue == null) {
            if (content.searchChildren("Shop") != null) {
                clue = ZDoorContentClue.CShop;
            }
            if (content.searchChildren("Treasure") != null) {
                clue = ZDoorContentClue.CTreasure;
            }
            if (content.searchChildren("CursedTreasure") != null) {
                clue = ZDoorContentClue.CTreasure;
            }
            if (content.searchChildren("Exit") != null) {
                clue = ZDoorContentClue.CExit;
            }
        }
        roomToFill.group = 87;
        roomToFill.addGenData({ zDoorType: ZDoorType.BossRune(neededRunes) });
        var start: RoomNode = super.createNode("GenericZDoor", null, null, null).addGenData({ zDoorType: ZDoorType.BossRune(neededRunes), specificBiome: "TumulusInt" });
        content.addGenData({ specificBiome: "TumulusInt" });
        var sub: RoomNode = start;
        var cross: RoomNode;
        var i: Int;
        if (combatRooms == null) {
            var addGenData2: RoomNode = super.createNode("Corridor", null, null, null).addGenData({ specificBiome: "TumulusInt" });
            addGenData2.set_parent(start);
            cross = addGenData2;
            sub = cross;
            i = 0;
            var prevCombatRooms: Int = cast(combatRooms, Int) - 1;
            while (i < prevCombatRooms) {
                i++;
                var addGenData3: RoomNode;
                addGenData3 = super.createNode("Combat", null, combatGroup, null).addGenData({ specificBiome: "TumulusInt" });
                addGenData3.set_parent(sub);
                sub = addGenData3;
            }
            super.createNode("Combat", null, combatGroup, null).addGenData({ specificBiome: "TumulusInt" }).set_parent(cross);
        } else {
            var combatRooms2: Int = cast(combatRooms, Int);
            var addGenData4: RoomNode;
            var prevCombatRooms: Int;
            var addGenData6: RoomNode;
            switch (combatRooms2) {
                case 0:
                case 1:
                    addGenData6 = super.createNode("Combat", null, combatGroup, null).addGenData({ specificBiome: "TumulusInt" });
                    addGenData6.set_parent(start);
                    sub = addGenData6;
                default:
                    addGenData4 = super.createNode("Corridor", null, null, null).addGenData({ specificBiome: "TumulusInt" });
                    addGenData4.set_parent(start);
                    cross = addGenData4;
                    sub = cross;
                    i = 0;
                    prevCombatRooms = cast(combatRooms, Int) - 1;
                    while (i < prevCombatRooms) {
                        i++;
                        var addGenData5: RoomNode;
                        addGenData5 = super.createNode("Combat", null, combatGroup, null).addGenData({ specificBiome: "TumulusInt" });
                        addGenData5.set_parent(sub);
                        sub = addGenData5;
                    }
                    super.createNode("Combat", null, combatGroup, null).addGenData({ specificBiome: "TumulusInt" }).set_parent(cross);
            }
        }
        content.set_parent(sub);
        sub = content;
        while (sub.children.length > 0) {
            var subChildren: Array<RoomNode> = cast sub.children;
            sub = sub.children[0];
        }
        if (cast(combatRooms, Int) > 0) {
            var sub2: RoomNode = super.createNode("EntranceTeleport", null, null, null).addGenData({ specificBiome: "TumulusInt" });
            sub2.set_parent(sub);
        }
        roomToFill.addZChild(start, clue);
        return roomToFill;
    }

    public override function buildSecondaryRooms(): Void {
        var node: RoomNode = super.getId("rock0");
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        var shouldFlipped: Bool = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        super.createNode("Combat", null, 93, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 93, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("rockL1");
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        shouldFlipped = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        super.createNode("Combat", null, 92, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Corridor", null, 94, "stonesZDoor").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("rock4");
        shouldFlipped = !shouldFlipped;
        super.createNode("Combat", null, 93, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("rock3");
        var rng4: Rand = this.rng;
        var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = seed3;
        shouldFlipped = ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        super.createNode("Combat", null, 93, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("rockL2");
        shouldFlipped = !shouldFlipped;
        super.createNode("Combat", null, 92, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 94, "stonesZDoor").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("end");
        var rng5: Rand = this.rng;
        var seed4: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = seed4;
        shouldFlipped = ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        super.createNode("Combat", null, 92, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData({ shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
    }

    public override function addTeleports(): Void {
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.children.length == 0 && !item.isInZBranch()) {
                roomNodes.push(item);
            }
        }
        var branches: Array<RoomNode> = roomNodes;
        var room: RoomNode = null;
        for (room2 in branches) {
            room = room2;
            if (room.rType != "Combat" && room.rType != "Shop") {
                continue;
            }
            var tp: RoomNode;
            tp = super.createNode(null, "TU_teleport0", null, null).addFlag(RoomFlag.Outside);
            tp.addAfter(room, null);
        }
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        rooms = cast rooms.concat(cast super.getId("rock0").children);
        rooms = cast rooms.concat(cast super.getId("rockR1").children);
        rooms = cast rooms.concat(cast super.getId("rockR2").children);
        for (r in super.getId("rockL1").children) {
            if (r.uid.substring(0, "stones".length) == "stones") {
                rooms.push(r);
            }
        }
        rooms.push(super.getId("rockL2"));
        rooms.push(super.getId("rockL1"));
        for (room in rooms) {
            super.createNode(null, "TU_teleport0", null, null).addFlag(RoomFlag.Outside).addBefore(room, null);
        }
    }

    public override function buildZChallengeDoors(): Void {
        var start: RoomNode = super.createNode("GenericZDoor", null, null, null).addGenData({ specificBiome: "TumulusInt" });
        var sub2: RoomNode = super.createNode("Shop", null, null, null).addGenData({ forcedMerchantType: MerchantType.Heals, specificBiome: "TumulusInt" });
        sub2.set_parent(start);
        var createNode3: RoomNode = super.createNode("EntranceTeleport", null, null, null);
        createNode3.set_parent(sub2);
        sub2 = createNode3.addGenData({ specificBiome: "TumulusInt" });
        super.getId("rock0").addZChild(start, ZDoorContentClue.CShop);
        start = super.createNode("GenericZDoor", null, null, null).addGenData({ specificBiome: "TumulusInt" });
        var sub: RoomNode = start;
        for (node in super.createCursedChestNodes(1.0)) {
            var addGenData: RoomNode;
            addGenData = node.addGenData({ specificBiome: "TumulusInt" });
            addGenData.set_parent(sub);
            sub = addGenData;
        }
        var createNode4: RoomNode = super.createNode("EntranceTeleport", null, null, null);
        createNode4.set_parent(sub);
        sub2 = createNode4.addGenData({ specificBiome: "TumulusInt" });
        super.getId("stonesZDoor").addZChild(start, ZDoorContentClue.CCursed);
        var nbTreasure: Int = 1;
        var nbShop: Int = 2;
        var zDoorTypeDeck: RandDeck<ZDoorContentClue> = new RandDeck(this.rng.random);
        var i: Int = 0;
        while (i < nbTreasure) {
            i++;
            zDoorTypeDeck.push(ZDoorContentClue.CTreasure);
        }
        i = 0;
        while (i < nbShop) {
            i++;
            zDoorTypeDeck.push(ZDoorContentClue.CShop);
        }
        zDoorTypeDeck.shuffle();
        var roomNodes: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.group != 89 && item.group != 94 || item.zChildren.length != 0) {
                continue;
            }
            roomNodes.push(item);
        }
        var allZDoors: Array<RoomNode> = roomNodes;
        var roomNodes2: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item2 in this.all) {
            if (item2.group == 87) {
                roomNodes2.push(item2);
            }
        }
        allZDoors = cast allZDoors.concat(roomNodes2);
        var n: Int = nbTreasure + nbShop;
        for (i in 0...n) {
            var zdoorRoom: RoomNode;
            zdoorRoom = allZDoors[i];
            start = super.createNode("GenericZDoor", null, null, null).addGenData({ specificBiome: "TumulusInt" });
            sub = start;
            var zDoorClue: ZDoorContentClue;
            zDoorClue = zDoorTypeDeck.pop();
            if (zDoorClue != null) {
                var createNode2: RoomNode;
                var createNode5: RoomNode;
                switch (zDoorClue) {
                    case CTreasure:
                        createNode2 = super.createNode("Treasure", null, null, null);
                        createNode2.set_parent(start);
                        sub = createNode2.addGenData({ specificBiome: "TumulusInt" });
                    case CShop:
                        createNode5 = super.createNode("Shop", null, null, null);
                        createNode5.set_parent(start);
                        sub = createNode5.addGenData({ specificBiome: "TumulusInt" });
                    default:
                }
            }
            var createNode6: RoomNode;
            createNode6 = super.createNode("EntranceTeleport", null, null, null);
            createNode6.set_parent(sub);
            sub2 = createNode6.addGenData({ specificBiome: "TumulusInt" });
            zdoorRoom.addZChild(start, zDoorClue);
        }
        var allAntichambers: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item3 in this.all) {
            if (item3.group == 88) {
                allAntichambers.push(item3);
            }
        }
        if (allAntichambers.length > 0) {
            var zDoor: RoomNode = allAntichambers[0];
            start = super.createNode(null, "TumulusSalleTresorLoot", null, null).addGenData({ specificBiome: "TumulusInt", zDoorType: ZDoorType.TumulusAntichamber });
            zDoor.addGenData({ zDoorType: ZDoorType.TumulusAntichamber });
            zDoor.addZChild(start, null);
        }
        var roomNodes3: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item4 in this.all) {
            if (item4.group == 87 && item4.spawnDistance >= 2 && item4.zChildren.length == 0) {
                roomNodes3.push(item4);
            }
        }
        var roomWithoutZDoor: Array<RoomNode> = roomNodes3;
        var roomDeck: RandDeck<level.RoomNode> = new RandDeck(this.rng.random);
        for (room in roomWithoutZDoor) {
            roomDeck.push(room);
        }
        roomDeck.shuffle();
        this.replaceByRunicZDoor(roomDeck.pop(), super.createNode("Treasure", null, null, null), 1, null, null, null);
        this.replaceByRunicZDoor(roomDeck.pop(), super.createNode("Treasure", null, null, null), 2, null, null, null);
        this.replaceByRunicZDoor(roomDeck.pop(), super.createNode("Treasure", null, null, null), 3, null, null, null);
    }

    public override function addLoreRoom(lore: Data.LoreRoom, overrideStructMode: Null<Int>): Void {
        var allAntichambers: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.group == 90) {
                allAntichambers.push(item);
            }
        }
        if (allAntichambers.length > 0) {
            var zDoor: RoomNode = allAntichambers[0];
            var start: RoomNode = super.createNode(null, lore.roomId.toString(), null, null).addGenData({ specificBiome: "TumulusInt", zDoorType: ZDoorType.TumulusAntichamber });
            zDoor.addGenData({ zDoorType: ZDoorType.TumulusAntichamber });
            if (lore.roomId == Data.RoomKind.TumulusPlantsBlood) {
                super.createNode("EntranceTeleport", null, null, null).addGenData({ specificBiome: "TumulusInt" }).set_parent(start);
            }
            zDoor.addZChild(start, null);
        }
    }

    public override function finalize(): Void {
        if (!this.user.itemMeta.hasRevealedItem("FlyingSword")) {
            var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
            for (item in this.all) {
                if (item.rType == "Teleport" && item.children.length == 0) {
                    rooms.push(item);
                }
            }
            if (rooms.length == 2) {
                var room: RoomNode = (rooms[0].x < rooms[1].x ? rooms[1] : rooms[0]);
                var invisiblePlatform: RoomNode;
                invisiblePlatform = super.createNode(null, "TU_InvisiblePlatforms", null, null).addFlag(RoomFlag.Outside);
                var swordArena: RoomNode;
                swordArena = super.createNode(null, "TU_SwordArena", null, null).addFlag(RoomFlag.Outside).addGenData({ zDoorType: ZDoorType.TumulusAntichamber });
                super.createNode(null, "TU_teleportSecret", null, null).addFlag(RoomFlag.Outside).set_parent(swordArena);
                swordArena.set_parent(invisiblePlatform);
                invisiblePlatform.set_parent(room);
                var start: RoomNode;
                start = super.createNode(null, "FlyingSword", null, null).addGenData({ specificBiome: "TumulusInt", zDoorType: ZDoorType.TumulusAntichamber });
                swordArena.addZChild(start, null);
            }
        }
    }
}
