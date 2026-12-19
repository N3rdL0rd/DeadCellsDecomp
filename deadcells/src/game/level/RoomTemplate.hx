// This file has been completely decompiled.
package level;

import level.ColType;
import level.LevelTypes.Marker;
import level.LevelTypes.Mob;
import level.LevelTypes.RoomRect;
import level.LinkDirection;
import level.RndBlockType;
import level.RoomLinkType;
import level.RoomNode;
import libs.MLib;
import libs.Rand;

class RoomTemplate {
    public static var ALL: Array<RoomTemplate>;
    public static var MAX_COL_CELL_ID: Int = 7;

    public var dat: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; };
    public var name: String;
    public var wid: Int;
    public var hei: Int;
    public var cols: Array<ColType>;
    public var links: Array<RoomTemplateLink>;
    public var markers: Array<Marker>;
    public var rndBlocks: Array<RndBlock>;
    public var mobs: Array<Mob>;
    public var flip: Bool;
    public var rects: Array<RoomRect>;
    public var possibleExits: Int;

    public function new(dat: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; }, flip: Null<Bool> = false, flipLink: Null<Bool> = false) {
        var tmxResource: hxd.res.Any = cast null;
        var var13: Dynamic = null;
        var y: Int = 0;
        var wid2: Int;
        var x: Int = 0;
        var tmxWidth: Int;
        var ia: Int;
        var wid4: Int;
        var ib: Int;
        var cell: Int;
        var var154: UInt;
        var cellType: ColType;
        var hei3: Int;
        var wid6: Int;
        var datId: String;
        var cols2: Array<ColType>;
        var wid7: Int;
        var var227: Int;
        var datId2: String;
        var hei4: Int;
        var cols3: Array<ColType>;
        var wid8: Int;
        var var259: Int;
        var datId3: String;
        var wid9: Int;
        var wid10: Int;
        var wid11: Int;
        var datId4: String;
        var wid12: Int;
        var wid13: Int;
        var var342: Int;
        var var352: UInt;
        var var3510: Int;
        var wid14: Int;
        var wid15: Int;
        var wid16: Int;
        var var404: Int;
        var wid17: Int;
        var var408: Int;
        var wid18: Int;
        var hei7: Int;
        var wid20: Int;
        var idx: Int;
        var col: ColType;
        var l: Int;
        var valid: Bool;
        var datId5: String;
        var var57: RoomLinkType;
        var tmxMarkerType2: String = null;
        var markerId: String = null;
        var dataRoomMarker: cdb.Types.IndexId<Dynamic, Dynamic> = cast null;
        var byId2: haxe.ds.StringMap<Dynamic> = null;
        var cdbMarkerDef: { @:optional var cdbChecks: Array<Dynamic>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; } = null;
        var tmxMarkerType: String = null;
        var var518: String = null;
        var tmxMarkerX: Float = 0.0;
        var var523: String = null;
        var var525: String = null;
        var tmxMarkerY: Float = 0.0;
        var defaultXr: Null<Float> = null;
        var defaultYr: Null<Float> = null;
        var mCx: Int = 0;
        var mCy: Int = 0;
        var mXr: Float = 0.0;
        var mYr: Float = 0.0;
        var mWidth: Int = 0;
        var mHeight: Int = 0;
        var tmxMarkerShape: tiled.TmxShape = cast null;
        var var562: Float = 0.0;
        var tmxMarkerWidth: Float = 0.0;
        var wid21: Int = 0;
        var var571: Int = 0;
        var var3610: Int = 0;
        var xr: Null<Float> = null;
        var yr: Null<Float> = null;
        var int2: Int = 0;
        var dir: Int = 0;
        var m: Marker = cast null;
        var wid3: Int = 0;
        var wid22: Int = 0;
        var wid23: Int = 0;
        var wid24: Int = 0;
        var markers2: Array<Marker> = null;
        var var644: String = null;
        var tmxMarkerType3: String = null;
        var var650: String = null;
        var tmxMarkerId: Int = 0;
        var var655: String = null;
        var var657: String = null;
        var var658: String = null;
        var var660: String = null;
        var var661: String = null;
        var hei8: Int;
        var hei9: Int;
        var var710: Int;
        var wid26: Int;
        var pcol: ColType;
        var var721: Int;
        var wid27: Int;
        var var725: Int;
        var var738: Int;
        var wid28: Int;
        var var742: Int;
        var var743: Int;
        var datId6: String;
        var lnkType: RoomLinkType;
        var var802: Int;
        this.dat = dat;
        var tmxPath: String = 'tiled/tmx/${Data.Room_group.NAMES[dat.group]}/${dat.id}.tmx';
        try {
            tmxResource = hxd.Res.load(tmxPath);
        } catch (var13:Dynamic) {
            var check: Bool = Std.is(var13, hxd.fs.NotFound);
            if (check) {
                var13;
                throw 'Tmx missing for room ${dat.id} with path $tmxPath';
            }
            throw var13;
        }
        var tmx: tiled.Tmx = tiled.TmxXmlParser.parseRes(tmxResource, null);
        this.wid = tmx.width;
        this.hei = tmx.height;
        this.flip = cast(flip, Bool);
        var var116: Int = this.wid * this.hei;
        var var119: Array<ColType> = ([] : Array<ColType>);
        if (var116 > 0) {
            var119[var116 - 1] = null;
        }
        this.cols = var119;
        this.name = dat.id + (cast(flip, Bool) ? " <=>" : "");
        if (cast(flipLink, Bool)) {
            this.name = this.name + " (LF)";
        }
        var colLayer: tiled.TmxTileLayer = tmx.rootLayer.findTileLayer("col");
        var lnkLayer: tiled.TmxTileLayer = tmx.rootLayer.findTileLayer("lnk");
        var markersLayer: tiled.TmxObjectLayer = tmx.rootLayer.findObjectLayer("markers");
        var colTilesetFirstGid: Null<Int> = tmx.tilesetGIDs.get("col");
        var13 = tmx.tilesetGIDs.get("lnk");
        var lnkTilesetFirstGid: Null<Int> = var13;
        var hei2: Int = this.hei;
        for (y in 0...hei2) {
            wid2 = this.wid;
            for (x in 0...wid2) {
                tmxWidth = tmx.width;
                ia = x + y * tmx.width;
                if (cast(flip, Bool)) {
                    wid4 = this.wid;
                    ib = this.wid - x - 1 + y * tmx.width;
                } else {
                    ib = ia;
                }
                cell = colLayer.data[ib] & tiled.Tmx.CLEAR_UPPER_BITS;
                if ((0 : UInt) < (cell : UInt)) {
                    var154 = cell - cast(colTilesetFirstGid, Int) + 1;
                    cell = var154;
                    if (!((cell : UInt) < (0 : UInt))) {
                        if (var154 > RoomTemplate.MAX_COL_CELL_ID) {
                            var13 = (var154 : Float);
                            throw 'Illegal col cell! #${Std.string(var13)} at $x,$y in ${dat.id}';
                        }
                    } else {
                        var13 = (var154 : Float);
                        throw 'Illegal col cell! #${Std.string(var13)} at $x,$y in ${dat.id}';
                    }
                }
                cellType = RoomTemplate.getCellType(cell);
                if (cast(flip, Bool)) {
                    switch (cellType) {
                        case SlopeRight:
                            cellType = ColType.SlopeLeft;
                        case SlopeLeft:
                            cellType = ColType.SlopeRight;
                        default:
                    }
                }
                this.cols[ia] = cellType;
            }
        }
        var wid5: Int = this.wid;
        for (x1 in 0...wid5) {
            hei3 = this.hei;
            for (y in 0...hei3) {
                wid6 = this.wid;
                if (this.cols[x1 + y * this.wid] == ColType.Ladder) {
                    if ((y == 0 || y == this.hei - 1) && dat.group != 105 && dat.group != 104) {
                        datId = dat.id;
                        throw 'Invalid ladder on ${dat.id} at [$x1,$y]';
                    }
                    cols2 = cast this.cols;
                    wid7 = this.wid;
                    var227 = Type.enumIndex(cols2[x1 + (y - 1) * this.wid]);
                    switch (var227) {
                        case 1, 2, 3, 5:
                        default:
                            datId2 = dat.id;
                            throw 'Invalid ladder on ${dat.id} at [$x1,$y]';
                    }
                    hei4 = this.hei;
                    if (y < this.hei - 1) {
                        cols3 = cast this.cols;
                        wid8 = this.wid;
                        var259 = Type.enumIndex(cols3[x1 + (y + 1) * this.wid]);
                        switch (var259) {
                            case 1, 2, 3, 5:
                            default:
                                if (dat.group != 105 && dat.group != 104) {
                                    datId3 = dat.id;
                                    throw 'Invalid ladder on ${dat.id} at [$x1,$y]';
                                }
                        }
                    }
                }
                wid9 = this.wid;
                if (this.cols[x1 + y * this.wid] == ColType.Empty) {
                    wid10 = this.wid;
                    if (this.cols[x1 + (y - 1) * this.wid] == ColType.Plain) {
                        wid11 = this.wid;
                        if (this.cols[x1 + (y + 1) * this.wid] == ColType.Plain) {
                            datId4 = dat.id;
                            throw 'Missing RollZone on ${dat.id} at [$x1,$y]';
                        }
                    }
                }
            }
        }
        var lnkData: Array<Int> = ([] : Array<Int>);
        var hei5: Int = this.hei;
        for (y1 in 0...hei5) {
            wid12 = this.wid;
            for (x in 0...wid12) {
                wid13 = this.wid;
                var342 = lnkLayer.data[y1 * this.wid + x];
                var342 = var342 & tiled.Tmx.CLEAR_UPPER_BITS;
                if ((0 : UInt) < (var342 : UInt)) {
                    var352 = var342 - cast(lnkTilesetFirstGid, Int) + 1;
                    cell = var352;
                    if (!((cell : UInt) < (1 : UInt))) {
                        if ((8 : UInt) < (var352 : UInt)) {
                            var13 = (var352 : Float);
                            throw 'Illegal lnk cell! #${Std.string(var13)} at $x,$y1 in ${dat.id}';
                        }
                    } else {
                        var13 = (var352 : Float);
                        throw 'Illegal lnk cell! #${Std.string(var13)} at $x,$y1 in ${dat.id}';
                    }
                    var3510 = cell;
                } else {
                    var3510 = var342;
                }
                wid14 = this.wid;
                lnkData[y1 * this.wid + x] = var3510;
            }
        }
        var var386: Int = this.wid * this.hei;
        var var390: Array<Dynamic> = [];
        if (var386 > 0) {
            var13 = cast(null, Bool);
            var390[var386 - 1] = var13;
        }
        var tmpGrid: Array<Dynamic> = var390;
        var tmpGridLength: Int = tmpGrid.length;
        for (i in 0...tmpGridLength) {
            var13 = false;
            tmpGrid[i] = var13;
        }
        if (cast(flip, Bool)) {
            var old: Array<Int> = lnkData.copy();
            var hei6: Int = this.hei;
            for (y in 0...hei6) {
                wid15 = this.wid;
                for (x in 0...wid15) {
                    wid16 = this.wid;
                    var404 = x + y * this.wid;
                    wid17 = this.wid;
                    var408 = this.wid - 1 - x;
                    wid18 = this.wid;
                    lnkData[var404] = old[var408 + y * this.wid];
                }
            }
        }
        var wid19: Int = this.wid;
        for (x in 0...wid19) {
            hei7 = this.hei;
            for (y in 0...hei7) {
                wid20 = this.wid;
                idx = x + y * this.wid;
                col = this.cols[idx];
                if (col == ColType.Empty) {
                    continue;
                }
                l = lnkData[idx];
                if (l >= 1 && l <= 6) {
                    valid = col == ColType.Ladder || col == ColType.OneWay || col == ColType.RollZone || col == ColType.SlopeRight || col == ColType.SlopeLeft;
                    if ((l == 2 || l == 4 || l == 5) && (x == 0 || x == this.wid - 1)) {
                        valid = false;
                    }
                    if ((l == 1 || l == 3 || l == 6) && (y == 0 || y == this.hei - 1)) {
                        valid = false;
                    }
                    if (!valid) {
                        datId5 = dat.id;
                        throw 'Error on ${dat.id} at [$x,$y]: collision on link.';
                    }
                }
            }
        }
        this.rndBlocks = ([] : Array<RndBlock>);
        this.addRndBlocks(7, RndBlockType.Add, lnkData, tmpGrid);
        this.addRndBlocks(8, RndBlockType.Del, lnkData, tmpGrid);
        this.links = ([] : Array<RoomTemplateLink>);
        this.addHLinks(2, (cast(flip, Bool) ? -1 : 1), lnkData, tmpGrid);
        this.addHLinks(4, (cast(flip, Bool) ? 1 : -1), lnkData, tmpGrid);
        this.addHLinks(5, 0, lnkData, tmpGrid);
        this.addVLinks(1, -1, lnkData, tmpGrid);
        this.addVLinks(3, 1, lnkData, tmpGrid);
        this.addVLinks(6, 0, lnkData, tmpGrid);
        if (cast(flipLink, Bool)) {
            for (lnk in this.links) {
                var57 = lnk.type;
                switch (var57) {
                    case Enter:
                        var57 = RoomLinkType.Exit;
                    case Exit:
                        var57 = RoomLinkType.Enter;
                    case EnterOrExit:
                        var57 = RoomLinkType.EnterOrExit;
                }
                lnk.type = var57;
            }
        }
        this.markers = ([] : Array<Marker>);
        var allMarkerErrors: String = "";
        var allMarkerErrorCount: Int = 0;
        for (tmxMarker in markersLayer.objects) {
            try {
                tmxMarkerType2 = tmxMarker.type;
                markerId = CdbKindsByName.getRoomMarkerKind(tmxMarker.type);
                dataRoomMarker = Data.roomMarker;
                byId2 = dataRoomMarker.byId;
                var13 = dataRoomMarker.byId.get(markerId);
                cdbMarkerDef = var13;
                if (cdbMarkerDef == null) {
                    tmxMarkerType = tmxMarker.type;
                    var518 = "No matching roomMarker found for type " + tmxMarker.type + " at x=";
                    tmxMarkerX = tmxMarker.x;
                    var523 = var518 + tmxMarker.x;
                    var525 = var523 + ", y=";
                    tmxMarkerY = tmxMarker.y;
                    throw var525 + tmxMarker.y;
                }
                defaultXr = cdbMarkerDef.defaultXr;
                defaultYr = cdbMarkerDef.defaultYr;
                mCx = Std.int(tmxMarker.x / 24.0);
                mCy = Std.int(tmxMarker.y / 24.0);
                mXr = tmxMarker.getFloat("xr");
                mYr = tmxMarker.getFloat("yr");
                mWidth = Std.int(tmxMarker.width / 24.0);
                mHeight = Std.int(tmxMarker.height / 24.0);
                if (1.0 < mXr || mXr < -1.0 || 1.0 < mYr || mYr < -1.0) {
                    throw "xr & yr should be in [-1,1] range";
                }
                if (mCx < 0 || mCy < 0 || mWidth < 1 || mHeight < 1 || this.wid < mCx + mWidth || this.hei < mCy + mHeight) {
                    throw "out of bounds";
                }
                if (tmxMarker.shape != tiled.TmxShape.Rectangle && tmxMarker.shape != tiled.TmxShape.Point) {
                    tmxMarkerShape = tmxMarker.shape;
                    throw "unsupported shape \"" + Std.string(tmxMarker.shape) + "\"";
                }
                var562 = mWidth;
                tmxMarkerWidth = tmxMarker.width;
                if (var562 != tmxMarker.width / 24.0 || mHeight != tmxMarker.height / 24.0) {
                    throw "marker has non-integer dimensions";
                }
                if (cast(flip, Bool)) {
                    wid21 = this.wid;
                    var571 = this.wid - mWidth;
                    var571 -= mCx;
                    var3610 = var571;
                } else {
                    x = mCx;
                    var3610 = mCx;
                }
                if (mXr == 0.0) {
                    xr = defaultXr;
                } else {
                    xr = (cast(flip, Bool) ? 1.0 - mXr : mXr);
                }
                if (mYr == 0.0) {
                    yr = defaultYr;
                } else {
                    yr = mYr;
                }
                int2 = tmxMarker.getInt("dir", 1);
                dir = int2;
                if (cast(flip, Bool)) {
                    dir = -int2;
                }
                m = new Marker(markerId, var3610, mCy, mWidth, mHeight, cast(xr, Float), cast(yr, Float), dir, tmxMarker.getString("customId"), CdbKindsByName.getItemKind(tmxMarker.getString("item")), CdbKindsByName.getLightConfKind(tmxMarker.getString("light")), CdbKindsByName.getMobKind(tmxMarker.getString("mob")), CdbKindsByName.getLevelKind(tmxMarker.getString("level")), CdbKindsByName.getLayerKind(tmxMarker.getString("layer")), tmxMarker.getString("offset"), tmxMarker.getString("playMode"), tmxMarker.getString("playSpeed"), tmxMarker.getString("blendMode"), tmxMarker.getString("color"), tmxMarker.getString("color2"), tmxMarker.getBool("ignoreTwitch", false), tmxMarker.getString("rotation"));
                if (markerId == "VineLadderUp") {
                    y = mCy - 1;
                    while (true) {
                        wid3 = this.wid;
                        if (this.cols[var3610 + y * this.wid] != ColType.Invisible || y >= 0) {
                            break;
                        }
                        y--;
                        if (y < 0) {
                            throw "out of bounds : it must have an invisible collision above Vine Ladder";
                        }
                        wid22 = this.wid;
                        if (this.cols[var3610 + y * this.wid] != ColType.Empty) {
                            wid23 = this.wid;
                            if (this.cols[var3610 + y * this.wid] != ColType.Invisible) {
                                throw "Invisible collision missing above";
                            }
                        }
                    }
                }
                if (markerId == "VineLadderDown") {
                    wid24 = this.wid;
                    if (this.cols[var3610 + (mCy + 1) * this.wid] == ColType.Plain) {
                        throw "Invisible collision missing underneath";
                    }
                }
                markers2 = cast this.markers;
                this.markers.push(m);
                continue;
            } catch (var13:Dynamic) {
                if (Std.is(var13, String)) {
                    var644 = var13;
                    tmxMarkerType3 = tmxMarker.type;
                    var650 = "" + tmxMarker.type + "#";
                    tmxMarkerId = tmxMarker.id;
                    var655 = var650 + tmxMarker.id;
                    var657 = var655 + ": ";
                    var658 = var657 + var644;
                    var660 = var658 + "\n";
                    var661 = allMarkerErrors + var660;
                    allMarkerErrors = var661;
                    allMarkerErrorCount++;
                    continue;
                }
                throw var13;
            }
        }
        if (allMarkerErrors != "") {
            throw '$allMarkerErrorCount errors in ${dat.id}.tmx.\n$allMarkerErrors';
        }
        this.mobs = ([] : Array<Mob>);
        this.rects = [new RoomRect(null, 0, 0, this.wid, this.hei)];
        if (dat.flags & 1 << 4 != 0 && dat.flags & 1 << 1 != 0) {
            var sx: Int = -1;
            var wid25: Int = this.wid;
            for (cx in 0...wid25) {
                hei8 = this.hei;
                if (this.hasLinkAt(cx, this.hei - 1)) {
                    continue;
                }
                hei9 = this.hei;
                var710 = this.hei - 1;
                wid26 = this.wid;
                pcol = this.cols[cx + var710 * this.wid];
                switch (pcol) {
                    case Empty, OneWay:
                    default:
                        if (sx >= 0) {
                            var721 = (sx - 1 > 0 ? sx - 1 : 0);
                            wid27 = this.wid;
                            if (cx + 1 < wid27) {
                                var725 = cx + 1;
                            } else {
                                var725 = wid27;
                            }
                            this.rects.push(new RoomRect(null, var721, this.hei, var725 - var721, 1000));
                        }
                        sx = -1;
                        continue;
                }
                if (sx < 0) {
                    sx = cx;
                }
            }
            if (sx >= 0) {
                var738 = (sx - 1 > 0 ? sx - 1 : 0);
                wid28 = this.wid;
                var742 = this.wid + 1;
                if (var742 < wid28) {
                    var743 = var742;
                } else {
                    var743 = wid28;
                }
                this.rects.push(new RoomRect(null, var738, this.hei, var743 - var738, 1000));
            }
            var sx1: Int = -1;
        }
        if (dat.id == "ClockTowerExit") {
            this.rects.push(new RoomRect(null, 0, -1000, this.wid, 1000));
        }
        for (d in this.markers) {
            if (d.kind == "ViewportLimit") {
                if (d.width == this.wid) {
                    this.rects.push(new RoomRect(null, -5000, d.cy, 10000, d.height, true));
                } else {
                    if (d.height == this.hei) {
                        this.rects.push(new RoomRect(null, d.cx, -5000, d.width, 10000, true));
                    } else {
                        datId6 = dat.id;
                        throw "Invalid ViewportLimit marker in " + dat.id;
                    }
                }
            }
        }
        this.possibleExits = 0;
        for (lnk in this.links) {
            lnkType = lnk.type;
            var802 = Type.enumIndex(lnk.type);
            switch (var802) {
                case 0:
                case 1, 2:
                    this.possibleExits++;
            }
        }
    }

    public static function parseAll(ltick: (Void -> Void)): Array<RoomTemplate> {
        if (RoomTemplate.ALL != null) {
            return RoomTemplate.ALL;
        }
        RoomTemplate.ALL = ([] : Array<RoomTemplate>);
        var start: Float = Sys.time();
        ltick();
        var allRooms = (cast (cast (Data.room.all)) : Array<{ var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; }>);
        var ri = 0;
        while (ri < allRooms.length) {
            var rdat = allRooms[ri++];
            var template: RoomTemplate;
            template = RoomTemplate.getTemplate(rdat, false, null);
            RoomTemplate.ALL.push(template);
            if (rdat.flags & (cast 1 : Int) << 2 == 0) {
                var template2: RoomTemplate;
                template2 = RoomTemplate.getTemplate(rdat, true, null);
                RoomTemplate.ALL.push(template2);
            }
            if (rdat.flags & (cast 1 : Int) << 0 != 0) {
                var template3: RoomTemplate;
                template3 = RoomTemplate.getTemplate(rdat, false, true);
                RoomTemplate.ALL.push(template3);
                if (rdat.flags & (cast 1 : Int) << 2 == 0) {
                    var template4: RoomTemplate;
                    template4 = RoomTemplate.getTemplate(rdat, true, true);
                    RoomTemplate.ALL.push(template4);
                }
            }
            ltick();
        }
        var end: Float = Sys.time();
        return RoomTemplate.ALL;
    }

    public static function getMap(all: Array<RoomTemplate>): haxe.Constraints.IMap<Dynamic, Dynamic> {
        var m: haxe.Constraints.IMap<Dynamic, Dynamic> = new haxe.ds.IntMap<Dynamic>();
        for (tpl in all) {
            if (!tpl.dat.active) {
                continue;
            }
            var grp: { function toString(): String; function set(a0: Dynamic, a1: Dynamic): Void; function remove(a0: Dynamic): Bool; function keys(): { function hasNext(): Bool; function next(): Dynamic; }; function iterator(): { function hasNext(): Bool; function next(): Dynamic; }; function get(a0: Dynamic): Dynamic; function exists(a0: Dynamic): Bool; };
            grp = m.get(tpl.dat.group);
            if (grp == null) {
                var datGroup: Int;
                datGroup = tpl.dat.group;
                grp = new haxe.ds.StringMap<Dynamic>();
                m.set(datGroup, grp);
            }
            var tpls: Array<RoomTemplate>;
            tpls = grp.get(tpl.dat.type);
            if (tpls == null) {
                if (tpl.dat.type == null) {
                    throw "Null type on template " + tpl.dat.id;
                }
                tpls = ([] : Array<RoomTemplate>);
                grp.set(tpl.dat.type, tpls);
            }
            tpls.push(tpl);
        }
        return m;
    }

    public static function getTemplate(dat: { var active: Bool; var flags: Int; var group: Int; var id: String; var type: String; }, flip: Null<Bool> = false, flipLink: Null<Bool> = false): RoomTemplate {
        return new RoomTemplate(dat, flip, flipLink);
    }

    public static function getCellType(v: Int): ColType {
        switch (v) {
            case 0:
                return ColType.Empty;
            case 1:
                return ColType.Plain;
            case 2:
                return ColType.OneWay;
            case 3:
                return ColType.Ladder;
            case 4:
                return ColType.Invisible;
            case 5:
                return ColType.RollZone;
            case 6:
                return ColType.SlopeRight;
            case 7:
                return ColType.SlopeLeft;
            default:
                throw "Invalid cell type: #" + v;
        }
    }

    public function addHLinks(ti: Int, dir: Int, grid: Array<Int>, tmpGrid: Array<Dynamic>): Void {
        var lnk: RoomTemplateLink;
        var minY: Int;
        var maxY: Int;
        var pcol: ColType;
        var var24: RoomLinkType;
        var groups: Array<Dynamic> = this.getGroups(ti, grid, cast tmpGrid);
        for (g in groups) {
            lnk = new RoomTemplateLink();
            lnk.cells = g;
            minY = 99999;
            maxY = 0;
            for (p in (cast g : Array<tool.CPoint>)) {
                if (p.cx == 0 || p.cx == this.wid - 1) {
                    if (p.cy < minY) {
                        minY = p.cy;
                    }
                    if (maxY < p.cy) {
                        maxY = p.cy;
                    }
                }
                if (p.cx == 0) {
                    lnk.dir = LinkDirection.Left;
                } else {
                    if (p.cx == this.wid - 1) {
                        lnk.dir = LinkDirection.Right;
                    }
                }
                pcol = this.cols[p.cx + (p.cy + 1) * this.wid];
                if (p.cx != 0 && p.cx != this.wid - 1 || pcol != ColType.Plain && pcol != ColType.Invisible) {
                    continue;
                }
                lnk.doorX = p.cx;
                lnk.doorY = p.cy;
                switch (dir) {
                    case -1:
                        if (p.cx == 0) {
                            var24 = RoomLinkType.Exit;
                        } else {
                            var24 = RoomLinkType.Enter;
                        }
                    case 0:
                        var24 = RoomLinkType.EnterOrExit;
                    case 1:
                        if (p.cx == 0) {
                            var24 = RoomLinkType.Enter;
                        } else {
                            var24 = RoomLinkType.Exit;
                        }
                    default:
                        var24 = null;
                }
                lnk.type = var24;
            }
            if (lnk.type == null) {
                throw 'invalid horizontal link group ${Std.string(lnk)} in room ${this.name}';
            }
            lnk.size = 1 + maxY - minY;
            this.links.push(lnk);
        }
    }

    public function addVLinks(ti: Int, dir: Int, grid: Array<Int>, tmpGrid: Array<Dynamic>): Void {
        var lnk: RoomTemplateLink;
        var minX: Int;
        var maxX: Int;
        var var25: RoomLinkType;
        var groups: Array<Dynamic> = this.getGroups(ti, grid, cast tmpGrid);
        for (g in groups) {
            lnk = new RoomTemplateLink();
            lnk.cells = g;
            minX = 99999;
            maxX = 0;
            for (p in (cast g : Array<tool.CPoint>)) {
                if (p.cy == 0 || p.cy == this.hei - 1) {
                    if (p.cx < minX) {
                        minX = p.cx;
                    }
                    if (maxX < p.cx) {
                        maxX = p.cx;
                    }
                }
                if (p.cy == 0) {
                    lnk.dir = LinkDirection.Up;
                } else {
                    if (p.cy == this.hei - 1) {
                        lnk.dir = LinkDirection.Down;
                    }
                }
                if (p.cy != 0 && p.cy != this.hei - 1) {
                    continue;
                }
                if (this.cols[p.cx - 1 + p.cy * this.wid] == ColType.Plain) {
                    lnk.vert = true;
                    lnk.doorX = p.cx;
                    lnk.doorY = p.cy;
                    switch (dir) {
                        case -1:
                            if (p.cy == 0) {
                                var25 = RoomLinkType.Exit;
                            } else {
                                var25 = RoomLinkType.Enter;
                            }
                        case 0:
                            var25 = RoomLinkType.EnterOrExit;
                        case 1:
                            if (p.cy == 0) {
                                var25 = RoomLinkType.Enter;
                            } else {
                                var25 = RoomLinkType.Exit;
                            }
                        default:
                            var25 = null;
                    }
                    lnk.type = var25;
                }
            }
            if (lnk.type == null) {
                throw 'invalid vertical link group ${Std.string(lnk)} in room ${this.name} (minX: $minX, maxX: $maxX)';
            }
            lnk.size = 1 + maxX - minX;
            this.links.push(lnk);
        }
    }

    public function addRndBlocks(ti: Int, type: RndBlockType, grid: Array<Int>, tmpGrid: Array<Dynamic>): Void {
        var groups: Array<Array<tool.CPoint>> = this.getGroups(ti, grid, cast tmpGrid);
        for (g in groups) {
            var block: RndBlock = new RndBlock();
            block.type = type;
            block.cells = g;
            this.rndBlocks.push(block);
        }
    }

    public function getGroups(ti: Int, grid: Array<Int>, tmpGrid: Array<Dynamic>): Array<Array<tool.CPoint>> {
        var groups: Array<Array<tool.CPoint>> = [];
        var hei2: Int = this.hei;
        for (y in 0...hei2) {
            var wid2: Int;
            wid2 = this.wid;
            for (x in 0...wid2) {
                var i: Int;
                i = x + y * this.wid;
                if (!tmpGrid[i]) {
                    if (grid[i] != ti) {
                        continue;
                    }
                    tmpGrid[i] = true;
                    var group: Array<tool.CPoint>;
                    group = ([] : Array<tool.CPoint>);
                    var gp: Int;
                    gp = 0;
                    group.push(new tool.CPoint(x, y));
                    while (gp < group.length) {
                        var var43: Int;
                        var43 = gp;
                        gp++;
                        var p: tool.CPoint;
                        p = group[var43];
                        var pCx: Int;
                        pCx = p.cx;
                        var pCy: Int;
                        pCy = p.cy;
                        if (pCx > 0) {
                            if (!tmpGrid[pCx - 1 + pCy * this.wid]) {
                                if (grid[pCx - 1 + pCy * this.wid] == ti) {
                                    group.push(new tool.CPoint(pCx - 1, pCy));
                                    var var73: Int;
                                    var73 = pCx - 1 + pCy * this.wid;
                                    tmpGrid[var73] = true;
                                }
                            }
                        }
                        if (pCx < this.wid - 1) {
                            if (!tmpGrid[pCx + 1 + pCy * this.wid]) {
                                if (grid[pCx + 1 + pCy * this.wid] == ti) {
                                    group.push(new tool.CPoint(pCx + 1, pCy));
                                    var var108: Int;
                                    var108 = pCx + 1 + pCy * this.wid;
                                    tmpGrid[var108] = true;
                                }
                            }
                        }
                        if (pCy > 1) {
                            if (!tmpGrid[pCx + (pCy - 1) * this.wid]) {
                                if (grid[pCx + (pCy - 1) * this.wid] == ti) {
                                    group.push(new tool.CPoint(pCx, pCy - 1));
                                    var var141: Int;
                                    var141 = pCx + (pCy - 1) * this.wid;
                                    tmpGrid[var141] = true;
                                }
                            }
                        }
                        if (pCy < this.hei - 1) {
                            if (!tmpGrid[pCx + (pCy + 1) * this.wid]) {
                                if (grid[pCx + (pCy + 1) * this.wid] == ti) {
                                    group.push(new tool.CPoint(pCx, pCy + 1));
                                    var var176: Int;
                                    var176 = pCx + (pCy + 1) * this.wid;
                                    tmpGrid[var176] = true;
                                }
                            }
                        }
                    }
                    groups.push(group);
                }
            }
        }
        return groups;
    }

    public function hasLinks(nentries: Int, nexits: Int): Bool {
        var enters: Int = 0;
        var exits: Int = 0;
        var both: Int = 0;
        for (l in this.links) {
            var var8: Int;
            var8 = Type.enumIndex(l.type);
            switch (var8) {
                case 0:
                    enters++;
                case 1:
                    exits++;
                case 2:
                    both++;
            }
        }
        if (enters >= nentries && exits >= nexits) {
            return true;
        }
        if (enters < nentries) {
            both -= nentries - enters;
        }
        if (exits < nexits) {
            both -= nexits - exits;
        }
        return both >= 0;
    }

    public function getExitLinkCombos(nexits: Int, filter: Array<RoomTemplateLink>): Array<Dynamic> {
        var exitLinks: Array<RoomTemplateLink> = ([] : Array<RoomTemplateLink>);
        for (lnk in this.links) {
            if (lnk.type == RoomLinkType.Enter) {
                continue;
            }
            if (filter != null && filter.indexOf(lnk, null) >= 0) {
                continue;
            }
            exitLinks.push(lnk);
        }
        var exitCount: Int = exitLinks.length;
        if (exitCount < nexits) {
            throw 'not enough exits for template ${this.name} ($exitCount instead of  $nexits)';
        }
        var mask: Int = (1 << nexits) - 1;
        var ncombos: Int = Std.int(MLib.factorial(exitCount) / (MLib.factorial(nexits) * MLib.factorial(exitCount - nexits)));
        var combos: Array<Array<RoomTemplateLink>> = [];
        var i: Int = 0;
        while (i < ncombos) {
            i++;
            var c: Array<RoomTemplateLink> = ([] : Array<RoomTemplateLink>);
            var j: Int = 0;
            while (j < exitCount) {
                if (1 << j & mask != 0) {
                    c.push(exitLinks[j]);
                }
                j++;
            }
            combos.push(c);
            if (c.length >= 2) {
                var copy2: Array<RoomTemplateLink> = cast c.copy();
                copy2.reverse();
                combos.push(c);
            }
            var u: Int = mask & -mask;
            var v: Int = mask + u;
            var var77: Int = Std.int(((v ^ mask) : Int) / u);
            mask = v + (var77 >> 2);
        }
        return (cast combos : Array<Dynamic>);
    }

    public function getVariant(rnd: Rand): Array<RndBlock> {
        var ncombos: Int = 1 << this.rndBlocks.length;
        var var21: Float = (rnd.seed * 16807.0) % 2147483647.0;
        rnd.seed = var21;
        var mask: Int = ((Std.int(var21) & 1073741823) : Int) % ncombos;
        var blocks: Array<RndBlock> = ([] : Array<RndBlock>);
        var rndBlocksLength: Int = this.rndBlocks.length;
        for (i in 0...rndBlocksLength) {
            var v: Int;
            v = 1 << i;
            if (v & mask == 0) {
                continue;
            }
            blocks.push(this.rndBlocks[i]);
        }
        return blocks;
    }

    public function hasLinkAt(cx: Int, cy: Int): Bool {
        for (lnk in this.links) {
            for (c in (cast lnk.cells : Array<tool.CPoint>)) {
                if (c.cx == cx && c.cy == cy) {
                    return true;
                }
            }
        }
        return false;
    }

    public function hasZDoors(links: Array<{ var dest: RoomNode; var doorId: String; var id: Int; }>): Bool {
        if (links.length == 0) {
            return true;
        }
        var nMarkers: Int = 0;
        var m: Marker = null;
        for (m_it in this.markers) {
            m = m_it;
            if (m.kind == "ZDoor") {
                nMarkers++;
            }
        }
        if (nMarkers < links.length) {
            return false;
        }
        for (link in links) {
            if (link.doorId == null) {
                continue;
            }
            var found: Bool;
            found = false;
            for (m in this.markers) {
                if (m.kind == "ZDoor" && m.customId == link.doorId) {
                    found = true;
                    break;
                }
            }
            if (!found) {
                return false;
            }
        }
        return true;
    }
}

class RndBlock {
    public var type: RndBlockType;
    public var cells: Array<tool.CPoint>;

    public function new() {
        this.cells = ([] : Array<tool.CPoint>);
    }
}

class RoomTemplateLink {
    public var doorX: Int;
    public var doorY: Int;
    public var size: Int;
    public var vert: Bool;
    public var type: RoomLinkType;
    public var dir: LinkDirection;
    public var cells: Array<tool.CPoint>;

    public function new() {
        this.cells = ([] : Array<tool.CPoint>);
    }

    public function toString(): String {
        return '#TplLink(${this.doorX},${this.doorY},${(this.vert ? "V" : "H")})';
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
