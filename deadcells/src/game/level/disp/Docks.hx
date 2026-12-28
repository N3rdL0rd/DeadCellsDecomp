// This file has been completely decompiled.
package level.disp;

import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.BiomeDisp;
import libs.heaps.Emitter;
import libs.Rand;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.Background;
import light.TopFx;
import light.Water;
import shader.LScatContrib;
import shader.ReflectIgnored;
import shader.Reflected;
import shader.SSReflection;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
class Docks extends BiomeDisp {
    public var water: h2d.col.Bounds;
    public var horizonY: Float;
    public var mainY: Float;
    public var frontY: Float;
    public var boats: Array<{ var e: ParallaxElement; var r: Float; var s: Float; }>;
    public var sbCaustics: HSpriteBatch;
    public var sbWaterFx: HSpriteBatch;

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
        var _capturedThis: level.disp.Docks = this;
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
        var levelFx: Fx = this.level.fx;
        var var100: Null<Float> = null;
        var var101: Null<Float> = null;
        var var32: Null<Float> = null;
        var e: libs.heaps.Emitter = new libs.heaps.Emitter("waterWave", 60);
        if (var100 != null) {
            e.x = cast(var100, Float);
        }
        if (var101 != null) {
            e.y = cast(var101, Float);
        }
        if (var32 != null) {
            e.tickS = cast(var32, Float);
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
                    var var44: Float;
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    var hei2: Float;
                    hei2 = e.hei;
                    if (!(y2 + hei2 < var44)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var var34: Null<Float> = lmapBounds3.xMax - lmapBounds3.xMin;
        var var39: Null<Float> = this.frontY - this.horizonY;
        e.x = 0.0;
        e.y = this.horizonY;
        if (var34 != null) {
            e.wid = cast(var34, Float);
        }
        if (var39 != null) {
            e.hei = cast(var39, Float);
        }
        if (var39 == null && var34 != null) {
            e.hei = cast(var34, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 15) {
            i++;
            var var6: level.disp.Docks = this;
            var level2: pr.Level = var6.level;
            var levelViewport: Viewport = var6.level.viewport;
            var wid2: Int = levelViewport.wid;
            var var23: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var var24: level.disp.Docks = this;
            var level3: pr.Level = var24.level;
            var levelViewport2: Viewport = var24.level.viewport;
            var realX2: Float = levelViewport2.realX;
            var wid3: Int = levelViewport2.wid;
            var wid4: Float = levelViewport2.wid;
            var var34: Float = Math.random() * (realX2 + wid4 * 0.5 + 100.0 - var23);
            var x: Float = var23 + var34;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var var38: libs.heaps.Emitter = e;
            var hei2: Float = var38.hei;
            var var39: Float = y3 + var38.hei;
            var var42: Float = Math.random() * (var39 - 1.0 - y2);
            var y: Float = y2 + var42;
            var var43: libs.heaps.Emitter = e;
            var y4: Float = var43.y;
            var var45: Float = y - var43.y;
            var var46: libs.heaps.Emitter = e;
            var hei3: Float = var46.hei;
            var z: Float = var45 / var46.hei;
            var var48: level.disp.Docks = this;
            var level4: pr.Level = var48.level;
            var48.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
    };
        var levelFx2: Fx = this.level.fx;
        var var124: Null<Float> = null;
        var var125: Null<Float> = null;
        var var41: Null<Float> = null;
        var e1: libs.heaps.Emitter = new libs.heaps.Emitter("waterHalo", 60);
        if (var124 != null) {
            e1.x = cast(var124, Float);
        }
        if (var125 != null) {
            e1.y = cast(var125, Float);
        }
        if (var41 != null) {
            e1.tickS = cast(var41, Float);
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
                    var var44: Float;
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    var hei2: Float;
                    hei2 = e1.hei;
                    if (!(y2 + hei2 < var44)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        var var44: Null<Float> = lmapBounds4.xMax - lmapBounds4.xMin;
        var var45: Null<Float> = this.frontY - this.horizonY;
        e1.x = 0.0;
        e1.y = this.horizonY;
        if (var44 != null) {
            e1.wid = cast(var44, Float);
        }
        if (var45 != null) {
            e1.hei = cast(var45, Float);
        }
        if (var45 == null && var44 != null) {
            e1.hei = cast(var44, Float);
        }
        e1.tickS = 0.25;
        e1.onUpdate = () -> {
        var levelViewport: Viewport = _capturedThis.level.viewport;
        var var22: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
        var levelViewport2: Viewport = _capturedThis.level.viewport;
        var levelFx: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
        var x: Float = var22 + Math.random() * (levelFx - var22);
        var y2: Float = e1.y;
        var var38: Float = e1.y + e1.hei;
        var y: Float = y2 + Math.random() * (var38 - 1.0 - y2);
        var z: Float = (y - e1.y) / e1.hei;
        _capturedThis.level.fx.waterHalo(_capturedThis.sbWaterFx, x, y, z, null);
    };
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        var m: Marker = null;
        var mcx: Int;
        var mcy: Int;
        for (m_it in r.getMarkersOfType("CustomDeco")) {
            m = m_it;
            mcx = r.x + m.cx;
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
        for (m in r.getMarkersOfType("CustomEntity")) {
            mcx = r.x + m.cx;
            mcy = r.y + m.cy;
            if (m.customId == "DockedBoat") {
                (new en.deco.DockedBoat(this.level, mcx, mcy, m.xr, m.yr)).init();
            }
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var cx: Int;
        for (pf in this.lmap.listDecoPlatforms(15, 8192, 10)) {
            var var84: Int;
            var84 = Std.int(pf.wid / 3.0);
            for (x in 0...var84) {
                super.addTile(this.groupBackWalls, "bridgeRamp", pf.cx + x * 3, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
            }
            var var97: Int;
            var97 = Math.round((pf.wid - 10) / 10.0);
            for (x in 0...var97) {
                var rng2: Rand;
                rng2 = this.rng;
                var seed2: Float;
                seed2 = rng2.seed;
                var var102: Float;
                var102 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var102;
                var var105: Int;
                var105 = pf.cx + 8;
                var var26: Int;
                var26 = Std.int(var102);
                var26 = var26 & 1073741823;
                var26 = var26 % 3;
                super.addCauldronBrasero((var105 + x * 10) * 24, (pf.cy + 1) * 24, var26 > 0, null);
            }
        }
        var var114: Float = 1e+20;
        var var115: Float = 1e+20;
        var var41: Float = -1e+20;
        var var42: Float = -1e+20;
        var var43: Bool = true;
        for (var45 in this.level.map.rooms) {
            for (var47 in (cast var45.markers : Array<Marker>)) {
                if (var47.kind == "CustomDeco" && var47.customId == "bridge") {
                    var var134: Int;
                    var134 = var45.x + var47.cx;
                    var var137: Int;
                    var137 = var45.y + var47.cy;
                    if (var43 || var134 < var114) {
                        var114 = var134;
                    }
                    if (var43 || var137 < var115) {
                        var115 = var137;
                    }
                    if (var43 || var41 < var134 + var47.width) {
                        var41 = var134 + var47.width;
                    }
                    if (var43 || var42 < var137 + var47.height) {
                        var42 = var137 + var47.height;
                    }
                    var43 = false;
                }
            }
        }
        var cy: Int = Std.int(var115);
        var var155: Int = Math.ceil((var41 - var114) / 6.0);
        for (x in 0...var155) {
            cx = Std.int(var114 + x * 6);
            super.addTile(this.groupGameplayProps, "bridgeTileFull", cx, cy, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
            var var179: Float;
            var179 = (cx + 3) * 24;
            super.addDecoLight(var179, (var115 + 1.0) * 24.0, "BridgeArch");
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
            e.y = (var115 + 3.0) * 24.0 + 2.0;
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
            caustic.y = var115 * 24.0;
            if (caustic._animManager == null) {
                caustic._animManager = new AnimManager(caustic);
                if (caustic.batch != null) {
                    caustic.batch.hasUpdate = true;
                }
                if (caustic.onAnimManAlloc != null) {
                    caustic.onAnimManAlloc(caustic._animManager);
                }
            }
            var var229: AnimManager;
            var229 = caustic._animManager;
            var rng3: Rand;
            rng3 = this.rng;
            var seed3: Float;
            seed3 = rng3.seed;
            var var235: Float;
            var235 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var235;
            var var39: Int;
            var39 = Std.int(var235);
            var39 = var39 & 1073741823;
            var39 = var39 % 10007;
            var var243: Float;
            var243 = 0.8 + var39 / 10007.0 * 0.19999999999999996;
            if (!var229.destroyed && var229.stack.length > 0) {
                var stack2: Array<AnimInstance>;
                stack2 = cast var229.stack;
                var39 = var229.stack.length;
                var39 = var229.stack.length - 1;
                stack2[var39].speed = var243;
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
            var var261: AnimManager;
            var261 = caustic._animManager;
            var play2: AnimManager;
            play2 = caustic._animManager.play("fxCaustic", null, null);
            play2.loop(null);
            var levelSlib2: SpriteLib;
            levelSlib2 = this.level.slib;
            var sbCaustics3: HSpriteBatch;
            sbCaustics3 = this.sbCaustics;
            var var270: Null<Float>;
            var270 = 0.5;
            if (var270 == null) {
                var270 = 0.0;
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
            causticPivot2.centerFactorX = cast(var270, Float);
            causticPivot2.centerFactorY = 0.0;
            causticPivot2.usingFactor = true;
            causticPivot2.isUndefined = false;
            caustic.updateTile();
            caustic.x = cx * 24;
            caustic.y = var115 * 24.0;
            if (caustic._animManager == null) {
                caustic._animManager = new AnimManager(caustic);
                if (caustic.batch != null) {
                    caustic.batch.hasUpdate = true;
                }
                if (caustic.onAnimManAlloc != null) {
                    caustic.onAnimManAlloc(caustic._animManager);
                }
            }
            var var303: AnimManager;
            var303 = caustic._animManager;
            var rng4: Rand;
            rng4 = this.rng;
            var seed4: Float;
            seed4 = rng4.seed;
            var var309: Float;
            var309 = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var309;
            var var321: Float;
            var321 = 0.8 + ((Std.int(var309) & 1073741823) : Int) % 10007 / 10007.0 * 0.19999999999999996;
            if (!var303.destroyed && var303.stack.length > 0) {
                var303.stack[var303.stack.length - 1].speed = var321;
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
            var var344: AnimManager;
            var344 = caustic._animManager;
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
        this.addWater();
        var bg: Background = new Background(null);
        this.level.scroller.addChildAt(bg, Const.DP_BACKGROUND);
        p1 = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        bg.addChild(p1);
        (cast p1.addShader(new Reflected(this.level.scroller.reflectFarY)) : Reflected);
        p1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p1, "BackgroundFar");
        var x: Array<Float> = [0.5, 0.35, 0.65];
        var var189: hl.Bytes = new hl.Bytes(24);
        var189.setF64(0 << 3, 0.45);
        var var30: Int = 0 + 1;
        var189.setF64(var30 << 3, 0.52);
        var30++;
        var189.setF64(var30 << 3, 0.59);
        var scrollX: Array<Float> = cast hl.types.ArrayBase.allocF64(var189, 3);
        var y: Array<Int> = [1, 2, 3];
        var n: Int = 3;
        var e: ParallaxElement;
        for (f in 0...n) {
            l = p1.createLayer(1, scrollX[f], 1.0);
            e = l.alloc(atlas.getTile("boat", f, 0.45, 1.0, null));
            var var71: Float;
            var71 = vpX;
            var var72: Float;
            var72 = vpW;
            var72 *= x[f];
            var71 += var72;
            var72 = this.horizonY;
            e.setPosition(var71, this.horizonY + y[f]);
            var boats2: Array<{ var e: ParallaxElement; var r: Float; var s: Float; }>;
            boats2 = cast this.boats;
            var rng3: Rand;
            rng3 = this.rng;
            var71 = rng3.seed;
            var71 = rng3.seed * 16807.0;
            var71 %= 2147483647.0;
            rng3.seed = var71;
            var var66: Int;
            var66 = Std.int(var71);
            var66 = var66 & 1073741823;
            var66 = var66 % 10007;
            var72 = var66;
            var72 /= 10007.0;
            var72 *= 15.0;
            var rng2: Rand;
            rng2 = this.rng;
            var var73: Float;
            var73 = rng2.seed;
            var73 = rng2.seed * 16807.0;
            var73 %= 2147483647.0;
            rng2.seed = var73;
            var var76: { var e: ParallaxElement; var r: Float; var s: Float; };
            var76 = cast {};
            var76.e = e;
            var76.s = var72;
            var66 = Std.int(var73);
            var66 = var66 & 1073741823;
            var66 = var66 % 10007;
            var76.r = 0.004 + var66 / 10007.0 * 0.002;
            boats2.push(var76);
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
        p1 = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        bg.addChild(p1);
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
        var n: Int = 9;
        var pos: Array<Float> = ([] : Array<Float>);
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var w: Float = (lmapBounds.xMax - lmapBounds.xMin) * 0.5;
        for (i in 0...n) {
            var rng2: Rand;
            rng2 = this.rng;
            var var27: Null<Bool>;
            var27 = true;
            if (var27 == null) {
                var27 = false;
            }
            var seed2: Float;
            seed2 = rng2.seed;
            var var87: Float;
            var87 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var87;
            var var25: Int;
            var25 = Std.int(var87);
            var25 = var25 & 1073741823;
            var25 = var25 % 10007;
            var var91: Float;
            var91 = var25 / 10007.0 * (w * 0.6 / n);
            var var33: Float;
            if (cast(var27, Bool)) {
                var33 = rng2.seed;
                var33 = rng2.seed * 16807.0;
                var33 %= 2147483647.0;
                rng2.seed = var33;
                var25 = ((Std.int(var33) & 1073741823) : Int) % 2 * 2 - 1;
            } else {
                var25 = 1;
            }
            var var34: Float;
            var34 = i;
            var34 /= n;
            var33 = w * var34;
            var33 += var91 * var25;
            pos.push(var33);
        }
        var rng7: Rand = this.rng;
        var var107: Float = n * 0.35;
        var var110: Float = (rng7.seed * 16807.0) % 2147483647.0;
        rng7.seed = var110;
        var b: Array<Float> = (cast pos.splice(Math.round(var107 + ((Std.int(var110) & 1073741823) : Int) % 10007 / 10007.0 * (n * 0.65 - var107)) - 1, 2) : Array<Float>);
        var posLength: Int = pos.length;
        var y: Int;
        var p: Parallax;
        for (i in 0...posLength) {
            var t: h2d.Tile;
            t = this.level.slib.getTile("waterRock", i % frames, 0.5, 1.0, null);
            var rng3: Rand;
            rng3 = this.rng;
            var var124: Float;
            var124 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var124;
            if (((Std.int(var124) & 1073741823) : Int) % 2 == 0) {
                t.flipX();
            }
            var rng4: Rand;
            rng4 = this.rng;
            var var39: Float;
            var39 = rng4.seed;
            var39 = rng4.seed * 16807.0;
            var39 %= 2147483647.0;
            rng4.seed = var39;
            var sx: Float;
            sx = 0.8 + ((Std.int(var39) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999;
            var rng5: Rand;
            rng5 = this.rng;
            var seed3: Float;
            seed3 = rng5.seed;
            var var143: Float;
            var143 = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var143;
            var sy: Float;
            sy = 0.6 + ((Std.int(var143) & 1073741823) : Int) % 10007 / 10007.0 * 0.4;
            var tHeight: Int;
            tHeight = t.height;
            var var159: Int;
            var159 = Math.ceil(t.height * sy / 24.0);
            var min: Int;
            min = 1 + var159;
            var rng6: Rand;
            rng6 = this.rng;
            var water2: h2d.col.Bounds;
            water2 = this.water;
            var yMin2: Float;
            yMin2 = water2.yMin;
            var var165: Int;
            var165 = Std.int(water2.yMax - water2.yMin - 4.0);
            var seed4: Float;
            seed4 = rng6.seed;
            var var169: Float;
            var169 = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var169;
            y = min + ((Std.int(var169) & 1073741823) : Int) % ((var165 - min + 1) : Int);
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
            var var209: Float;
            var209 = p.x - bmp.tile.width * 0.5;
            var bmpTile2: h2d.Tile;
            bmpTile2 = bmp.tile;
            this.addWaterShore(var209, p.y, bmp.tile.width, p.scrollX);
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
