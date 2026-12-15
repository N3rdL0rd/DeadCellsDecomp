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
    public var inRoomCells: Array<Dynamic>;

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

    public override function removeCollisionOutOfRooms(dat: LevelMap, drooms: Array<Dynamic>, inRoomCells: Array<Dynamic>, hasError: Bool): Void {
        var var20: ((Dynamic, Dynamic) -> Int);
        var var82: Room;
        var var18: Room;
        var lastRoom: Room;
        var nextRoom: Room;
        var extColl: Int;
        var var125: Int;
        var var132: Room;
        var var139: Room;
        var cy1: Int;
        var ratio: Float;
        var var155: Float;
        var xMin: Int;
        var var158: Int;
        var var40: Array<RoomLink>;
        var var48: Bool;
        var var198: Int;
        var datHei: Int;
        var var219: Int;
        var cy2: Int;
        var var42: Array<RoomLink>;
        var var262: Bool;
        var var272: Int;
        var datHei2: Int;
        var var50: Array<RoomLink>;
        var var313: Bool;
        var var323: Int;
        var var359: Int;
        var roomX: Int;
        var var393: Int;
        var datWid: Int;
        var var418: ((Dynamic, Dynamic) -> Int);
        var roomAbove: Room;
        var roomBelow: Room;
        var var439: Int;
        var maxY: Int;
        var aboveX: Int;
        var belowX: Int;
        var hei: Int;
        var var448: Float;
        var xBorder: Int;
        var var450: Int;
        var datWid2: Int;
        var var458: ColType;
        var var492: Int;
        var datHei3: Int;
        if (drooms[0].isInZBranch()) {
            return;
        }
        var var8: Array<Room> = ([] : Array<Room>);
        for (var75 in (cast drooms : Array<Room>)) {
            if (this.isBorder(var75)) {
                var8.push(var75);
            }
        }
        var borders: Array<Room> = var8;
        if (((r1, r2) -> r1.y - r2.y) == null) {
            var20 = null;
        } else {
            var20 = (r1, r2) -> r1.y - r2.y;
        }
        borders.sort(var20);
        var y: Int = 0;
        if ((0 : UInt) >= (borders.length : UInt)) {
            var82 = null;
        } else {
            var82 = var8[0];
        }
        if ((0 : UInt) >= (borders.length : UInt)) {
            var18 = null;
        } else {
            var18 = var8[0];
        }
        var x: Int = this.getExtColl(dat, var82, var18.y);
        var xMax: Int = dat.wid;
        var index: Int = 0;
        while (y < dat.hei) {
            var nextY: Int = y;
            var oldX: Int = x;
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
                    nextRoom = borders[index];
                    nextY = nextRoom.y;
                    extColl = this.getExtColl(dat, nextRoom, nextY);
                    if (oldX < extColl) {
                        var125 = oldX;
                    } else {
                        var125 = extColl;
                    }
                    x = var125;
                } else {
                    if (y >= borders[index].y) {
                        var132 = borders[index];
                        oldX = var132.x + var132.wid;
                        x = oldX;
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
                var155 = oldX + (x - oldX) * ratio;
                if (var155 >= 0.0) {
                    xMin = Std.int(var155);
                } else {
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
        for (var173 in (cast drooms : Array<Room>)) {
            if (var173.rGroup == 98) {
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
            var198 = room.x + room.wid;
            for (cx1 in room.x...var198) {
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
            var219 = room.x + room.wid;
            for (cx in room.x...var219) {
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
        for (var239 in (cast drooms : Array<Room>)) {
            if (var239.rGroup == 98) {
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
            var272 = room.x + room.wid;
            for (cx in room.x...var272) {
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
        for (var293 in (cast drooms : Array<Room>)) {
            if (this.isBorder(var293)) {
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
        for (var343 in (cast drooms : Array<Room>)) {
            if (var343.rGroup != 98) {
                var338.push(var343);
            }
        }
        outsideRooms = var338;
        var room: Room = null;
        for (room_it in outsideRooms) {
            room = room_it;
            var359 = room.y + room.hei - 1;
            for (cy1 in room.y...var359) {
                roomX = room.x;
                for (cx in 0...roomX) {
                    if (!inRoomCells[cx + cy1 * dat.wid]) {
                        dat.setCell(cx, cy1, ColType.Plain);
                    }
                }
            }
        }
        var var52: Array<Room> = ([] : Array<Room>);
        for (var375 in (cast drooms : Array<Room>)) {
            if (var375.rGroup != 98 && var375.rTemplate != "CliffGardenerBench" && var375.rGroup != 97) {
                continue;
            }
            var52.push(var375);
        }
        outsideRooms = var52;
        var room: Room = null;
        for (room_it in outsideRooms) {
            room = room_it;
            var393 = room.y + room.hei - 1;
            for (cy1 in room.y...var393) {
                datWid = dat.wid;
                for (cx in room.x...datWid) {
                    if (!inRoomCells[cx + cy1 * dat.wid]) {
                        dat.setCell(cx, cy1, ColType.Empty);
                    }
                }
            }
        }
        var var55: Array<Room> = ([] : Array<Room>);
        for (var409 in (cast drooms : Array<Room>)) {
            if (var409.rGroup != 97 && var409.rTemplate != "CL_TransitionOutHigh") {
                continue;
            }
            var55.push(var409);
        }
        outsideRooms = var55;
        if (((r1, r2) -> r1.y - r2.y) == null) {
            var418 = null;
        } else {
            var418 = (r1, r2) -> r1.y - r2.y;
        }
        outsideRooms.sort(var418);
        var outsideRoomsLength: Int = outsideRooms.length;
        for (i in 0...outsideRoomsLength) {
            roomAbove = outsideRooms[i];
            if (i % 2 != 0 && i + 1 < outsideRooms.length) {
                roomBelow = outsideRooms[i + 1];
                var439 = roomAbove.y + roomAbove.hei - 1;
                maxY = roomBelow.y;
                aboveX = this.getExtColl(dat, roomAbove, var439);
                belowX = this.getExtColl(dat, roomBelow, maxY);
                hei = maxY - var439;
                for (cy in var439...maxY) {
                    ratio = (cy - var439) / hei;
                    var448 = aboveX + (belowX - aboveX) * ratio;
                    if (var448 >= 0.0) {
                        xBorder = Std.int(var448);
                    } else {
                        var450 = Std.int(var448);
                        xBorder = (var448 == var450 ? var450 : var450 - 1);
                    }
                    datWid2 = dat.wid;
                    for (cx in 0...datWid2) {
                        if (!inRoomCells[cx + cy * dat.wid]) {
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
        for (var465 in (cast drooms : Array<Room>)) {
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
                var492 = room.x + room.wid - 1;
                for (cx in room.x...var492) {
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
        var var11: Array<Room>;
        var var18: Bool;
        var levelMapWid: Int;
        var var57: Int;
        var levelMapHei: Int;
        var var131: Bool;
        var var161: Bool;
        var var4: Array<Room> = ([] : Array<Room>);
        for (var12 in levelMap.rooms) {
            if (var12.rGroup == 97) {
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
            levelMapWid = levelMap.wid;
            for (cx in room.x...levelMapWid) {
                var57 = room.y + room.hei;
                for (cy in room.y + room.hei - 3...var57) {
                    levelMap.addSpot(12, cx, cy);
                }
            }
        }
        var levelMapWid2: Int = levelMap.wid;
        for (cx1 in 0...levelMapWid2) {
            levelMapHei = levelMap.hei;
            for (cy1 in 0...levelMapHei) {
                if (this.inRoomCells != null) {
                    if (!this.inRoomCells[cx1 + cy1 * levelMap.wid]) {
                        if (!(cx1 < 0 || cx1 >= levelMap.wid || cy1 < 0 || cy1 >= levelMap.hei || levelMap.collisions[cx1 + cy1 * levelMap.wid] & 1 != 0)) {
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
