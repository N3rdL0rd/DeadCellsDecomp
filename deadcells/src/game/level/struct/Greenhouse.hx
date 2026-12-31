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
        var width: Int = this.width;
        for (x in 0...width) {
            ret.push(this.nodeMap.get(this.maze.getNode(x, 0)));
        }
        return ret;
    }

    public function get_bottomRooms(): Array<RoomNode> {
        var ret: Array<RoomNode> = ([] : Array<RoomNode>);
        var width: Int = this.width;
        for (x in 0...width) {
            ret.push(this.nodeMap.get(this.maze.getNode(x, this.height - 1)));
        }
        return ret;
    }

    public function get_leftRooms(): Array<RoomNode> {
        var ret: Array<RoomNode> = ([] : Array<RoomNode>);
        var height: Int = this.height;
        for (y in 0...height) {
            ret.push(this.nodeMap.get(this.maze.getNode(0, y)));
        }
        return ret;
    }

    public function get_rightRooms(): Array<RoomNode> {
        var ret: Array<RoomNode> = ([] : Array<RoomNode>);
        var height: Int = this.height;
        for (y in 0...height) {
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

    public function new(user: User, level_: Rows.LevelRow2, rng: Rand) {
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
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var swampOnRight: Bool = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
        var dimCombos: Array<Array<{ var big: Int; var small: Int; }>> = ([[level.struct.Greenhouse.SMALL, level.struct.Greenhouse.SMALL], [level.struct.Greenhouse.SMALL, level.struct.Greenhouse.SMALL], [level.struct.Greenhouse.MEDIUM, level.struct.Greenhouse.SMALL], [level.struct.Greenhouse.MEDIUM, level.struct.Greenhouse.SMALL], [level.struct.Greenhouse.BIG]] : Array<Array<{ var big: Int; var small: Int; }>>);
        this.buildGreenhousePath(start, swampExit, cast this.rng.arraySplice((cast dimCombos : Array<Dynamic>)), swampOnRight);
        this.buildGreenhousePath(start, roofExit, cast this.rng.arraySplice((cast dimCombos : Array<Dynamic>)), !swampOnRight);
        var availableRooms: Array<RoomNode> = ([] : Array<RoomNode>);
        var lastRightGH: Pkg_level_struct_Greenhouse_GreenhouseData = this.rightGreenhouses[this.rightGreenhouses.length - 1];
        var lastLefttGH: Pkg_level_struct_Greenhouse_GreenhouseData = this.leftGreenhouses[this.leftGreenhouses.length - 1];
        var availableRooms1: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in availableRooms.concat(lastRightGH.get_bottomRooms()).concat(lastLefttGH.get_bottomRooms())) {
            if (item.children.length < 2) {
                availableRooms1.push(item);
            }
        }
        var selectedRoom: RoomNode = this.rng.arraySplice((cast availableRooms1 : Array<Dynamic>));
        if (selectedRoom == null) {
            availableRooms = ([] : Array<RoomNode>);
            for (item2 in availableRooms1.concat(lastRightGH.get_topRooms()).concat(lastLefttGH.get_topRooms())) {
                if (item2.children.length < 2) {
                    availableRooms.push(item2);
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
            var createNode: RoomNode = super.createNode("WallJumpGate", null, null, null);
            createNode.set_parent(selectedRoom);
            super.createExit("T_PrisonDepths", null, null, "pdExit").set_parent(createNode);
        } else {
            var setConstraint: RoomNode = super.createNode("WallJumpGate", null, null, null).setConstraint(LinkConstraint.VerticalOnly);
            setConstraint.set_parent(selectedRoom);
            super.createExit("T_PrisonDepths", null, null, "pdExit").set_parent(setConstraint);
        }
        this.parentOfPDExit = selectedRoom;
        this.deadends.remove(selectedRoom);
        return this.nodes.get("start");
    }

    public function buildGreenhousePath(roomBefore: RoomNode, roomAfter: RoomNode, sizes: Array<{ var big: Int; var small: Int; }>, toLeft: Bool = true): Void {
        var lastRoom: RoomNode = roomBefore;
        var depth: Int = 0;
        while (sizes.length > 0) {
            var dimensions: { var big: Int; var small: Int; } = this.rng.arraySplice((cast sizes : Array<Dynamic>));
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            var taller: Bool = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
            var lastRoomUid: String = lastRoom.uid;
            var small2: Int = (taller ? dimensions.small : dimensions.big);
            var big2: Int = (taller ? dimensions.big : dimensions.small);
            var ghData: Pkg_level_struct_Greenhouse_GreenhouseData = this.buildGreenhouse(lastRoomUid, small2, big2, depth, -1, toLeft, toLeft);
            var leftGreenhouses: Array<Pkg_level_struct_Greenhouse_GreenhouseData> = (toLeft ? cast this.leftGreenhouses : cast this.rightGreenhouses);
            leftGreenhouses.push(ghData);
            lastRoom = ghData.defaultExit;
            if (sizes.length > 0) {
                var createNode: RoomNode = super.createNode(null, "GH_Junction", null, null);
                createNode.set_parent(lastRoom);
                lastRoom = createNode;
            }
            depth = ghData.getDepthOf(ghData.maze.endNode);
        }
        roomAfter.set_parent(lastRoom);
    }

    public function buildGreenhouse(enter: String, width: Int, height: Int, startDepth: Int, startH: Int = -1, exitH: Int = -1, fromRight: Bool = true, toLeft: Bool = true, addDeadends: Bool = true): Pkg_level_struct_Greenhouse_GreenhouseData {
        if (startH < 0 || startH >= height) {
            var rng2: Rand = this.rng;
            var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            startH = ((Std.int(seed) & 1073741823) : Int) % ((height - 1 + 1) : Int);
        }
        if (exitH < 0 || exitH >= height) {
            var rng3: Rand = this.rng;
            var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed2;
            exitH = ((Std.int(seed2) & 1073741823) : Int) % ((height - 1 + 1) : Int);
        }
        var startPoint: Array<Int> = [fromRight ? width - 1 : 0, startH];
        var exitPoint: Array<Int> = [toLeft ? 0 : width - 1, exitH];
        var isValid: (tool.Labyrinth -> Bool) = function(maze: tool.Labyrinth): Bool {
            for (n in maze.nodes) {
                if (n.children.length > 2 || (maze.endNode == n && n.children.length >= 2)) {
                    return false;
                }
            }
            return true;
        };
        var maze: tool.Labyrinth = new tool.Labyrinth(width, height, startPoint, exitPoint);
        while (true) {
            maze.buildGraph(this.rng);
            if (isValid(maze)) {
                break;
            }
        }
        var startRoom: RoomNode = super.createNode("Combat", null, 75, null).setConstraint(fromRight ? LinkConstraint.LeftOnly : LinkConstraint.RightOnly);
        startRoom.set_parent(super.getId(enter));
        var objectMap: haxe.ds.ObjectMap<Dynamic,RoomNode> = new haxe.ds.ObjectMap<Dynamic,RoomNode>();
        objectMap.set(maze.startNode, startRoom);
        var roomCorrespondance: haxe.ds.ObjectMap<Dynamic,RoomNode> = objectMap;
        var toConnect: Array<tool.Labyrinth.LabyrinthNode> = [maze.startNode];
        while (toConnect.length > 0) {
            var origin: tool.Labyrinth.LabyrinthNode = toConnect[0];
            for (dest in origin.children) {
                var roomOrigin: RoomNode = roomCorrespondance.get(origin);
                var dir: LinkConstraint;
                switch (dest.get_direction()) {
                    case tool.NodeDirection.None:
                        throw "NO PATH";
                    case tool.NodeDirection.Up:
                        dir = LinkConstraint.UpOnly;
                    case tool.NodeDirection.Down:
                        dir = LinkConstraint.DownOnly;
                    case tool.NodeDirection.Right:
                        dir = LinkConstraint.RightOnly;
                    case tool.NodeDirection.Left:
                        dir = LinkConstraint.LeftOnly;
                }
                var roomDest: RoomNode = super.createNode("Combat", null, 75, null).setConstraint(dir);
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
        var result: Array<RoomNode> = ([] : Array<RoomNode>);
        for (item in this.all) {
            if (item.group == 75 && item.rType == "Combat" && item.zChildren.length == 0 && item.children.length > 1 && !this.nearTp(item, null)) {
                result.push(item);
            }
        }
        return result;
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
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 < 0.3) {
            this.replaceDeadEnd("HealPotion", null).setUID("Food");
        }
        var rng3: Rand = this.rng;
        var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = seed2;
        if (((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.2) {
            this.replaceDeadEnd("Treasure", null).setUID("Treasure");
        }
        var rng4: Rand = this.rng;
        var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = seed3;
        if (((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.1) {
            this.replaceDeadEnd("CursedTreasure", null).setUID("CursedTreasure");
        }
        this.replaceByRunicZDoor(super.createNode("Shop", null, null, null), 1, null, null, null).setUID("RuneDoor_1");
        this.replaceByRunicZDoor(super.createNode("CellTreasure", null, null, null), 2, null, null, null).setUID("RuneDoor_2");
        this.replaceByRunicZDoor(super.createNode("Treasure", null, null, null), 3, null, null, null).setUID("RuneDoor_3");
        this.replaceByRunicZDoor(super.createNode("Treasure", null, null, null), 4, null, null, null).setUID("RuneDoor_4");
        this.placeMetaSecrets();
    }

    public function placeMetaSecrets(): Void {
        var self = this;
        var availableRooms: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        var exitRoom: { var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; } = null;
        var rn: { var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; };
        for (gh in this.rightGreenhouses.concat(cast this.leftGreenhouses)) {
            if (gh.getMaxDepth() >= 0) {
                var list: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>;
                list = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
                for (bottomRoom in gh.get_bottomRooms()) {
                    list.push({ room: bottomRoom, node: gh.getMazeNode(bottomRoom), data: gh });
                }
                var bots: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>;
                bots = list;
                var concat: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>;
                concat = cast availableRooms.concat(bots);
                availableRooms = concat;
                for (rn in bots) {
                    if (rn.room == this.parentOfPDExit) {
                        exitRoom = rn;
                    }
                }
            }
        }
        var availableRooms1: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        for (availableRoom in availableRooms) {
            if (availableRoom.room.group == 75 && availableRoom.room != self.parentOfPDExit && availableRoom.room.children.length <= 1) {
                availableRooms1.push(availableRoom);
            }
        }
        var list2: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        for (availableRoom2 in availableRooms1) {
            if (exitRoom == null || availableRoom2.data != exitRoom.data || 1.0 < Math.abs(availableRoom2.node.x - exitRoom.node.x)) {
                list2.push(availableRoom2);
            }
        }
        availableRooms = list2;
        var list3: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        for (availableRoom3 in availableRooms) {
            if (availableRoom3.data.isCorner(availableRoom3.node)) {
                list3.push(availableRoom3);
            }
        }
        var priorityRooms: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = list3;
        var list4: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
        for (availableRoom4 in availableRooms) {
            if (!availableRoom4.data.isCorner(availableRoom4.node)) {
                list4.push(availableRoom4);
            }
        }
        var otherRooms: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = list4;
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
            var list5: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
            for (priorityRoom in priorityRooms) {
                if (priorityRoom.data != rn.data || 1.0 < Math.abs(priorityRoom.node.x - rn.node.x)) {
                    list5.push(priorityRoom);
                }
            }
            priorityRooms = list5;
            var list6: Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }> = ([] : Array<{ var data: Pkg_level_struct_Greenhouse_GreenhouseData; var node: tool.Labyrinth.LabyrinthNode; var room: RoomNode; }>);
            for (otherRoom in otherRooms) {
                if (otherRoom.data != rn.data || 1.0 < Math.abs(otherRoom.node.x - rn.node.x)) {
                    list6.push(otherRoom);
                }
            }
            otherRooms = list6;
        }
    }

    public override function buildEssentialLoreRooms(): Void {
        if (pr.Game.ME.user.itemMeta.hasRevealedItem("PrisonerGardener")) {
            return;
        }
        var parent: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; } = this.getParentQueenLore();
        if (parent != null) {
            var rooms: Array<Rows.LoreRoomRow> = cast (cast (Data.loreRoom.all));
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
        var self = this;
        var pool: Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }> = ([] : Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>);
        for (gh in this.rightGreenhouses.concat(cast this.leftGreenhouses)) {
            var list: Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>;
            list = ([] : Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>);
            for (rightRoom in gh.get_rightRooms()) {
                list.push({ node: rightRoom, toRight: true, gh: gh });
            }
            pool = cast pool.concat(list);
            var list2: Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>;
            list2 = ([] : Array<{ var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }>);
            for (leftRoom in gh.get_leftRooms()) {
                list2.push({ node: leftRoom, toRight: false, gh: gh });
            }
            pool = cast pool.concat(list2);
        }
        var ghFarRight: Pkg_level_struct_Greenhouse_GreenhouseData = this.rightGreenhouses[this.rightGreenhouses.length - 1];
        var ghFarLeft: Pkg_level_struct_Greenhouse_GreenhouseData = this.leftGreenhouses[this.leftGreenhouses.length - 1];
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pool : Array<Dynamic>));
        for (i in 0...dh.elementsCount) {
            var flag: Bool;
            if (!dh.all[i].out) {
                var item2: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item2 = dh.all[i].item;
                flag = item2.node.group != 75 && item2.node.group != 76;
            } else {
                flag = false;
            }
            if (flag) {
                dh.all[i].out = true;
            }
        }
        for (i2 in 0...dh.elementsCount) {
            var flag2: Bool;
            if (!dh.all[i2].out) {
                var item3: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item3 = dh.all[i2].item;
                flag2 = item3.gh.getDepthOf(item3.gh.getMazeNode(item3.node)) > 0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                dh.all[i2].out = true;
            }
        }
        for (i3 in 0...dh.elementsCount) {
            var flag3: Bool;
            if (!dh.all[i3].out) {
                var item4: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item4 = dh.all[i3].item;
                flag3 = item4.node.parentLinkConstraint == (item4.toRight ? LinkConstraint.LeftOnly : LinkConstraint.RightOnly);
            } else {
                flag3 = false;
            }
            if (flag3) {
                dh.all[i3].out = true;
            }
        }
        for (i4 in 0...dh.elementsCount) {
            if (!dh.all[i4].out) {
                if ((cast dh.all[i4].item : { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }).node.children.length > 1) {
                    dh.all[i4].out = true;
                }
            }
        }
        for (i5 in 0...dh.elementsCount) {
            var flag4: Bool;
            if (!dh.all[i5].out) {
                var roomNodes: Array<RoomNode>;
                roomNodes = ([] : Array<RoomNode>);
                for (item in (cast dh.all[i5].item : { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; }).node.children) {
                    var group: Int;
                    group = item.group;
                    var isSpecial: Bool;
                    isSpecial = switch (group) {
                        case 75, 76, 77, 78: true;
                        default: false;
                    };
                    if (!isSpecial && item.parentLinkConstraint != LinkConstraint.DownOnly) {
                        roomNodes.push(item);
                    }
                }
                flag4 = roomNodes.length > 0;
            } else {
                flag4 = false;
            }
            if (flag4) {
                dh.all[i5].out = true;
            }
        }
        for (i6 in 0...dh.elementsCount) {
            if (!dh.all[i6].out) {
                var item5: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item5 = dh.all[i6].item;
                var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                all = dh.all[i6];
                all.score += item5.gh.getDepthOf(item5.gh.getMazeNode(item5.node)) * 10;
            }
        }
        for (i7 in 0...dh.elementsCount) {
            if (!dh.all[i7].out) {
                var item6: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item6 = dh.all[i7].item;
                var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                all2 = dh.all[i7];
                all2.score += (item6.gh == ghFarRight && item6.gh.get_rightRooms().indexOf(item6.node, null) != -1 ? 5.0 : 0.0);
            }
        }
        for (i8 in 0...dh.elementsCount) {
            if (!dh.all[i8].out) {
                var item7: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; };
                item7 = dh.all[i8].item;
                var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                all3 = dh.all[i8];
                all3.score += (item7.gh == ghFarLeft && item7.gh.get_leftRooms().indexOf(item7.node, null) != -1 ? 5.0 : 0.0);
            }
        }
        for (i9 in 0...dh.elementsCount) {
            if (!dh.all[i9].out) {
                var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                all4 = dh.all[i9];
                var item9: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; } = dh.all[i9].item;
                var rng: Rand;
                rng = self.rng;
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                all4.score += ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
            }
        }
        return cast dh.getBest();
    }

    public override function addLoreRoom(lore: Rows.LoreRoomRow, overrideStructMode: Null<Int>): Void {
        var structMode: Null<Int> = (overrideStructMode == null ? lore.structMode : overrideStructMode);
        if (lore.room == "GreenhouseLoreQueen") {
            var parentNode: { var gh: Pkg_level_struct_Greenhouse_GreenhouseData; var node: RoomNode; var toRight: Bool; } = this.getParentQueenLore();
            if (parentNode != null) {
                var lr: RoomNode = super.createNode(null, lore.room, null, null);
                lr.setConstraint((parentNode.toRight ? LinkConstraint.RightOnly : LinkConstraint.LeftOnly));
                lr.set_parent(parentNode.node);
            } else {
                var allOther: Array<Rows.LoreRoomRow> = ([] : Array<Rows.LoreRoomRow>);
                var all: Array<Rows.LoreRoomRow> = (cast (cast (Data.loreRoom.all)) : Array<Rows.LoreRoomRow>);
                var i: Int = 0;
                while (i < all.length) {
                    var e: Rows.LoreRoomRow = all[i++];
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
                var l1: Rows.LoreRoomRow = super.pickRandomLoreRoom(allOther);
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
        var checkedSelf: level.LevelStruct = this;
        var toChoose: Array<RoomNode>;
        if (this.deadends.length > 0) {
            toChoose = cast this.deadends;
        } else {
            toChoose = ([] : Array<RoomNode>);
            for (item in this.all) {
                if (item != checkedSelf.getId("exit") && !item.isInZBranch() && item.rType == "Combat" && item.group == 75 && item.zChildren.length == 0) {
                    toChoose.push(item);
                }
            }
        }
        if (toChoose.length == 0 && type == "GenericZDoor") {
            toChoose = ([] : Array<RoomNode>);
            for (item2 in this.all) {
                if (item2.group == 76 && !item2.isInZBranch() && item2.zChildren.length < 2) {
                    toChoose.push(item2);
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
        score += arg0Rng.rand();
        return score;
    };
        }
        var dh: tool.DecisionHelper<RoomNode> = new tool.DecisionHelper<RoomNode>((cast toChoose : Array<RoomNode>));
        dh.score(function(element) return scoreFunction(element));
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
        var calcTypeDistance: Int = r.calcTypeDistance("GenericZDoor", true);
        var arg0Rng: Rand = this.rng;
        var seed: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
        arg0Rng.seed = seed;
        return -calcTypeDistance + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 5.0;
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
            var n2: Int = cast(combatRooms, Int) - 1;
            while (i < n2) {
                i++;
                var createNode3: RoomNode;
                createNode3 = super.createNode("Combat", null, combatGroup, null);
                createNode3.set_parent(sub);
                sub = createNode3;
            }
            super.createNode("Combat", null, combatGroup, null).set_parent(cross);
        } else {
            var combatRooms2: Int = cast(combatRooms, Int);
            var createNode4: RoomNode;
            var n3: Int;
            var createNode6: RoomNode;
            switch (combatRooms2) {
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
                    n3 = cast(combatRooms, Int) - 1;
                    while (i < n3) {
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
}
