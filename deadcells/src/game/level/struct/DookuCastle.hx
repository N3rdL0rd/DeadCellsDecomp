// This file has been completely decompiled.
package level.struct;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.RoomNode;
import level.ZDoorContentClue;
import level.ZDoorType;
import level.struct.SpecialRoomFloor;
import libs.Rand;
import libs.StdUtils.ArrayStd;
import libs.misc.Lib;

class DookuCastle extends level.LevelStruct {
    public var wantedSpecialRooms: haxe.ds.EnumValueMap<Dynamic,Array<Dynamic>>;
    public var chosenSpecialRooms: haxe.ds.EnumValueMap<Dynamic,Array<Dynamic>>;
    public var specialRoomsCount: haxe.ds.EnumValueMap<Dynamic,Int>;
    public var combatRoomCountBeforeCross: Int;
    public var combatRoomCountBeforeBigRoom: Int;
    public var combatRoomCountBeforeSpecialRoom: Int;
    public var bigRoom0Size: Array<Int>;
    public var bigRoom1Size: Array<Int>;
    public var bcDoor1Type: String;
    public var bcDoor2Type: String;
    public var bcDoor2Shop: MerchantType;
    public var bcDoor4Type: String;
    public var exitRoom: String;
    public var bigRoomCount: Int;
    public var crossGroup: Int;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        this.bigRoomCount = 0;
        this.exitRoom = "DookuCastleExit";
        this.bcDoor4Type = "Treasure";
        this.bcDoor2Shop = MerchantType.Heals;
        this.bcDoor2Type = "Shop";
        this.bcDoor1Type = "Treasure";
        this.bigRoom1Size = [3, 3];
        this.bigRoom0Size = [3, 3];
        this.combatRoomCountBeforeSpecialRoom = 1;
        this.combatRoomCountBeforeBigRoom = 1;
        this.combatRoomCountBeforeCross = 1;
        var enumValueMap: haxe.ds.EnumValueMap<Dynamic,Int> = new haxe.ds.EnumValueMap<Dynamic,Int>();
        enumValueMap.set(SpecialRoomFloor.First, 4);
        enumValueMap.set(SpecialRoomFloor.Second, 4);
        this.specialRoomsCount = enumValueMap;
        var enumValueMap2: haxe.ds.EnumValueMap<Dynamic,Array<Dynamic>> = new haxe.ds.EnumValueMap<Dynamic,Array<Dynamic>>();
        enumValueMap2.set(SpecialRoomFloor.First, (["lore room", "cursed treasure"] : Array<String>));
        enumValueMap2.set(SpecialRoomFloor.Second, (["exitDeath"] : Array<String>));
        enumValueMap2.set(SpecialRoomFloor.Both, (["shop", "ram rune", "vine rune", "exitBlackBridge", ""] : Array<String>));
        this.wantedSpecialRooms = enumValueMap2;
        super(user, level_, rng);
        this.chosenSpecialRooms = this.wantedSpecialRooms;
    }

    public override function buildMainRooms(): RoomNode {
        this.addCorridorsBeforeRunicZDoors = false;
        this.crossGroup = 119;
        this.computeChosenSpecialRooms();
        var createNode2: RoomNode = super.createNode(null, "DookuCastleEntrance", null, "start");
        var createNode3: RoomNode = super.createNode(null, "DookuCastleBuerCorridor", null, null);
        createNode3.set_parent(createNode2);
        super.createNode(null, "DookuCastleBuerCorridorTP", null, "buerCorridor").set_parent(createNode3);
        this.buildBigRoomAfter(super.getId("buerCorridor"), this.bigRoom0Size[0], this.bigRoom0Size[1], 3);
        this.buildBigRoomAfter(super.getId("bigRoom0-ExitTop0"), this.bigRoom1Size[0], this.bigRoom1Size[1], 2, false, false);
        this.getSpecialRoom(SpecialRoomFloor.First, "specialRoom0").branchBetween("bigRoom0-ExitTop0", "bigRoom1-Entrance", null, "cross0").parent.setConstraint(LinkConstraint.LeftOnly);
        super.createNode(null, "DookuCastleFakeBigRoomEnd", null, "bigRoom1-Extension").addAfter(super.getId("bigRoom0-ExitTop1"), null);
        super.createNode("Teleport", null, 125, "bigRoom1-ExitEnd").addAfter(super.getId("bigRoom1-Extension"), null);
        this.getSpecialRoom(SpecialRoomFloor.First, "specialRoom1").branchBetween("bigRoom0-ExitTop1", "bigRoom1-Extension", null, "cross1").parent.setConstraint(LinkConstraint.RightOnly);
        var id: RoomNode = super.getId("bigRoom0-ExitEnd");
        this.getSpecialRoom(SpecialRoomFloor.First, "specialRoom2").set_parent(id);
        this.getSpecialRoom(SpecialRoomFloor.Second, "specialRoom3", true).addAfter(super.getId("bigRoom1-ExitTop0"), null);
        this.crossGroup = 120;
        this.getSpecialRoom(SpecialRoomFloor.Second, "specialRoom4", true).branchBetween("bigRoom1-ExitTop0", "specialRoom3", null, "cross2").parent.setConstraint(LinkConstraint.LeftOnly);
        var id2: RoomNode = super.getId("bigRoom1-ExitTop1");
        this.getSpecialRoom(SpecialRoomFloor.Second, "specialRoom5", true).set_parent(id2);
        this.getSpecialRoom(SpecialRoomFloor.Second, "specialRoom6", true).branchBetween("bigRoom1-ExitTop1", "specialRoom5", null, "cross3").parent.setConstraint(LinkConstraint.RightOnly);
        var id3: RoomNode = super.getId("bigRoom1-ExitEnd");
        this.getSpecialRoom(SpecialRoomFloor.First, "specialRoom7").set_parent(id3);
        return super.getId("start");
    }

    public override function buildSecondaryRooms(): Void {
        var room: RoomNode = null;
        for (room_it in super.addRooms("Combat", null, 119, this.combatRoomCountBeforeCross, "bigRoom0-ExitTop0", "cross0", null)) {
            room = room_it;
            room.setConstraint(LinkConstraint.LeftOnly);
        }
        super.addRooms("Combat", null, 119, this.combatRoomCountBeforeSpecialRoom, "cross0", "specialRoom0", null);
        super.addRooms("Combat", null, 126, this.combatRoomCountBeforeBigRoom, "cross0", "bigRoom1-Entrance", null);
        var room: RoomNode = null;
        for (room_it in super.addRooms("Combat", null, 119, this.combatRoomCountBeforeCross, "bigRoom0-ExitTop1", "cross1", null)) {
            room = room_it;
            room.setConstraint(LinkConstraint.RightOnly);
        }
        super.addRooms("Combat", null, 119, this.combatRoomCountBeforeSpecialRoom, "cross1", "specialRoom1", null);
        super.addRooms("Combat", null, 126, this.combatRoomCountBeforeBigRoom, "cross1", "bigRoom1-Extension", null);
        super.addRooms("Combat", null, 119, this.combatRoomCountBeforeSpecialRoom, "bigRoom0-ExitEnd", "specialRoom2", null);
        var room: RoomNode = null;
        for (room_it in super.addRooms("Combat", null, 119, this.combatRoomCountBeforeCross, "bigRoom1-ExitTop0", "cross2", null)) {
            room = room_it;
            room.setConstraint(LinkConstraint.LeftOnly);
        }
        var room: RoomNode = null;
        for (room_it in super.addRooms("Combat", null, 121, this.combatRoomCountBeforeSpecialRoom, "cross2", "specialRoom3", null)) {
            room = room_it;
            room.addFlag(RoomFlag.Outside);
        }
        var room: RoomNode = null;
        for (room_it in super.addRooms("Combat", null, 121, this.combatRoomCountBeforeSpecialRoom, "cross2", "specialRoom4", null)) {
            room = room_it;
            room.addFlag(RoomFlag.Outside);
        }
        var room: RoomNode = null;
        for (room_it in super.addRooms("Combat", null, 119, this.combatRoomCountBeforeCross, "bigRoom1-ExitTop1", "cross3", null)) {
            room = room_it;
            room.setConstraint(LinkConstraint.RightOnly);
        }
        var room: RoomNode = null;
        for (room_it in super.addRooms("Combat", null, 121, this.combatRoomCountBeforeSpecialRoom, "cross3", "specialRoom5", null)) {
            room = room_it;
            room.addFlag(RoomFlag.Outside);
        }
        for (room in super.addRooms("Combat", null, 121, this.combatRoomCountBeforeSpecialRoom, "cross3", "specialRoom6", null)) {
            room.addFlag(RoomFlag.Outside);
        }
        super.addRooms("Combat", null, 119, this.combatRoomCountBeforeSpecialRoom, "bigRoom1-ExitEnd", "specialRoom7", null);
        var isRoomNodeInBigRoomGroup: ((RoomNode) -> Bool) = __anon_33538;
        var rooms: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var13 in this.all) {
            if (!var13.isInZBranch() && var13.spawnDistance > 2 && var13.parent != null && var13.rType != "Special" && var13.parent.rType != "BreakableGroundGate" && !isRoomNodeInBigRoomGroup(var13)) {
                rooms.push(var13);
            }
        }
        this.createRunicZDoor(119, super.createNode(this.bcDoor1Type, null, null, null), 1, null, 0, null, rooms);
        this.createRunicZDoor(119, super.createNode(this.bcDoor2Type, null, null, null).addGenData({ forcedMerchantType: this.bcDoor2Shop }), 2, null, 0, null, rooms);
        this.createRunicZDoor(119, super.createNode(this.bcDoor4Type, null, null, null), 4, null, 0, null, rooms);
    }

    public override function createRunicZDoor(zDoorGroup: Null<Int>, content: RoomNode, neededRunes: Int, clue: ZDoorContentClue, combatRooms: Null<Int>, combatGroup: Null<Int>, beforeTargets: Array<Dynamic>): RoomNode {
        var rn: RoomNode = super.createRunicZDoor(zDoorGroup, content, neededRunes, clue, combatRooms, combatGroup, cast beforeTargets);
        if (rn.parent.flags & 8 != 0) {
            rn.addFlag(RoomFlag.Outside);
        }
        if (rn.children != null) {
            rn.setConstraint(rn.children[0].parentLinkConstraint);
        }
        return rn;
    }

    public function computeChosenSpecialRooms(): Void {
        var floor: { function hasNext(): Bool; function next(): SpecialRoomFloor; } = this.specialRoomsCount.keys();
        while (floor.hasNext()) {
            var floor1: SpecialRoomFloor = floor.next();
            var roomCount: Int = (cast(this.specialRoomsCount.get(floor1), Int) : Int) - (this.chosenSpecialRooms.get(floor1) : Array<Dynamic>).length;
            if (roomCount == 0) {
                continue;
            }
            Lib.shuffleArray((cast this.chosenSpecialRooms.get(SpecialRoomFloor.Both) : Array<Dynamic>), this.rng.random);
            var chosenSpecialRooms2: haxe.Constraints.IMap<Dynamic, Dynamic> = this.chosenSpecialRooms;
            var concat2: Array<Dynamic> = (this.chosenSpecialRooms.get(floor1) : Array<Dynamic>).concat((this.chosenSpecialRooms.get(SpecialRoomFloor.Both) : Array<Dynamic>).slice(0, roomCount));
            (cast chosenSpecialRooms2 : haxe.ds.EnumValueMap<Dynamic,Dynamic>).set(floor1, concat2);
            var chosenSpecialRooms3: haxe.Constraints.IMap<Dynamic, Dynamic> = this.chosenSpecialRooms;
            var slice2: Array<Dynamic> = (this.chosenSpecialRooms.get(SpecialRoomFloor.Both) : Array<Dynamic>).slice(roomCount, null);
            (cast chosenSpecialRooms3 : haxe.ds.EnumValueMap<Dynamic,Dynamic>).set(SpecialRoomFloor.Both, slice2);
            Lib.shuffleArray((cast this.chosenSpecialRooms.get(floor1) : Array<Dynamic>), this.rng.random);
        }
    }

    public function getSpecialRoom(floor: SpecialRoomFloor, uid: String, outside: Bool = false): RoomNode {
        var id: String = (this.chosenSpecialRooms.get(floor) : Array<Dynamic>).shift();
        var group: Int = (outside ? 121 : 119);
        var rn: RoomNode;
        if (id == null) {
            rn = super.createNode("Teleport", null, group, uid);
        } else {
            var nodes: Array<RoomNode>;
            var canHaveBlackBridge: Bool;
            var corridor: RoomNode;
            var room: RoomNode;
            var treasure: RoomNode;
            switch (id) {
                case "cursed treasure":
                    nodes = super.createCursedChestNodes(0.1);
                    if (nodes.length >= 1) {
                        rn = nodes[0];
                        rn.setUID(uid);
                        rn.group = group;
                    } else {
                        rn = super.createNode("Teleport", null, group, uid);
                    }
                case "exitBlackBridge":
                    canHaveBlackBridge = cast(pr.Game.ME.user.story.getNpcProgress(NpcId.AlucardNpc), Int) >= 2;
                    if (canHaveBlackBridge) {
                        rn = super.createExit("T_Bridge", "DookuCastleCommonExit", null, uid);
                    } else {
                        rn = super.createNode("Teleport", null, group, uid);
                    }
                case "exitDeath":
                    outside = true;
                    rn = super.createExit("T_DeathArena", this.exitRoom, null, uid);
                case "exitDooku":
                    outside = true;
                    rn = super.createExit("T_DookuArena", this.exitRoom, null, uid);
                case "lore room":
                    rn = super.createNode("Teleport", null, group, uid);
                    super.createNode("Corridor", null, 128, uid + "BeforeLoreRoom").set_parent(rn);
                case "medusa":
                    outside = false;
                    rn = super.createNode(null, "DookuCastleMedusaTransition", null, uid);
                    corridor = super.createNode(null, "DookuCastleMedusaCorridor", null, null).addAfter(rn, null);
                    room = super.createNode(null, "DookuCastleMedusaRoom", null, null).addAfter(corridor, null);
                    treasure = super.createNode(null, "DookuCastleMedusaTreasure", null, null).addAfter(room, null);
                    super.createNode(null, "DookuCastleMedusaTpAfter", null, null).addAfter(treasure, null);
                case "ram rune":
                    rn = super.createNode("BreakableGroundGate", null, group, uid);
                    super.createNode("Treasure", null, 119, null).setConstraint(LinkConstraint.DownOnly).addAfter(rn, null);
                case "shop":
                    rn = super.createNode("Shop", null, group, uid);
                case "treasure":
                    rn = super.createNode("Treasure", null, group, uid);
                case "upside down":
                    outside = false;
                    rn = super.createNode("Corridor", null, 128, uid);
                    this.createUpsideDownRoom(uid + "UpsideDown").addAfter(rn, null);
                case "vine rune":
                    outside = false;
                    rn = super.createNode("LadderGate", null, group, uid);
                    super.createNode(null, "DookuCastleRandomLoot", null, null).set_parent(rn);
                default:
                    rn = super.createNode("Teleport", null, group, uid);
            }
        }
        if (outside) {
            rn.addFlag(RoomFlag.Outside);
        }
        return rn;
    }

    public function createUpsideDownRoom(uid: String): RoomNode {
        var rn: RoomNode = super.createNode(null, "UpsideDownRoom", null, uid).addGenData({ zDoorType: ZDoorType.PurpleTeleport });
        var rnBis: RoomNode = super.createNode(null, "UpsideDownRoomBis", null, uid + "UpsideDown").addGenData({ zDoorType: ZDoorType.PurpleTeleport });
        if (this.user != null && this.user.story != null && this.user.story.getNpcProgress(NpcId.RichterNpc) == 1) {
            rnBis.npcs.push(NpcId.RichterNpc);
        }
        rn.addZChild(rnBis, null);
        return rn;
    }

    public function buildBigRoomAfter(ref: RoomNode, minSize: Int, maxSize: Int, numberOfExits: Int, endRoom: Bool = true, endExit: Bool = true): { var exits: Array<RoomNode>; var rooms: Array<RoomNode>; var size: Int; } {
        var bigRoom: { var exits: Array<RoomNode>; var rooms: Array<RoomNode>; var size: Int; } = { rooms: ([] : Array<RoomNode>), exits: ([] : Array<RoomNode>), size: 0 };
        var roomsToExitFrom: Array<RoomNode> = ([] : Array<RoomNode>);
        var rng2: Rand = this.rng;
        var var44: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var44;
        var segmentCount: Int = minSize + ((Std.int(var44) & 1073741823) : Int) % ((maxSize - minSize + 1) : Int);
        bigRoom.size = segmentCount;
        var lastRoomCreated: RoomNode = super.createNode("Combat", null, 124, "bigRoom" + this.bigRoomCount + "-Entrance").addAfter(ref, null);
        bigRoom.rooms.push(lastRoomCreated);
        var roomTrans: RoomNode = super.createNode("Corridor", null, 122, "bigRoom" + this.bigRoomCount + "-TransStart").addAfter(lastRoomCreated, null);
        lastRoomCreated = roomTrans;
        bigRoom.rooms.push(roomTrans);
        var i: Int = 0;
        var room: RoomNode;
        while (i < segmentCount) {
            i++;
            room = super.createNode("Combat", null, 122, null).addAfter(lastRoomCreated, null);
            lastRoomCreated = room;
            bigRoom.rooms.push(room);
            roomsToExitFrom.push(room);
        }
        roomTrans = super.createNode("Corridor", null, 122, "bigRoom" + this.bigRoomCount + "-TransEnd").addAfter(lastRoomCreated, null);
        lastRoomCreated = roomTrans;
        bigRoom.rooms.push(roomTrans);
        var exit: RoomNode;
        if (endRoom) {
            var roomEnd: RoomNode = super.createNode("Combat", null, 123, "bigRoom" + this.bigRoomCount + "-End").addAfter(roomTrans, null);
            bigRoom.rooms.push(roomEnd);
            if (endExit) {
                exit = super.createNode("Teleport", null, 125, "bigRoom" + this.bigRoomCount + "-ExitEnd").set_parent(roomEnd);
                bigRoom.exits.push(exit);
            }
        }
        var exitCount: Int = 0;
        while (true) {
            if (exitCount >= numberOfExits - (endExit ? 1 : 0)) {
                break;
            }
            if (exitCount % 2 == 0) {
                room = roomsToExitFrom.shift();
            } else {
                room = roomsToExitFrom.pop();
            }
            var var135: Null<Int> = 125;
            var var143: String = "bigRoom" + this.bigRoomCount + "-ExitTop";
            var var147: String = Std.string(exitCount);
            var var148: String = var143 + var147;
            var createNode2: RoomNode = super.createNode("Teleport", null, var135, var148);
            exit = createNode2.set_parent(room);
            bigRoom.exits.push(exit);
            exitCount++;
        }
        this.bigRoomCount++;
        return bigRoom;
    }

    public override function addTeleports(): Void {
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var9 in this.all) {
            if (!var9.isInZBranch()) {
                var1.push(var9);
            }
        }
        var sorted: Array<RoomNode> = var1;
        var var14: ((Dynamic, Dynamic) -> Int) = (((a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance)) == null ? null : (a, b) -> Reflect.compare(a.spawnDistance, b.spawnDistance));
        sorted.sort(var14);
        for (n in sorted) {
            var group: Int;
            group = (n.flags & 8 != 0 ? 121 : 119);
            var tp: RoomNode;
            tp = null;
            var nRType: String;
            nRType = n.rType;
            switch (nRType) {
                case "CursedTreasure", "Shop", "ShopMimic", "Treasure":
                    tp = super.createTeleportAfter(n, group);
                case "Exit":
                    tp = super.createTeleportBefore(n, group);
            }
            if (tp == null && n.forcedTemplate != null && n.forcedTemplate.id == "DookuCastleRandomLoot") {
                tp = super.createTeleportAfter(n, group);
            }
            if (tp != null && n.flags & 8 != 0) {
                tp.addFlag(RoomFlag.Outside);
            }
        }
    }

    public override function createCross(id: String): RoomNode {
        var rn: RoomNode = super.createNode("Teleport", null, this.crossGroup, id);
        if (this.crossGroup == 121 || this.crossGroup == 120) {
            rn.addFlag(RoomFlag.Outside);
        }
        return rn;
    }

    public override function finalize(): Void {
        this.user.story.counters.set("unlockKeyDoors-petrifiedDoor", 1);
    }

    public override function addLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }, overrideStructMode: Null<Int>): Void {
        var parents: Array<RoomNode> = ([] : Array<RoomNode>);
        for (r in this.all) {
            if (r.group == 128 && r.children.length == 0) {
                parents.push(r);
            }
        }
        if (parents.length == 0) {
            return;
        }
        var shuffled: Array<RoomNode> = cast ArrayStd.shuffle(parents, null);
        var parent: RoomNode = parents.pop();
        super.createNode(null, lore.room, null, null).addAfter(parent, null);
    }

    public static function __anon_33538(r: RoomNode): Bool {
        var rGroup: Int = r.group;
        switch (rGroup) {
            case 122, 123, 124, 125:
            default:
                return false;
        }
        return true;
    }
}
