// This file has been completely decompiled.
package level.gen.mapbuilder;

import level.ColType;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.RoomLink;
import level.LevelTypes.RoomRect;
import level.Room;
import level.RoomFlag;
import level.RoomLinkType;
import level.RoomNode;
import level.RoomTemplate.RndBlock;
import level.gen.MapBuilder;
import libs.Rand;

class TumulusMapBuilder extends MapBuilder {
    public function new(user: User, infos: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<Dynamic>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
        super(user, infos, seed, genMapData, rnd);
    }

    public function isSubLevel(levelMap: LevelMap): Bool {
        return levelMap != null && levelMap.forcedBiome != null && levelMap.forcedBiome == "TumulusInt";
    }

    public override function afterLevelMapInitProcess(levelMap: LevelMap): LevelMap {
        this.addBgWallSpots(levelMap);
        for (room in levelMap.rooms) {
            this.addFatalFallUnder(room, levelMap);
        }
        return levelMap;
    }

    public function addBgWallSpots(levelMap: LevelMap): Void {
        for (room in levelMap.rooms) {
            if (room == null) {
                continue;
            }
            if (room.flags.value & 8 == 0) {
                var roomWid: Int;
                roomWid = room.wid;
                for (cx in 0...roomWid) {
                    var roomHei: Int;
                    roomHei = room.hei;
                    for (cy in 0...roomHei) {
                        levelMap.addSpot(29, room.x + cx, room.y + cy);
                    }
                }
            } else {
                for (m in (cast room.markers : Array<Marker>)) {
                    if (m.cx >= 0 && m.cx < room.wid && m.cy >= 0 && m.cy < room.hei && m.kind == "BgWall") {
                        var var48: Int;
                        var48 = m.cx + m.width;
                        for (cx in m.cx...var48) {
                            var var51: Int;
                            var51 = m.cy + m.height;
                            for (cy in m.cy...var51) {
                                levelMap.addSpot(29, room.x + cx, room.y + cy);
                            }
                        }
                    }
                }
            }
        }
    }

    public function addFatalFallUnder(room: Room, levelMap: LevelMap): Void {
        var offset: Int = 100;
        var nextToRoomOffset: Int = 10;
        var roomHalfWidth: Int = Std.int(room.wid / 2.0);
        var roomCenterX: Int = room.x + roomHalfWidth;
        var currentFatalFallWidth: Int = 0;
        var endHeight: Int = room.hei + 3;
        var fatalFallHeight: Int = 3;
        var cy: Int = room.y + room.hei;
        var lx: Int = 0;
        var rx: Int = 0;
        var var17: Int = roomHalfWidth + offset;
        var cx: Int;
        for (i in 0...var17) {
            var var20: Int;
            var20 = roomCenterX - i;
            cx = var20;
            if (var20 < 0) {
                lx = 0;
                break;
            }
            var var45: Int;
            if (var20 >= 0 && var20 < levelMap.wid && cy >= 0 && cy < levelMap.hei) {
                var45 = levelMap.cellToRoom[cx + cy * levelMap.wid];
            } else {
                var45 = -1;
            }
            if (var45 != -1) {
                lx = cx + nextToRoomOffset;
                break;
            }
            lx = cx;
        }
        var var51: Int = roomHalfWidth + offset;
        for (i in 0...var51) {
            var var52: Int;
            var52 = roomCenterX + i;
            cx = var52;
            if (levelMap.wid < var52) {
                rx = var52 - 1;
                break;
            }
            var var65: Int;
            if (var52 >= 0 && var52 < levelMap.wid && cy >= 0 && cy < levelMap.hei) {
                var65 = levelMap.cellToRoom[cx + cy * levelMap.wid];
            } else {
                var65 = -1;
            }
            if (var65 != -1) {
                rx = cx - nextToRoomOffset;
                break;
            }
            rx = cx;
        }
        var paddingFFAbove: Int = 1;
        var var18: Int = rx + 1;
        for (cx in lx...var18) {
            for (ry in 0...fatalFallHeight) {
                cy = room.y + room.hei + ry;
                var canPlace: Bool;
                canPlace = true;
                for (py in 0...paddingFFAbove) {
                    if (canPlace) {
                        var var85: Int;
                        if (cx >= 0 && cx < levelMap.wid && cy + py >= 0 && cy + py < levelMap.hei) {
                            var85 = levelMap.cellToRoom[cx + (cy + py) * levelMap.wid];
                        } else {
                            var85 = -1;
                        }
                        canPlace = var85 == -1;
                    } else {
                        canPlace = false;
                    }
                }
                if (canPlace) {
                    levelMap.addSpot(12, cx, cy);
                }
            }
        }
    }

