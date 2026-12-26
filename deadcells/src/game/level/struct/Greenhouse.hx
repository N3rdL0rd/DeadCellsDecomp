// This file has been completely decompiled.
package level.struct;

import level.RoomNode;

import level.LinkConstraint;
import level.MerchantType;
import level.RoomFlag;
import level.ZDoorContentClue;
import level.ZDoorType;
import level.struct.Greenhouse.GreenhouseData as Pkg_level_struct_Greenhouse_GreenhouseData;
import libs.Rand;
import libs.RandList;
class GreenhouseData {
    public var maze: tool.Labyrinth;
    public var height: Int;
    public var width: Int;
    public var nodeMap: haxe.ds.ObjectMap<Dynamic,RoomNode>;
    public var entrance: RoomNode;
    public var defaultExit: RoomNode;
    public var depth: Int;

    public function new(maze: tool.Labyrinth, nodeMap: haxe.ds.ObjectMap<Dynamic,RoomNode>, entranceDepth: Int) {
        this.maze = maze;
        this.nodeMap = nodeMap;
        this.height = maze.height;
        this.width = maze.width;
        this.entrance = nodeMap.get(maze.startNode);
        this.defaultExit = nodeMap.get(maze.endNode);
        this.depth = entranceDepth;
    }

    public function getMazeNode(room: RoomNode): tool.Labyrinth.LabyrinthNode {
        var k: { function hasNext(): Bool; function next(): { var key: tool.Labyrinth.LabyrinthNode; var value: RoomNode; }; } = new haxe.iterators.MapKeyValueIterator<Dynamic, Dynamic>(this.nodeMap);
        while (k.hasNext()) {
            var k1: { var key: tool.Labyrinth.LabyrinthNode; var value: RoomNode; };
            k1 = k.next();
            if (k1.value == room) {
                return k1.key;
            }
        }
        return null;
    }

    public function isCorner(nodeMap: tool.Labyrinth.LabyrinthNode): Bool {
        if (nodeMap.x != 0 && nodeMap.y != this.width - 1) {
            return false;
        }
        return nodeMap.y == 0 || nodeMap.y == this.height - 1;
    }

    public function getDepthOf(node: tool.Labyrinth.LabyrinthNode): Int {
        return this.depth + (node.y - this.maze.startNode.y);
    }

    public function getMaxDepth(): Int {
        return this.depth + (this.height - this.maze.startNode.y - 1);
    }

    public function get_topRooms(): Array<RoomNode> {
        var ret: Array<RoomNode> = ([] : Array<RoomNode>);
        var width2: Int = this.width;
        for (x in 0...width2) {
            ret.push(this.nodeMap.get(this.maze.getNode(x, 0)));
        }
        return ret;
    }

    public function get_bottomRooms(): Array<RoomNode> {
        var ret: Array<RoomNode> = ([] : Array<RoomNode>);
        var width2: Int = this.width;
        for (x in 0...width2) {
            ret.push(this.nodeMap.get(this.maze.getNode(x, this.height - 1)));
        }
        return ret;
    }

    public function get_leftRooms(): Array<RoomNode> {
        var ret: Array<RoomNode> = ([] : Array<RoomNode>);
        var height2: Int = this.height;
        for (y in 0...height2) {
            ret.push(this.nodeMap.get(this.maze.getNode(0, y)));
        }
        return ret;
    }

    public function get_rightRooms(): Array<RoomNode> {
        var ret: Array<RoomNode> = ([] : Array<RoomNode>);
        var height2: Int = this.height;
        for (y in 0...height2) {
            ret.push(this.nodeMap.get(this.maze.getNode(this.width - 1, y)));
        }
        return ret;
    }
}

class Greenhouse extends level.LevelStruct {
    public static var SMALL: { var big: Int; var small: Int; } = {small: 2, big: 2};
    public static var MEDIUM: { var big: Int; var small: Int; } = {small: 2, big: 3};
    public static var BIG: { var big: Int; var small: Int; } = {small: 3, big: 3};

    public var deadends: Array<RoomNode>;
    public var rightGreenhouses: Array<Pkg_level_struct_Greenhouse_GreenhouseData>;
    public var leftGreenhouses: Array<Pkg_level_struct_Greenhouse_GreenhouseData>;
    public var parentOfPDExit: RoomNode;
    public var replacedRoom: Array<RoomNode>;

