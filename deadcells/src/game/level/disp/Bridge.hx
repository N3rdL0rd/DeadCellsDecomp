// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoTransition;
import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.BiomeDisp;
import libs.heaps.Emitter;
import libs.Rand;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import light.Background;
import light.Scatterer;
import light.TopFx;
import light.Water;
import shader.LScatContrib;
import shader.ReflectIgnored;
import shader.Reflected;
import shader.SSReflection;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
class Bridge extends BiomeDisp {
    public var water: h2d.col.Bounds;
    public var horizonY: Float;
    public var mainY: Float;
    public var frontY: Float;
    public var boats: Array<{ var e: ParallaxElement; var r: Float; var s: Float; }>;
    public var moonGlow: HSprite;
    public var sbCaustics: HSpriteBatch;
    public var sbWaterFx: HSpriteBatch;
    public var gradientWater: h2d.Bitmap;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, null);
        var levelMap: LevelMap = this.level.map;
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        var var8: Bool = true;
        for (var13 in levelMap.rooms) {
            for (var17 in (cast var13.markers : Array<Marker>)) {
                if (var17.kind == "ReflectWater") {
                    var var45: Int;
                    var45 = var13.x + var17.cx;
                    var var47: Int;
                    var47 = var13.y + var17.cy;
                    if (var8 || var45 < bounds.xMin) {
                        bounds.xMin = var45;
                    }
                    if (var8 || var47 < bounds.yMin) {
                        bounds.yMin = var47;
                    }
                    if (var8 || bounds.xMax < var45 + var17.width) {
                        bounds.xMax = var45 + var17.width;
                    }
                    if (var8 || bounds.yMax < var47 + var17.height) {
                        bounds.yMax = var47 + var17.height;
                    }
                    var8 = false;
                }
            }
        }
        this.water = bounds;
        this.horizonY = this.water.yMin * 24.0;
        this.mainY = this.horizonY + 24.0;
        this.frontY = this.water.yMax * 24.0;
        this.boats = ([] : Array<{ var e: ParallaxElement; var r: Float; var s: Float; }>);
        var s: TopFx = new TopFx(null);
        this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbWaterFx = new HSpriteBatch(assetsFx.pages[0], s);
        this.sbWaterFx.hasRotationScale = true;
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbCaustics = new HSpriteBatch(levelSlib.pages[0], s);
        this.sbCaustics.blendMode = h2d.BlendMode.Add;
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        this.junkMode = JunkMode.None;
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
        this.renderFrontRocks();
    }

    public function addWater(): Void {
        var _capturedThis: level.disp.Bridge = this;
        var w: light.Water = new light.Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        w.shader.normal__ = t;
        var tile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/bridgeWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        tile.setSize(Math.ceil(lmapBounds.xMax - lmapBounds.xMin), tile.height);
        var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
        g.posChanged = true;
        g.x = 0.0;
        g.posChanged = true;
        g.y = this.horizonY;
        g.posChanged = true;
        g.scaleY = (this.frontY - this.horizonY) / tile.height;
        g.set_tileWrap(true);
        g.blendMode = h2d.BlendMode.None;
        (cast ((g : h2d.Drawable).addShader(w.shader)) : shader.SSReflection);
        this.level.scroller.hasReflectBg = true;
        this.level.scroller.reflectFarY = this.horizonY;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.reflectedDefaultY = this.mainY;
        this.level.scroller.addChildAt(w, Const.DP_BACKGROUND);
        var f: light.TopFx = new light.TopFx(null);
        this.level.scroller.addChildAt(f, Const.DP_BACKGROUND);
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 1.0);
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.5;
        p.posChanged = true;
        p.y = this.horizonY;
        f.addChild(p);
        this.gradientWater = new h2d.Bitmap(this.level.slib.getTile("gradientWater", 0, 0.5, 0.0), p);
        this.gradientWater.blendMode = h2d.BlendMode.Add;
        var levelFx: Fx = this.level.fx;
        var var90: Null<Float> = null;
        var var91: Null<Float> = null;
        var var39: Null<Float> = null;
        var e: libs.heaps.Emitter = new libs.heaps.Emitter("waterWave", 60);
        if (var90 != null) {
            e.x = cast(var90, Float);
        }
        if (var91 != null) {
            e.y = cast(var91, Float);
        }
        if (var39 != null) {
            e.tickS = cast(var39, Float);
        }
        e.padding = 100;
        levelFx.emitters.push(e);
        e.activeCond = () -> {
        var viewport2: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (!(x2 + wid2 < var25)) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var levelFx2: Float;
                    levelFx2 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    var hei2: Float;
                    hei2 = e.hei;
                    if (!(y2 + hei2 < levelFx2)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var var41: Null<Float> = lmapBounds3.xMax - lmapBounds3.xMin;
        var var48: Null<Float> = this.frontY - this.horizonY;
        e.x = 0.0;
        e.y = this.horizonY;
        if (var41 != null) {
            e.wid = cast(var41, Float);
        }
        if (var48 != null) {
            e.hei = cast(var48, Float);
        }
        if (var48 == null && var41 != null) {
            e.hei = cast(var41, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 8) {
            i++;
            var var6: level.disp.Bridge = this;
            var level2: pr.Level = var6.level;
            var levelViewport: Viewport = var6.level.viewport;
            var wid2: Int = levelViewport.wid;
            var var23: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var var24: level.disp.Bridge = this;
            var level3: pr.Level = var24.level;
            var levelViewport2: Viewport = var24.level.viewport;
            var realX2: Float = levelViewport2.realX;
            var wid3: Int = levelViewport2.wid;
            var wid4: Float = levelViewport2.wid;
            var var34: Float = Math.random() * (realX2 + wid4 * 0.5 + 100.0 - var23);
            var x: Float = var23 + var34;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var levelFx: libs.heaps.Emitter = e;
            var hei2: Float = levelFx.hei;
            var var39: Float = y3 + levelFx.hei;
            var var42: Float = Math.random() * (var39 - 1.0 - y2);
            var y: Float = y2 + var42;
            var var43: libs.heaps.Emitter = e;
            var y4: Float = var43.y;
            var var45: Float = y - var43.y;
            var var46: libs.heaps.Emitter = e;
            var hei3: Float = var46.hei;
            var z: Float = var45 / var46.hei;
            var var48: level.disp.Bridge = this;
            var level4: pr.Level = var48.level;
            var48.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
    };
        var levelFx2: Fx = this.level.fx;
        var var112: Null<Float> = null;
        var var113: Null<Float> = null;
        var var50: Null<Float> = null;
        var e1: libs.heaps.Emitter = new libs.heaps.Emitter("waterHalo", 60);
        if (var112 != null) {
            e1.x = cast(var112, Float);
        }
        if (var113 != null) {
            e1.y = cast(var113, Float);
        }
        if (var50 != null) {
            e1.tickS = cast(var50, Float);
        }
        e1.padding = 100;
        levelFx2.emitters.push(e1);
        e1.activeCond = () -> {
        var viewport2: Viewport = levelFx2.viewport;
        var x2: Float = e1.x;
        var y2: Float = e1.y;
        var padding2: Int = e1.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e1.wid;
            if (!(x2 + wid2 < var25)) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var var44_: Float;
                    var44_ = viewport2.y - (viewport2.hei >> 1) - padding2;
                    var hei2: Float;
                    hei2 = e1.hei;
                    if (!(y2 + hei2 < var44_)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        var var53: Null<Float> = lmapBounds4.xMax - lmapBounds4.xMin;
        var var54: Null<Float> = this.frontY - this.horizonY;
        e1.x = 0.0;
        e1.y = this.horizonY;
        if (var53 != null) {
            e1.wid = cast(var53, Float);
        }
        if (var54 != null) {
            e1.hei = cast(var54, Float);
        }
        if (var54 == null && var53 != null) {
            e1.hei = cast(var53, Float);
        }
        e1.tickS = 0.25;
        e1.onUpdate = () -> {
        var levelViewport: Viewport = _capturedThis.level.viewport;
        var var22: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
        var levelViewport2: Viewport = _capturedThis.level.viewport;
        var var31: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
        var x: Float = var22 + Math.random() * (var31 - var22);
        var y2: Float = e1.y;
        var levelFx: Float = e1.y + e1.hei;
        var y: Float = y2 + Math.random() * (levelFx - 1.0 - y2);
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
        super.decorateLevel();
        var var37: Int;
        var cx: Int;
        for (pf in this.lmap.listDecoPlatforms(15, 8192, 10)) {
            var count: Int;
            count = Std.int(pf.wid / 3.0);
            if (count >= 2) {
                super.addTile(this.groupBackWalls, "bridgeRampL", pf.cx, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                var var94: Int;
                var94 = count - 1;
                for (x in 1...var94) {
                    super.addTile(this.groupBackWalls, "bridgeRamp", pf.cx + x * 3, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
                }
                super.addTile(this.groupBackWalls, "bridgeRampR", pf.cx + (count - 1) * 3, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
            }
            var var147: Int;
            var147 = Math.round((pf.wid - 10) / 10.0);
            for (x in 0...var147) {
                var rng2: Rand;
                rng2 = this.rng;
                var seed2: Float;
                seed2 = rng2.seed;
                var var152: Float;
                var152 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var152;
                var var154: Int;
                var154 = pf.cx + 8;
                var var36: Int;
                var36 = pf.cy;
                var36 = pf.cy + 1;
                var36 *= 24;
                var37 = Std.int(var152);
                var37 = var37 & 1073741823;
                var37 = var37 % 3;
                super.addCauldronBrasero((var154 + x * 10) * 24, var36, var37 > 0, null);
            }
        }
        var var160: Float = 1e+20;
        var var161: Float = 1e+20;
        var var162: Float = -1e+20;
        var var43: Float = -1e+20;
        var var44: Bool = true;
        for (var46 in this.level.map.rooms) {
            for (var48 in (cast var46.markers : Array<Marker>)) {
                if (var48.kind == "CustomDeco" && var48.customId == "bridge") {
                    var var181: Int;
                    var181 = var46.x + var48.cx;
                    var var184: Int;
                    var184 = var46.y + var48.cy;
                    if (var44 || var181 < var160) {
                        var160 = var181;
                    }
                    if (var44 || var184 < var161) {
                        var161 = var184;
                    }
                    if (var44 || var162 < var181 + var48.width) {
                        var162 = var181 + var48.width;
                    }
                    if (var44 || var43 < var184 + var48.height) {
                        var43 = var184 + var48.height;
                    }
                    var44 = false;
                }
            }
        }
        var cy: Int = Std.int(var161);
        var var202: Int = Math.ceil((var162 - var160) / 6.0);
        for (x in 0...var202) {
            cx = Std.int(var160 + x * 6);
            super.addTile(this.groupGameplayProps, "bridgeTile", cx, cy, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
            var var227: Float;
            var227 = (cx + 3) * 24;
            super.addDecoLight(var227, (var161 + 1.0) * 24.0, "BridgeArch");
            var levelFx: Fx;
            levelFx = this.level.fx;
            var e: Emitter;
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
            var emitters2: Array<Emitter>;
            emitters2 = cast levelFx.emitters;
            levelFx.emitters.push(e);
            var var59: (Void -> Bool);
            var59 = () -> {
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
            e.activeCond = var59;
            e.x = (cx - 1.5) * 24.0;
            e.y = (var161 + 3.0) * 24.0 + 2.0;
            e.setSize(72.0, 5.0);
            e.tickS = 0.25;
            var var61: (Void -> Void);
            var61 = () -> this.level.fx.waterShore(this.sbWaterFx, e);
            e.onUpdate = var61;
            var levelSlib: SpriteLib;
            levelSlib = this.level.slib;
            var sbCaustics2: HSpriteBatch;
            sbCaustics2 = this.sbCaustics;
            var tile2: h2d.Tile;
            tile2 = sbCaustics2.tile;
            var isDisposed2: Bool;
            isDisposed2 = sbCaustics2.tile.isDisposed();
            if (isDisposed2 && levelSlib.pages.length == 1) {
                sbCaustics2.tile.setTexture(levelSlib.pages[0].innerTex);
            }
            var caustic: HSpriteBE;
            caustic = new HSpriteBE(sbCaustics2, levelSlib, "fxCaustic", 0);
            var causticPivot: SpritePivot;
            causticPivot = caustic.pivot;
            causticPivot.centerFactorX = 0.0;
            causticPivot.centerFactorY = 0.0;
            causticPivot.usingFactor = true;
            causticPivot.isUndefined = false;
            caustic.updateTile();
            caustic.x = cx * 24;
            caustic.y = var161 * 24.0;
            if (caustic._animManager == null) {
                caustic._animManager = new AnimManager(caustic);
                if (caustic.batch != null) {
                    caustic.batch.hasUpdate = true;
                }
                if (caustic.onAnimManAlloc != null) {
                    caustic.onAnimManAlloc(caustic._animManager);
                }
            }
            var var277: AnimManager;
            var277 = caustic._animManager;
            var rng3: Rand;
            rng3 = this.rng;
            var seed3: Float;
            seed3 = rng3.seed;
            var var283: Float;
            var283 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var283;
            var37 = Std.int(var283);
            var37 = var37 & 1073741823;
            var37 = var37 % 10007;
            var var291: Float;
            var291 = 0.8 + var37 / 10007.0 * 0.19999999999999996;
            if (!var277.destroyed && var277.stack.length > 0) {
                var stack2: Array<AnimInstance>;
                stack2 = cast var277.stack;
                var37 = var277.stack.length;
                var37 = var277.stack.length - 1;
                stack2[var37].speed = var291;
            }
            if (caustic._animManager == null) {
                caustic._animManager = new AnimManager(caustic);
                if (caustic.batch != null) {
                    caustic.batch.hasUpdate = true;
                }
                if (caustic.onAnimManAlloc != null) {
                    caustic.onAnimManAlloc(caustic._animManager);
                }
            }
            var var309: AnimManager;
            var309 = caustic._animManager;
            var play2: AnimManager;
            play2 = caustic._animManager.play("fxCaustic", null, null);
            play2.loop(null);
            var levelSlib2: SpriteLib;
            levelSlib2 = this.level.slib;
            var sbCaustics3: HSpriteBatch;
            sbCaustics3 = this.sbCaustics;
            var var318: Null<Float>;
            var318 = 0.5;
            if (var318 == null) {
                var318 = 0.0;
            }
            var tile3: h2d.Tile;
            tile3 = sbCaustics3.tile;
            var isDisposed3: Bool;
            isDisposed3 = sbCaustics3.tile.isDisposed();
            if (isDisposed3 && levelSlib2.pages.length == 1) {
                sbCaustics3.tile.setTexture(levelSlib2.pages[0].innerTex);
            }
            caustic = new HSpriteBE(sbCaustics3, levelSlib2, "fxPillarCaustic", 0);
            var causticPivot2: SpritePivot;
            causticPivot2 = caustic.pivot;
            causticPivot2.centerFactorX = cast(var318, Float);
            causticPivot2.centerFactorY = 0.0;
            causticPivot2.usingFactor = true;
            causticPivot2.isUndefined = false;
            caustic.updateTile();
            caustic.x = cx * 24;
            caustic.y = var161 * 24.0;
            if (caustic._animManager == null) {
                caustic._animManager = new AnimManager(caustic);
                if (caustic.batch != null) {
                    caustic.batch.hasUpdate = true;
                }
                if (caustic.onAnimManAlloc != null) {
                    caustic.onAnimManAlloc(caustic._animManager);
                }
            }
            var var351: AnimManager;
            var351 = caustic._animManager;
            var rng4: Rand;
            rng4 = this.rng;
            var seed4: Float;
            seed4 = rng4.seed;
            var var357: Float;
            var357 = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var357;
            var var369: Float;
            var369 = 0.8 + ((Std.int(var357) & 1073741823) : Int) % 10007 / 10007.0 * 0.19999999999999996;
            if (!var351.destroyed && var351.stack.length > 0) {
                var351.stack[var351.stack.length - 1].speed = var369;
            }
            if (caustic._animManager == null) {
                caustic._animManager = new AnimManager(caustic);
                if (caustic.batch != null) {
                    caustic.batch.hasUpdate = true;
                }
                if (caustic.onAnimManAlloc != null) {
                    caustic.onAnimManAlloc(caustic._animManager);
                }
            }
            var var392: AnimManager;
            var392 = caustic._animManager;
            caustic._animManager.play("fxPillarCaustic", null, null).loop(null);
        }
    }

    public override function renderFloorStamps(): Void {
    }

    public override function renderFrontCorners(): Void {
    }

    public override function renderGroundSmoke(): Void {
    }

    public override function renderWaterPools(): Void {
    }

    public override function addCliffLights(): Void {
    }

    public override function getForcedWallTrWidth(): Int {
        return 1;
    }

    public override function listWallTransitions(): Array<DecoTransition> {
        var innerSel: Selector = new Selector(8, 262152, Compare.Equal, null, null);
        var outerSel: Selector = new Selector(0, 72, Compare.Equal, null, null);
        var borderSel: Selector = new Selector(0, 2368, Compare.NotEqual, null, null);
        var upInnerSel: Selector = new Selector(8, 262280, Compare.Equal, null, null);
        var upOuterSel: Selector = new Selector(0, 72, Compare.Equal, null, null);
        return this.lmap.listWallTransitions(innerSel, outerSel, borderSel, upInnerSel, upOuterSel);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        for (b in this.boats) {
            var var26: Float;
            var26 = Math.cos(this.ftime * b.r + b.s);
            b.e.scaleX = 1.0 + 0.12 * var26;
        }
        var vp: Viewport = this.level.viewport;
        var min: Int = this.level.map.viewportRect.xMin * 24 + 100;
        var max: Int = this.level.map.viewportRect.xMax * 24 - 200;
        if (min < vp.realX - vp.wid * 0.5 && vp.realX + vp.wid * 0.5 < max) {
            this.moonGlow.alpha = 1.0;
        } else {
            if (vp.realX + vp.wid * 0.5 >= max) {
                var var73: Float;
                var73 = 1.0 - (vp.realX + vp.wid * 0.5 - max) / 100.0;
                this.moonGlow.alpha = 0.1 + 0.9 * (var73 < 0.0 ? 0.0 : (var73 > 1.0 ? 1.0 : var73));
            } else {
                var var95: Float;
                var95 = (vp.realX - vp.wid * 0.5 - this.level.map.viewportRect.xMin * 24) / 100.0;
                this.moonGlow.alpha = 0.1 + 0.9 * (var95 < 0.0 ? 0.0 : (var95 > 1.0 ? 1.0 : var95));
            }
        }
        this.gradientWater.alpha = this.moonGlow.alpha;
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var vpX: Int = this.lmap.viewportRect.xMin * 24;
        var vpW: Int = (this.lmap.viewportRect.xMax - this.lmap.viewportRect.xMin) * 24;
        var vpY: Int = this.lmap.viewportRect.yMin * 24;
        var vpH: Int = (this.lmap.viewportRect.yMax - this.lmap.viewportRect.yMin) * 24;
        var moonY: Float = this.horizonY - 168.0;
        var bgSky: Background = new Background(null);
        this.level.scroller.addChildAt(bgSky, Const.DP_BACKGROUND);
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 1.0);
        bgSky.addChild(p);
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("skyGradient", 0, cast 0, cast 0, null), p);
        sky.posChanged = true;
        sky.y = vpY;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        sky.posChanged = true;
        sky.scaleX = (lmapBounds.xMax - lmapBounds.xMin) / sky.tile.width;
        sky.posChanged = true;
        sky.scaleY = (this.horizonY - sky.y) / sky.tile.height;
        var reflected: Reflected = new Reflected(this.level.scroller.reflectFarY);
        (cast sky.addShader(reflected) : Reflected);
        sky.blendMode = h2d.BlendMode.None;
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 1.0);
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.5;
        p.posChanged = true;
        p.y = moonY;
        bgSky.addChild(p);
        var moon: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("moon", 0, 0.5, 0.5, null), p);
        var reflected2: Reflected = new Reflected(this.level.scroller.reflectFarY);
        (cast moon.addShader(reflected2) : Reflected);
        moon.blendMode = h2d.BlendMode.None;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var p1: ParallaxBatch = super.createParallaxBatch(atlas.pages[0], Const.DP_BACKGROUND);
        super.applyLayerConf(p1, "BackgroundFar");
        p1.blendMode = h2d.BlendMode.None;
        (cast p1.addShader(new Reflected(this.level.scroller.reflectFarY)) : Reflected);
        (cast p1.addShader(new LScatContrib(0.25)) : LScatContrib);
        var l: ParallaxLayer = p1.createLayer(1, 0.05, 1.0);
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        if (0 < 0 || !atlas.groups.exists("cloudTile") || (atlas.groups.get("cloudTile") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "cloudTile";
        }
        var framesLength: Int = (atlas.groups.get("cloudTile") : LibGroup).frames.length;
        for (i in 0...framesLength) {
            tiles.push(atlas.getTile("cloudTile", i, 0.0, 1.0, null));
        }
        l.hfill(tiles, this.horizonY, null, null, null, this.rng.random, null);
        p = super.createParallax(Const.DP_FOREGROUND_FX, 0.0, 1.0);
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds3.xMax - lmapBounds3.xMin) * 0.5;
        p.posChanged = true;
        p.y = moonY;
        var var70: Null<Int> = 0;
        var var234: Null<Float> = 0.5;
        var var235: Null<Float> = 0.5;
        if (var235 == null) {
            var235 = 0.0;
        }
        if (var234 == null) {
            var234 = 0.0;
        }
        if (var70 == null) {
            var70 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxMoonHalo", var70);
        if (p != null) {
            p.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var234, Float);
        pivot2.centerFactorY = cast(var235, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.moonGlow = hSprite;
        var moonGlow2: HSprite = this.moonGlow;
        moonGlow2.posChanged = true;
        moonGlow2.scaleX = 1.0;
        moonGlow2.posChanged = true;
        moonGlow2.scaleY = 1.0;
        this.moonGlow.blendMode = h2d.BlendMode.Add;
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 1.0);
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds4.xMax - lmapBounds4.xMin) * 0.5;
        p.posChanged = true;
        p.y = moonY;
        var scat: Scatterer = new Scatterer(p);
        moon = new h2d.Bitmap(atlas.getTile("moon", 0, 0.5, 0.5, null), scat);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        var reflected3: Reflected = new Reflected(this.level.scroller.reflectFarY);
        (cast moon.addShader(reflected3) : Reflected);
        moon.blendMode = h2d.BlendMode.None;
        this.addWater();
        var bg: Background = new Background(null);
        this.level.scroller.addChildAt(bg, Const.DP_BACKGROUND);
        p1 = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        bg.addChild(p1);
        (cast p1.addShader(new Reflected(this.level.scroller.reflectFarY)) : Reflected);
        p1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p1, "BackgroundFar");
        l = p1.createLayer(1, 0.4, 1.0);
        var e: ParallaxElement = l.alloc(atlas.getTile("bridgeArchs", 0, 0.0, 1.0, null));
        e.setPosition(vpX - 72, this.horizonY);
        var t1: h2d.Tile = atlas.getTile("bridgeArchs", 0, 0.0, 1.0, null);
        t1.flipX();
        e = l.alloc(t1);
        e.setPosition(vpX + vpW + 144, this.horizonY);
        var x: Array<Float> = [0.5, 0.35, 0.65];
        var var295: hl.Bytes = new hl.Bytes(24);
        var295.setF64(0 << 3, 0.45);
        var var83: Int = 0 + 1;
        var295.setF64(var83 << 3, 0.52);
        var83++;
        var295.setF64(var83 << 3, 0.59);
        var scrollX: Array<Float> = cast hl.types.ArrayBase.allocF64(var295, 3);
        var y: Array<Int> = [1, 2, 3];
        var n: Int = 3;
        for (f in 0...n) {
            l = p1.createLayer(1, scrollX[f], 1.0);
            e = l.alloc(atlas.getTile("boat", f, 0.45, 1.0, null));
            var var99: Float;
            var99 = vpX;
            var var100: Float;
            var100 = vpW;
            var100 *= x[f];
            var99 += var100;
            var100 = this.horizonY;
            e.setPosition(var99, this.horizonY + y[f]);
            var boats2: Array<{ var e: ParallaxElement; var r: Float; var s: Float; }>;
            boats2 = cast this.boats;
            var rng3: Rand;
            rng3 = this.rng;
            var99 = rng3.seed;
            var99 = rng3.seed * 16807.0;
            var99 %= 2147483647.0;
            rng3.seed = var99;
            var var97: Int;
            var97 = Std.int(var99);
            var97 = var97 & 1073741823;
            var97 = var97 % 10007;
            var100 = var97;
            var100 /= 10007.0;
            var100 *= 15.0;
            var rng2: Rand;
            rng2 = this.rng;
            var var101: Float;
            var101 = rng2.seed;
            var101 = rng2.seed * 16807.0;
            var101 %= 2147483647.0;
            rng2.seed = var101;
            var var104: { var e: ParallaxElement; var r: Float; var s: Float; };
            var104 = cast {};
            var104.e = e;
            var104.s = var100;
            var97 = Std.int(var101);
            var97 = var97 & 1073741823;
            var97 = var97 % 10007;
            var var105: Float;
            var105 = var97;
            var105 /= 10007.0;
            var105 *= 0.002;
            var104.r = 0.004 + var105;
            boats2.push(var104);
        }
        l = p1.createLayer(1, 0.8, 1.0);
        e = l.alloc(atlas.getTile("arc", 0, cast 0, 1.0, null));
        e.setPosition(vpX + 192, this.horizonY + 4.0);
        p = super.createParallax(Const.DP_BACKGROUND, 0.9, 1.0);
        var fog: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bridgeFog", 0, 0.5, 0.5, null), p);
        var reflectIgnored: ReflectIgnored = new ReflectIgnored();
        (cast fog.addShader(reflectIgnored) : ReflectIgnored);
        p.posChanged = true;
        p.x = vpX + 264;
        p.posChanged = true;
        p.y = this.horizonY - 144.0;
        bg = new Background(null);
        this.level.scroller.addChildAt(bg, Const.DP_BACKGROUND);
        p = super.createParallax(Const.DP_BACKGROUND, 0.5, 1.0);
        bg.addChild(p);
        var e1: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("stiltHouse", 1, 0.5, 1.0, null), p);
        p.posChanged = true;
        p.x = vpX + vpW * 0.87;
        p.posChanged = true;
        p.y = this.horizonY + 3.0;
        var reflected4: Reflected = new Reflected(this.horizonY);
        (cast e1.addShader(reflected4) : Reflected);
        e1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(e1, "BackgroundFar");
        p = super.createParallax(Const.DP_BACKGROUND, 0.55, 1.0);
        fog = new h2d.Bitmap(atlas.getTile("bridgeFog", 0, 0.5, 0.5, null), p);
        var reflectIgnored2: ReflectIgnored = new ReflectIgnored();
        (cast fog.addShader(reflectIgnored2) : ReflectIgnored);
        p.posChanged = true;
        p.x = vpX + vpW * 0.91;
        p.posChanged = true;
        p.y = this.horizonY - 168.0;
        bg = new Background(null);
        this.level.scroller.addChildAt(bg, Const.DP_BACKGROUND);
        p = super.createParallax(Const.DP_BACKGROUND, 0.6, 1.0);
        bg.addChild(p);
        e1 = new h2d.Bitmap(atlas.getTile("stiltHouse", 0, 0.5, 1.0, null), p);
        var reflected5: Reflected = new Reflected(this.horizonY);
        (cast e1.addShader(reflected5) : Reflected);
        p.posChanged = true;
        p.x = vpX + vpW * 0.95;
        p.posChanged = true;
        p.y = this.horizonY + 5.0;
        e1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(e1, "BackgroundFar");
        p = super.createParallax(Const.DP_BACKGROUND, 0.7, 1.0);
        fog = new h2d.Bitmap(atlas.getTile("bridgeFog", 0, 0.5, 0.5, null), p);
        var reflectIgnored3: ReflectIgnored = new ReflectIgnored();
        (cast fog.addShader(reflectIgnored3) : ReflectIgnored);
        p.posChanged = true;
        p.x = vpX + vpW * 0.98;
        p.posChanged = true;
        p.y = this.horizonY - 144.0;
        var bg1: Background = new Background(null);
        this.level.scroller.addChildAt(bg1, Const.DP_BACKGROUND);
        p1 = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        p1.hasRotationScale = true;
        bg1.addChild(p1);
        (cast p1.addShader(new Reflected(this.level.scroller.reflectFarY)) : Reflected);
        p1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p1, "BackgroundFar");
        l = p1.createLayer(1, 0.9, 1.0);
        var y1: Float = this.horizonY + 10.0;
        var x1: Int = 120;
        e = l.alloc(atlas.getTile("castleTile", 0, cast 0, 1.0, null));
        e.setPosition(vpX - 24, y1);
        e.scaleX = x1 / e.t.width;
        e = l.alloc(atlas.getTile("castle", 0, cast 0, 1.0, null));
        e.setPosition(vpX - 24 + x1, y1);
        e = l.alloc(atlas.getTile("castleTile", 0, cast 0, 1.0, null));
        e.setPosition(vpX - 24, y1 - 288.0);
        e.scaleX = x1 / e.t.width;
        e = l.alloc(atlas.getTile("castle", 0, cast 0, 1.0, null));
        e.setPosition(vpX - 24 + x1, y1 - 288.0);
    }

    public function addWaterShore(x: Float, y: Float, wid: Float, scrollX: Float): ParallaxEmitter {
        var levelFx: Fx = this.level.fx;
        var e: ParallaxEmitter = new ParallaxEmitter("waterPool", 60, levelFx.level.viewport, levelFx.level.map.bounds);
        e.scrollX = scrollX;
        e.scrollY = 1.0;
        if (null != null) {
            e.tickS = cast(null, Float);
        }
        levelFx.emitters.push(e);
        e.absX = x;
        e.absY = y;
        e.setSize(wid, 1.0);
        e.tickS = 0.25;
        e.onUpdate = () -> this.level.fx.waterShore(this.sbWaterFx, e);
        return e;
    }

    public function renderFrontRocks(): Void {
        var levelSlib: SpriteLib = this.level.slib;
        if (0 < 0 || !levelSlib.groups.exists("waterRock") || (levelSlib.groups.get("waterRock") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "waterRock";
        }
        var frames: Int = (levelSlib.groups.get("waterRock") : LibGroup).frames.length;
        var n: Int = 18;
        var pos: Array<Float> = ([] : Array<Float>);
        for (i in 0...n) {
            var lmapBounds: h2d.col.Bounds;
            lmapBounds = this.lmap.bounds;
            var xMin2: Float;
            xMin2 = lmapBounds.xMin;
            var var82: Float;
            var82 = (lmapBounds.xMax - lmapBounds.xMin) * (i / n);
            var rng2: Rand;
            rng2 = this.rng;
            var lmapBounds2: h2d.col.Bounds;
            lmapBounds2 = this.lmap.bounds;
            var var26: Float;
            var26 = lmapBounds2.xMin;
            var var87: Float;
            var87 = (lmapBounds2.xMax - var26) * 0.6 / n;
            var var28: Null<Bool>;
            var28 = true;
            if (var28 == null) {
                var28 = false;
            }
            var26 = rng2.seed;
            var26 = rng2.seed * 16807.0;
            var26 %= 2147483647.0;
            rng2.seed = var26;
            var var20: Int;
            var20 = Std.int(var26);
            var20 = var20 & 1073741823;
            var20 = var20 % 10007;
            var var32: Float;
            var32 = var20;
            var32 /= 10007.0;
            var32 *= var87;
            var var102: Int;
            if (cast(var28, Bool)) {
                var var94: Float;
                var94 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var94;
                var102 = ((Std.int(var94) & 1073741823) : Int) % 2 * 2 - 1;
            } else {
                var102 = 1;
            }
            pos.push(var82 + var32 * var102);
        }
        var rng7: Rand = this.rng;
        var var108: Float = n * 0.35;
        var var111: Float = (rng7.seed * 16807.0) % 2147483647.0;
        rng7.seed = var111;
        var b: Array<Float> = (cast pos.splice(Math.round(var108 + ((Std.int(var111) & 1073741823) : Int) % 10007 / 10007.0 * (n * 0.65 - var108)) - 1, 3) : Array<Float>);
        var posLength: Int = pos.length;
        var y: Int;
        var p: Parallax;
        for (i in 0...posLength) {
            var t: h2d.Tile;
            t = this.level.slib.getTile("waterRock", i % frames, 0.5, 1.0, null);
            var rng3: Rand;
            rng3 = this.rng;
            var var125: Float;
            var125 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var125;
            if (((Std.int(var125) & 1073741823) : Int) % 2 == 0) {
                t.flipX();
            }
            var rng4: Rand;
            rng4 = this.rng;
            var var35: Float;
            var35 = rng4.seed;
            var35 = rng4.seed * 16807.0;
            var35 %= 2147483647.0;
            rng4.seed = var35;
            var sx: Float;
            sx = 0.8 + ((Std.int(var35) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999;
            var rng5: Rand;
            rng5 = this.rng;
            var seed2: Float;
            seed2 = rng5.seed;
            var var144: Float;
            var144 = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var144;
            var sy: Float;
            sy = 0.6 + ((Std.int(var144) & 1073741823) : Int) % 10007 / 10007.0 * 0.4;
            var tHeight: Int;
            tHeight = t.height;
            var var160: Int;
            var160 = Math.ceil(t.height * sy / 24.0);
            var min: Int;
            min = 1 + var160;
            var rng6: Rand;
            rng6 = this.rng;
            var water2: h2d.col.Bounds;
            water2 = this.water;
            var yMin2: Float;
            yMin2 = water2.yMin;
            var var167: Int;
            var167 = Std.int(water2.yMax - water2.yMin - 4.0);
            var seed3: Float;
            seed3 = rng6.seed;
            var var171: Float;
            var171 = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var171;
            y = min + ((Std.int(var171) & 1073741823) : Int) % ((var167 - min + 1) : Int);
            p = super.createParallax(Const.DP_FOREGROUND, 1.0 + y * 0.08, cast 1);
            p.posChanged = true;
            p.x = pos[i];
            p.posChanged = true;
            p.y = this.horizonY + y * 24 + 3.0;
            var bmp: h2d.Bitmap;
            bmp = new h2d.Bitmap(t, p);
            bmp.posChanged = true;
            bmp.scaleX = sx;
            bmp.posChanged = true;
            bmp.scaleY = sy;
            bmp.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(bmp, "MainFrontWalls");
            var reflected: Reflected;
            reflected = new Reflected(this.horizonY + y * 24);
            var bmpAddShader: hxsl.Shader;
            bmpAddShader = bmp.addShader(reflected);
            (cast bmpAddShader : Reflected);
            var bmpTile: h2d.Tile;
            bmpTile = bmp.tile;
            var var211: Float;
            var211 = p.x - bmp.tile.width * 0.5;
            var bmpTile2: h2d.Tile;
            bmpTile2 = bmp.tile;
            this.addWaterShore(var211, p.y, bmp.tile.width, p.scrollX);
        }
        var y1: Float = this.horizonY + 72.0;
        p = super.createParallax(Const.DP_FOREGROUND, 1.24, cast 1);
        p.posChanged = true;
        p.x = b[1];
        p.posChanged = true;
        p.y = y1 + 3.0;
        var bmp1: h2d.Bitmap = new h2d.Bitmap(this.level.slib.getTile("frontBoat", 0, 0.5, 1.0, null), p);
        bmp1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(bmp1, "MainFrontWalls");
        var reflected2: Reflected = new Reflected(y1);
        (cast bmp1.addShader(reflected2) : Reflected);
        this.addWaterShore(p.x - bmp1.tile.width * 0.5, p.y, bmp1.tile.width, p.scrollX);
    }
}
