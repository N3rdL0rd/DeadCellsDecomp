// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoPlatform;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.BiomeDisp;
import libs.heaps.Emitter;
import libs.Rand;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import light.Scatterer;
import light.TopFx;
import light.Water;
import shader.Foggy;
import shader.GlowKey;
import shader.LScatContrib;
import shader.Reflected;
import shader.SSReflection;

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
        var var8: Bool = true;
        for (var14 in levelMap.rooms) {
            for (var18 in (cast var14.markers : Array<Marker>)) {
                if (var18.kind == "CustomDeco" && var18.customId == "floor") {
                    var var52: Int;
                    var52 = var14.x + var18.cx;
                    var var54: Int;
                    var54 = var14.y + var18.cy;
                    if (var8 || var52 < bounds.xMin) {
                        bounds.xMin = var52;
                    }
                    if (var8 || var54 < bounds.yMin) {
                        bounds.yMin = var54;
                    }
                    if (var8 || bounds.xMax < var52 + var18.width) {
                        bounds.xMax = var52 + var18.width;
                    }
                    if (var8 || bounds.yMax < var54 + var18.height) {
                        bounds.yMax = var54 + var18.height;
                    }
                    var8 = false;
                }
            }
        }
        this.floorBounds = bounds;
        var levelMap2: LevelMap = this.level.map;
        var bounds2: h2d.col.Bounds = new h2d.col.Bounds();
        var var73: Bool = true;
        for (var78 in levelMap2.rooms) {
            for (var85 in (cast var78.markers : Array<Marker>)) {
                if (var85.kind == "ReflectWater") {
                    var var92: Int;
                    var92 = var78.x + var85.cx;
                    var var95: Int;
                    var95 = var78.y + var85.cy;
                    if (var73 || var92 < bounds2.xMin) {
                        bounds2.xMin = var92;
                    }
                    if (var73 || var95 < bounds2.yMin) {
                        bounds2.yMin = var95;
                    }
                    if (var73 || bounds2.xMax < var92 + var85.width) {
                        bounds2.xMax = var92 + var85.width;
                    }
                    if (var73 || bounds2.yMax < var95 + var85.height) {
                        bounds2.yMax = var95 + var85.height;
                    }
                    var73 = false;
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
        var var148: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var148[0] = cast { inner: 16751616, outer: 8868608 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var148);
        this.glowShader = new GlowKey(colorsData);
        this.groupBackWallProps.addShader(this.glowShader);
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
        this.renderForeground();
    }

    public function addWater(): Void {
        var w: Water = new Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        w.shader.normal__ = t;
        var wShader: SSReflection = w.shader;
        wShader.constModified = true;
        wShader.applyNoiseOnOriginalColor__ = true;
        var tile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/stiltVillageWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        tile.setSize(Math.ceil(lmapBounds.xMax - lmapBounds.xMin), tile.height);
        var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
        g.posChanged = true;
        g.x = 0.0;
        g.posChanged = true;
        g.y = this.reflectY;
        g.posChanged = true;
        g.scaleY = (this.frontY - this.reflectY) / tile.height;
        g.set_tileWrap(true);
        g.blendMode = h2d.BlendMode.None;
        (cast g.addShader(w.shader) : SSReflection);
        this.level.scroller.hasReflectBg = false;
        this.level.scroller.reflectFarY = this.reflectY;
        this.level.scroller.reflectedDefaultY = this.reflectY;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.addChildAt(w, Const.DP_FOREGROUND_BG);
        var levelFx: Fx = this.level.fx;
        var e: Emitter = new Emitter("waterWave", 60);
        if (null != null) {
            e.x = cast(null, Float);
        }
        if (null != null) {
            e.y = cast(null, Float);
        }
        if (null != null) {
            e.tickS = cast(null, Float);
        }
        e.padding = 100;
        levelFx.emitters.push(e);
        e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var var32: Null<Float> = lmapBounds2.xMax - lmapBounds2.xMin;
        var var37: Null<Float> = this.frontY - this.reflectY;
        e.x = 0.0;
        e.y = this.reflectY;
        if (var32 != null) {
            e.wid = cast(var32, Float);
        }
        if (var37 != null) {
            e.hei = cast(var37, Float);
        }
        if (var37 == null && var32 != null) {
            e.hei = cast(var32, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 15) {
            i++;
            var var6: StiltVillage = this;
            var level2: pr.Level = var6.level;
            var levelViewport: Viewport = var6.level.viewport;
            var wid2: Int = levelViewport.wid;
            var var23: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var var24: StiltVillage = this;
            var level3: pr.Level = var24.level;
            var levelViewport2: Viewport = var24.level.viewport;
            var realX2: Float = levelViewport2.realX;
            var wid3: Int = levelViewport2.wid;
            var wid4: Float = levelViewport2.wid;
            var levelFx2: Float = Math.random() * (realX2 + wid4 * 0.5 + 100.0 - var23);
            var x: Float = var23 + levelFx2;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var var38: Emitter = e;
            var hei2: Float = var38.hei;
            var var39: Float = y3 + var38.hei;
            var var42: Float = Math.random() * (var39 - 1.0 - y2);
            var y: Float = y2 + var42;
            var var43: Emitter = e;
            var y4: Float = var43.y;
            var var45: Float = y - var43.y;
            var wShader: Emitter = e;
            var hei3: Float = wShader.hei;
            var z: Float = var45 / wShader.hei;
            var var48: StiltVillage = this;
            var level4: pr.Level = var48.level;
            var48.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
        return;
    };
        var levelFx2: Fx = this.level.fx;
        var e1: Emitter = new Emitter("waterHalo", 60);
        if (null != null) {
            e1.x = cast(null, Float);
        }
        if (null != null) {
            e1.y = cast(null, Float);
        }
        if (null != null) {
            e1.tickS = cast(null, Float);
        }
        e1.padding = 100;
        levelFx2.emitters.push(e1);
        e1.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx2.viewport;
        var x2: Float = e1.x;
        var y2: Float = e1.y;
        var padding2: Int = e1.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e1.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e1.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var var42: Null<Float> = lmapBounds3.xMax - lmapBounds3.xMin;
        var var43: Null<Float> = this.frontY - this.reflectY;
        e1.x = 0.0;
        e1.y = this.reflectY;
        if (var42 != null) {
            e1.wid = cast(var42, Float);
        }
        if (var43 != null) {
            e1.hei = cast(var43, Float);
        }
        if (var43 == null && var42 != null) {
            e1.hei = cast(var42, Float);
        }
        e1.tickS = 0.25;
        e1.onUpdate = () -> {
        var levelViewport: Viewport = this.level.viewport;
        var var22: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
        var levelViewport2: Viewport = this.level.viewport;
        var var31: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
        var x: Float = var22 + Math.random() * (var31 - var22);
        var y2: Float = e1.y;
        var var38: Float = e1.y + e1.hei;
        var y: Float = y2 + Math.random() * (var38 - 1.0 - y2);
        var z: Float = (y - e1.y) / e1.hei;
        this.level.fx.waterHalo(this.sbWaterFx, x, y, z, null);
        return;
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
        var t: h2d.Tile;
        var levelFx: Fx;
        var e: Emitter;
        var emitters2: Array<Emitter>;
        var tWidth: Int;
        var n: Int;
        var i: Int;
        var xmin: Int;
        var xmax: Int;
        var ymin: Int;
        var ymax: Int;
        var lmap2: LevelMap;
        var wid3: Int;
        var var61: Int;
        var decoGrid2: Array<Int>;
        var lmap3: LevelMap;
        var wid4: Int;
        var var168: Int;
        var decoGrid3: Array<Int>;
        super.decorateLevel();
        this.decorateSides();
        this.decorateInvisibleCollRoofs();
        var cy: Int = Std.int(this.floorBounds.yMin);
        var floorBounds2: h2d.col.Bounds = this.floorBounds;
        var var8: Int = Math.ceil((floorBounds2.xMax - floorBounds2.xMin) / 6.0);
        for (x in 0...var8) {
            cx = Std.int(this.floorBounds.xMin + x * 6);
            t = super.addTile(this.groupGameplayProps, "floorTile", cx, cy, cast 0, 0.5, cast 0, 0.5, null, null, null, null, null, null);
            levelFx = this.level.fx;
            e = new Emitter("waterPool", 60);
            if (null != null) {
                e.x = cast(null, Float);
            }
            if (null != null) {
                e.y = cast(null, Float);
            }
            if (null != null) {
                e.tickS = cast(null, Float);
            }
            e.padding = 100;
            emitters2 = cast levelFx.emitters;
            levelFx.emitters.push(e);
            e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
            e.x = (cx - 1.5) * 24.0;
            e.y = (this.floorBounds.yMin + 2.0) * 24.0 + 2.0;
            e.setSize(72.0, 5.0);
            e.tickS = 0.25;
            tWidth = t.width;
            e.wid = t.width;
            e.onUpdate = () -> this.level.fx.waterShore(this.sbWaterFx, e);
        }
        var list: Array<DecoPlatform> = this.lmap.listDecoPlatforms(5, 520, 133122);
        list = cast list.concat(this.lmap.listDecoPlatforms(5, 8200, 133122));
        for (p in list) {
            if ((p.cy + 3) * 24 < this.horizonY) {
                continue;
            }
            n = Math.floor(p.wid / 5.0);
            cx = p.cx + Math.floor((p.wid - n * 5) / 2.0);
            i = 0;
            while (i < n) {
                i++;
                xmin = cx;
                xmax = cx + 5;
                ymin = p.cy - 4;
                ymax = p.cy + 1;
                if (cx >= 0 && ymin >= 0 && xmax < this.lmap.wid && ymax < this.lmap.hei) {
                    super.addTile(this.groupBackWallProps, "archeSmall", cx, p.cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    for (ty in ymin...ymax) {
                        for (tx in cx...xmax) {
                            lmap2 = this.lmap;
                            wid3 = lmap2.wid;
                            var61 = tx + ty * lmap2.wid;
                            decoGrid2 = lmap2.decoGrid;
                            decoGrid2[var61] = decoGrid2[var61] | 262144;
                            lmap3 = this.lmap;
                            wid4 = lmap3.wid;
                            var168 = tx + ty * lmap3.wid;
                            decoGrid3 = lmap3.decoGrid;
                            decoGrid3[var168] = decoGrid3[var168] | 16;
                        }
                    }
                    cx += 5;
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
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
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var75: Float;
                    var75 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var75;
                    idoor = (((Std.int(var75) & 1073741823) : Int) % 2 * 2 - 1 > 0 ? 0 : nslices - 1);
                } else {
                    var rng3: Rand;
                    rng3 = this.rng;
                    var var92: Float;
                    var92 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var92;
                    idoor = (((Std.int(var92) & 1073741823) : Int) % 10007 / 10007.0 < 0.4 ? -1 : 0);
                }
                var dx: Float;
                dx = (z.xmax - z.xmin) * 24 / (nslices + 1);
                var hw: Int;
                hw = (sliceWid >> 1) * 24;
                ymin = z.ymax - sliceHei;
                ymax = z.ymax + 1;
                for (i in 0...nslices) {
                    var px: Int;
                    px = Std.int(z.xmin * 24 + dx * (i + 1));
                    if (i == idoor) {
                        var var130: Int;
                        var var131: Int;
                        if (nslices == 1) {
                            var rng4: Rand;
                            rng4 = this.rng;
                            var var16: Float;
                            var16 = rng4.seed;
                            var16 = rng4.seed * 16807.0;
                            var16 %= 2147483647.0;
                            rng4.seed = var16;
                            var130 = (((Std.int(var16) & 1073741823) : Int) % 2 * 2 - 1 > 0 ? -1 : 1);
                            var131 = var130;
                        } else {
                            var130 = (idoor == 0 ? -1 : 1);
                            var131 = var130;
                        }
                        var tileRandom: h2d.Tile;
                        tileRandom = this.level.slib.getTileRandom("smallDoor", 0.5 + 0.25 * var130, 1.0, this.rng.random, null);
                        super.addPixelTile(this.groupBackWallProps, tileRandom, px, py, 262144, null, null, null, null, null);
                        var var30: Float;
                        var30 = px + var131 * 24;
                        var var37: Float;
                        var37 = py;
                        var37 -= 60.0;
                        super.addLantern(var30, var37);
                    } else {
                        var tileRandom2: h2d.Tile;
                        tileRandom2 = this.level.slib.getTileRandom("windowLight", 0.5, 1.33, this.rng.random, null);
                        super.addPixelTile(this.groupBackWallProps, tileRandom2, px, py, 262144, null, null, null, null, null);
                        super.addDecoLight(px, py - 60.0, "StiltWindow");
                    }
                }
            } else {
                if (z.xmax - z.xmin > 2) {
                    var var173: Float;
                    var173 = (z.xmax + z.xmin) * 0.5 * 24.0;
                    var rng5: Rand;
                    rng5 = this.rng;
                    var var180: Float;
                    var180 = (z.xmax - z.xmin) * 0.33;
                    var var182: Null<Bool>;
                    var182 = true;
                    if (var182 == null) {
                        var182 = false;
                    }
                    var var188: Float;
                    var188 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var188;
                    var var197: Float;
                    var197 = ((Std.int(var188) & 1073741823) : Int) % 10007 / 10007.0 * var180;
                    var var211: Int;
                    if (cast(var182, Bool)) {
                        var var202: Float;
                        var202 = (rng5.seed * 16807.0) % 2147483647.0;
                        rng5.seed = var202;
                        var211 = ((Std.int(var202) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var211 = 1;
                    }
                    super.addCandle(Std.int(var173 + var197 * var211), py);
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
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var28: Int;
                if (tx >= 0 && tx < lmap2.wid && ty >= 0 && ty < lmap2.hei) {
                    var28 = lmap2.decoGrid[tx + ty * lmap2.wid];
                } else {
                    var28 = 0;
                }
                if (var28 & 16712 != 0) {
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
            var var16: Float;
            var16 = Math.cos(this.ftime * b.r + b.s);
            b.e.scaleX = 1.0 + 0.12 * var16;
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
        p.posChanged = true;
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * centerX;
        p.posChanged = true;
        p.y = (lmapBounds3.yMax - lmapBounds3.yMin) * centerY;
        var scat: Scatterer = new Scatterer(p);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/sky", 0, cast 0, cast 0, null), scat);
        var var34: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        var wid: Float = (pBounds.xMax - pBounds.xMin - var34) * p.scrollX + var34;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        var hei: Float = (pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei;
        sky.posChanged = true;
        sky.scaleX = wid / sky.tile.width;
        sky.posChanged = true;
        sky.scaleY = hei / sky.tile.height;
        sky.blendMode = h2d.BlendMode.None;
        sky.posChanged = true;
        sky.x = -wid * centerX;
        sky.posChanged = true;
        sky.y = -hei * centerY;
        var p1: ParallaxBatch = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        (cast p1.addShader(new LScatContrib(0.25)) : LScatContrib);
        var nlayers: Int = 3;
        var onSkyCloudAdd: (({ var py: Float; }, Int) -> Void) = (this_, e) -> {
        var var47: Int;
        var this_Py: Float = this_.py;
        var rng2: Rand = this.rng;
        var lmapBounds2: Float = this.horizonY * 0.1 / nlayers;
        var var11: Null<Bool> = true;
        if (var11 == null) {
            var11 = false;
        }
        var var27: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var27;
        var var34: Float = ((Std.int(var27) & 1073741823) : Int) % 10007 / 10007.0 * lmapBounds2;
        if (cast(var11, Bool)) {
            var var39: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var39;
            var47 = ((Std.int(var39) & 1073741823) : Int) % 2 * 2 - 1;
        } else {
            var47 = 1;
        }
        this_.py = this_Py + var34 * var47;
        return;
    };
        var var15: Float = this.horizonY * 0.33 / (nlayers + 1);
        var l: ParallaxLayer;
        for (i in 0...nlayers) {
            var34 = i;
            var34 /= nlayers - 1;
            var var20: Float;
            var20 = -0.19999999999999996 * var34;
            var20 += 0.6;
            var var35: Float;
            var35 = i;
            var var50: Int;
            var50 = 1;
            var35 /= nlayers - 1;
            var34 = -0.1499999999999999 * var35;
            scrollY = var34 + 0.95;
            l = p1.createLayer(i, var20, scrollY);
            var levelSlib: SpriteLib;
            levelSlib = this.level.slib;
            var var112: Array<h2d.Tile>;
            var112 = ([] : Array<h2d.Tile>);
            var groups2: haxe.ds.StringMap<LibGroup>;
            groups2 = levelSlib.groups;
            var get2: Dynamic;
            get2 = levelSlib.groups.get("bg/cloudBg");
            var var56: LibGroup;
            var56 = get2;
            for (var50 in var56.anim) {
                var112.push(this.level.slib.getTile("bg/cloudBg", var50, 0.0, 1.0, null));
            }
            var var37: Float;
            var37 = this.horizonY;
            var37 = this.horizonY - var15 * (i + 1);
            var rngRandom: ((Int) -> Int);
            rngRandom = this.rng.random;
            var var62: ((ParallaxElement, Int) -> Void);
            var62 = onSkyCloudAdd;
            l.hfill(var112, var37, null, null, null, rngRandom, var62);
        }
        var p2: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.75, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        (cast p2.addShader(new Reflected(this.level.scroller.reflectFarY)) : Reflected);
        super.applyLayerConf(p2, "BackgroundFar");
        var levelSlib2: SpriteLib = this.level.slib;
        var var138: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var144 in (levelSlib2.groups.get("bg/bgB") : LibGroup).anim) {
            var138.push(this.level.slib.getTile("bg/bgB", var144, 0.0, 1.0, null));
        }
        p2.hfill(var138, this.reflectY, null, null, 1.0, this.rng.random, null);
        var tfog: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tfog.set_wrap(h3d.mat.Wrap.Repeat);
        var cloudShader: Foggy = new Foggy(tfog);
        cloudShader.speed__ = 0.033;
        cloudShader.contrib__ = 0.75;
        cloudShader.constModified = true;
        cloudShader.mode__ = 2;
        cloudShader.alpha__ = 0.5;
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.8, 1.0);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color: h3d.Vector = p2.color;
        var cloudColor2: h3d.Vector = this.cloudColor;
        p2Color.x = cloudColor2.x;
        p2Color.y = cloudColor2.y;
        p2Color.z = cloudColor2.z;
        p2Color.w = cloudColor2.w;
        (cast p2.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p2);
        var levelSlib3: SpriteLib = this.level.slib;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var7: Int = 0;
        var anim2: Array<Int> = (levelSlib3.groups.get("bg/fog") : LibGroup).anim;
        while (var7 < anim2.length) {
            var length2: Int = anim2.length;
            var var179: Int;
            if ((var7 : UInt) >= (length2 : UInt)) {
                var179 = 0;
            } else {
                var179 = anim2[var7];
            }
            var7++;
            tiles.push(this.level.slib.getTile("bg/fog", var179, 0.0, 1.0, null));
        }
        p2.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.85, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        (cast p2.addShader(new Reflected(this.level.scroller.reflectFarY)) : Reflected);
        (cast p2.addShader(this.glowShader) : GlowKey);
        super.applyLayerConf(p2, "BackgroundNear");
        var levelSlib4: SpriteLib = this.level.slib;
        var var215: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var221 in (levelSlib4.groups.get("bg/bgA") : LibGroup).anim) {
            var215.push(this.level.slib.getTile("bg/bgA", var221, 0.0, 1.0, null));
        }
        p2.hfill(var215, this.reflectY, null, null, 1.0, this.rng.random, null);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.9, 1.0);
        p2.blendMode = h2d.BlendMode.Add;
        var p2Color2: h3d.Vector = p2.color;
        var cloudColor3: h3d.Vector = this.cloudColor;
        p2Color2.x = cloudColor3.x;
        p2Color2.y = cloudColor3.y;
        p2Color2.z = cloudColor3.z;
        p2Color2.w = cloudColor3.w;
        (cast p2.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p2);
        var levelSlib5: SpriteLib = this.level.slib;
        tiles = ([] : Array<h2d.Tile>);
        for (var257 in (levelSlib5.groups.get("bg/fog") : LibGroup).anim) {
            tiles.push(this.level.slib.getTile("bg/fog", var257, 0.0, 0.5, null));
        }
        p2.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e: h2d.Bitmap = new h2d.Bitmap(this.level.slib.getTile("bg/linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode)), p);
        e.posChanged = true;
        e.y = -1.0;
        var var81: Float = p.vwid;
        var pBounds3: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleX = ((pBounds3.xMax - pBounds3.xMin - var81) * p.scrollX + var81) / e.tile.width;
        var81 = p.vhei;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleY = ((pBounds4.yMax - pBounds4.yMin - var81) * p.scrollY + var81) / e.tile.height;
        e.posChanged = true;
        e.scaleY *= 0.38;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.0196078431372549;
        eColor.y = 0.11764705882352941;
        eColor.z = 0.11764705882352941;
        eColor.w = 1.0;
        e.alpha = 0.7;
        p1 = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        p1.blendMode = h2d.BlendMode.None;
        var levelSlib6: SpriteLib = this.level.slib;
        tiles = ([] : Array<h2d.Tile>);
        for (var84 in (levelSlib6.groups.get("floorTileParalax") : LibGroup).anim) {
            tiles.push(this.level.slib.getTile("floorTileParalax", var84, 0.0, 0.5, null));
        }
        l = p1.createLayer(0, 0.95, 1.0);
        super.applyLayerConf(p1, "MainBackWalls");
        l.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        var waterBounds2: h2d.col.Bounds = this.waterBounds;
        if (!(waterBounds2.xMin >= waterBounds2.xMax) && !(waterBounds2.yMin >= waterBounds2.yMax)) {
            this.addWater();
        }
    }

    public function renderForeground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var levelSlib: SpriteLib = this.level.slib;
        var var64: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var68 in (levelSlib.groups.get("waterRock") : LibGroup).anim) {
            var64.push(this.level.slib.getTile("waterRock", var68, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = var64;
        var levelSlib2: SpriteLib = this.level.slib;
        var var29: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var82 in (levelSlib2.groups.get("boat") : LibGroup).anim) {
            var29.push(this.level.slib.getTile("boat", var82, 0.0, 1.0, null));
        }
        var rocksAndBoats: Array<h2d.Tile> = cast rocks.concat(var29);
        var nlayers: Int = 3;
        for (i in 0...nlayers) {
            var y: Float;
            y = this.reflectY + (i + 1) * 24;
            var p: ParallaxBatch;
            p = super.createParallaxBatch(t, Const.DP_FOREGROUND);
            (cast p.addShader(new Reflected(y)) : Reflected);
            p.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(p, "MainFrontWalls");
            var sx: Float;
            sx = 1.0 + i * 0.1;
            var onAdd: ((ParallaxElement, Int) -> Void);
            onAdd = __anon_33326;
            var l: ParallaxLayer;
            l = p.createLayer(0, sx, 1.0);
            var var35: Array<h2d.Tile>;
            if (i > 0) {
                var35 = rocksAndBoats;
            } else {
                var35 = rocks;
            }
            l.hfill(var35, y + 3.0, null, null, 0.1 * (nlayers - i) / (nlayers - 1), this.rng.random, onAdd);
        }
    }

    public override function reloadRenderConf(): Void {
        super.reloadRenderConf();
        if (this.cloudGroups != null) {
            for (cb in this.cloudGroups) {
                var cbColor: h3d.Vector;
                cbColor = cb.color;
                var cloudColor2: h3d.Vector;
                cloudColor2 = this.cloudColor;
                cbColor.x = cloudColor2.x;
                cbColor.y = cloudColor2.y;
                cbColor.z = cloudColor2.z;
                cbColor.w = cloudColor2.w;
            }
        }
    }

    public static function __anon_33326(e: ParallaxElement, i: Int): Void {
    }
}
