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
        var self=this;var tmxResource:hxd.res.Any;
        this.dat = dat;
        var tmxPath: String = 'tiled/tmx/${Data.Room_group.NAMES[dat.group]}/${dat.id}.tmx';
        try {
            tmxResource = hxd.Res.load(tmxPath);
        }catch(e:hxd.fs.NotFound){            throw 'Tmx missing for room ${dat.id} with path $tmxPath';
        }
        var tmx: tiled.Tmx = tiled.TmxXmlParser.parseRes(tmxResource, null);
        this.wid = tmx.width;
        this.hei = tmx.height;
        this.flip = cast(flip, Bool);
        var var116: Int = this.wid * this.hei;
        var var119: Array<ColType> = ([] : Array<ColType>);
        if (var116 > 0) {
            var119[var116 - 1] = cast(null,ColType);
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
        var lnkTilesetFirstGid:Null<Int>=tmx.tilesetGIDs.get("lnk");
        for (y in 0...this.hei) {
            for (x in 0...this.wid) {
                var ia=x+y*tmx.width;var ib=cast(flip,Bool)?this.wid-x-1+y*tmx.width:ia;
                var cell:UInt = colLayer.data[ib] & tiled.Tmx.CLEAR_UPPER_BITS;
                if ((0 : UInt) < (cell : UInt)) {
                    cell=cell-cast(colTilesetFirstGid,Int)+1;
                    if(cell<0 || cell>RoomTemplate.MAX_COL_CELL_ID) throw 'Illegal col cell! #$cell at $x,$y in ${dat.id}';
                }
                var cellType: ColType = RoomTemplate.getCellType(cell);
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
        for (x1 in 0...this.wid) {
            for (y in 0...this.hei) {
                if (this.cols[x1 + y * this.wid] == ColType.Ladder) {
                    if ((y == 0 || y == this.hei - 1) && dat.group != 105 && dat.group != 104) {
                        throw 'Invalid ladder on ${dat.id}' + ' at [$x1,$y]';
                    }
                    switch(this.cols[x1+(y-1)*this.wid]) {
                        case Plain,OneWay,Ladder,Invisible:
                        default:
                            throw 'Invalid ladder on ${dat.id}' + ' at [$x1,$y]';
                    }
                    if (y < this.hei - 1) {
                        switch(this.cols[x1+(y+1)*this.wid]) {
                            case Plain,OneWay,Ladder,Invisible:
                            default:
                                if (dat.group != 105 && dat.group != 104) {
                                    throw 'Invalid ladder on ${dat.id}' + ' at [$x1,$y]';
                                }
                        }
                    }
                }
                if (this.cols[x1 + y * this.wid] == ColType.Empty) {
                    if (this.cols[x1 + (y - 1) * this.wid] == ColType.Plain) {
                        if (this.cols[x1 + (y + 1) * this.wid] == ColType.Plain) {
                            throw 'Missing RollZone on ${dat.id}' + ' at [$x1,$y]';
                        }
                    }
                }
            }
        }
        var lnkData: Array<Int> = ([] : Array<Int>);
        for (y1 in 0...this.hei) {
            for (x in 0...this.wid) {
                var cell:UInt=lnkLayer.data[y1*this.wid+x]&tiled.Tmx.CLEAR_UPPER_BITS;
                if(cell>0){cell=cell-cast(lnkTilesetFirstGid,Int)+1;
                    if(cell<1||cell>8)throw 'Illegal lnk cell! #$cell at $x,$y1 in ${dat.id}';}
                lnkData[y1*this.wid+x]=cell;
            }
        }
        var var386: Int = this.wid * this.hei;
        var var390: Array<Bool> = [];
        if (var386 > 0) {
            var390[var386-1]=cast(null,Bool);
        }
        var tmpGrid: Array<Bool> = var390;
        for (i in 0...tmpGrid.length) {
            tmpGrid[i]=false;
        }
        if (cast(flip, Bool)) {
            var old: Array<Int> = lnkData.copy();
            for (y in 0...this.hei) {
                for (x in 0...this.wid) {
                    lnkData[x+y*this.wid]=old[this.wid-1-x+y*this.wid];
                }
            }
        }
        for (x in 0...this.wid) {
            for (y in 0...this.hei) {
                var idx: Int = x + y * this.wid;
                var col = this.cols[idx];
                if (col == ColType.Empty) {
                    continue;
                }
                var l: Int = lnkData[idx];
                if(l<1 || l>6)continue;{
                    var valid: Bool = col == ColType.Ladder || col == ColType.OneWay || col == ColType.RollZone || col == ColType.SlopeRight || col == ColType.SlopeLeft;
                    if ((l == 2 || l == 4 || l == 5) && (x == 0 || x == this.wid - 1)) {
                        valid = false;
                    }
                    if ((l == 1 || l == 3 || l == 6) && (y == 0 || y == this.hei - 1)) {
                        valid = false;
                    }
                    if (!valid) {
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
                var var57: RoomLinkType = lnk.type;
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
                var markerId: String = CdbKindsByName.getRoomMarkerKind(tmxMarker.type);
                var cdbMarkerDef: { @:optional var cdbChecks: Array<DynElem>; var color: Int; @:optional var defaultXr: Null<Float>; @:optional var defaultYr: Null<Float>; @:optional var icon2: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var keep: Bool; @:optional var pfOccupationDist: Null<Int>; @:optional var tmxProps: Null<Int>; } = Data.roomMarker.byId.get(markerId);
                if (cdbMarkerDef == null) {
                    throw "No matching roomMarker found for type " + tmxMarker.type + " at x="+tmxMarker.x+", y="+tmxMarker.y;
                }
                var defaultXr = cdbMarkerDef.defaultXr;
                var defaultYr = cdbMarkerDef.defaultYr;
                var mCx: Int = Std.int(tmxMarker.x / 24.0);
                var mCy: Int = Std.int(tmxMarker.y / 24.0);
                var mXr: Float = tmxMarker.getFloat("xr");
                var mYr: Float = tmxMarker.getFloat("yr");
                var mWidth: Int = Std.int(tmxMarker.width / 24.0);
                var mHeight: Int = Std.int(tmxMarker.height / 24.0);
                if (1.0 < mXr || mXr < -1.0 || 1.0 < mYr || mYr < -1.0) {
                    throw "xr & yr should be in [-1,1] range";
                }
                if (mCx < 0 || mCy < 0 || mWidth < 1 || mHeight < 1 || mCx + mWidth > this.wid || mCy + mHeight > this.hei) {
                    throw "out of bounds";
                }
                if (tmxMarker.shape != tiled.TmxShape.Rectangle && tmxMarker.shape != tiled.TmxShape.Point) {
                    throw "unsupported shape \"" + Std.string(tmxMarker.shape) + "\"";
                }
                if(mWidth!=tmxMarker.width/24.0 || mHeight!=tmxMarker.height/24.0){
                    throw "marker has non-integer dimensions";
                }
                var var3610=cast(flip,Bool)?this.wid-mWidth-mCx:mCx;
                var xr:Null<Float>=mXr==0.0?defaultXr:((cast(flip,Bool)?1.0-mXr:mXr):Float);var yr:Null<Float>=mYr==0.0?defaultYr:mYr;
                var dir=tmxMarker.getInt("dir",1);if(cast(flip,Bool))dir=-dir;
                var m = new Marker(markerId, var3610, mCy, mWidth, mHeight, cast(xr, Float), cast(yr, Float), dir, tmxMarker.getString("customId"), CdbKindsByName.getItemKind(tmxMarker.getString("item")), CdbKindsByName.getLightConfKind(tmxMarker.getString("light")), CdbKindsByName.getMobKind(tmxMarker.getString("mob")), CdbKindsByName.getLevelKind(tmxMarker.getString("level")), CdbKindsByName.getLayerKind(tmxMarker.getString("layer")), tmxMarker.getString("offset"), tmxMarker.getString("playMode"), tmxMarker.getString("playSpeed"), tmxMarker.getString("blendMode"), tmxMarker.getString("color"), tmxMarker.getString("color2"), tmxMarker.getBool("ignoreTwitch", false), tmxMarker.getString("rotation"));
                if (markerId == "VineLadderUp") {
                    var y = mCy - 1;
                    while (true) {
                        if (this.cols[var3610 + y * this.wid] == ColType.Invisible || y < 0) {
                            break;
                        }
                        y--;
                        if (y < 0) {
                            throw "out of bounds : it must have an invisible collision above Vine Ladder";
                        }
                        if (this.cols[var3610 + y * this.wid] != ColType.Empty) {
                            if (this.cols[var3610 + y * this.wid] != ColType.Invisible) {
                                throw "Invisible collision missing above";
                            }
                        }
                    }
                }
                if (markerId == "VineLadderDown") {
                    if (this.cols[var3610 + (mCy + 1) * this.wid] == ColType.Plain) {
                        throw "Invisible collision missing underneath";
                    }
                }
                this.markers.push(m);
            }catch(msg:String){
                allMarkerErrors += ""+tmxMarker.type+"#"+tmxMarker.id+": "+msg+"\n";
                allMarkerErrorCount++;
            }
        }
        if (allMarkerErrors != "") {
            throw '$allMarkerErrorCount errors in ${dat.id}.tmx.\n$allMarkerErrors';
        }
        this.mobs = ([] : Array<Mob>);
        this.rects = [new RoomRect(null, 0, 0, this.wid, this.hei)];
        if (dat.flags & 1 << 4 != 0 && dat.flags & 1 << 1 != 0) {
            var sx: Int = -1;
            for (cx in 0...this.wid) {
                if (this.hasLinkAt(cx, this.hei - 1)) {
                    continue;
                }
                var pcol=this.cols[cx+(this.hei-1)*this.wid];
                switch (pcol) {
                    case Empty, OneWay:
                    default:
                        if (sx >= 0) {
                            var from=sx-1;var a=from>0?from:0;
                            var w=self.wid;var to=cx+1;var b=to<w?to:w;self.rects.push(new RoomRect(null,a,self.hei,b-a,1000));
                        }
                        sx=-1;
                        continue;
                }
                if (sx < 0) {
                    sx = cx;
                }
            }
            if (sx >= 0) {
                var from=sx-1;var a=from>0?from:0;
                var w=self.wid;var to=this.wid+1;var b=to<w?to:w;self.rects.push(new RoomRect(null,a,self.hei,b-a,1000));
            }
            sx=-1;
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
                        throw "Invalid ViewportLimit marker in " + dat.id;
                    }
                }
            }
        }
        this.possibleExits = 0;
        for (lnk in this.links) {
            switch(lnk.type){case Enter:case Exit,EnterOrExit:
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
            var grp: haxe.Constraints.IMap<Dynamic, Dynamic> = m.get(tpl.dat.group);
            if (grp == null) {
                var datGroup:Int = tpl.dat.group;
                var datGroup2:Int = datGroup;
                grp = new haxe.ds.StringMap<Dynamic>();
                m.set(datGroup2, grp);
            }
            var tpls: Array<RoomTemplate> = cast grp.get(tpl.dat.type);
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

    public function addHLinks(ti: Int, dir: Int, grid: Array<Int>, tmpGrid: Array<Bool>): Void {
        var pcol: ColType;
        var var24: RoomLinkType;
        var groups: Array<Array<tool.CPoint>> = this.getGroups(ti, grid, tmpGrid);
        for (g in groups) {
            var lnk: RoomTemplateLink = new RoomTemplateLink();
            lnk.cells = g;
            var minY: Int = 99999;
            var maxY: Int = 0;
            for (p in g) {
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
                if ((p.cx == 0 || p.cx == this.wid - 1) && (pcol == ColType.Plain || pcol == ColType.Invisible)) {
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
            }
            if (lnk.type == null) {
                throw 'invalid horizontal link group ${Std.string(lnk)} in room ${this.name}';
            }
            lnk.size = 1 + maxY - minY;
            this.links.push(lnk);
        }
    }

    public function addVLinks(ti: Int, dir: Int, grid: Array<Int>, tmpGrid: Array<Bool>): Void {
        var var25: RoomLinkType;
        var groups: Array<Array<tool.CPoint>> = this.getGroups(ti, grid, tmpGrid);
        for (g in groups) {
            var lnk: RoomTemplateLink = new RoomTemplateLink();
            lnk.cells = g;
            var minX: Int = 99999;
            var maxX: Int = 0;
            for (p in g) {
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
                if ((p.cy == 0 || p.cy == this.hei - 1)) {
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
            }
            if (lnk.type == null) {
                throw 'invalid vertical link group ${Std.string(lnk)} in room ${this.name} (minX: $minX, maxX: $maxX)';
            }
            lnk.size = 1 + maxX - minX;
            this.links.push(lnk);
        }
    }

    public function addRndBlocks(ti: Int, type: RndBlockType, grid: Array<Int>, tmpGrid: Array<Bool>): Void {
        var groups: Array<Array<tool.CPoint>> = this.getGroups(ti, grid, cast tmpGrid);
        for (g in groups) {
            var block: RndBlock = new RndBlock();
            block.type = type;
            block.cells = g;
            this.rndBlocks.push(block);
        }
    }

    public function getGroups(ti: Int, grid: Array<Int>, tmpGrid: Array<Bool>): Array<Array<tool.CPoint>> {
        var groups: Array<Array<tool.CPoint>> = [];
        var t = this;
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
                            if (!tmpGrid[pCx - 1 + pCy * t.wid]) {
                                if (grid[pCx - 1 + pCy * t.wid] == ti) {
                                    group.push(new tool.CPoint(pCx - 1, pCy));
                                    var var73: Int;
                                    var73 = pCx - 1 + pCy * t.wid;
                                    tmpGrid[var73] = true;
                                }
                            }
                        }
                        if (pCx < t.wid - 1) {
                            if (!tmpGrid[pCx + 1 + pCy * t.wid]) {
                                if (grid[pCx + 1 + pCy * t.wid] == ti) {
                                    group.push(new tool.CPoint(pCx + 1, pCy));
                                    var var108: Int;
                                    var108 = pCx + 1 + pCy * t.wid;
                                    tmpGrid[var108] = true;
                                }
                            }
                        }
                        if (pCy > 1) {
                            if (!tmpGrid[pCx + (pCy - 1) * t.wid]) {
                                if (grid[pCx + (pCy - 1) * t.wid] == ti) {
                                    group.push(new tool.CPoint(pCx, pCy - 1));
                                    var var141: Int;
                                    var141 = pCx + (pCy - 1) * t.wid;
                                    tmpGrid[var141] = true;
                                }
                            }
                        }
                        if (pCy < t.hei - 1) {
                            if (!tmpGrid[pCx + (pCy + 1) * t.wid]) {
                                if (grid[pCx + (pCy + 1) * t.wid] == ti) {
                                    group.push(new tool.CPoint(pCx, pCy + 1));
                                    var var176: Int;
                                    var176 = pCx + (pCy + 1) * t.wid;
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

    public function getExitLinkCombos(nexits: Int, filter: Array<RoomTemplateLink>): Array<Array<RoomTemplateLink>> {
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
        for (i in 0...ncombos) {
            var c: Array<RoomTemplateLink> = ([] : Array<RoomTemplateLink>);
            for (j in 0...exitCount) {
                if (1 << j & mask == 0) {
                    continue;
                }
                c.push(exitLinks[j]);
            }
            combos.push(c);
            if (c.length >= 2) {
                c = cast c.copy();
                c.reverse();
                combos.push(c);
            }
            var u: Int = mask & -mask;
            var v: Int = mask + u;
            var var77: Int = Std.int(((v ^ mask) : Int) / u);
            mask = v + (var77 >> 2);
        }
        return combos;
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