    public override function fillRoomData(rn: RoomNode, rd: Room, dat: LevelMap, inRoomCells: Array<Bool>, drooms: Array<Room>): Void {
        var var39: ColType = cast null;
        var dataRoomMarker: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var t: RoomLinkType;
        var peerNode: RoomNode;
        var idx: Int;
        var var205: Bool;
        var lnkVert: Bool;
        var dir: Direction;
        var lnkDoorX: Int;
        var lnkDoorY: Int;
        var peerNodeId: Int;
        var var231: Int;
        var var391: ColType;
        var cellValue: ColType;
        var dataRoomMarker2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        if (rn.subTeleportTo != null) {
            rn.addGenData({ subTeleportTo: rn.subTeleportTo.id });
        }
        rd.genData = rn.genData;
        rd.x = rn.x;
        rd.y = rn.y;
        rd.wid = rn.template.wid;
        rd.hei = rn.template.hei;
        rd.tplName = rn.template.name;
        rd.name = rn.uid;
        rd.flags = new hxbit.EnumFlagsProxy.EnumFlagsData(rn.flags);
        rd.exitLevel = rn.exitLevel;
        rd.exitName = rn.exitName;
        rd.exitColor = rn.exitColor;
        if (rn.template.flip) {
            var rdFlags: hxbit.EnumFlagsProxy.EnumFlagsData = rd.flags;
            var var21: RoomFlag = RoomFlag.TemplateFlip;
            var var72: Int = rdFlags.value & 1 << Type.enumIndex(var21);
            if (var72 == 0) {
                if (rdFlags.obj != null) {
                    rdFlags.obj.networkSetBit(rdFlags.bit);
                }
                rdFlags.value = rdFlags.value | 1 << Type.enumIndex(var21);
            }
        }
        if (rn.template.dat.flags & 1 << 3 != 0) {
            var rdFlags2: hxbit.EnumFlagsProxy.EnumFlagsData = rd.flags;
            var var89: RoomFlag = RoomFlag.Holes;
            var var94: Int = rdFlags2.value & 1 << Type.enumIndex(var89);
            if (var94 == 0) {
                if (rdFlags2.obj != null) {
                    rdFlags2.obj.networkSetBit(rdFlags2.bit);
                }
                rdFlags2.value = rdFlags2.value | 1 << Type.enumIndex(var89);
            }
        }
        rd.spawnDistance = rn.spawnDistance;
        rd.npcs = rn.npcs;
        dat.rooms[rd.id] = rd;
        var n: RoomNode = rn.parent;
        while (n != null) {
            var nRType: String = n.rType;
            switch (nRType) {
                case "BreakableGroundGate":
                    rd.metaGates.push("BreakableGroundKey");
                case "LadderGate":
                    rd.metaGates.push("LadderKey");
                case "TeleportGate":
                    rd.metaGates.push("TeleportKey");
                case "WallJumpGate":
                    rd.metaGates.push("WallJumpKey");
            }
            n = n.parent;
        }
        super.fillRoomCollisions(rn, dat, inRoomCells);
        var m: Marker = null;
        for (m_it in rn.template.markers) {
            m = m_it;
            rd.markers.push(m);
        }
        if (this.isSubLevel(dat)) {
            for (lnk in rn.template.links) {
                if (lnk != rn.parentLink && rn.childrenLinks.indexOf(lnk, null) < 0) {
                    for (p in (cast lnk.cells : Array<tool.CPoint>)) {
                        var var170: Int;
                        var170 = rn.x + p.cx;
                        var var172: Int;
                        var172 = rn.y + p.cy;
                        var39 = ColType.Plain;
                        dat.setCell(var170, var172, var39);
                        for (m in rd.markers.copy()) {
                            dataRoomMarker = Data.roomMarker;
                            byId2 = dataRoomMarker.byId;
                            if (!(cast dataRoomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
                                rd.markers.remove(m);
                            }
                        }
                    }
                }
            }
        }
        for (lnk in rn.template.links) {
            t = null;
            peerNode = null;
            if (lnk == rn.parentLink) {
                t = RoomLinkType.Enter;
                peerNode = rn.parent;
            } else {
                idx = rn.childrenLinks.indexOf(lnk, null);
                if (idx < 0) {
                    continue;
                }
                t = RoomLinkType.Exit;
                peerNode = rn.children[idx];
            }
            if (lnk.vert) {
                var205 = lnk.doorY == 0;
            } else {
                var205 = lnk.doorX == 0;
            }
            lnkVert = lnk.vert;
            switch (t) {
                case Enter:
                    if (lnkVert) {
                        if (var205) {
                            dir = Direction.Down;
                        } else {
                            dir = Direction.Up;
                        }
                    } else {
                        if (var205) {
                            dir = Direction.Right;
                        } else {
                            dir = Direction.Left;
                        }
                    }
                case Exit:
                    if (lnkVert) {
                        if (var205) {
                            dir = Direction.Up;
                        } else {
                            dir = Direction.Down;
                        }
                    } else {
                        if (var205) {
                            dir = Direction.Left;
                        } else {
                            dir = Direction.Right;
                        }
                    }
                default:
                    dir = null;
            }
            lnkDoorX = lnk.doorX;
            lnkDoorY = lnk.doorY;
            peerNodeId = peerNode.id;
            rd.links.push(new RoomLink(lnkDoorX, lnkDoorY, t, drooms[peerNode.id], dir));
        }
        for (m1 in rn.template.mobs) {
            rd.mobs.push(m1);
        }
        var blocks: Array<RndBlock> = rn.template.getVariant(this.rnd);
        for (b in blocks) {
            var231 = Type.enumIndex(b.type);
            switch (var231) {
                case 0:
                    cellValue = ColType.Plain;
                    var391 = cellValue;
                case 1:
                    cellValue = ColType.Empty;
                    var391 = cellValue;
                default:
                    var391 = var39;
            }
            for (p in b.cells) {
                dat.setCell(rn.x + p.cx, rn.y + p.cy, var391);
                for (m in rd.markers.copy()) {
                    dataRoomMarker2 = Data.roomMarker;
                    byId3 = dataRoomMarker2.byId;
                    if (!(cast dataRoomMarker2.byId.get(m.kind) : { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
                        rd.markers.remove(m);
                    }
                }
            }
        }
    }

    public override function buildMap(): LevelMap {
        super.initRoomNodes();
        var root: RoomNode = this.genMapData.root;
        var xmin: Int = root.x;
        var ymin: Int = root.y;
        var xmax: Int = xmin + root.template.wid;
        var ymax: Int = ymin + root.template.hei;
        var r1001: RoomNode = null;
        for (r1001_it in this.roomNodes) {
            r1001 = r1001_it;
            if (r1001.x < xmin) {
                xmin = r1001.x;
            }
            if (r1001.y < ymin) {
                ymin = r1001.y;
            }
            if (r1001.template != null) {
                if (xmax < r1001.x + r1001.template.wid) {
                    xmax = r1001.x + r1001.template.wid;
                }
                if (ymax < r1001.y + r1001.template.hei) {
                    ymax = r1001.y + r1001.template.hei;
                }
            }
        }
        var pad: Int = 15;
        for (r1001 in this.roomNodes) {
            r1001.x -= xmin - pad;
            r1001.y -= ymin - pad;
        }
        if (this.genMapData.rects != null) {
            var var21 = (@:privateAccess this.genMapData.rects.h);
            while (var21 != null) {
                var item2: Dynamic;
                item2 = var21.item;
                var r1: RoomRect;
                r1 = var21.item;
                var next2: Dynamic;
                next2 = var21.next;
                var21 = var21.next;
                r1.x -= xmin - pad;
                r1.y -= ymin - pad;
            }
        }
        var dat: LevelMap = new LevelMap(this.user, this.infos, xmax - xmin + pad * 2, ymax - ymin + pad * 2);
        if (root.genData.specificBiome != null) {
            dat.forcedBiome = root.genData.specificBiome;
        }
        dat.seed = this.seed;
        var var29: Null<Int> = 1;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.infos.flagsProps;
        var var35: Bool;
        if (var29 != null) {
            var35 = infosFlagsProps.genFlags & 1 << cast(var29, Int) != 0;
        } else {
            if (null != null) {
                var35 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var35 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var35 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var35 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var35 && !this.isSubLevel(dat)) {
            var datWid: Int = dat.wid;
            for (cx in 0...datWid) {
                var datHei: Int;
                datHei = dat.hei;
                for (cy in 0...datHei) {
                    dat.setCell(cx, cy, ColType.Invisible);
                }
            }
        }
        var hasError: Bool = false;
        var drooms: Array<Room> = ([] : Array<Room>);
        var roomNodesLength: Int = this.roomNodes.length;
        var rn: RoomNode;
        var rd: Room;
        for (i in 0...roomNodesLength) {
            rn = this.roomNodes[i];
            if (rn.template == null) {
                hasError = true;
            } else {
                rd = new Room(dat, rn.id, rn.template.dat.id, rn.rType, rn.group);
                rd.isZChild = rn.isZRoot;
                drooms[rn.id] = rd;
            }
        }
        var var164: Int = dat.wid * dat.hei;
        var var168: Array<Bool> = [];
        if (var164 > 0) {
            var168[var164 - 1] = cast(null, Bool);
        }
        var inRoomCells: Array<Bool> = var168;
        var inRoomCellsLength: Int = inRoomCells.length;
        for (i in 0...inRoomCellsLength) {
            inRoomCells[i] = false;
        }
        var roomNodesLength2: Int = this.roomNodes.length;
        for (i in 0...roomNodesLength2) {
            rn = this.roomNodes[i];
            if (rn.template == null) {
                continue;
            }
            var rnId: Int;
            rnId = rn.id;
            rd = drooms[rn.id];
            this.fillRoomData(rn, rd, dat, inRoomCells, drooms);
        }
        var r: Room = null;
        for (r_it in drooms) {
            r = r_it;
            if (r == null) {
                continue;
            }
            for (m in r.markers) {
                if (m.kind != "Door") {
                    continue;
                }
                for (r2 in drooms) {
                    if (r != r2 && r2 != null) {
                        for (m2 in r2.markers) {
                            if (m2.kind != "Door" || r.x + m.cx != r2.x + m2.cx || r.y + m.cy != r2.y + m2.cy) {
                                continue;
                            }
                            r.markers.remove(m);
                            break;
                        }
                    }
                }
            }
        }
        var roomNodesLength3: Int = this.roomNodes.length;
        for (i in 0...roomNodesLength3) {
            rn = this.roomNodes[i];
            if (rn.template == null) {
                continue;
            }
            var rnId2: Int;
            rnId2 = rn.id;
            rd = drooms[rn.id];
            if (rn.parent != null && !rn.isZRoot) {
                rd.parent = drooms[rn.parent.id];
            }
            rd.children = ([] : Array<Room>);
            for (cn in rn.children) {
                var cnId: Int;
                cnId = cn.id;
                rd.children.push(drooms[cn.id]);
            }
        }
        if (!this.isSubLevel(dat)) {
            super.removeCollisionOutOfRooms(dat, drooms, inRoomCells, hasError);
        }
        if (!hasError) {
            dat.viewportRect = { xMin: 0, yMin: 0, xMax: dat.wid, yMax: dat.hei };
            for (r in drooms) {
                if (r == null) {
                    continue;
                }
                for (m in r.markers) {
                    if (m.kind != "ViewportLimit") {
                        continue;
                    }
                    if (m.width == r.wid) {
                        if (m.cy > 0 && m.customId != "up") {
                            var viewportRectYMax: Int;
                            viewportRectYMax = dat.viewportRect.yMax;
                            var var291: Int;
                            var291 = r.y + m.cy;
                            var datViewportRect: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                            datViewportRect = dat.viewportRect;
                            var var293: Int;
                            if (var291 < viewportRectYMax) {
                                var293 = var291;
                            } else {
                                var293 = viewportRectYMax;
                            }
                            datViewportRect.yMax = var293;
                        } else {
                            var viewportRectYMin: Int;
                            viewportRectYMin = dat.viewportRect.yMin;
                            var var298: Int;
                            var298 = r.y + m.cy;
                            var datViewportRect2: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                            datViewportRect2 = dat.viewportRect;
                            var var300: Int;
                            if (viewportRectYMin < var298) {
                                var300 = var298;
                            } else {
                                var300 = viewportRectYMin;
                            }
                            datViewportRect2.yMin = var300;
                        }
                    } else {
                        if (m.height == r.hei) {
                            if (m.cx > 0 && m.customId != "left") {
                                var viewportRectXMax: Int;
                                viewportRectXMax = dat.viewportRect.xMax;
                                var var311: Int;
                                var311 = r.x + m.cx;
                                var datViewportRect3: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                                datViewportRect3 = dat.viewportRect;
                                var var313: Int;
                                if (var311 < viewportRectXMax) {
                                    var313 = var311;
                                } else {
                                    var313 = viewportRectXMax;
                                }
                                datViewportRect3.xMax = var313;
                            } else {
                                var viewportRectXMin: Int;
                                viewportRectXMin = dat.viewportRect.xMin;
                                var var318: Int;
                                var318 = r.x + m.cx;
                                var datViewportRect4: { var xMax: Int; var xMin: Int; var yMax: Int; var yMin: Int; };
                                datViewportRect4 = dat.viewportRect;
                                var var320: Int;
                                if (viewportRectXMin < var318) {
                                    var320 = var318;
                                } else {
                                    var320 = viewportRectXMin;
                                }
                                datViewportRect4.xMin = var320;
                            }
                        } else {
                            throw "Invalid ViewportLimit marker";
                        }
                    }
                }
            }
        }
        return dat;
    }
}
