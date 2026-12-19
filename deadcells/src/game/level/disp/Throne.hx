// This file has been completely decompiled.
package level.disp;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.BiomeDisp;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;

class Throne extends BiomeDisp {
    public var horizonY: Int;
    public var centerX: Int;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, null);
        Assets.loadAtlas(DynamicLoadAtlas.FxHandOfTheKing);
        var var8: Float = 1e+20;
        var var9: Float = 1e+20;
        var var10: Float = -1e+20;
        var var11: Float = -1e+20;
        var var12: Bool = true;
        for (var17 in this.level.map.rooms) {
            for (var21 in (cast var17.markers : Array<Marker>)) {
                if (var21.kind == "CustomDeco" && var21.customId == "tree") {
                    var var38: Int;
                    var38 = var17.x + var21.cx;
                    var var40: Int;
                    var40 = var17.y + var21.cy;
                    if (var12 || var38 < var8) {
                        var8 = var38;
                    }
                    if (var12 || var40 < var9) {
                        var9 = var40;
                    }
                    if (var12 || var10 < var38 + var21.width) {
                        var10 = var38 + var21.width;
                    }
                    if (var12 || var11 < var40 + var21.height) {
                        var11 = var40 + var21.height;
                    }
                    var12 = false;
                }
            }
        }
        this.horizonY = Math.round(var11 * 24.0);
        this.centerX = Math.round((var10 + var8) * 0.5 * 24.0);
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
        sky.posChanged = true;
        sky.y = vpY;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        sky.posChanged = true;
        sky.scaleX = (lmapBounds.xMax - lmapBounds.xMin) / sky.tile.width;
        sky.posChanged = true;
        sky.scaleY = (this.horizonY - sky.y) / sky.tile.height;
        sky.blendMode = h2d.BlendMode.None;
        p = super.createParallax(Const.DP_BACKGROUND, 0.5, 1.0);
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.4;
        p.posChanged = true;
        p.y = vpY;
        var bmp: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("milkyWay", 0, 0.5, 0.0, null), p);
        bmp.blendMode = h2d.BlendMode.Add;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var atlasPages: Array<Dynamic> = atlas.pages;
        var length2: Int = atlasPages.length;
        var p1: ParallaxBatch = super.createParallaxBatch(atlasPages[0], Const.DP_BACKGROUND);
        var l: ParallaxLayer = p1.createLayer(1, 0.6, 1.0);
        var var132: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (length2 in (atlas.groups.get("cloudTile") : LibGroup).anim) {
            var132.push(atlas.getTile("cloudTile", length2, 0.0, 1.0, null));
        }
        l.hfill(var132, this.horizonY, null, null, null, this.rng.random, null);
        var var52: Null<Int> = 0;
        if (var52 == null) {
            var52 = 0;
        }
        var tl: h2d.Tile = atlas.getTile("cloudL", var52, 0.0, 1.0, null);
        tl.dx += 72;
        var el: ParallaxElement = l.alloc(tl);
        el.setPosition(vpX, this.horizonY);
        var var148: Null<Int> = 0;
        if (var148 == null) {
            var148 = 0;
        }
        var tr: h2d.Tile = atlas.getTile("cloudR", var148, 1.0, 1.0, null);
        var er: ParallaxElement = l.alloc(tr);
        er.setPosition(vpX + vpW, this.horizonY);
        l = p1.createLayer(1, 0.7, 1.0);
        var var156: Null<Int> = 0;
        if (var156 == null) {
            var156 = 0;
        }
        var e: ParallaxElement = l.alloc(atlas.getTile("observatory", var156, 0.5, 1.0, null));
        e.setPosition(this.centerX - 180, this.horizonY);
        l = p1.createLayer(1, 0.8, 1.0);
        e = l.alloc(atlas.getTile("arc", 0, cast 0, 1.0, null));
        e.setPosition(vpX + 192, this.horizonY);
        var t: h2d.Tile = atlas.getTile("arc", 0, cast 0, 1.0, null);
        t.flipX();
        e = l.alloc(t);
        e.setPosition(vpX + vpW - 72, this.horizonY);
        l = p1.createLayer(1, 0.9, 1.0);
        var var179: Null<Int> = 1;
        if (var179 == null) {
            var179 = 0;
        }
        t = atlas.getTile("murailleL", var179, 0.2, 1.0, null);
        e = l.alloc(t);
        e.setPosition(this.centerX, this.horizonY);
        var x: Int = vpX + 96;
        e = l.alloc(atlas.getTile("castle", 0, cast 0, 1.0, null));
        e.setPosition(x, this.horizonY);
        e = l.alloc(atlas.getTile("castle", 0, cast 0, 1.0, null));
        e.setPosition(x, this.horizonY - 288);
        x = vpX + vpW - 120;
        var t1: h2d.Tile = atlas.getTile("castle", 0, 1.0, 1.0, null);
        t1.flipX();
        e = l.alloc(t1);
        e.setPosition(x, this.horizonY);
        e = l.alloc(t1);
        e.setPosition(x, this.horizonY - 288);
        l = p1.createLayer(1, 0.95, 1.0);
        var var209: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var215 in (atlas.groups.get("bush") : LibGroup).anim) {
            var209.push(atlas.getTile("bush", var215, 0.0, 1.0, null));
        }
        l.hfill(var209, this.horizonY, null, null, 0.5, this.rng.random, null);
        p = super.createParallax(0, 0.975, 1.0);
        p.posChanged = true;
        p.x = this.centerX;
        p.posChanged = true;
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
