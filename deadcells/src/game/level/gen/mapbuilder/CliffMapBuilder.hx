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

    public function new(user: User, infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<Dynamic>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public function getExtColl(dat: LevelMap, room: Room, cy: Int): Int {
        var ret: Int = room.x;
        var var14: Int = room.x + room.wid;
        for (cx in room.x...var14) {
            var out: Bool = cx < 0 || cx >= dat.wid || cy < 0 || cy >= dat.hei || dat.collisions[cx + cy * dat.wid] & 1 != 0;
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
        if (drooms[0].isInZBranch()) {
            return;
        }
        var var8: Array<Room> = ([] : Array<Room>);
        for (var75 in drooms) {
            if (this.isBorder(var75)) {
                var8.push(var75);
            }
        }
        var borders: Array<Room> = var8;
        var var20: ((Dynamic, Dynamic) -> Int);
        if (((r1, r2) -> r1.y - r2.y) == null) {
            var20 = null;
        } else {
            var20 = (r1, r2) -> r1.y - r2.y;
        }
        borders.sort(var20);
        var y: Int = 0;
        var var82: Room;
        if ((0 : UInt) >= (borders.length : UInt)) {
            var82 = null;
        } else {
            var82 = var8[0];
        }
        var var18: Room;
        if ((0 : UInt) >= (borders.length : UInt)) {
            var18 = null;
        } else {
            var18 = var8[0];
        }
        var x: Int = this.getExtColl(dat, var82, var18.y);
        var xMax: Int = dat.wid;
        var index: Int = 0;
        var cy1: Int;
        var ratio: Float;
        var hei: Int;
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
                    var nextRoom: Room;
                    nextRoom = borders[index];
                    nextY = nextRoom.y;
                    var extColl: Int;
                    extColl = this.getExtColl(dat, nextRoom, nextY);
                    var var125: Int;
                    if (oldX < extColl) {
                        var125 = oldX;
                    } else {
                        var125 = extColl;
                    }
                    x = var125;
                } else {
                    if (y >= borders[index].y) {
                        var var132: Room;
                        var132 = borders[index];
                        oldX = var132.x + var132.wid;
                        x = oldX;
                        var var139: Room;
                        var139 = borders[index];
                        nextY = var139.y + var139.hei - 1;
                        index++;
                    }
                }
            }
            if (oldX < x) {
                oldX = x;
            }
            var var149: Int = nextY + 1;
            for (cy1 in y...var149) {
                ratio = (cy1 - y) / (nextY + 1 - y);
                var var155: Float;
                var155 = oldX + (x - oldX) * ratio;
                var xMin: Int;
                if (var155 >= 0.0) {
                    xMin = Std.int(var155);
                } else {
                    var var158: Int;
                    var158 = Std.int(var155);
                    xMin = (var155 == var158 ? var158 : var158 - 1);
                }
                for (cx in xMin...xMax) {
                    if (!inRoomCells[cx + cy1 * dat.wid]) {
                        dat.setCell(cx, cy1, ColType.Empty);
                    }
                }
            }
            y = nextY + 1;
        }
        var var17: Array<Room> = ([] : Array<Room>);
        for (var173 in drooms) {
            var var48: Bool;
            if (var173.rGroup == 98) {
                var var40: Array<RoomLink>;
                var40 = ([] : Array<RoomLink>);
                for (var43 in (cast var173.links : Array<RoomLink>)) {
                    if (var43.type == RoomLinkType.Enter && var43.dir == Direction.Right) {
                        var40.push(var43);
                    }
                }
                var48 = var40.length > 0;
            } else {
                var48 = false;
            }
            if (var48) {
                var17.push(var173);
            }
        }
        var outsideRooms: Array<Room> = var17;
        var room: Room = null;
        for (room_it in outsideRooms) {
            room = room_it;
            var var198: Int;
            var198 = room.x + room.wid;
            for (cx1 in room.x...var198) {
                var datHei: Int;
                datHei = dat.hei;
                for (cy1 in room.y + room.hei...datHei) {
                    if (inRoomCells[cx1 + cy1 * dat.wid]) {
                        break;
                    }
                    dat.setCell(cx1, cy1, ColType.Plain);
                }
            }
        }
        var room: Room = null;
        for (room_it in outsideRooms) {
            room = room_it;
            var var219: Int;
            var219 = room.x + room.wid;
            for (cx in room.x...var219) {
                var cy2: Int;
                cy2 = room.y - 1;
                while (cy2 > 0) {
                    if (inRoomCells[cx + cy2 * dat.wid]) {
                        break;
                    }
                    dat.setCell(cx, cy2, ColType.Empty);
                    cy2--;
                }
            }
        }
        var var234: Array<Room> = ([] : Array<Room>);
        for (var239 in drooms) {
            var var262: Bool;
            if (var239.rGroup == 98) {
                var var42: Array<RoomLink>;
                var42 = ([] : Array<RoomLink>);
                for (var250 in (cast var239.links : Array<RoomLink>)) {
                    if (var250.type == RoomLinkType.Enter && (var250.dir == Direction.Left || var250.dir == Direction.Down)) {
                        var42.push(var250);
                    }
                }
                var262 = var42.length > 0;
            } else {
                var262 = false;
            }
            if (var262) {
                var234.push(var239);
            }
        }
        outsideRooms = var234;
        var room: Room = null;
        for (room_it in outsideRooms) {
            room = room_it;
            var var272: Int;
            var272 = room.x + room.wid;
            for (cx in room.x...var272) {
                var datHei2: Int;
                datHei2 = dat.hei;
                for (cy1 in room.y + room.hei...datHei2) {
                    if (inRoomCells[cx + cy1 * dat.wid]) {
                        break;
                    }
                    dat.setCell(cx, cy1, ColType.Empty);
                }
            }
        }
        var var288: Array<Room> = ([] : Array<Room>);
        for (var293 in drooms) {
            var var313: Bool;
            if (this.isBorder(var293)) {
                var var50: Array<RoomLink>;
                var50 = ([] : Array<RoomLink>);
                for (var303 in (cast var293.links : Array<RoomLink>)) {
                    if (var303.type == RoomLinkType.Enter && var303.dir == Direction.Left) {
                        var50.push(var303);
                    }
                }
                var313 = var50.length > 0;
            } else {
                var313 = false;
            }
            if (var313) {
                var288.push(var293);
            }
        }
        outsideRooms = var288;
        var room: Room = null;
        for (room_it in outsideRooms) {
            room = room_it;
            var var323: Int;
            var323 = room.x + room.wid;
            for (cx in room.x...var323) {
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
        var var338: Array<Room> = ([] : Array<Room>);
        for (var343 in drooms) {
            if (var343.rGroup != 98) {
                var338.push(var343);
            }
        }
        outsideRooms = var338;
        var room: Room = null;
        for (room_it in outsideRooms) {
            room = room_it;
            var var359: Int;
            var359 = room.y + room.hei - 1;
            for (cy1 in room.y...var359) {
                var roomX: Int;
                roomX = room.x;
                for (cx in 0...roomX) {
                    if (!inRoomCells[cx + cy1 * dat.wid]) {
                        dat.setCell(cx, cy1, ColType.Plain);
                    }
                }
            }
        }
        var var52: Array<Room> = ([] : Array<Room>);
        for (var375 in drooms) {
            if (var375.rGroup != 98 && var375.rTemplate != "CliffGardenerBench" && var375.rGroup != 97) {
                continue;
            }
            var52.push(var375);
        }
        outsideRooms = var52;
        var room: Room = null;
        for (room_it in outsideRooms) {
            room = room_it;
            var var393: Int;
            var393 = room.y + room.hei - 1;
            for (cy1 in room.y...var393) {
                var datWid: Int;
                datWid = dat.wid;
                for (cx in room.x...datWid) {
                    if (!inRoomCells[cx + cy1 * dat.wid]) {
                        dat.setCell(cx, cy1, ColType.Empty);
                    }
                }
            }
        }
        var var55: Array<Room> = ([] : Array<Room>);
        for (var409 in drooms) {
            if (var409.rGroup != 97 && var409.rTemplate != "CL_TransitionOutHigh") {
                continue;
            }
            var55.push(var409);
        }
        outsideRooms = var55;
        var var418: ((Dynamic, Dynamic) -> Int);
        if (((r1, r2) -> r1.y - r2.y) == null) {
            var418 = null;
        } else {
            var418 = (r1, r2) -> r1.y - r2.y;
        }
        outsideRooms.sort(var418);
        var outsideRoomsLength: Int = outsideRooms.length;
        for (i in 0...outsideRoomsLength) {
            var roomAbove: Room;
            roomAbove = outsideRooms[i];
            if (i % 2 != 0 && i + 1 < outsideRooms.length) {
                var roomBelow: Room;
                roomBelow = outsideRooms[i + 1];
                var var439: Int;
                var439 = roomAbove.y + roomAbove.hei - 1;
                var maxY: Int;
                maxY = roomBelow.y;
                var aboveX: Int;
                aboveX = this.getExtColl(dat, roomAbove, var439);
                var belowX: Int;
                belowX = this.getExtColl(dat, roomBelow, maxY);
                hei = maxY - var439;
                for (cy in var439...maxY) {
                    ratio = (cy - var439) / hei;
                    var var448: Float;
                    var448 = aboveX + (belowX - aboveX) * ratio;
                    var xBorder: Int;
                    if (var448 >= 0.0) {
                        xBorder = Std.int(var448);
                    } else {
                        var var450: Int;
                        var450 = Std.int(var448);
                        xBorder = (var448 == var450 ? var450 : var450 - 1);
                    }
                    var datWid2: Int;
                    datWid2 = dat.wid;
                    for (cx in 0...datWid2) {
                        if (!inRoomCells[cx + cy * dat.wid]) {
                            var var458: ColType;
                            if (xBorder >= cx) {
                                var458 = ColType.Plain;
                            } else {
                                var458 = ColType.Empty;
                            }
                            dat.setCell(cx, cy, var458);
                        }
                    }
                }
            }
        }
        var var60: Array<Room> = ([] : Array<Room>);
        for (var465 in drooms) {
            if (var465.rTemplate == "CL_ExitGardener") {
                var60.push(var465);
            }
        }
        outsideRooms = var60;
        if (outsideRooms.length == 1) {
            var curRoom: Room = var60[0].parent;
            while (curRoom != null) {
                if (curRoom.rGroup == 97) {
                    break;
                }
                outsideRooms.push(curRoom);
                curRoom = curRoom.parent;
            }
            for (room in outsideRooms) {
                var var492: Int;
                var492 = room.x + room.wid - 1;
                for (cx in room.x...var492) {
                    var datHei3: Int;
                    datHei3 = dat.hei;
                    for (cy1 in room.y + room.hei...datHei3) {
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
        var var4: Array<Room> = ([] : Array<Room>);
        for (var12 in levelMap.rooms) {
            var var18: Bool;
            if (var12.rGroup == 97) {
                var var11: Array<Room>;
                var11 = ([] : Array<Room>);
                for (var14 in (cast var12.children : Array<Room>)) {
                    if (this.isBorder(var14)) {
                        var11.push(var14);
                    }
                }
                var18 = var11.length == 0;
            } else {
                var18 = false;
            }
            if (var18) {
                var4.push(var12);
            }
        }
        var lastBorderRoom: Array<Room> = var4;
        for (room in lastBorderRoom) {
            var levelMapWid: Int;
            levelMapWid = levelMap.wid;
            for (cx in room.x...levelMapWid) {
                var var57: Int;
                var57 = room.y + room.hei;
                for (cy in room.y + room.hei - 3...var57) {
                    levelMap.addSpot(12, cx, cy);
                }
            }
        }
        var levelMapWid2: Int = levelMap.wid;
        for (cx1 in 0...levelMapWid2) {
            var levelMapHei: Int;
            levelMapHei = levelMap.hei;
            for (cy1 in 0...levelMapHei) {
                var var161: Bool;
                if (this.inRoomCells != null) {
                    if (!this.inRoomCells[cx1 + cy1 * levelMap.wid]) {
                        if (!(cx1 < 0 || cx1 >= levelMap.wid || cy1 < 0 || cy1 >= levelMap.hei || levelMap.collisions[cx1 + cy1 * levelMap.wid] & 1 != 0)) {
                            var var131: Bool;
                            if (!(cx1 < 0 || cx1 >= levelMap.wid || cy1 + 1 < 0 || cy1 + 1 >= levelMap.hei || levelMap.collisions[cx1 + (cy1 + 1) * levelMap.wid] & 1 != 0)) {
                                var131 = cx1 < 0 || cx1 >= levelMap.wid || cy1 + 2 < 0 || cy1 + 2 >= levelMap.hei || levelMap.collisions[cx1 + (cy1 + 2) * levelMap.wid] & 1 != 0 && !this.inRoomCells[cx1 + (cy1 + 1) * levelMap.wid];
                            } else {
                                var131 = true;
                            }
                            if (!var131) {
                                var161 = cx1 < 0 || cx1 >= levelMap.wid || cy1 + 3 < 0 || cy1 + 3 >= levelMap.hei || levelMap.collisions[cx1 + (cy1 + 3) * levelMap.wid] & 1 != 0 && !this.inRoomCells[cx1 + (cy1 + 2) * levelMap.wid];
                            } else {
                                var161 = true;
                            }
                        } else {
                            var161 = false;
                        }
                    } else {
                        var161 = false;
                    }
                } else {
                    var161 = false;
                }
                if (var161) {
                    levelMap.addSpot(12, cx1, cy1);
                }
            }
        }
        return levelMap;
    }
}
