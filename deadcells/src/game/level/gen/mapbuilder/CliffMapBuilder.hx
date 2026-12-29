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

    public function new(user: User, infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public function getExtColl(dat: LevelMap, room: Room, cy: Int): Int {
        var ret: Int = room.x;
        var var14: Int = room.x + room.wid;
        for (cx in room.x...var14) {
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
        var var8: Array<Room> = ([] : Array<Room>);
        for (var75 in drooms) {
            if (self.isBorder(var75)) {
                var8.push(var75);
            }
        }
        var borders: Array<Room> = var8;
        borders.sort(((((r1, r2) -> r1.y - r2.y) == null ? null : (r1, r2) -> r1.y - r2.y)));
        var y: Int = 0;
        var x: Int = this.getExtColl(dat, var8[0], var8[0].y);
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
                        var var132: Room = borders[index];
                        oldX = var132.x + var132.wid;
                        x = oldX;
                        var var139: Room = borders[index];
                        nextY = var139.y + var139.hei - 1;
                        index++;
                    }
                }
            }
            if (oldX < x) {
                oldX = x;
            }
            for (cy1 in y...nextY + 1) {
                ratio = (cy1 - y) / (nextY + 1 - y);
                var var155: Float = oldX + ((x : Float) - oldX) * ratio;
                var xMin: Int;
                if (var155 >= 0.0) {
                    xMin = Std.int(var155);
                } else {
                    var var158: Int = Std.int(var155);
                    xMin = (var155 == var158 ? var158 : var158 - 1);
                }
                for (cx in xMin...wid) {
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
                var var40: Array<RoomLink> = ([] : Array<RoomLink>);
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
        var var234: Array<Room> = ([] : Array<Room>);
        for (var239 in drooms) {
            var var262: Bool;
            if (var239.rGroup == 98) {
                var var42: Array<RoomLink> = ([] : Array<RoomLink>);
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
        var var288: Array<Room> = ([] : Array<Room>);
        for (var293 in drooms) {
            var var313: Bool;
            if (self.isBorder(var293)) {
                var var50: Array<RoomLink> = ([] : Array<RoomLink>);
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
        var var338: Array<Room> = ([] : Array<Room>);
        for (var343 in drooms) {
            if (var343.rGroup != 98) {
                var338.push(var343);
            }
        }
        outsideRooms = var338;
        for (room in outsideRooms) {
            for (cy1 in room.y...room.y + room.hei - 1) {
                for (cx in 0...room.x) {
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
        for (room in outsideRooms) {
            for (cy1 in room.y...room.y + room.hei - 1) {
                for (cx in room.x...dat.wid) {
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
        outsideRooms.sort(((((r1, r2) -> r1.y - r2.y) == null ? null : (r1, r2) -> r1.y - r2.y)));
        for (i in 0...outsideRooms.length) {
            var roomAbove: Room = outsideRooms[i];
            if (i % 2 != 0 && i + 1 < outsideRooms.length) {
                var roomBelow: Room = outsideRooms[i + 1];
                var var439: Int = roomAbove.y + roomAbove.hei - 1;
                var maxY: Int = roomBelow.y;
                var aboveX: Int = this.getExtColl(dat, roomAbove, var439);
                var belowX: Int = this.getExtColl(dat, roomBelow, maxY);
                var hei: Int = maxY - var439;
                for (cy in var439...maxY) {
                    ratio = (cy - var439) / hei;
                    var var448: Float = aboveX + ((belowX : Float) - aboveX) * ratio;
                    var xBorder: Int;
                    if (var448 >= 0.0) {
                        xBorder = Std.int(var448);
                    } else {
                        var var450: Int = Std.int(var448);
                        xBorder = (var448 == var450 ? var450 : var450 - 1);
                    }
                    for (cx in 0...dat.wid) {
                        if (!inRoomCells[cx + cy * dat.wid]) {
                            dat.setCell(cx, cy, ((xBorder >= cx ? ColType.Plain : ColType.Empty)));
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
        var var4: Array<Room> = ([] : Array<Room>);
        for (var12 in levelMap.rooms) {
            var var18: Bool;
            if (var12.rGroup == 97) {
                var var11: Array<Room> = ([] : Array<Room>);
                for (var14 in (cast var12.children : Array<Room>)) {
                    if (self.isBorder(var14)) {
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
