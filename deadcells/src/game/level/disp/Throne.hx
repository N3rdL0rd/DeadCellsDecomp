// This file has been completely decompiled.
package level.disp;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.BiomeDisp;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;

class Throne extends BiomeDisp {
    public var horizonY: Int;
    public var centerX: Int;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, null);
        Assets.loadAtlas(DynamicLoadAtlas.FxHandOfTheKing);
        var value: Float = 1e+20;
        var value2: Float = 1e+20;
        var value3: Float = -1e+20;
        var value4: Float = -1e+20;
        var flag: Bool = true;
        for (room in this.level.map.rooms) {
            for (marker in (cast room.markers : Array<Marker>)) {
                if (marker.kind == "CustomDeco" && marker.customId == "tree") {
                    var n: Int;
                    n = room.x + marker.cx;
                    var n2: Int;
                    n2 = room.y + marker.cy;
                    if (flag || n < value) {
                        value = n;
                    }
                    if (flag || n2 < value2) {
                        value2 = n2;
                    }
                    if (flag || value3 < n + marker.width) {
                        value3 = n + marker.width;
                    }
                    if (flag || value4 < n2 + marker.height) {
                        value4 = n2 + marker.height;
                    }
                    flag = false;
                }
            }
        }
        this.horizonY = Math.round(value4 * 24.0);
        this.centerX = Math.round((value3 + value) * 0.5 * 24.0);
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            var mCustomId: String;
            mCustomId = m.customId;
            switch (mCustomId) {
                case "boucheTrou":
                    super.addTile(this.groupBackWallProps, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                case "tree":
                    super.addTile(this.groupBackWalls, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                default:
                    continue;
            }
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
    }

    public override function renderFrontCorners(): Void {
    }

    public override function addCliffLights(): Void {
    }

    public override function renderFloorStamps(): Void {
        super.addFloorStamps("floorStamp", null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        var vpX: Int = this.lmap.viewportRect.xMin * 24;
        var vpW: Int = (this.lmap.viewportRect.xMax - this.lmap.viewportRect.xMin) * 24;
        var vpY: Int = this.lmap.viewportRect.yMin * 24;
        var vpH: Int = (this.lmap.viewportRect.yMax - this.lmap.viewportRect.yMin) * 24;
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 1.0);
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("skyGradient", 0, cast 0, cast 0, null), p);
        sky.y = vpY;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        sky.scaleX = (lmapBounds.xMax - lmapBounds.xMin) / sky.tile.width;
        sky.scaleY = (this.horizonY - sky.y) / sky.tile.height;
        sky.blendMode = h2d.BlendMode.None;
        p = super.createParallax(Const.DP_BACKGROUND, 0.5, 1.0);
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.4;
        p.y = vpY;
        var bmp: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("milkyWay", 0, 0.5, 0.0, null), p);
        bmp.blendMode = h2d.BlendMode.Add;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var atlasPages = atlas.pages;
        var p2: ParallaxBatch = super.createParallaxBatch(atlasPages[0], Const.DP_BACKGROUND);
        var l: ParallaxLayer = p2.createLayer(1, 0.6, 1.0);
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (length in (atlas.groups.get("cloudTile") : LibGroup).anim) {
            tiles.push(atlas.getTile("cloudTile", length, 0.0, 1.0, null));
        }
        l.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        var frame: Null<Int> = 0;
        if (frame == null) {
            frame = 0;
        }
        var tl: h2d.Tile = atlas.getTile("cloudL", frame, 0.0, 1.0, null);
        tl.dx += 72;
        var el: ParallaxElement = l.alloc(tl);
        el.setPosition(vpX, this.horizonY);
        var frame2: Null<Int> = 0;
        if (frame2 == null) {
            frame2 = 0;
        }
        var tr: h2d.Tile = atlas.getTile("cloudR", frame2, 1.0, 1.0, null);
        var er: ParallaxElement = l.alloc(tr);
        er.setPosition(vpX + vpW, this.horizonY);
        l = p2.createLayer(1, 0.7, 1.0);
        var frame3: Null<Int> = 0;
        if (frame3 == null) {
            frame3 = 0;
        }
        var e: ParallaxElement = l.alloc(atlas.getTile("observatory", frame3, 0.5, 1.0, null));
        e.setPosition(this.centerX - 180, this.horizonY);
        l = p2.createLayer(1, 0.8, 1.0);
        e = l.alloc(atlas.getTile("arc", 0, cast 0, 1.0, null));
        e.setPosition(vpX + 192, this.horizonY);
        var t: h2d.Tile = atlas.getTile("arc", 0, cast 0, 1.0, null);
        t.flipX();
        e = l.alloc(t);
        e.setPosition(vpX + vpW - 72, this.horizonY);
        l = p2.createLayer(1, 0.9, 1.0);
        var frame4: Null<Int> = 1;
        if (frame4 == null) {
            frame4 = 0;
        }
        t = atlas.getTile("murailleL", frame4, 0.2, 1.0, null);
        e = l.alloc(t);
        e.setPosition(this.centerX, this.horizonY);
        var x: Int = vpX + 96;
        e = l.alloc(atlas.getTile("castle", 0, cast 0, 1.0, null));
        e.setPosition(x, this.horizonY);
        e = l.alloc(atlas.getTile("castle", 0, cast 0, 1.0, null));
        e.setPosition(x, this.horizonY - 288);
        x = vpX + vpW - 120;
        var t2: h2d.Tile = atlas.getTile("castle", 0, 1.0, 1.0, null);
        t2.flipX();
        e = l.alloc(t2);
        e.setPosition(x, this.horizonY);
        e = l.alloc(t2);
        e.setPosition(x, this.horizonY - 288);
        l = p2.createLayer(1, 0.95, 1.0);
        var tiles2: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in (atlas.groups.get("bush") : LibGroup).anim) {
            tiles2.push(atlas.getTile("bush", item, 0.0, 1.0, null));
        }
        l.hfill(tiles2, this.horizonY, null, null, 0.5, this.rng.random, null);
        p = super.createParallax(0, 0.975, 1.0);
        p.x = this.centerX;
        p.y = this.horizonY;
        bmp = new h2d.Bitmap(atlas.getTile("smog", 0, 0.5, 1.0, null), p);
        bmp.blendMode = h2d.BlendMode.Add;
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.biomeThrone();
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxHandOfTheKing);
    }
}
