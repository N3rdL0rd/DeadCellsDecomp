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
    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var var78: Null<Int>;
        var var93: Null<Int>;
        var addFlag2: RoomNode = super.createNode(null, "TU_BasicEntrance", null, "start").addFlag(RoomFlag.Outside);
        var addFlag3: RoomNode = super.createNode(null, "TU_LastTeleport", null, "end").addFlag(RoomFlag.Outside);
        addFlag3.set_parent(addFlag2);
        var createExit2: RoomNode = super.createExit("T_AfterTumulus", "TU_ElevatorExit", null, "exitCrypt");
        createExit2.set_parent(addFlag3);
        super.createExit("T_Cliff", "TU_CliffExit", null, "exitCliff").set_parent(createExit2);
        var counter: Int = 0;
        var var47: Int = counter;
        counter++;
        super.createNode("Combat", null, 89, "rock" + var47).addFlag(RoomFlag.Outside).addBefore(super.getId("end"), null);
        var id: RoomNode = super.getId("end");
        var var58: Int = counter;
        counter++;
        this.createLargeBuildingBefore(id, var58, true);
        var id2: RoomNode = super.getId("end");
        var var61: Int = counter;
        counter++;
        this.createBuildingBefore(id2, var61, true);
        var rng2: Rand = this.rng;
        var var65: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var65;
        var arenaFirst: Bool = ((Std.int(var65) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        var id3: RoomNode = super.getId("rockR1");
        if (arenaFirst) {
            var78 = 90;
        } else {
            var78 = 89;
        }
        var var81: Int = counter;
        counter++;
        super.createNode("Combat", null, var78, "rock" + var81).addFlag(RoomFlag.Outside).set_parent(id3);
        if (!arenaFirst) {
            var93 = 90;
        } else {
            var93 = 89;
        }
        var var96: Int = counter;
        counter++;
        var temp: RoomNode = super.createNode("Combat", null, var93, "rock" + var96).addFlag(RoomFlag.Outside).setConstraint(LinkConstraint.LeftOnly);
        temp.set_parent(super.getId("rockL1"));
        return this.nodes.get("start");
    }

    public function createBuildingBefore(tr: RoomNode, counter: Int, withZDoor: Bool): Void {
        var var12: Null<Int>;
        var var36: Null<Int>;
        var parts: Array<RoomNode> = ([] : Array<RoomNode>);
        if (withZDoor) {
            var12 = 87;
        } else {
            var12 = 86;
        }
        super.createNode("Combat", null, var12, "rockL" + counter).addFlag(RoomFlag.Outside).addGenData(cast { shouldBeFlipped: false }).addBefore(tr, null).addToList(parts, null);
        if (withZDoor) {
            var36 = 87;
        } else {
            var36 = 86;
        }
        super.createNode("Combat", null, var36, "rockR" + counter).addFlag(RoomFlag.Outside).addGenData(cast { shouldBeFlipped: true }).addBefore(tr, null).addToList(parts, null).setConstraint(LinkConstraint.RightOnly).setChildPriority(2);
    }

    public function createLargeBuildingBefore(tr: RoomNode, counter: Int, withZDoor: Bool): Void {
        var var12: Null<Int>;
        var var53: Null<Int>;
        var parts: Array<RoomNode> = ([] : Array<RoomNode>);
        if (withZDoor) {
            var12 = 87;
        } else {
            var12 = 86;
        }
        super.createNode("Combat", null, var12, "rockL" + counter).addFlag(RoomFlag.Outside).addGenData(cast { shouldBeFlipped: false }).addBefore(tr, null).addToList(parts, null);
        super.createNode("Combat", null, 88, "rockM" + counter).addFlag(RoomFlag.Outside).addBefore(tr, null).addToList(parts, null);
        if (withZDoor) {
            var53 = 87;
        } else {
            var53 = 86;
        }
        super.createNode("Combat", null, var53, "rockR" + counter).addFlag(RoomFlag.Outside).addGenData(cast { shouldBeFlipped: true }).addBefore(tr, null).addToList(parts, null).setConstraint(LinkConstraint.RightOnly).setChildPriority(2);
    }

    public function replaceByRunicZDoor(roomToFill: RoomNode, content: RoomNode, neededRunes: Int, clue: ZDoorContentClue, combatRooms: Null<Int>, combatGroup: Null<Int>): RoomNode {
        var cross: RoomNode;
        var i: Int;
        var addGenData3: RoomNode;
        var addGenData4: RoomNode;
        var var107: Int;
        var addGenData5: RoomNode;
        var addGenData6: RoomNode;
        if (combatRooms == null) {
            var rlist: RandList = new RandList(this.rng.random, cast null);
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
        roomToFill.addGenData(cast { zDoorType: ZDoorType.BossRune(neededRunes) });
        var start: RoomNode = super.createNode("GenericZDoor", null, null, null).addGenData(cast { zDoorType: ZDoorType.BossRune(neededRunes), specificBiome: "TumulusInt" });
        content.addGenData(cast { specificBiome: "TumulusInt" });
        var sub: RoomNode = start;
        if (combatRooms == null) {
            var addGenData2: RoomNode = super.createNode("Corridor", null, null, null).addGenData(cast { specificBiome: "TumulusInt" });
            addGenData2.set_parent(start);
            cross = addGenData2;
            sub = cross;
            i = 0;
            var var77: Int = cast(combatRooms, Int) - 1;
            while (i < var77) {
                i++;
                addGenData3 = super.createNode("Combat", null, combatGroup, null).addGenData(cast { specificBiome: "TumulusInt" });
                addGenData3.set_parent(sub);
                sub = addGenData3;
            }
            super.createNode("Combat", null, combatGroup, null).addGenData(cast { specificBiome: "TumulusInt" }).set_parent(cross);
        } else {
            var var94: Int = cast(combatRooms, Int);
            switch (var94) {
                case 0:
                case 1:
                    addGenData6 = super.createNode("Combat", null, combatGroup, null).addGenData(cast { specificBiome: "TumulusInt" });
                    addGenData6.set_parent(start);
                    sub = addGenData6;
                default:
                    addGenData4 = super.createNode("Corridor", null, null, null).addGenData(cast { specificBiome: "TumulusInt" });
                    addGenData4.set_parent(start);
                    cross = addGenData4;
                    sub = cross;
                    i = 0;
                    var107 = cast(combatRooms, Int) - 1;
                    while (i < var107) {
                        i++;
                        addGenData5 = super.createNode("Combat", null, combatGroup, null).addGenData(cast { specificBiome: "TumulusInt" });
                        addGenData5.set_parent(sub);
                        sub = addGenData5;
                    }
                    super.createNode("Combat", null, combatGroup, null).addGenData(cast { specificBiome: "TumulusInt" }).set_parent(cross);
            }
        }
        content.set_parent(sub);
        sub = content;
        while (sub.children.length > 0) {
            var subChildren: Array<RoomNode> = cast sub.children;
            sub = sub.children[0];
        }
        if (cast(combatRooms, Int) > 0) {
            var sub1: RoomNode = super.createNode("EntranceTeleport", null, null, null).addGenData(cast { specificBiome: "TumulusInt" });
            sub1.set_parent(sub);
        }
        roomToFill.addZChild(start, clue);
        return roomToFill;
    }

    public override function buildSecondaryRooms(): Void {
        var node: RoomNode = super.getId("rock0");
        var rng2: Rand = this.rng;
        var var29: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var29;
        var shouldFlipped: Bool = ((Std.int(var29) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        super.createNode("Combat", null, 93, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 93, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("rockL1");
        var rng3: Rand = this.rng;
        var var67: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var67;
        shouldFlipped = ((Std.int(var67) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        super.createNode("Combat", null, 92, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Corridor", null, 94, "stonesZDoor").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("rock4");
        shouldFlipped = !shouldFlipped;
        super.createNode("Combat", null, 93, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("rock3");
        var rng4: Rand = this.rng;
        var var169: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var169;
        shouldFlipped = ((Std.int(var169) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        super.createNode("Combat", null, 93, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("rockL2");
        shouldFlipped = !shouldFlipped;
        super.createNode("Combat", null, 92, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 94, "stonesZDoor").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        node = super.getId("end");
        var rng5: Rand = this.rng;
        var var271: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = var271;
        shouldFlipped = ((Std.int(var271) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        super.createNode("Combat", null, 92, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
        super.createNode("Combat", null, 92, "stones").addGenData(cast { shouldBeFlipped: shouldFlipped }).addFlag(RoomFlag.Outside).addBetween(node.parent.uid, node.uid, null);
    }

    public override function addTeleports(): Void {
        var tp: RoomNode;
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var10 in this.all) {
            if (var10.children.length == 0 && !var10.isInZBranch()) {
                var1.push(var10);
            }
        }
        var branches: Array<RoomNode> = var1;
        var room: RoomNode = null;
        for (room_it in branches) {
            room = room_it;
            if (room.rType != "Combat" && room.rType != "Shop") {
                continue;
            }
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
        var addGenData2: RoomNode;
        var zdoorRoom: RoomNode;
        var zDoorClue: ZDoorContentClue;
        var createNode2: RoomNode;
        var createNode5: RoomNode;
        var createNode6: RoomNode;
        var start: RoomNode = super.createNode("GenericZDoor", null, null, null).addGenData(cast { specificBiome: "TumulusInt" });
        var sub1: RoomNode = super.createNode("Shop", null, null, null).addGenData(cast { forcedMerchantType: MerchantType.Heals, specificBiome: "TumulusInt" });
        sub1.set_parent(start);
        var createNode3: RoomNode = super.createNode("EntranceTeleport", null, null, null);
        createNode3.set_parent(sub1);
        sub1 = createNode3.addGenData(cast { specificBiome: "TumulusInt" });
        super.getId("rock0").addZChild(start, ZDoorContentClue.CShop);
        start = super.createNode("GenericZDoor", null, null, null).addGenData(cast { specificBiome: "TumulusInt" });
        var sub: RoomNode = start;
        for (node in super.createCursedChestNodes(1.0)) {
            addGenData2 = node.addGenData(cast { specificBiome: "TumulusInt" });
            addGenData2.set_parent(sub);
            sub = addGenData2;
        }
        var createNode4: RoomNode = super.createNode("EntranceTeleport", null, null, null);
        createNode4.set_parent(sub);
        sub1 = createNode4.addGenData(cast { specificBiome: "TumulusInt" });
        super.getId("stonesZDoor").addZChild(start, ZDoorContentClue.CCursed);
        var nbTreasure: Int = 1;
        var nbShop: Int = 2;
        var zDoorTypeDeck: RandDeck = new RandDeck(this.rng.random);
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
        var var101: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var104 in this.all) {
            if (var104.group != 89 && var104.group != 94 || var104.zChildren.length != 0) {
                continue;
            }
            var101.push(var104);
        }
        var allZDoors: Array<RoomNode> = var101;
        var var117: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var121 in this.all) {
            if (var121.group == 87) {
                var117.push(var121);
            }
        }
        allZDoors = cast allZDoors.concat(var117);
        var var128: Int = nbTreasure + nbShop;
        for (i in 0...var128) {
            zdoorRoom = allZDoors[i];
            start = super.createNode("GenericZDoor", null, null, null).addGenData(cast { specificBiome: "TumulusInt" });
            sub = start;
            zDoorClue = zDoorTypeDeck.pop();
            if (zDoorClue != null) {
                switch (zDoorClue) {
                    case CTreasure:
                        createNode2 = super.createNode("Treasure", null, null, null);
                        createNode2.set_parent(start);
                        sub = createNode2.addGenData(cast { specificBiome: "TumulusInt" });
                    case CShop:
                        createNode5 = super.createNode("Shop", null, null, null);
                        createNode5.set_parent(start);
                        sub = createNode5.addGenData(cast { specificBiome: "TumulusInt" });
                    default:
                }
            }
            createNode6 = super.createNode("EntranceTeleport", null, null, null);
            createNode6.set_parent(sub);
            sub1 = createNode6.addGenData(cast { specificBiome: "TumulusInt" });
            zdoorRoom.addZChild(start, zDoorClue);
        }
        var allAntichambers: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var174 in this.all) {
            if (var174.group == 88) {
                allAntichambers.push(var174);
            }
        }
        if (allAntichambers.length > 0) {
            var zDoor: RoomNode = allAntichambers[0];
            start = super.createNode(null, "TumulusSalleTresorLoot", null, null).addGenData(cast { specificBiome: "TumulusInt", zDoorType: ZDoorType.TumulusAntichamber });
            zDoor.addGenData(cast { zDoorType: ZDoorType.TumulusAntichamber });
            zDoor.addZChild(start, null);
        }
        var var43: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var203 in this.all) {
            if (var203.group == 87 && var203.spawnDistance >= 2 && var203.zChildren.length == 0) {
                var43.push(var203);
            }
        }
        var roomWithoutZDoor: Array<RoomNode> = var43;
        var roomDeck: RandDeck = new RandDeck(this.rng.random);
        for (room in roomWithoutZDoor) {
            roomDeck.push(room);
        }
        roomDeck.shuffle();
        this.replaceByRunicZDoor(roomDeck.pop(), super.createNode("Treasure", null, null, null), 1, null, null, null);
        this.replaceByRunicZDoor(roomDeck.pop(), super.createNode("Treasure", null, null, null), 2, null, null, null);
        this.replaceByRunicZDoor(roomDeck.pop(), super.createNode("Treasure", null, null, null), 3, null, null, null);
    }

    public override function addLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<Dynamic>; @:optional var fxEmitters: Array<Dynamic>; @:optional var levels: Array<Dynamic>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<Dynamic>; var status: Int; var structMode: Int; }, overrideStructMode: Null<Int>): Void {
        var allAntichambers: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var11 in this.all) {
            if (var11.group == 90) {
                allAntichambers.push(var11);
            }
        }
        if (allAntichambers.length > 0) {
            var zDoor: RoomNode = allAntichambers[0];
            var start: RoomNode = super.createNode(null, lore.room, null, null).addGenData(cast { specificBiome: "TumulusInt", zDoorType: ZDoorType.TumulusAntichamber });
            zDoor.addGenData(cast { zDoorType: ZDoorType.TumulusAntichamber });
            if (lore.room == "TumulusPlantsBlood") {
                super.createNode("EntranceTeleport", null, null, null).addGenData(cast { specificBiome: "TumulusInt" }).set_parent(start);
            }
            zDoor.addZChild(start, null);
        }
    }

    public override function finalize(): Void {
        var room: RoomNode;
        var invisiblePlatform: RoomNode;
        var swordArena: RoomNode;
        var start: RoomNode;
        if (!this.user.itemMeta.hasRevealedItem("FlyingSword")) {
            var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
            for (var14 in this.all) {
                if (var14.rType == "Teleport" && var14.children.length == 0) {
                    rooms.push(var14);
                }
            }
            if (rooms.length == 2) {
                if (rooms[0].x < rooms[1].x) {
                    room = rooms[1];
                } else {
                    room = rooms[0];
                }
                invisiblePlatform = super.createNode(null, "TU_InvisiblePlatforms", null, null).addFlag(RoomFlag.Outside);
                swordArena = super.createNode(null, "TU_SwordArena", null, null).addFlag(RoomFlag.Outside).addGenData(cast { zDoorType: ZDoorType.TumulusAntichamber });
                super.createNode(null, "TU_teleportSecret", null, null).addFlag(RoomFlag.Outside).set_parent(swordArena);
                swordArena.set_parent(invisiblePlatform);
                invisiblePlatform.set_parent(room);
                start = super.createNode(null, "FlyingSword", null, null).addGenData(cast { specificBiome: "TumulusInt", zDoorType: ZDoorType.TumulusAntichamber });
                swordArena.addZChild(start, null);
            }
        }
    }
}