    public function new(user: User, level_: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, rng: Rand) {
        this.replacedRoom = ([] : Array<RoomNode>);
        this.leftGreenhouses = ([] : Array<Pkg_level_struct_Greenhouse_GreenhouseData>);
        this.rightGreenhouses = ([] : Array<Pkg_level_struct_Greenhouse_GreenhouseData>);
        this.deadends = ([] : Array<RoomNode>);
        super(user, level_, rng);
    }

    public override function buildMainRooms(): RoomNode {
        var start: RoomNode = super.createNode(null, "GH_Entrance", null, "start");
        var swampExit: RoomNode = super.createExit("T_Swamp", null, null, "exit");
        var roofExit: RoomNode = super.createExit("T_Roof", null, null, "rExit");
        var rng2: Rand = this.rng;
        var var56: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var56;
        var swampOnRight: Bool = ((Std.int(var56) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        var dimCombos: Array<Array<{ var big: Int; var small: Int; }>> = ([[level.struct.Greenhouse.SMALL, level.struct.Greenhouse.SMALL], [level.struct.Greenhouse.SMALL, level.struct.Greenhouse.SMALL], [level.struct.Greenhouse.MEDIUM, level.struct.Greenhouse.SMALL], [level.struct.Greenhouse.MEDIUM, level.struct.Greenhouse.SMALL], [level.struct.Greenhouse.BIG]] : Array<Array<{ var big: Int; var small: Int; }>>);
        this.buildGreenhousePath(start, swampExit, cast this.rng.arraySplice((cast dimCombos : Array<Dynamic>)), swampOnRight);
        this.buildGreenhousePath(start, roofExit, cast this.rng.arraySplice((cast dimCombos : Array<Dynamic>)), !swampOnRight);
        var availableRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        var lastRightGH: Pkg_level_struct_Greenhouse_GreenhouseData = this.rightGreenhouses[this.rightGreenhouses.length - 1];
        var lastLefttGH: Pkg_level_struct_Greenhouse_GreenhouseData = this.leftGreenhouses[this.leftGreenhouses.length - 1];
        var availableRooms1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var23 in availableRooms.concat(lastRightGH.get_bottomRooms()).concat(lastLefttGH.get_bottomRooms())) {
            if (var23.children.length < 2) {
                availableRooms1.push(var23);
            }
        }
        var selectedRoom: RoomNode = this.rng.arraySplice((cast availableRooms1 : Array<Dynamic>));
        if (selectedRoom == null) {
            availableRooms = ([] : Array<RoomNode>);
            for (var24 in availableRooms1.concat(lastRightGH.get_topRooms()).concat(lastLefttGH.get_topRooms())) {
                if (var24.children.length < 2) {
                    availableRooms.push(var24);
                }
            }
            selectedRoom = this.rng.arraySplice((cast availableRooms : Array<Dynamic>));
        }
        var gh: Pkg_level_struct_Greenhouse_GreenhouseData = lastRightGH;
        var node: tool.Labyrinth.LabyrinthNode = lastRightGH.getMazeNode(selectedRoom);
        if (node == null) {
            gh = lastLefttGH;
            node = lastLefttGH.getMazeNode(selectedRoom);
        }
        if (node != null && gh.isCorner(node) && gh.entrance != selectedRoom && gh.defaultExit != selectedRoom) {
            var createNode2: RoomNode = super.createNode("WallJumpGate", null, null, null);
            createNode2.set_parent(selectedRoom);
            super.createExit("T_PrisonDepths", null, null, "pdExit").set_parent(createNode2);
        } else {
            var setConstraint2: RoomNode = super.createNode("WallJumpGate", null, null, null).setConstraint(LinkConstraint.VerticalOnly);
            setConstraint2.set_parent(selectedRoom);
            super.createExit("T_PrisonDepths", null, null, "pdExit").set_parent(setConstraint2);
        }
        this.parentOfPDExit = selectedRoom;
        this.deadends.remove(selectedRoom);
        return this.nodes.get("start");
    }

    public function buildGreenhousePath(roomBefore: RoomNode, roomAfter: RoomNode, sizes: Array<Dynamic>, toLeft: Bool = true): Void {
        var lastRoom: RoomNode = roomBefore;
        var depth: Int = 0;
        while (sizes.length > 0) {
            var dimensions: { var big: Int; var small: Int; } = this.rng.arraySplice((cast sizes : Array<Dynamic>));
            var rng2: Rand = this.rng;
            var var38: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var38;
            var taller: Bool = ((Std.int(var38) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
            var lastRoomUid: String = lastRoom.uid;
            var var47: Int = (taller ? dimensions.small : dimensions.big);
            var var48: Int = (taller ? dimensions.big : dimensions.small);
            var ghData: Pkg_level_struct_Greenhouse_GreenhouseData = this.buildGreenhouse(lastRoomUid, var47, var48, depth, -1, toLeft, toLeft);
            var var10: Array<Pkg_level_struct_Greenhouse_GreenhouseData> = (toLeft ? cast this.leftGreenhouses : cast this.rightGreenhouses);
            var10.push(ghData);
            lastRoom = ghData.defaultExit;
            if (sizes.length > 0) {
                var createNode2: RoomNode = super.createNode(null, "GH_Junction", null, null);
                createNode2.set_parent(lastRoom);
                lastRoom = createNode2;
            }
            depth = ghData.getDepthOf(ghData.maze.endNode);
        }
        roomAfter.set_parent(lastRoom);
    }

    public function buildGreenhouse(enter: String, width: Int, height: Int, startDepth: Int, startH: Int = -1, exitH: Int = -1, fromRight: Bool = true, toLeft: Bool = true, addDeadends: Bool = true): Pkg_level_struct_Greenhouse_GreenhouseData {
        if (startH < 0 || startH >= height) {
            var rng2: Rand = this.rng;
            var var53: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var53;
            startH = ((Std.int(var53) & 1073741823) : Int) % ((height - 1 + 1) : Int);
        }
        if (exitH < 0 || exitH >= height) {
            var rng3: Rand = this.rng;
            var var66: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var66;
            exitH = ((Std.int(var66) & 1073741823) : Int) % ((height - 1 + 1) : Int);
        }
        var var23: hl.Bytes = new hl.Bytes(8);
        var23.setI32(0 << 2, (fromRight ? width - 1 : 0));
        var23.setI32(0 + 1 << 2, startH);
        var startPoint: Array<Int> = cast hl.types.ArrayBase.allocI32(var23, 2);
        var var87: hl.Bytes = new hl.Bytes(8);
        var87.setI32(0 << 2, (toLeft ? 0 : width - 1));
        var87.setI32(0 + 1 << 2, exitH);
        var exitPoint: Array<Int> = cast hl.types.ArrayBase.allocI32(var87, 2);
        var isValid: ((tool.Labyrinth) -> Bool) = __anon_33540;
        var maze: tool.Labyrinth = new tool.Labyrinth(width, height, startPoint, exitPoint);
        while (true) {
            maze.buildGraph(this.rng);
            if (isValid(maze)) {
                break;
            }
        }
        var createNode2: RoomNode = super.createNode("Combat", null, 75, null);
        var var33: LinkConstraint;
        if (fromRight) {
            var33 = LinkConstraint.LeftOnly;
        } else {
            var33 = LinkConstraint.RightOnly;
        }
        var startRoom: RoomNode = createNode2.setConstraint(var33);
        startRoom.set_parent(super.getId(enter));
        var objectMap: haxe.ds.ObjectMap<Dynamic,RoomNode> = new haxe.ds.ObjectMap<Dynamic,RoomNode>();
        objectMap.set(maze.startNode, startRoom);
        var roomCorrespondance: haxe.ds.ObjectMap<Dynamic,RoomNode> = objectMap;
        var toConnect: Array<tool.Labyrinth.LabyrinthNode> = [maze.startNode];
        while (toConnect.length > 0) {
            var origin: tool.Labyrinth.LabyrinthNode = toConnect[0];
            for (dest in origin.children) {
                var roomOrigin: RoomNode;
                roomOrigin = roomCorrespondance.get(origin);
                var var115: Int;
                var115 = Type.enumIndex(dest.get_direction());
                var roomDest: RoomNode;
                var dir: LinkConstraint;
                switch (var115) {
                    case 0:
                        throw "NO PATH";
                    case 1:
                    case 2:
                        dir = LinkConstraint.DownOnly;
                        roomDest = super.createNode("Combat", null, 75, null).setConstraint(dir);
                        roomDest.set_parent(roomOrigin);
                        roomCorrespondance.set(dest, roomDest);
                        if (dest.children.length == 0 && dest != maze.endNode) {
                            if (addDeadends) {
                                this.deadends.push(roomDest);
                                continue;
                            }
                            continue;
                        }
                        toConnect.push(dest);
                        continue;
                    case 3:
                        dir = LinkConstraint.RightOnly;
                        roomDest = super.createNode("Combat", null, 75, null).setConstraint(dir);
                        roomDest.set_parent(roomOrigin);
                        roomCorrespondance.set(dest, roomDest);
                        if (dest.children.length == 0 && dest != maze.endNode) {
                            if (addDeadends) {
                                this.deadends.push(roomDest);
                                continue;
                            }
                            continue;
                        }
                        toConnect.push(dest);
                        continue;
                    case 4:
                        dir = LinkConstraint.LeftOnly;
                        roomDest = super.createNode("Combat", null, 75, null).setConstraint(dir);
                        roomDest.set_parent(roomOrigin);
                        roomCorrespondance.set(dest, roomDest);
                        if (dest.children.length == 0 && dest != maze.endNode) {
                            if (addDeadends) {
                                this.deadends.push(roomDest);
                                continue;
                            }
                            continue;
                        }
                        toConnect.push(dest);
                        continue;
                    default:
                        roomDest = super.createNode("Combat", null, 75, null).setConstraint(var33);
                        roomDest.set_parent(roomOrigin);
                        roomCorrespondance.set(dest, roomDest);
                        if (dest.children.length == 0 && dest != maze.endNode) {
                            if (addDeadends) {
                                this.deadends.push(roomDest);
                                continue;
                            }
                            continue;
                        }
                        toConnect.push(dest);
                        continue;
                }
                dir = LinkConstraint.UpOnly;
                roomDest = super.createNode("Combat", null, 75, null).setConstraint(dir);
                roomDest.set_parent(roomOrigin);
                roomCorrespondance.set(dest, roomDest);
                if (dest.children.length == 0 && dest != maze.endNode) {
                    if (addDeadends) {
                        this.deadends.push(roomDest);
                    }
                } else {
                    toConnect.push(dest);
                }
            }
            toConnect.remove(origin);
        }
        return new Pkg_level_struct_Greenhouse_GreenhouseData(maze, roomCorrespondance, startDepth);
    }

    public override function addTeleports(): Void {
        super.createNode("Teleport", null, null, null).addAfter(super.getId("exit"), null);
        super.createNode("Teleport", null, null, null).addAfter(super.getId("rExit"), null);
        super.createNode("Teleport", null, null, null).addAfter(super.getId("pdExit"), null);
        var getTransformableRooms: (Void -> Array<RoomNode>) = function(): Array<RoomNode> {
        var var1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (var9 in this.all) {
            if (var9.group == 75 && var9.rType == "Combat" && var9.zChildren.length == 0 && var9.children.length > 1 && !this.nearTp(var9, null)) {
                var1.push(var9);
            }
        }
        return var1;
    };
        var transformableRooms: Array<RoomNode> = getTransformableRooms();
        while (transformableRooms.length > 0) {
            var room: RoomNode = transformableRooms[0];
            room.rType = "Teleport";
            transformableRooms = getTransformableRooms();
        }
    }

    public function nearTp(roomNode: RoomNode, distance: Null<Int> = 2): Bool {
        var roomNodeRType: String = roomNode.rType;
        var isTp: Bool = switch (roomNodeRType) {
            case "Entrance", "Teleport": true;
            default: false;
        }
        if (isTp) {
            return true;
        }
        if (cast(distance, Int) <= 0) {
            return false;
        }
        var ret: Bool;
        if (roomNode.parent != null && !roomNode.isZRoot) {
            ret = this.nearTp(roomNode.parent, cast(distance, Int) - 1);
        } else {
            ret = false;
        }
        for (c in roomNode.children) {
            ret = ret || this.nearTp(c, cast(distance, Int) - 1);
        }
        return ret;
    }

    public override function buildSecondaryRooms(): Void {
        this.replaceDeadEnd("Shop", null).addGenData({ forcedMerchantType: MerchantType.Weapons }).setUID("WeaponShop");
        this.replaceDeadEnd("Shop", null).addGenData({ forcedMerchantType: MerchantType.Actives }).setUID("ActiveShop");
        this.replaceDeadEnd("MultiTreasure", null).setUID("MultiTreasure");
        var rng2: Rand = this.rng;
        var var39: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var39;
        if (((Std.int(var39) & 1073741823) : Int) % 10007 / 10007.0 < 0.3) {
            this.replaceDeadEnd("HealPotion", null).setUID("Food");
        }
        var rng3: Rand = this.rng;
        var var54: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var54;
        if (((Std.int(var54) & 1073741823) : Int) % 10007 / 10007.0 < 0.2) {
            this.replaceDeadEnd("Treasure", null).setUID("Treasure");
        }
        var rng4: Rand = this.rng;
        var var71: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var71;
        if (((Std.int(var71) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
            this.replaceDeadEnd("CursedTreasure", null).setUID("CursedTreasure");
        }
        this.replaceByRunicZDoor(super.createNode("Shop", null, null, null), 1, null, null, null).setUID("RuneDoor_1");
        this.replaceByRunicZDoor(super.createNode("CellTreasure", null, null, null), 2, null, null, null).setUID("RuneDoor_2");
        this.replaceByRunicZDoor(super.createNode("Treasure", null, null, null), 3, null, null, null).setUID("RuneDoor_3");
        this.replaceByRunicZDoor(super.createNode("Treasure", null, null, null), 4, null, null, null).setUID("RuneDoor_4");
        this.placeMetaSecrets();
    }

    public function placeMetaSecrets(): Void {
        var availableRooms: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        var exitRoom: { var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; } = null;
        var rn: { var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; };
        for (gh in this.rightGreenhouses.concat(cast this.leftGreenhouses)) {
            if (gh.getMaxDepth() >= 0) {
                var var52: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>;
                var52 = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
                for (var18 in gh.get_bottomRooms()) {
                    var52.push({ room: var18, node: gh.getMazeNode(var18), data: gh });
                }
                var bots: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>;
                bots = var52;
                var concat2: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>;
                concat2 = cast availableRooms.concat(bots);
                availableRooms = concat2;
                for (rn in bots) {
                    if (rn.room == this.parentOfPDExit) {
                        exitRoom = rn;
                    }
                }
            }
        }
        var availableRooms1: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        for (var71 in availableRooms) {
            if (var71.room.group == 75 && var71.room != this.parentOfPDExit && var71.room.children.length <= 1) {
                availableRooms1.push(var71);
            }
        }
        var var87: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        for (var92 in availableRooms1) {
            if (exitRoom != null && var92.data == exitRoom.data && !(1.0 < Math.abs(var92.node.x - exitRoom.node.x))) {
                continue;
            }
            var87.push(var92);
        }
        availableRooms = var87;
        var var105: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        for (var110 in availableRooms) {
            if (var110.data.isCorner(var110.node)) {
                var105.push(var110);
            }
        }
        var priorityRooms: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = var105;
        var var22: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        for (var122 in availableRooms) {
            if (!var122.data.isCorner(var122.node)) {
                var22.push(var122);
            }
        }
        var otherRooms: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = var22;
        var types: Array<Int> = [9, 6, 7, 8];
        while (true) {
            if (priorityRooms.length <= 0 && otherRooms.length <= 0 || types.length <= 0) {
                break;
            }
            var arr: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>;
            if (priorityRooms.length > 0) {
                arr = priorityRooms;
            } else {
                arr = otherRooms;
            }
            rn = this.rng.arraySplice((cast arr : Array<Dynamic>));
            var shouldBeDown: Bool = !rn.data.isCorner(rn.node) || rn.data.defaultExit == rn.room || rn.data.entrance == rn.room;
            var metaRoom: RoomNode = super.createNode("Combat", null, this.rng.arraySplice((cast types : Array<Dynamic>)), null);
            var tp: RoomNode = super.createNode("Teleport", null, null, null);
            metaRoom.set_parent(tp);
            if (shouldBeDown) {
                tp.setConstraint(LinkConstraint.DownOnly);
            }
            tp.set_parent(rn.room);
            this.deadends.remove(rn.room);
            var var179: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
            for (var23 in priorityRooms) {
                if (var23.data == rn.data && !(1.0 < Math.abs(var23.node.x - rn.node.x))) {
                    continue;
                }
                var179.push(var23);
            }
            priorityRooms = var179;
            var var199: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
            for (var203 in otherRooms) {
                if (var203.data == rn.data && !(1.0 < Math.abs(var203.node.x - rn.node.x))) {
                    continue;
                }
                var199.push(var203);
            }
            otherRooms = var199;
        }
    }

    public override function buildEssentialLoreRooms(): Void {
        if (pr.Game.ME.user.itemMeta.hasRevealedItem("PrisonerGardener")) {
            return;
        }
        var parent: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; } = this.getParentQueenLore();
        if (parent != null) {
            var rooms: Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }> = cast (cast (Data.loreRoom.all));
            var i: Int = 0;
            while (i < rooms.length) {
                var r = rooms[i++];
                if (r.room == "GreenhouseLoreQueen") {
                    this.addLoreRoom(r, null);
                }
            }
        }
    }

    public function getParentQueenLore(): { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; } {
        var pool: Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }> = ([] : Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>);
        for (gh in this.rightGreenhouses.concat(cast this.leftGreenhouses)) {
            var var44: Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>;
            var44 = ([] : Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>);
            for (var17 in gh.get_rightRooms()) {
                var44.push({ node: var17, toRight: true, gh: gh });
            }
            var concat2: Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>;
            concat2 = cast pool.concat(var44);
            pool = concat2;
            var var54: Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>;
            var54 = ([] : Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>);
            for (var58 in gh.get_leftRooms()) {
                var54.push({ node: var58, toRight: false, gh: gh });
            }
            pool = cast pool.concat(var54);
        }
        var ghFarRight: Pkg_level_struct_Greenhouse_GreenhouseData = this.rightGreenhouses[this.rightGreenhouses.length - 1];
        var ghFarLeft: Pkg_level_struct_Greenhouse_GreenhouseData = this.leftGreenhouses[this.leftGreenhouses.length - 1];
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast pool : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var83 in 0...dhElementsCount) {
            var var24: Bool;
            if (!dh.all[var83].out) {
                var item2: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item2 = dh.all[var83].item;
                var24 = item2.node.group != 75 && item2.node.group != 76;
            } else {
                var24 = false;
            }
            if (var24) {
                dh.all[var83].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var109 in 0...dhElementsCount2) {
            var var126: Bool;
            if (!dh.all[var109].out) {
                var item3: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item3 = dh.all[var109].item;
                var126 = item3.gh.getDepthOf(item3.gh.getMazeNode(item3.node)) > 0;
            } else {
                var126 = false;
            }
            if (var126) {
                dh.all[var109].out = true;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var135 in 0...dhElementsCount3) {
            var var151: Bool;
            if (!dh.all[var135].out) {
                var item4: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item4 = dh.all[var135].item;
                var nodeParentLinkConstraint: LinkConstraint;
                nodeParentLinkConstraint = item4.node.parentLinkConstraint;
                var var29: LinkConstraint = (item4.toRight ? LinkConstraint.LeftOnly : LinkConstraint.RightOnly);
                var151 = nodeParentLinkConstraint == var29;
            } else {
                var151 = false;
            }
            if (var151) {
                dh.all[var135].out = true;
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var160 in 0...dhElementsCount4) {
            if (!dh.all[var160].out) {
                if ((cast dh.all[var160].item : { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }).node.children.length > 1) {
                    dh.all[var160].out = true;
                }
            }
        }
        var dhElementsCount5: Int = dh.elementsCount;
        for (var186 in 0...dhElementsCount5) {
            var var218: Bool;
            if (!dh.all[var186].out) {
                var var196: Array<RoomNode>;
                var196 = ([] : Array<RoomNode>);
                for (var208 in (cast (cast dh.all[var186].item : { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }).node.children : Array<RoomNode>)) {
                    var group2: Int;
                    group2 = var208.group;
                    switch (group2) {
                        case 75, 76, 77, 78:
                        default:
                            if (!false && var208.parentLinkConstraint != LinkConstraint.DownOnly) {
                                var196.push(var208);
                                continue;
                            }
                            continue;
                    }
                    if (!true && var208.parentLinkConstraint != LinkConstraint.DownOnly) {
                        var196.push(var208);
                    }
                }
                var218 = var196.length > 0;
            } else {
                var218 = false;
            }
            if (var218) {
                dh.all[var186].out = true;
            }
        }
        var dhElementsCount6: Int = dh.elementsCount;
        for (var227 in 0...dhElementsCount6) {
            if (!dh.all[var227].out) {
                var item5: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item5 = dh.all[var227].item;
                var var243: tool.DecisionHelper.DecisionElement;
                var243 = dh.all[var227];
                var243.score += item5.gh.getDepthOf(item5.gh.getMazeNode(item5.node)) * 10;
            }
        }
        var dhElementsCount7: Int = dh.elementsCount;
        for (var256 in 0...dhElementsCount7) {
            if (!dh.all[var256].out) {
                var item6: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item6 = dh.all[var256].item;
                var var272: tool.DecisionHelper.DecisionElement;
                var272 = dh.all[var256];
                var272.score += (item6.gh == ghFarRight && item6.gh.get_rightRooms().indexOf(item6.node, null) != -1 ? 5.0 : 0.0);
            }
        }
        var dhElementsCount8: Int = dh.elementsCount;
        for (var286 in 0...dhElementsCount8) {
            if (!dh.all[var286].out) {
                var item7: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item7 = dh.all[var286].item;
                var var302: tool.DecisionHelper.DecisionElement;
                var302 = dh.all[var286];
                var302.score += (item7.gh == ghFarLeft && item7.gh.get_leftRooms().indexOf(item7.node, null) != -1 ? 5.0 : 0.0);
            }
        }
        var dhElementsCount9: Int = dh.elementsCount;
        for (var317 in 0...dhElementsCount9) {
            if (!dh.all[var317].out) {
                var var326: tool.DecisionHelper.DecisionElement;
                var326 = dh.all[var317];
                dh.all[var317].item;
                var rng2: Rand;
                rng2 = this.rng;
                var var339: Float;
                var339 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var339;
                var326.score += ((Std.int(var339) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        return cast dh.getBest();
    }

    public override function addLoreRoom(lore: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }, overrideStructMode: Null<Int>): Void {
        var structMode: Null<Int> = (overrideStructMode == null ? lore.structMode : overrideStructMode);
        if (lore.room == "GreenhouseLoreQueen") {
            var parentNode: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; } = this.getParentQueenLore();
            if (parentNode != null) {
                var lr: RoomNode = super.createNode(null, lore.room, null, null);
                lr.setConstraint((parentNode.toRight ? LinkConstraint.RightOnly : LinkConstraint.LeftOnly));
                lr.set_parent(parentNode.node);
            } else {
                var allOther: Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }> = ([] : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>);
                var all: Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }> = (cast (cast (Data.loreRoom.all)) : Array<{ @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; }>);
                var i: Int = 0;
                while (i < all.length) {
                    var e: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; } = all[i++];
                    if (e.rarity != 3 && e.status == 3 && e.room != "GreenhouseLoreQueen") {
                        var levels: Array<{ var level: String; }> = (cast e.levels : Array<{ var level: String; }>);
                        var j: Int = 0;
                        while (j < levels.length) {
                            var l: { var level: String; } = levels[j++];
                            if (this.lInfos.id == l.level) {
                                allOther.push(e);
                            }
                        }
                    }
                }
                var l1: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; } = super.pickRandomLoreRoom(allOther);
                if (l1 != null) {
                    this.addLoreRoom(l1, null);
                }
                return;
            }
        } else {
            if (structMode == 2) {
                var lr: RoomNode = super.createNode(null, lore.room, null, null);
                var entrance: RoomNode = this.replaceDeadEnd("GenericZDoor", null);
                var exit: RoomNode = super.createNode("GenericZDoor", null, null, null);
                lr.set_parent(exit);
                entrance.addZChild(exit, null);
            } else {
                throw "Cannot place this loreRoom into the structure";
            }
        }
    }

    public function replaceDeadEnd(type: String, scoreFunction: ((RoomNode) -> Float)): RoomNode {
        var toChoose: Array<RoomNode>;
        if (this.deadends.length > 0) {
            toChoose = cast this.deadends;
        } else {
            toChoose = ([] : Array<RoomNode>);
            for (var14 in this.all) {
                if (var14 != super.getId("exit") && !var14.isInZBranch() && var14.rType == "Combat" && var14.group == 75 && var14.zChildren.length == 0) {
                    toChoose.push(var14);
                }
            }
        }
        if (toChoose.length == 0 && type == "GenericZDoor") {
            toChoose = ([] : Array<RoomNode>);
            for (var48 in this.all) {
                if (var48.group == 76 && !var48.isInZBranch() && var48.zChildren.length < 2) {
                    toChoose.push(var48);
                }
            }
        }
        if (scoreFunction == null) {
            scoreFunction = function(r: RoomNode): Float {
        var score: Float = 0.0;
        for (r2 in this.replacedRoom) {
            score += r.calcDistanceCond((var1) -> var1 == r2, true);
        }
        score /= this.replacedRoom.length;
        var arg0Rng: Rand = this.rng;
        var var26: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
        arg0Rng.seed = var26;
        score += ((Std.int(var26) & 1073741823) : Int) % 10007 / 10007.0;
        return score;
    };
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast toChoose : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var61 in 0...dhElementsCount) {
            if (!dh.all[var61].out) {
                var var67: tool.DecisionHelper.DecisionElement;
                var67 = dh.all[var61];
                var67.score += scoreFunction(dh.all[var61].item);
            }
        }
        var chosen: RoomNode = dh.getBest();
        chosen.rType = type;
        if (chosen.children.length == 0 && type == "HealPotion") {
            this.splitWithTP(chosen);
        } else {
            if (type == "GenericZDoor") {
                chosen.group = 76;
                chosen.rType = "Combat";
            }
        }
        this.deadends.remove(chosen);
        this.replacedRoom.push(chosen);
        return chosen;
    }

    public function splitWithTP(roomNode: RoomNode): Void {
        roomNode.group = (roomNode.rType == "GenericZDoor" ? 78 : 77);
        roomNode.addFlag(RoomFlag.NoExitSizeCheck);
        super.createTeleportAfter(roomNode, 77).setConstraint(roomNode.parentLinkConstraint);
    }

    public function replaceByRunicZDoor(content: RoomNode, neededRunes: Int, clue: ZDoorContentClue, combatRooms: Null<Int>, combatGroup: Null<Int>): RoomNode {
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
        var scorer: ((RoomNode) -> Float) = function(r: RoomNode): Float {
        var calcTypeDistance2: Int = r.calcTypeDistance("GenericZDoor", true);
        var arg0Rng: Rand = this.rng;
        var var15: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
        arg0Rng.seed = var15;
        return -calcTypeDistance2 + ((Std.int(var15) & 1073741823) : Int) % 10007 / 10007.0 * 5.0;
    };
        var n: RoomNode = this.replaceDeadEnd("GenericZDoor", scorer).addGenData({ zDoorType: ZDoorType.BossRune(neededRunes) });
        var start: RoomNode = super.createNode("GenericZDoor", null, null, null).addGenData({ zDoorType: ZDoorType.BossRune(neededRunes) });
        var sub: RoomNode = start;
        var cross: RoomNode;
        var i: Int;
        if (combatRooms == null) {
            var createNode2: RoomNode = super.createNode("Corridor", null, null, null);
            createNode2.set_parent(start);
            cross = createNode2;
            sub = cross;
            i = 0;
            var var69: Int = cast(combatRooms, Int) - 1;
            while (i < var69) {
                i++;
                var createNode3: RoomNode;
                createNode3 = super.createNode("Combat", null, combatGroup, null);
                createNode3.set_parent(sub);
                sub = createNode3;
            }
            super.createNode("Combat", null, combatGroup, null).set_parent(cross);
        } else {
            var var78: Int = cast(combatRooms, Int);
            var createNode4: RoomNode;
            var var87: Int;
            var createNode6: RoomNode;
            switch (var78) {
                case 0:
                case 1:
                    createNode6 = super.createNode("Combat", null, combatGroup, null);
                    createNode6.set_parent(start);
                    sub = createNode6;
                default:
                    createNode4 = super.createNode("Corridor", null, null, null);
                    createNode4.set_parent(start);
                    cross = createNode4;
                    sub = cross;
                    i = 0;
                    var87 = cast(combatRooms, Int) - 1;
                    while (i < var87) {
                        i++;
                        var createNode5: RoomNode;
                        createNode5 = super.createNode("Combat", null, combatGroup, null);
                        createNode5.set_parent(sub);
                        sub = createNode5;
                    }
                    super.createNode("Combat", null, combatGroup, null).set_parent(cross);
            }
        }
        content.set_parent(sub);
        sub = content;
        while (sub.children.length > 0) {
            var subChildren: Array<RoomNode> = cast sub.children;
            sub = sub.children[0];
        }
        if (cast(combatRooms, Int) > 0) {
            var sub1: RoomNode = super.createNode("EntranceTeleport", null, null, null);
            sub1.set_parent(sub);
        }
        n.addZChild(start, clue);
        return n;
    }

    public static function __anon_33540(maze: tool.Labyrinth): Bool {
        for (n in maze.nodes) {
            if (n.children.length <= 2 && (maze.endNode != n || n.children.length < 2)) {
                continue;
            }
            return false;
        }
        return true;
    }
}
