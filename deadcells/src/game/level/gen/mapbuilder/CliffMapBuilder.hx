// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.ColType;
import level.LevelMap;
import level.LevelTypes.RoomLink;
import level.Room;
import level.RoomLinkType;
import level.RoomNode;
import level.gen.MapBuilder;
import libs.Rand;

class CliffMapBuilder extends MapBuilder {
    public var inRoomCells: Array<Bool>;

    public function new(user: User, infos: Rows.LevelRow2, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public function getExtColl(dat: LevelMap, room: Room, cy: Int): Int {
        var ret: Int = room.x;
        var n: Int = room.x + room.wid;
        for (cx in room.x...n) {
            var out: Bool = dat.hasColl(cx, cy);
            if (out) {
                ret = cx;
            }
        }
        return ret;
    }

    public function isBorder(room: Room): Bool {
        return room.rGroup == 98 || room.rGroup == 97 || room.rTemplate == "CL_TransitionOutHigh";
    }

    public override function removeCollisionOutOfRooms(dat: LevelMap, drooms: Array<Room>, inRoomCells: Array<Bool>, hasError: Bool): Void {
        var self = this;
        if (drooms[0].isInZBranch()) {
            return;
        }
        var rooms: Array<Room> = ([] : Array<Room>);
        for (droom in drooms) {
            if (self.isBorder(droom)) {
                rooms.push(droom);
            }
        }
        var borders: Array<Room> = rooms;
        borders.sort(((((r1, r2) -> r1.y - r2.y) == null ? null : (r1, r2) -> r1.y - r2.y)));
        var y: Int = 0;
        var x: Int = this.getExtColl(dat, rooms[0], rooms[0].y);
        var wid: Int = dat.wid;
        var index: Int = 0;
        var cy1: Int;
        var ratio: Float;
        while (y < dat.hei) {
            var nextY: Int = y;
            var oldX: Int = x;
            var lastRoom: Room;
            if (index >= borders.length) {
                lastRoom = borders[index - 1];
                oldX = this.getExtColl(dat, lastRoom, lastRoom.y + lastRoom.hei - 1);
                x = oldX - 10;
                nextY = dat.hei - 1;
            } else {
                if (y < borders[index].y) {
                    lastRoom = borders[index - 1];
                    if (lastRoom != null) {
                        oldX = this.getExtColl(dat, lastRoom, lastRoom.y + lastRoom.hei - 1);
                    }
                    var nextRoom: Room = borders[index];
                    nextY = nextRoom.y;
                    var extColl: Int = this.getExtColl(dat, nextRoom, nextY);
                    x = ((oldX < extColl ? oldX : extColl));
                } else {
                    if (y >= borders[index].y) {
                        var border: Room = borders[index];
                        oldX = border.x + border.wid;
                        x = oldX;
                        var border2: Room = borders[index];
                        nextY = border2.y + border2.hei - 1;
                        index++;
                    }
                }
            }
            if (oldX < x) {
                oldX = x;
            }
            for (cy1 in y...nextY + 1) {
                ratio = (cy1 - y) / (nextY + 1 - y);
                var value: Float = oldX + ((x : Float) - oldX) * ratio;
                var xMin: Int;
                if (value >= 0.0) {
                    xMin = Std.int(value);
                } else {
                    var value2: Int = Std.int(value);
                    xMin = (value == value2 ? value2 : value2 - 1);
                }
                for (cx in xMin...wid) {
                    if (!inRoomCells[cx + cy1 * dat.wid]) {
                        dat.setCell(cx, cy1, ColType.Empty);
                    }
                }
            }
            y = nextY + 1;
        }
        var rooms2: Array<Room> = ([] : Array<Room>);
        for (droom2 in drooms) {
            var flag: Bool;
            if (droom2.rGroup == 98) {
                var roomLinks: Array<RoomLink> = ([] : Array<RoomLink>);
                for (link in (cast droom2.links : Array<RoomLink>)) {
                    if (link.type == RoomLinkType.Enter && link.dir == Direction.Right) {
                        roomLinks.push(link);
                    }
                }
                flag = roomLinks.length > 0;
            } else {
                flag = false;
            }
            if (flag) {
                rooms2.push(droom2);
            }
        }
        var outsideRooms: Array<Room> = rooms2;
        for (room in outsideRooms) {
            for (cx1 in room.x...room.x + room.wid) {
                for (cy1 in room.y + room.hei...dat.hei) {
                    if (inRoomCells[cx1 + cy1 * dat.wid]) {
                        break;
                    }
                    dat.setCell(cx1, cy1, ColType.Plain);
                }
            }
        }
        for (room in outsideRooms) {
            for (cx in room.x...room.x + room.wid) {
                var cy2: Int = room.y - 1;
                while (cy2 > 0) {
                    if (inRoomCells[cx + cy2 * dat.wid]) {
                        break;
                    }
                    dat.setCell(cx, cy2, ColType.Empty);
                    cy2--;
                }
            }
        }
        var rooms3: Array<Room> = ([] : Array<Room>);
        for (droom3 in drooms) {
            var flag2: Bool;
            if (droom3.rGroup == 98) {
                var roomLinks2: Array<RoomLink> = ([] : Array<RoomLink>);
                for (link2 in (cast droom3.links : Array<RoomLink>)) {
                    if (link2.type == RoomLinkType.Enter && (link2.dir == Direction.Left || link2.dir == Direction.Down)) {
                        roomLinks2.push(link2);
                    }
                }
                flag2 = roomLinks2.length > 0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                rooms3.push(droom3);
            }
        }
        outsideRooms = rooms3;
        for (room in outsideRooms) {
            for (cx in room.x...room.x + room.wid) {
                for (cy1 in room.y + room.hei...dat.hei) {
                    if (inRoomCells[cx + cy1 * dat.wid]) {
                        break;
                    }
                    dat.setCell(cx, cy1, ColType.Empty);
                }
            }
        }
        var rooms4: Array<Room> = ([] : Array<Room>);
        for (droom4 in drooms) {
            var flag3: Bool;
            if (self.isBorder(droom4)) {
                var roomLinks3: Array<RoomLink> = ([] : Array<RoomLink>);
                for (link3 in (cast droom4.links : Array<RoomLink>)) {
                    if (link3.type == RoomLinkType.Enter && link3.dir == Direction.Left) {
                        roomLinks3.push(link3);
                    }
                }
                flag3 = roomLinks3.length > 0;
            } else {
                flag3 = false;
            }
            if (flag3) {
                rooms4.push(droom4);
            }
        }
        outsideRooms = rooms4;
        for (room in outsideRooms) {
            for (cx in room.x...room.x + room.wid) {
                cy1 = room.y - 1;
                while (cy1 > 0) {
                    if (inRoomCells[cx + cy1 * dat.wid]) {
                        break;
                    }
                    dat.setCell(cx, cy1, ColType.Plain);
                    cy1--;
                }
            }
        }
        var rooms5: Array<Room> = ([] : Array<Room>);
        for (droom5 in drooms) {
            if (droom5.rGroup != 98) {
                rooms5.push(droom5);
            }
        }
        outsideRooms = rooms5;
        for (room in outsideRooms) {
            for (cy1 in room.y...room.y + room.hei - 1) {
                for (cx in 0...room.x) {
                    if (!inRoomCells[cx + cy1 * dat.wid]) {
                        dat.setCell(cx, cy1, ColType.Plain);
                    }
                }
            }
        }
        var rooms6: Array<Room> = ([] : Array<Room>);
        for (droom6 in drooms) {
            if (droom6.rGroup != 98 && droom6.rTemplate != "CliffGardenerBench" && droom6.rGroup != 97) {
                continue;
            }
            rooms6.push(droom6);
        }
        outsideRooms = rooms6;
        for (room in outsideRooms) {
            for (cy1 in room.y...room.y + room.hei - 1) {
                for (cx in room.x...dat.wid) {
                    if (!inRoomCells[cx + cy1 * dat.wid]) {
                        dat.setCell(cx, cy1, ColType.Empty);
                    }
                }
            }
        }
        var rooms7: Array<Room> = ([] : Array<Room>);
        for (droom7 in drooms) {
            if (droom7.rGroup != 97 && droom7.rTemplate != "CL_TransitionOutHigh") {
                continue;
            }
            rooms7.push(droom7);
        }
        outsideRooms = rooms7;
        outsideRooms.sort(((((r1, r2) -> r1.y - r2.y) == null ? null : (r1, r2) -> r1.y - r2.y)));
        for (i in 0...outsideRooms.length) {
            var roomAbove: Room = outsideRooms[i];
            if (i % 2 != 0 && i + 1 < outsideRooms.length) {
                var roomBelow: Room = outsideRooms[i + 1];
                var n: Int = roomAbove.y + roomAbove.hei - 1;
                var maxY: Int = roomBelow.y;
                var aboveX: Int = this.getExtColl(dat, roomAbove, n);
                var belowX: Int = this.getExtColl(dat, roomBelow, maxY);
                var hei: Int = maxY - n;
                for (cy in n...maxY) {
                    ratio = (cy - n) / hei;
                    var value3: Float = aboveX + ((belowX : Float) - aboveX) * ratio;
                    var xBorder: Int;
                    if (value3 >= 0.0) {
                        xBorder = Std.int(value3);
                    } else {
                        var value4: Int = Std.int(value3);
                        xBorder = (value3 == value4 ? value4 : value4 - 1);
                    }
                    for (cx in 0...dat.wid) {
                        if (!inRoomCells[cx + cy * dat.wid]) {
                            dat.setCell(cx, cy, ((xBorder >= cx ? ColType.Plain : ColType.Empty)));
                        }
                    }
                }
            }
        }
        var rooms8: Array<Room> = ([] : Array<Room>);
        for (droom8 in drooms) {
            if (droom8.rTemplate == "CL_ExitGardener") {
                rooms8.push(droom8);
            }
        }
        outsideRooms = rooms8;
        if (outsideRooms.length == 1) {
            var curRoom: Room = rooms8[0].parent;
            while (curRoom != null) {
                if (curRoom.rGroup == 97) {
                    break;
                }
                outsideRooms.push(curRoom);
                curRoom = curRoom.parent;
            }
            for (room in outsideRooms) {
                for (cx in room.x...room.x + room.wid - 1) {
                    for (cy1 in room.y + room.hei...dat.hei) {
                        if (!inRoomCells[cx + cy1 * dat.wid]) {
                            dat.setCell(cx, cy1, ColType.Plain);
                        }
                    }
                }
            }
        }
        this.inRoomCells = inRoomCells;
    }

    public override function afterLevelMapInitProcess(levelMap: LevelMap): LevelMap {
        var self: CliffMapBuilder = this;
        var rooms: Array<Room> = ([] : Array<Room>);
        for (room2 in levelMap.rooms) {
            var flag: Bool;
            if (room2.rGroup == 97) {
                var rooms2: Array<Room> = ([] : Array<Room>);
                for (item in (cast room2.children : Array<Room>)) {
                    if (self.isBorder(item)) {
                        rooms2.push(item);
                    }
                }
                flag = rooms2.length == 0;
            } else {
                flag = false;
            }
            if (flag) {
                rooms.push(room2);
            }
        }
        var lastBorderRoom: Array<Room> = rooms;
        for (room in lastBorderRoom) {
            for (cx in room.x...levelMap.wid) {
                for (cy in room.y + room.hei - 3...room.y + room.hei) {
                    levelMap.addSpot(12, cx, cy);
                }
            }
        }
        for (cx1 in 0...levelMap.wid) {
            for (cy1 in 0...levelMap.hei) {
                if (this.inRoomCells != null && !this.inRoomCells[cx1 + cy1 * levelMap.wid] && !levelMap.hasColl(cx1, cy1) && (levelMap.hasColl(cx1, cy1 + 1) || levelMap.hasColl(cx1, cy1 + 2) && !this.inRoomCells[cx1 + (cy1 + 1) * levelMap.wid] || levelMap.hasColl(cx1, cy1 + 3) && !this.inRoomCells[cx1 + (cy1 + 2) * levelMap.wid])) {
                    levelMap.addSpot(12, cx1, cy1);
                }
            }
        }
        return levelMap;
    }
}
