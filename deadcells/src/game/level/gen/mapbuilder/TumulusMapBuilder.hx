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
    public function new(user: User, infos: Rows.LevelRow2, seed: Int, genMapData: { var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }, rnd: Rand) {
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
            if (room.flags.toInt() & 8 == 0) {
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
                        var n: Int;
                        n = m.cx + m.width;
                        for (cx in m.cx...n) {
                            var n2: Int;
                            n2 = m.cy + m.height;
                            for (cy in m.cy...n2) {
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
        var n: Int = roomHalfWidth + offset;
        var cx: Int;
        for (i in 0...n) {
            var diff: Int;
            diff = roomCenterX - i;
            cx = diff;
            if (diff < 0) {
                lx = 0;
                break;
            }
            var cellToRoom: Int = (diff >= 0 && diff < levelMap.wid && cy >= 0 && cy < levelMap.hei ? levelMap.cellToRoom[cx + cy * levelMap.wid] : -1);
            if (cellToRoom != -1) {
                lx = cx + nextToRoomOffset;
                break;
            }
            lx = cx;
        }
        var n3: Int = roomHalfWidth + offset;
        for (i in 0...n3) {
            var cx2: Int;
            cx2 = roomCenterX + i;
            cx = cx2;
            if (levelMap.wid < cx2) {
                rx = cx2 - 1;
                break;
            }
            var cellToRoom2: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy >= 0 && cy < levelMap.hei ? levelMap.cellToRoom[cx + cy * levelMap.wid] : -1);
            if (cellToRoom2 != -1) {
                rx = cx - nextToRoomOffset;
                break;
            }
            rx = cx;
        }
        var paddingFFAbove: Int = 1;
        var nextRx: Int = rx + 1;
        for (cx in lx...nextRx) {
            for (ry in 0...fatalFallHeight) {
                cy = room.y + room.hei + ry;
                var canPlace: Bool;
                canPlace = true;
                for (py in 0...paddingFFAbove) {
                    if (canPlace) {
                        var cellToRoom3: Int = (cx >= 0 && cx < levelMap.wid && cy + py >= 0 && cy + py < levelMap.hei ? levelMap.cellToRoom[cx + (cy + py) * levelMap.wid] : -1);
                        canPlace = cellToRoom3 == -1;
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
                var dataRoomMarker: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var t: RoomLinkType;
        var peerNode: RoomNode;
        var idx: Int;
        var flag: Bool;
        var lnkVert: Bool;
        var dir: Direction;
        var lnkDoorX: Int;
        var lnkDoorY: Int;
        var peerNodeId: Int;
        var enumIndex: Int;
        var cellValue2: ColType;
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
        rd.flags = new hxbit.EnumFlagsProxy(rn.flags);
        rd.exitLevel = rn.exitLevel;
        rd.exitName = rn.exitName;
        rd.exitColor = rn.exitColor;
        if (rn.template.flip) {
            var rdFlags: hxbit.EnumFlagsProxy<level.RoomFlag> = rd.flags;
            rdFlags.set(RoomFlag.TemplateFlip);
        }
        if (rn.template.dat.flags & 1 << (3 : Int) != 0) {
            var rdFlags2: hxbit.EnumFlagsProxy<level.RoomFlag> = rd.flags;
            rdFlags2.set(RoomFlag.Holes);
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
        for (m in rn.template.markers) {
            rd.markers.push(m);
        }
        if (this.isSubLevel(dat)) {
            for (lnk in rn.template.links) {
                if (lnk != rn.parentLink && rn.childrenLinks.indexOf(lnk, null) < 0) {
                    for (p in (cast lnk.cells : Array<tool.CPoint>)) {
                        dat.setCell(rn.x + p.cx, rn.y + p.cy, ColType.Plain);
                        for (m in rd.markers.copy()) {
                            dataRoomMarker = Data.roomMarker;
                            byId2 = dataRoomMarker.byId;
                            if (!(cast dataRoomMarker.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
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
            flag = (lnk.vert ? lnk.doorY == 0 : lnk.doorX == 0);
            lnkVert = lnk.vert;
            switch (t) {
                case Enter:
                    dir = (lnkVert ? (flag ? Direction.Down : Direction.Up) : (flag ? Direction.Right : Direction.Left));
                case Exit:
                    dir = (lnkVert ? (flag ? Direction.Up : Direction.Down) : (flag ? Direction.Left : Direction.Right));
                default:
                    dir = null;
            }
            lnkDoorX = lnk.doorX;
            lnkDoorY = lnk.doorY;
            peerNodeId = peerNode.id;
            rd.links.push(new RoomLink(lnkDoorX, lnkDoorY, t, drooms[peerNode.id], dir));
        }
        for (m in rn.template.mobs) {
            rd.mobs.push(m);
        }
        var blocks: Array<RndBlock> = rn.template.getVariant(this.rnd);
        for (b in blocks) {
            enumIndex = Type.enumIndex(b.type);
            switch ((enumIndex : SwitchCases.ScarfBlendModeCase)) {
                case 0:
                    cellValue2 = ColType.Plain;
                case 1:
                    cellValue2 = ColType.Empty;
            }
            for (p in b.cells) {
                dat.setCell(rn.x + p.cx, rn.y + p.cy, cellValue2);
                for (m in rd.markers.copy()) {
                    dataRoomMarker2 = Data.roomMarker;
                    byId3 = dataRoomMarker2.byId;
                    if (!(cast dataRoomMarker2.byId.get(m.kind) : { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: Rows.ItemRowIcon; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; }).keep && p.cx == m.cx && p.cy == m.cy) {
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
        for (r in this.roomNodes) {
            if (r.x < xmin) {
                xmin = r.x;
            }
            if (r.y < ymin) {
                ymin = r.y;
            }
            if (r.template != null) {
                if (xmax < r.x + r.template.wid) {
                    xmax = r.x + r.template.wid;
                }
                if (ymax < r.y + r.template.hei) {
                    ymax = r.y + r.template.hei;
                }
            }
        }
        var pad: Int = 15;
        for (r in this.roomNodes) {
            r.x -= xmin - pad;
            r.y -= ymin - pad;
        }
        if (this.genMapData.rects != null) {
            for (r in (cast this.genMapData.rects : haxe.ds.List<RoomRect>)) {
                r.x -= xmin - pad;
                r.y -= ymin - pad;
            }
        }
        var dat: LevelMap = new LevelMap(this.user, this.infos, xmax - xmin + pad * 2, ymax - ymin + pad * 2);
        if (root.genData.specificBiome != null) {
            dat.forcedBiome = root.genData.specificBiome;
        }
        dat.seed = this.seed;
        var n: Null<Int> = 1;
        var lootFlag: Null<Int> = null;
        var gameplayFlag: Null<Int> = null;
        var metaFlag: Null<Int> = null;
        var visualFlag: Null<Int> = null;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.infos.flagsProps;
        var hasFlag: Bool;
        if (n != null) {
            hasFlag = infosFlagsProps.genFlags & 1 << cast(n, Int) != 0;
        } else {
            if (lootFlag != null) {
                hasFlag = infosFlagsProps.lootFlags & 1 << cast(lootFlag, Int) != 0;
            } else {
                if (gameplayFlag != null) {
                    hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(gameplayFlag, Int) != 0;
                } else {
                    if (metaFlag != null) {
                        hasFlag = infosFlagsProps.metaFlags & 1 << cast(metaFlag, Int) != 0;
                    } else {
                        hasFlag = visualFlag == null || infosFlagsProps.visualFlags & 1 << cast(visualFlag, Int) != 0;
                    }
                }
            }
        }
        if (hasFlag && !this.isSubLevel(dat)) {
            for (cx in 0...dat.wid) {
                for (cy in 0...dat.hei) {
                    dat.setCell(cx, cy, ColType.Invisible);
                }
            }
        }
        var hasError: Bool = false;
        var drooms: Array<Room> = ([] : Array<Room>);
        for (i in 0...this.roomNodes.length) {
            var rn: RoomNode = this.roomNodes[i];
            if (rn.template == null) {
                hasError = true;
            } else {
                var rd: Room = new Room(dat, rn.id, rn.template.dat.id, rn.rType, rn.group);
                rd.isZChild = rn.isZRoot;
                drooms[rn.id] = rd;
            }
        }
        var n2: Int = dat.wid * dat.hei;
        var inRoomCells2: Array<Bool> = [];
        if (n2 > 0) {
            inRoomCells2[n2 - 1] = cast(null, Bool);
        }
        var inRoomCells: Array<Bool> = inRoomCells2;
        for (i in 0...inRoomCells.length) {
            inRoomCells[i] = false;
        }
        for (i in 0...this.roomNodes.length) {
            var rn: RoomNode = this.roomNodes[i];
            if (rn.template == null) {
                continue;
            }
            var rd: Room = drooms[rn.id];
            this.fillRoomData(rn, rd, dat, inRoomCells, drooms);
        }
        for (r in drooms) {
            if (r == null) {
                continue;
            }
            for (m in r.markers) {
                if (m.kind != "Door") {
                    continue;
                }
                for (r2 in drooms) {
                    if (r == r2 || r2 == null) {
                        continue;
                    }
                    for (m2 in r2.markers) {
                        if (m2.kind != "Door") {
                            continue;
                        }
                        if (r.x + m.cx == r2.x + m2.cx && r.y + m.cy == r2.y + m2.cy) {
                            r.markers.remove(m);
                            break;
                        }
                    }
                }
            }
        }
        for (i in 0...this.roomNodes.length) {
            var rn: RoomNode = this.roomNodes[i];
            if (rn.template == null) {
                continue;
            }
            var rd: Room = drooms[rn.id];
            if (rn.parent != null && !rn.isZRoot) {
                rd.parent = drooms[rn.parent.id];
            }
            rd.children = ([] : Array<Room>);
            for (cn in rn.children) {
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
                            var n3: Int;
                            n3 = r.y + m.cy;
                            dat.viewportRect.yMax = ((n3 < viewportRectYMax ? n3 : viewportRectYMax));
                        } else {
                            var viewportRectYMin: Int;
                            viewportRectYMin = dat.viewportRect.yMin;
                            var n4: Int;
                            n4 = r.y + m.cy;
                            dat.viewportRect.yMin = ((viewportRectYMin < n4 ? n4 : viewportRectYMin));
                        }
                    } else {
                        if (m.height == r.hei) {
                            if (m.cx > 0 && m.customId != "left") {
                                var viewportRectXMax: Int;
                                viewportRectXMax = dat.viewportRect.xMax;
                                var n5: Int;
                                n5 = r.x + m.cx;
                                dat.viewportRect.xMax = ((n5 < viewportRectXMax ? n5 : viewportRectXMax));
                            } else {
                                var viewportRectXMin: Int;
                                viewportRectXMin = dat.viewportRect.xMin;
                                var n6: Int;
                                n6 = r.x + m.cx;
                                dat.viewportRect.xMin = ((viewportRectXMin < n6 ? n6 : viewportRectXMin));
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
