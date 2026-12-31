// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoPlatform;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.BiomeDisp;
import libs.heaps.HParticle.Emitter;
import libs.Rand;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import light.Scatterer;
import light.TopFx;
import shader.Foggy;
import shader.GlowKey;
import shader.LScatContrib;
import shader.Reflected;

class StiltVillage extends BiomeDisp {
    public var waterBounds: h2d.col.Bounds;
    public var floorBounds: h2d.col.Bounds;
    public var horizonY: Float;
    public var reflectY: Float;
    public var frontY: Float;
    public var boats: Array<{ var e: ParallaxElement; var r: Float; var s: Float; }>;
    public var sbWaterFx: HSpriteBatch;
    public var cloudGroups: Array<ParallaxGroup>;
    public var glowShader: GlowKey;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, null);
        var levelMap: LevelMap = this.level.map;
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        var flag: Bool = true;
        for (room in levelMap.rooms) {
            for (marker in (cast room.markers : Array<Marker>)) {
                if (marker.kind == "CustomDeco" && marker.customId == "floor") {
                    var xMin: Int;
                    xMin = room.x + marker.cx;
                    var yMin: Int;
                    yMin = room.y + marker.cy;
                    if (flag || xMin < bounds.xMin) {
                        bounds.xMin = xMin;
                    }
                    if (flag || yMin < bounds.yMin) {
                        bounds.yMin = yMin;
                    }
                    if (flag || xMin + marker.width > bounds.xMax) {
                        bounds.xMax = xMin + marker.width;
                    }
                    if (flag || yMin + marker.height > bounds.yMax) {
                        bounds.yMax = yMin + marker.height;
                    }
                    flag = false;
                }
            }
        }
        this.floorBounds = bounds;
        var levelMap2: LevelMap = this.level.map;
        var bounds2: h2d.col.Bounds = new h2d.col.Bounds();
        var flag2: Bool = true;
        for (room2 in levelMap2.rooms) {
            for (marker2 in (cast room2.markers : Array<Marker>)) {
                if (marker2.kind == "ReflectWater") {
                    var xMin2: Int;
                    xMin2 = room2.x + marker2.cx;
                    var yMin2: Int;
                    yMin2 = room2.y + marker2.cy;
                    if (flag2 || xMin2 < bounds2.xMin) {
                        bounds2.xMin = xMin2;
                    }
                    if (flag2 || yMin2 < bounds2.yMin) {
                        bounds2.yMin = yMin2;
                    }
                    if (flag2 || xMin2 + marker2.width > bounds2.xMax) {
                        bounds2.xMax = xMin2 + marker2.width;
                    }
                    if (flag2 || yMin2 + marker2.height > bounds2.yMax) {
                        bounds2.yMax = yMin2 + marker2.height;
                    }
                    flag2 = false;
                }
            }
        }
        this.waterBounds = bounds2;
        this.horizonY = this.floorBounds.yMin * 24.0;
        this.reflectY = this.waterBounds.yMin * 24.0;
        this.frontY = this.waterBounds.yMax * 24.0;
        this.boats = ([] : Array<{ var e: ParallaxElement; var r: Float; var s: Float; }>);
        var s: TopFx = new TopFx(null);
        this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbWaterFx = new HSpriteBatch(assetsFx.pages[0], s);
        this.sbWaterFx.hasRotationScale = true;
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: 16751616, outer: (8868608 : Null<Int>) };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        this.glowShader = new GlowKey(colorsData);
        this.groupBackWallProps.addShader(this.glowShader);
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
        this.renderForeground();
    }

    public function addWater(): Void {
        var _capturedThis: level.disp.StiltVillage = this;
        var w: light.Water = new light.Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        w.shader.normal = t;
        var wShader: shader.SSReflection = w.shader;
        wShader.applyNoiseOnOriginalColor = true;
        var tile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/stiltVillageWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        tile.setSize(Math.ceil(lmapBounds.xMax - lmapBounds.xMin), tile.height);
        var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
        g.x = 0.0;
        g.y = this.reflectY;
        g.scaleY = (this.frontY - this.reflectY) / tile.height;
        g.set_tileWrap(true);
        g.blendMode = h2d.BlendMode.None;
        (cast ((g : h2d.Drawable).addShader(w.shader)) : shader.SSReflection);
        this.level.scroller.hasReflectBg = false;
        this.level.scroller.reflectFarY = this.reflectY;
        this.level.scroller.reflectedDefaultY = this.reflectY;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.addChildAt(w, Const.DP_FOREGROUND_BG);
        var levelFx: Fx = this.level.fx;
        var x3: Null<Float> = null;
        var y5: Null<Float> = null;
        var tickS: Null<Float> = null;
        var e: libs.heaps.HParticle.Emitter = new libs.heaps.HParticle.Emitter("waterWave", 60);
        if (x3 != null) {
            e.x = cast(x3, Float);
        }
        if (y5 != null) {
            e.y = cast(y5, Float);
        }
        if (tickS != null) {
            e.tickS = cast(tickS, Float);
        }
        e.padding = 100;
        levelFx.emitters.push(e);
        e.activeCond = () -> {
        var viewport: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
        if (!(viewport.x + (viewport.wid >> 1) + padding < x2)) {
            var value: Float = viewport.x - (viewport.wid >> 1) - padding;
            var wid2: Float = e.wid;
            if (!(x2 + wid2 < value)) {
                if (!(viewport.y + (viewport.hei >> 1) + padding < y2)) {
                    var value2: Float;
                    value2 = viewport.y - (viewport.hei >> 1) - padding;
                    var hei2: Float;
                    hei2 = e.hei;
                    if (!(y2 + hei2 < value2)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var wid: Null<Float> = lmapBounds2.xMax - lmapBounds2.xMin;
        var hei: Null<Float> = this.frontY - this.reflectY;
        e.x = 0.0;
        e.y = this.reflectY;
        if (wid != null) {
            e.wid = cast(wid, Float);
        }
        if (hei != null) {
            e.hei = cast(hei, Float);
        }
        if (hei == null && wid != null) {
            e.hei = cast(wid, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 15) {
            i++;
            var this2: level.disp.StiltVillage = this;
            var level2: pr.Level = this2.level;
            var levelViewport: Viewport = this2.level.viewport;
            var wid2: Int = levelViewport.wid;
            var value3: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var this3: level.disp.StiltVillage = this;
            var level3: pr.Level = this3.level;
            var levelViewport2: Viewport = this3.level.viewport;
            var realX2: Float = levelViewport2.realX;
            var wid3: Int = levelViewport2.wid;
            var wid4: Float = levelViewport2.wid;
            var levelFx2: Float = Math.random() * (realX2 + wid4 * 0.5 + 100.0 - value3);
            var x: Float = value3 + levelFx2;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var emitter: libs.heaps.HParticle.Emitter = e;
            var hei2: Float = emitter.hei;
            var tickS2: Float = y3 + emitter.hei;
            var wid5: Float = Math.random() * (tickS2 - 1.0 - y2);
            var y: Float = y2 + wid5;
            var hei4: libs.heaps.HParticle.Emitter = e;
            var y4: Float = hei4.y;
            var value4: Float = y - hei4.y;
            var wShader: libs.heaps.HParticle.Emitter = e;
            var hei3: Float = wShader.hei;
            var z: Float = value4 / wShader.hei;
            var this4: level.disp.StiltVillage = this;
            var level4: pr.Level = this4.level;
            this4.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
    };
        var levelFx2: Fx = this.level.fx;
        var x4: Null<Float> = null;
        var y6: Null<Float> = null;
        var tickS2: Null<Float> = null;
        var e1: libs.heaps.HParticle.Emitter = new libs.heaps.HParticle.Emitter("waterHalo", 60);
        if (x4 != null) {
            e1.x = cast(x4, Float);
        }
        if (y6 != null) {
            e1.y = cast(y6, Float);
        }
        if (tickS2 != null) {
            e1.tickS = cast(tickS2, Float);
        }
        e1.padding = 100;
        levelFx2.emitters.push(e1);
        e1.activeCond = () -> {
        var viewport: Viewport = levelFx2.viewport;
        var x2: Float = e1.x;
        var y2: Float = e1.y;
        var padding: Int = e1.padding;
        if (!(viewport.x + (viewport.wid >> 1) + padding < x2)) {
            var value: Float = viewport.x - (viewport.wid >> 1) - padding;
            var wid2: Float = e1.wid;
            if (!(x2 + wid2 < value)) {
                if (!(viewport.y + (viewport.hei >> 1) + padding < y2)) {
                    var value2: Float;
                    value2 = viewport.y - (viewport.hei >> 1) - padding;
                    var hei2: Float;
                    hei2 = e1.hei;
                    if (!(y2 + hei2 < value2)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var wid5: Null<Float> = lmapBounds3.xMax - lmapBounds3.xMin;
        var hei4: Null<Float> = this.frontY - this.reflectY;
        e1.x = 0.0;
        e1.y = this.reflectY;
        if (wid5 != null) {
            e1.wid = cast(wid5, Float);
        }
        if (hei4 != null) {
            e1.hei = cast(hei4, Float);
        }
        if (hei4 == null && wid5 != null) {
            e1.hei = cast(wid5, Float);
        }
        e1.tickS = 0.25;
        e1.onUpdate = () -> {
        var levelViewport: Viewport = _capturedThis.level.viewport;
        var value5: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
        var levelViewport2: Viewport = _capturedThis.level.viewport;
        var value6: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
        var x: Float = value5 + Math.random() * (value6 - value5);
        var y2: Float = e1.y;
        var emitter: Float = e1.y + e1.hei;
        var y: Float = y2 + Math.random() * (emitter - 1.0 - y2);
        var z: Float = (y - e1.y) / e1.hei;
        _capturedThis.level.fx.waterHalo(_capturedThis.sbWaterFx, x, y, z, null);
    };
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
                case "wallTrSmall5", "wallTrSmallLeft5":
                    super.addTile(this.groupBackWalls, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                default:
                    continue;
            }
        }
    }

    public override function decorateLevel(): Void {
        var cx: Int;
        super.decorateLevel();
        this.decorateSides();
        this.decorateInvisibleCollRoofs();
        var cy: Int = Std.int(this.floorBounds.yMin);
        var floorBounds: h2d.col.Bounds = this.floorBounds;
        for (x in 0...Math.ceil((floorBounds.xMax - floorBounds.xMin) / 6.0)) {
            cx = Std.int(this.floorBounds.xMin + x * 6);
            var t: h2d.Tile = super.addTile(this.groupGameplayProps, "floorTile", cx, cy, cast 0, 0.5, cast 0, 0.5, null, null, null, null, null, null);
            var levelFx: Fx = this.level.fx;
            var ex: Null<Float> = null;
                var ey: Null<Float> = null;
                var etick: Null<Float> = null;
                var e: Emitter = new Emitter("waterPool", 60);
                if (ex != null) {
                    e.x = ex;
                }
                if (ey != null) {
                    e.y = ey;
                }
                if (etick != null) {
                    e.tickS = etick;
                }
            e.padding = 100;
            levelFx.emitters.push(e);
            e.activeCond = () -> {
        var viewport: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) {
            return false;
        }
        return true;
    };
            e.x = (cx - 1.5) * 24.0;
            e.y = (this.floorBounds.yMin + 2.0) * 24.0 + 2.0;
            e.setSize(72.0, 5.0);
            e.tickS = 0.25;
            e.wid = t.width;
            e.onUpdate = () -> this.level.fx.waterShore(this.sbWaterFx, e);
        }
        var list: Array<DecoPlatform> = this.lmap.listDecoPlatforms(5, 520, 133122);
        list = cast list.concat(this.lmap.listDecoPlatforms(5, 8200, 133122));
        var pSource = list;
        for (p in pSource) {
            if ((p.cy + 3) * 24 < this.horizonY) {
                continue;
            }
            var n: Int = Math.floor(p.wid / 5.0);
            cx = p.cx + Math.floor((p.wid - n * 5) / 2.0);
            var i: Int = 0;
            while (i < n) {
                i++;
                var xmin: Int = cx;
                var xmax: Int = cx + 5;
                var ymin: Int = p.cy - 4;
                var ymax: Int = p.cy + 1;
                if (cx >= 0 && ymin >= 0 && xmax < this.lmap.wid && ymax < this.lmap.hei) {
                    super.addTile(this.groupBackWallProps, "archeSmall", cx, p.cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    for (ty in ymin...ymax) {
                        for (tx in cx...xmax) {
                            var lmap2: LevelMap = this.lmap;
                            var n2: Int = tx + ty * lmap2.wid;
                            var decoGrid2: Array<Int> = lmap2.decoGrid;
                            var varrmw: Int = decoGrid2[n2];
                            decoGrid2[n2] = varrmw | 262144;
                            var lmap3: LevelMap = this.lmap;
                            var n3: Int = tx + ty * lmap3.wid;
                            var decoGrid3: Array<Int> = lmap3.decoGrid;
                            var varrmw: Int = decoGrid3[n3];
                            decoGrid3[n3] = varrmw | 16;
                        }
                    }
                    cx += 5;
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
    var self = this;
    if (z.gFlags & 64 != 0) {
        return;
    }
    var sliceWid: Int = 3;
    var sliceHei: Int = 4;
    var sliceSpace: Int = 1;
    if (z.hasGround && z.gFlags & 8 != 0 && z.flags & 16 == 0) {
        var ymax: Int;
        var py: Int = z.ymax * 24;
        var nslices: Int = Math.floor((z.xmax - z.xmin - sliceWid) / (sliceWid + sliceSpace));
        var ymin: Int;
        if (nslices > 0 && z.ymax - z.ymin >= sliceHei) {
            var idoor: Int;
            if (nslices > 1) {
                var rng2: Rand = this.rng;
                var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed;
                idoor = (((Std.int(seed) & 1073741823) % 2 * 2 - 1) > 0 ? 0 : nslices - 1);
            } else {
                var rng3: Rand = this.rng;
                var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = seed2;
                idoor = (((Std.int(seed2) & 1073741823) % 10007 / 10007.0) < 0.4 ? -1 : 0);
            }
            var dx: Float = (z.xmax - z.xmin) * 24 / (nslices + 1);
            var hw: Int = (sliceWid >> 1) * 24;
            ymin = z.ymax - sliceHei;
            ymax = z.ymax + 1;
            for (i in 0...nslices) {
                var px: Int = Std.int(z.xmin * 24 + dx * (i + 1));
                if (i == idoor) {
                    var n: Int;
                    if (nslices == 1) {
                        var rng4: Rand = self.rng;
                        var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = seed3;
                        n = (((Std.int(seed3) & 1073741823) % 2 * 2 - 1) > 0 ? -1 : 1);
                    } else {
                        n = (idoor == 0 ? -1 : 1);
                    }
                    var tileRandom: h2d.Tile = self.level.slib.getTileRandom("smallDoor", 0.5 + 0.25 * n, 1.0, self.rng.random, null);
                    self.addPixelTile(self.groupBackWallProps, tileRandom, px, py, 262144, null, null, null, null, null);
                    self.addLantern(px + n * 24, py - 60.0);
                } else {
                    var tileRandom2: h2d.Tile = self.level.slib.getTileRandom("windowLight", 0.5, 1.33, self.rng.random, null);
                    self.addPixelTile(self.groupBackWallProps, tileRandom2, px, py, 262144, null, null, null, null, null);
                    self.addDecoLight(px, py - 60.0, "StiltWindow");
                }
            }
        } else {
            if (z.xmax - z.xmin > 2) {
                var value: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
                var rng5: Rand = this.rng;
                var value2: Float = (z.xmax - z.xmin) * 0.33;
                var flag: Null<Bool> = true;
                if (flag == null) {
                    flag = false;
                }
                var seed4: Float = (rng5.seed * 16807.0) % 2147483647.0;
                rng5.seed = seed4;
                var value3: Float = ((Std.int(seed4) & 1073741823) % 10007 / 10007.0) * value2;
                var n2: Int;
                if (cast(flag, Bool)) {
                    var seed5: Float = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = seed5;
                    n2 = ((Std.int(seed5) & 1073741823) % 2 * 2 - 1);
                } else {
                    n2 = 1;
                }
                super.addCandle(Std.int(value + value3 * n2), py);
            }
        }
    }
}

    public function isTransparent(cx: Int, cy: Int, wid: Int, hei: Int, dir: Null<Int> = 1): Bool {
        for (x in 0...wid) {
            for (y in 0...hei) {
                var tx: Int;
                tx = cx + x * cast(dir, Int);
                var ty: Int;
                ty = cy + y;
                var lmap: LevelMap;
                lmap = this.lmap;
                var decoGrid: Int = (tx >= 0 && tx < lmap.wid && ty >= 0 && ty < lmap.hei ? lmap.decoGrid[tx + ty * lmap.wid] : 0);
                if (decoGrid & 16712 != 0) {
                    return false;
                }
            }
        }
        return true;
    }

    public function decorateSides(): Void {
        var walls: Array<{ var cx: Int; var cy: Int; var dir: Int; var h: Int; }> = this.lmap.listWalls(6);
        for (w in walls) {
            if (!this.isTransparent(w.cx + 1, w.cy - 5, 7, 12, w.dir)) {
                continue;
            }
            if (w.dir > 0) {
                super.addTile(this.groupFrontWallProps, "jailAnchorLeft", w.cx + w.dir, w.cy + 1, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
            } else {
                super.addTile(this.groupFrontWallProps, "jailAnchorRight", w.cx + w.dir, w.cy + 1, 1.0, 0.0, 1.0, 0.0, null, null, null, null, null, null);
            }
            (new en.deco.RoofJail(this.level, (w.cx + 4 * w.dir) * 24, (w.cy + 6) * 24 - 42)).init();
        }
    }

    public function decorateInvisibleCollRoofs(): Void {
        var list: Array<DecoPlatform> = this.lmap.listDecoPlatforms(4, 768, 0, 0, 163850);
        for (pf in list) {
            var cx: Int;
            super.addTile(this.groupFrontWallProps, "roofLeft", pf.cx, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
            super.addTile(this.groupFrontWallProps, "roofRight", pf.cx + pf.wid - 1, pf.cy, cast 1, cast 1, cast 1, cast 1, null, null, null, null, null, null);
            var remainingWid: Int;
            remainingWid = pf.wid - 4;
            cx = pf.cx + 2;
            while (remainingWid > 0) {
                var tsize: Int;
                tsize = remainingWid;
                if (remainingWid > 3) {
                    tsize = 3;
                }
                var tname: String;
                tname = switch (tsize) {
                    case 2: "roofMedium";
                    case 3: "roofBig";
                    default: "roofSmall";
                }
                super.addTile(this.groupFrontWallProps, tname, cx, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                remainingWid -= tsize;
                cx += tsize;
            }
        }
    }

    public override function renderFloorStamps(): Void {
        super.addCeilingStamps("stampCeiling", null, null);
        super.addFloorStamps("floorStamp", null, null);
    }

    public override function addCliffLights(): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        for (b in this.boats) {
            var value: Float;
            value = Math.cos(this.ftime * b.r + b.s);
            b.e.scaleX = 1.0 + 0.12 * value;
        }
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        this.cloudGroups = ([] : Array<ParallaxGroup>);
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.25);
        var centerX: Float = 0.5;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var scrollY: Float;
        var centerY: Float = ((this.horizonY - 144.0) / (lmapBounds.yMax - lmapBounds.yMin) - 0.25) * p.scrollY + 0.25;
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * centerX;
        p.y = (lmapBounds3.yMax - lmapBounds3.yMin) * centerY;
        var scat: Scatterer = new Scatterer(p);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/sky", 0, cast 0, cast 0, null), scat);
        var vwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        var wid: Float = (pBounds.xMax - pBounds.xMin - vwid) * p.scrollX + vwid;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        var hei: Float = (pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei;
        sky.scaleX = wid / sky.tile.width;
        sky.scaleY = hei / sky.tile.height;
        sky.blendMode = h2d.BlendMode.None;
        sky.x = -wid * centerX;
        sky.y = -hei * centerY;
        var p1: ParallaxBatch = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        (cast p1.addShader(new LScatContrib(0.25)) : LScatContrib);
        {
            var nlayers: Int = 3;
            var onSkyCloudAdd: (({ var py: Float; }, Int) -> Void) = (this_, e) -> {
            var n: Int;
            var this_Py: Float = this_.py;
            var rng: Rand = this.rng;
            var lmapBounds2: Float = this.horizonY * 0.1 / nlayers;
            var flag: Null<Bool> = true;
            if (flag == null) {
                flag = false;
            }
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            var vwid: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * lmapBounds2;
            if (cast(flag, Bool)) {
                var seed2: Float = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed2;
                n = ((Std.int(seed2) & 1073741823) : Int) % 2 * 2 - 1;
            } else {
                n = 1;
            }
            this_.py = this_Py + vwid * n;
            return;
        };
            var value: Float = this.horizonY * 0.33 / (nlayers + 1);
            var l: ParallaxLayer;
            for (i in 0...nlayers) {
                var rpScroll = -0.19999999999999996 * (i / (nlayers - 1)) + 0.6;
                var scrollY = -0.1499999999999999 * (i / (nlayers - 1)) + 0.95;
                var l = p1.createLayer(i, rpScroll, scrollY);
                var rpThis = this;
                var levelSlib = this.level.slib;
                var tiles2: Array<h2d.Tile> = [];
                for (item in (levelSlib.groups.get("bg/cloudBg") : LibGroup).anim) {
                    tiles2.push(rpThis.level.slib.getTile("bg/cloudBg", item, 0.0, 1.0, null));
                }
                l.hfill(tiles2, this.horizonY - value * (i + 1), null, null, null, this.rng.random, onSkyCloudAdd);
            }
        }
        var p2: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.75, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        (cast p2.addShader(new Reflected(this.level.scroller.reflectFarY)) : Reflected);
        super.applyLayerConf(p2, "BackgroundFar");
        var rpThis = this;
        var levelSlib2: SpriteLib = this.level.slib;
        var tiles3: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item2 in (levelSlib2.groups.get("bg/bgB") : LibGroup).anim) {
            tiles3.push(rpThis.level.slib.getTile("bg/bgB", item2, 0.0, 1.0, null));
        }
        p2.hfill(tiles3, this.reflectY, null, null, 1.0, this.rng.random, null);
        var tfog: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        tfog.set_wrap(h3d.mat.Data.Wrap.Repeat);
        var cloudShader: Foggy = new Foggy(tfog);
        cloudShader.speed = 0.033;
        cloudShader.contrib = 0.75;
        cloudShader.mode = 2;
        cloudShader.alpha = 0.5;
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.8, 1.0);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color: h3d.Vector = p2.color;
        var cloudColor2: h3d.Vector = this.cloudColor;
        p2Color.x = cloudColor2.x;
        p2Color.y = cloudColor2.y;
        p2Color.z = cloudColor2.z;
        p2Color.w = cloudColor2.w;
        (cast p2.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p2);
        var rpThis = this;
        var levelSlib3: SpriteLib = this.level.slib;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item3 in (levelSlib3.groups.get("bg/fog") : LibGroup).anim) {
            tiles.push(rpThis.level.slib.getTile("bg/fog", item3, 0.0, 1.0, null));
        }
        p2.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.85, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        (cast p2.addShader(new Reflected(this.level.scroller.reflectFarY)) : Reflected);
        (cast p2.addShader(this.glowShader) : GlowKey);
        super.applyLayerConf(p2, "BackgroundNear");
        var rpThis = this;
        var levelSlib4: SpriteLib = this.level.slib;
        var tiles4: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item4 in (levelSlib4.groups.get("bg/bgA") : LibGroup).anim) {
            tiles4.push(rpThis.level.slib.getTile("bg/bgA", item4, 0.0, 1.0, null));
        }
        p2.hfill(tiles4, this.reflectY, null, null, 1.0, this.rng.random, null);
        var p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.9, 1.0);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color2: h3d.Vector = p2.color;
        var cloudColor3: h3d.Vector = this.cloudColor;
        p2Color2.x = cloudColor3.x;
        p2Color2.y = cloudColor3.y;
        p2Color2.z = cloudColor3.z;
        p2Color2.w = cloudColor3.w;
        (cast p2.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p2);
        var rpThis = this;
        var levelSlib5: SpriteLib = this.level.slib;
        var tiles = ([] : Array<h2d.Tile>);
        for (item5 in (levelSlib5.groups.get("bg/fog") : LibGroup).anim) {
            tiles.push(rpThis.level.slib.getTile("bg/fog", item5, 0.0, 0.5, null));
        }
        p2.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        var p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e: h2d.Bitmap = new h2d.Bitmap(this.level.slib.getTile("bg/linearGradientAlpha", 0), p);
        e.y = -1.0;
        var vwid2: Float = p.vwid;
        var pBounds3: h2d.col.Bounds = p.bounds;
        e.scaleX = ((pBounds3.xMax - pBounds3.xMin - vwid2) * p.scrollX + vwid2) / e.tile.width;
        var vwid2 = p.vhei;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e.scaleY = ((pBounds4.yMax - pBounds4.yMin - vwid2) * p.scrollY + vwid2) / e.tile.height;
        e.scaleY *= 0.38;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.0196078431372549;
        eColor.y = 0.11764705882352941;
        eColor.z = 0.11764705882352941;
        eColor.w = 1.0;
        e.alpha = 0.7;
        var p1 = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        p1.blendMode = h2d.BlendMode.None;
        var rpThis = this;
        var levelSlib6: SpriteLib = this.level.slib;
        var tiles = ([] : Array<h2d.Tile>);
        for (item6 in (levelSlib6.groups.get("floorTileParalax") : LibGroup).anim) {
            tiles.push(rpThis.level.slib.getTile("floorTileParalax", item6, 0.0, 0.5, null));
        }
        var l = p1.createLayer(0, 0.95, 1.0);
        super.applyLayerConf(p1, "MainBackWalls");
        l.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        var waterBounds: h2d.col.Bounds = this.waterBounds;
        if (!(waterBounds.xMax <= waterBounds.xMin) && !(waterBounds.yMax <= waterBounds.yMin)) {
            this.addWater();
        }
    }

    public function renderForeground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var self: StiltVillage = this;
        var levelSlib: SpriteLib = this.level.slib;
        var tiles: Array<h2d.Tile> = [];
        for (item in (levelSlib.groups.get("waterRock") : LibGroup).anim) {
            tiles.push(self.level.slib.getTile("waterRock", item, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = tiles;
        var self2: StiltVillage = this;
        var levelSlib2: SpriteLib = this.level.slib;
        var tiles2: Array<h2d.Tile> = [];
        for (item2 in (levelSlib2.groups.get("boat") : LibGroup).anim) {
            tiles2.push(self2.level.slib.getTile("boat", item2, 0.0, 1.0, null));
        }
        var rocksAndBoats: Array<h2d.Tile> = cast rocks.concat(tiles2);
        var nlayers: Int = 3;
        for (i in 0...nlayers) {
            var y: Float = this.reflectY + (i + 1) * 24;
            var p: ParallaxBatch = super.createParallaxBatch(t, Const.DP_FOREGROUND);
            (cast p.addShader(new Reflected(y)) : Reflected);
            p.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(p, "MainFrontWalls");
            var sx: Float = 1.0 + i * 0.1;
            var onAdd: ((ParallaxElement, Int) -> Void) = (e, j) -> {};
            var l: ParallaxLayer = p.createLayer(0, sx, 1.0);
            l.hfill(i > 0 ? rocksAndBoats : rocks, y + 3.0, null, null, 0.1 * (nlayers - i) / (nlayers - 1), this.rng.random, onAdd);
        }
    }

    public override function reloadRenderConf(): Void {
        super.reloadRenderConf();
        if (this.cloudGroups != null) {
            for (cb in this.cloudGroups) {
                var cbColor: h3d.Vector;
                cbColor = cb.color;
                var cloudColor: h3d.Vector;
                cloudColor = this.cloudColor;
                cbColor.x = cloudColor.x;
                cbColor.y = cloudColor.y;
                cbColor.z = cloudColor.z;
                cbColor.w = cloudColor.w;
            }
        }
    }
}
