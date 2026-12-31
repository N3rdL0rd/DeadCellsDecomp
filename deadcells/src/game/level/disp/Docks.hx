// This file has been completely decompiled.
package level.disp;

import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.BiomeDisp;
import libs.heaps.HParticle.Emitter;
import libs.Rand;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.Background;
import light.TopFx;
import shader.LScatContrib;
import shader.ReflectIgnored;
import shader.Reflected;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.SpriteLib;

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
        var flag: Bool = true;
        for (room in levelMap.rooms) {
            for (marker in (cast room.markers : Array<Marker>)) {
                if (marker.kind == "ReflectWater") {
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
                    if (flag || bounds.xMax < xMin + marker.width) {
                        bounds.xMax = xMin + marker.width;
                    }
                    if (flag || bounds.yMax < yMin + marker.height) {
                        bounds.yMax = yMin + marker.height;
                    }
                    flag = false;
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
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        w.shader.normal = t;
        var tile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/bridgeWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        tile.setSize(Math.ceil(lmapBounds.xMax - lmapBounds.xMin), tile.height);
        var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
        g.x = 0.0;
        g.y = this.horizonY;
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
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.5;
        p.y = this.horizonY;
        f.addChild(p);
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
                    var wid: Float;
                    wid = viewport.y - (viewport.hei >> 1) - padding;
                    var hei2: Float;
                    hei2 = e.hei;
                    if (!(y2 + hei2 < wid)) {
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
        var hei: Null<Float> = this.frontY - this.horizonY;
        e.x = 0.0;
        e.y = this.horizonY;
        if (wid5 != null) {
            e.wid = cast(wid5, Float);
        }
        if (hei != null) {
            e.hei = cast(hei, Float);
        }
        if (hei == null && wid5 != null) {
            e.hei = cast(wid5, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 15) {
            i++;
            var this2: level.disp.Docks = this;
            var level2: pr.Level = this2.level;
            var levelViewport: Viewport = this2.level.viewport;
            var wid2: Int = levelViewport.wid;
            var value2: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var this3: level.disp.Docks = this;
            var level3: pr.Level = this3.level;
            var levelViewport2: Viewport = this3.level.viewport;
            var realX2: Float = levelViewport2.realX;
            var wid3: Int = levelViewport2.wid;
            var wid4: Float = levelViewport2.wid;
            var wid5: Float = Math.random() * (realX2 + wid4 * 0.5 + 100.0 - value2);
            var x: Float = value2 + wid5;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var emitter: libs.heaps.HParticle.Emitter = e;
            var hei2: Float = emitter.hei;
            var hei: Float = y3 + emitter.hei;
            var value3: Float = Math.random() * (hei - 1.0 - y2);
            var y: Float = y2 + value3;
            var emitter2: libs.heaps.HParticle.Emitter = e;
            var y4: Float = emitter2.y;
            var hei4: Float = y - emitter2.y;
            var emitter3: libs.heaps.HParticle.Emitter = e;
            var hei3: Float = emitter3.hei;
            var z: Float = hei4 / emitter3.hei;
            var this4: level.disp.Docks = this;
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
                    var wid: Float;
                    wid = viewport.y - (viewport.hei >> 1) - padding;
                    var hei2: Float;
                    hei2 = e1.hei;
                    if (!(y2 + hei2 < wid)) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        var wid: Null<Float> = lmapBounds4.xMax - lmapBounds4.xMin;
        var hei4: Null<Float> = this.frontY - this.horizonY;
        e1.x = 0.0;
        e1.y = this.horizonY;
        if (wid != null) {
            e1.wid = cast(wid, Float);
        }
        if (hei4 != null) {
            e1.hei = cast(hei4, Float);
        }
        if (hei4 == null && wid != null) {
            e1.hei = cast(wid, Float);
        }
        e1.tickS = 0.25;
        e1.onUpdate = () -> {
        var levelViewport: Viewport = _capturedThis.level.viewport;
        var value4: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
        var levelViewport2: Viewport = _capturedThis.level.viewport;
        var levelFx: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
        var x: Float = value4 + Math.random() * (levelFx - value4);
        var y2: Float = e1.y;
        var emitter: Float = e1.y + e1.hei;
        var y: Float = y2 + Math.random() * (emitter - 1.0 - y2);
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
        for (pf in this.lmap.listDecoPlatforms(15, 8192, 10)) {
            for (x in 0...Std.int(pf.wid / 3.0)) {
                super.addTile(this.groupBackWalls, "bridgeRamp", pf.cx + x * 3, pf.cy, cast 0, cast 1, cast 0, cast 1, null, null, null, null, null, null);
            }
            for (x in 0...Math.round((pf.wid - 10) / 10.0)) {
                var rng2: Rand = this.rng;
                var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed;
                super.addCauldronBrasero((pf.cx + 8 + x * 10) * 24, (pf.cy + 1) * 24, ((Std.int(seed) & 1073741823) : Int) % 3 > 0, null);
            }
        }
        var value: Float = 1e+20;
        var value2: Float = 1e+20;
        var value3: Float = -1e+20;
        var value4: Float = -1e+20;
        var flag: Bool = true;
        var roomIndex: Int = 0;
        var rooms = this.level.map.rooms;
        while (roomIndex < rooms.length) {
            var room = rooms[roomIndex];
            ++roomIndex;
            for (marker in (cast room.markers : Array<Marker>)) {
                if (marker.kind == "CustomDeco" && marker.customId == "bridge") {
                    var n: Int = room.x + marker.cx;
                    var n2: Int = room.y + marker.cy;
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
        var cy: Int = Std.int(value2);
        for (x in 0...Math.ceil((value3 - value) / 6.0)) {
            var cx: Int = Std.int(value + x * 6);
            super.addTile(this.groupGameplayProps, "bridgeTileFull", cx, cy, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
            var value5: Float = (cx + 3) * 24;
            super.addDecoLight(value5, (value2 + 1.0) * 24.0, "BridgeArch");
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
            var activeCond: (Void -> Bool) = () -> {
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
            e.activeCond = activeCond;
            e.x = (cx - 1.5) * 24.0;
            e.y = (value2 + 3.0) * 24.0 + 2.0;
            e.setSize(72.0, 5.0);
            e.tickS = 0.25;
            var waterShore: (Void -> Void) = () -> this.level.fx.waterShore(this.sbWaterFx, e);
            e.onUpdate = waterShore;
            var levelSlib: SpriteLib = this.level.slib;
            var sbCaustics2: HSpriteBatch = this.sbCaustics;
            var isDisposed2: Bool = sbCaustics2.tile.isDisposed();
            if (isDisposed2 && levelSlib.pages.length == 1) {
                sbCaustics2.tile.setTexture(levelSlib.pages[0].innerTex);
            }
            var caustic: HSpriteBE = new HSpriteBE(sbCaustics2, levelSlib, "fxCaustic", 0);
            var causticPivot: SpritePivot = caustic.pivot;
            causticPivot.centerFactorX = 0.0;
            causticPivot.centerFactorY = 0.0;
            causticPivot.usingFactor = true;
            causticPivot.isUndefined = false;
            caustic.updateTile();
            caustic.x = cx * 24;
            caustic.y = value2 * 24.0;
            if (caustic._animManager == null) {
                caustic._animManager = new AnimManager(caustic);
                if (caustic.batch != null) {
                    caustic.batch.hasUpdate = true;
                }
                if (caustic.onAnimManAlloc != null) {
                    caustic.onAnimManAlloc(caustic._animManager);
                }
            }
            var animManager: AnimManager = caustic._animManager;
            var rng3: Rand = this.rng;
            var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed2;
            var speed: Float = 0.8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * 0.19999999999999996;
            if (!animManager.destroyed && animManager.stack.length > 0) {
                animManager.stack[animManager.stack.length - 1].speed = speed;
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
            var play: AnimManager = caustic._animManager.play("fxCaustic", null, null);
            play.loop(null);
            var levelSlib2: SpriteLib = this.level.slib;
            var sbCaustics3: HSpriteBatch = this.sbCaustics;
            var centerFactorX: Null<Float> = 0.5;
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            var isDisposed3: Bool = sbCaustics3.tile.isDisposed();
            if (isDisposed3 && levelSlib2.pages.length == 1) {
                sbCaustics3.tile.setTexture(levelSlib2.pages[0].innerTex);
            }
            caustic = new HSpriteBE(sbCaustics3, levelSlib2, "fxPillarCaustic", 0);
            var causticPivot2: SpritePivot = caustic.pivot;
            causticPivot2.centerFactorX = cast(centerFactorX, Float);
            causticPivot2.centerFactorY = 0.0;
            causticPivot2.usingFactor = true;
            causticPivot2.isUndefined = false;
            caustic.updateTile();
            caustic.x = cx * 24;
            caustic.y = value2 * 24.0;
            if (caustic._animManager == null) {
                caustic._animManager = new AnimManager(caustic);
                if (caustic.batch != null) {
                    caustic.batch.hasUpdate = true;
                }
                if (caustic.onAnimManAlloc != null) {
                    caustic.onAnimManAlloc(caustic._animManager);
                }
            }
            var animManager2: AnimManager = caustic._animManager;
            var rng4: Rand;
            rng4 = this.rng;
            var seed3: Float;
            seed3 = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = seed3;
            var speed2: Float;
            speed2 = 0.8 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.19999999999999996;
            if (!animManager2.destroyed && animManager2.stack.length > 0) {
                animManager2.stack[animManager2.stack.length - 1].speed = speed2;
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
        sky.y = vpY;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        sky.scaleX = (lmapBounds.xMax - lmapBounds.xMin) / sky.tile.width;
        sky.scaleY = (this.horizonY - sky.y) / sky.tile.height;
        var reflected: Reflected = new Reflected(this.level.scroller.reflectFarY);
        (cast sky.addShader(reflected) : Reflected);
        sky.blendMode = h2d.BlendMode.None;
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 1.0);
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.5;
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
        for (i in 0...({
            var rtFrame: Int = 0;
            if (rtFrame < 0 || !atlas.groups.exists("cloudTile") || (atlas.groups.get("cloudTile") : LibGroup).frames.length <= rtFrame) {
                throw "Unknown group " + "cloudTile";
            }
            (atlas.groups.get("cloudTile") : LibGroup).frames.length;
        })) {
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
        var e: ParallaxElement;
        {
            var x: Array<Float> = [0.5, 0.35, 0.65];
            var scrollX: Array<Float> = [0.45, 0.52, 0.59];
            var y: Array<Int> = [1, 2, 3];
            var n: Int = 3;
            for (f in 0...n) {
                l = p1.createLayer(1, scrollX[f], 1.0);
                e = l.alloc(atlas.getTile("boat", f, 0.45, 1.0, null));
                e.setPosition(vpX + vpW * x[f], this.horizonY + y[f]);
                var boats = this.boats;
                var rngA = this.rng;
                var rtA = (rngA.seed * 16807.0) % 2147483647.0;
                rngA.seed = rtA;
                var rtS = ((Std.int(rtA) & 1073741823) : Int) % 10007 / 10007.0 * 15.0;
                var rngB = this.rng;
                var rtB = (rngB.seed * 16807.0) % 2147483647.0;
                rngB.seed = rtB;
                boats.push({e: e, s: rtS, r: 0.004 + ((Std.int(rtB) & 1073741823) : Int) % 10007 / 10007.0 * 0.002});
            }
        }
        l = p1.createLayer(1, 0.8, 1.0);
        e = l.alloc(atlas.getTile("arc", 0, cast 0, 1.0, null));
        e.setPosition(vpX + 192, this.horizonY + 4.0);
        p = super.createParallax(Const.DP_BACKGROUND, 0.9, 1.0);
        var fog: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bridgeFog", 0, 0.5, 0.5, null), p);
        var reflectIgnored: ReflectIgnored = new ReflectIgnored();
        (cast fog.addShader(reflectIgnored) : ReflectIgnored);
        p.x = vpX + 264;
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
            var rng2: Rand = this.rng;
            var flag: Null<Bool> = true;
            if (flag == null) {
                flag = false;
            }
            var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            var seed2: Int = Std.int(seed);
            seed2 = seed2 & 1073741823;
            seed2 = seed2 % 10007;
            var value: Float = seed2 / 10007.0 * (w * 0.6 / n);
            var seed5: Float;
            if (cast(flag, Bool)) {
                seed5 = rng2.seed;
                seed5 = rng2.seed * 16807.0;
                seed5 %= 2147483647.0;
                rng2.seed = seed5;
                seed2 = ((Std.int(seed5) & 1073741823) : Int) % 2 * 2 - 1;
            } else {
                seed2 = 1;
            }
            var value2: Float = i;
            value2 /= n;
            seed5 = w * value2;
            seed5 += value * seed2;
            pos.push(seed5);
        }
        var rng7: Rand = this.rng;
        var value3: Float = n * 0.35;
        var seed6: Float = (rng7.seed * 16807.0) % 2147483647.0;
        rng7.seed = seed6;
        var b: Array<Float> = (cast pos.splice(Math.round(value3 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * (n * 0.65 - value3)) - 1, 2) : Array<Float>);
        var p: Parallax;
        for (i in 0...pos.length) {
            var t: h2d.Tile = this.level.slib.getTile("waterRock", i % frames, 0.5, 1.0, null);
            var rng3: Rand = this.rng;
            var seed7: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed7;
            if (((Std.int(seed7) & 1073741823) : Int) % 2 == 0) {
                t.flipX();
            }
            var rng4: Rand = this.rng;
            var seed8: Float = rng4.seed;
            seed8 = rng4.seed * 16807.0;
            seed8 %= 2147483647.0;
            rng4.seed = seed8;
            var sx: Float = 0.8 + ((Std.int(seed8) & 1073741823) : Int) % 10007 / 10007.0 * 0.3999999999999999;
            var rng5: Rand = this.rng;
            var seed3: Float = rng5.seed;
            var seed9: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = seed9;
            var sy: Float = 0.6 + ((Std.int(seed9) & 1073741823) : Int) % 10007 / 10007.0 * 0.4;
            var tHeight: Int = t.height;
            var n2: Int = Math.ceil(t.height * sy / 24.0);
            var min: Int = 1 + n2;
            var rng6: Rand = this.rng;
            var water: h2d.col.Bounds = this.water;
            var yMin: Float = water.yMin;
            var n3: Int = Std.int(water.yMax - water.yMin - 4.0);
            var seed4: Float = rng6.seed;
            var seed10: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = seed10;
            var y: Int = min + ((Std.int(seed10) & 1073741823) : Int) % ((n3 - min + 1) : Int);
            p = super.createParallax(Const.DP_FOREGROUND, 1.0 + y * 0.08, cast 1);
            p.x = pos[i];
            p.y = this.horizonY + y * 24 + 3.0;
            var bmp: h2d.Bitmap = new h2d.Bitmap(t, p);
            bmp.scaleX = sx;
            bmp.scaleY = sy;
            bmp.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(bmp, "MainFrontWalls");
            var reflected: Reflected = new Reflected(this.horizonY + y * 24);
            var bmpAddShader: hxsl.Shader = bmp.addShader(reflected);
            (cast bmpAddShader : Reflected);
            var bmpTile: h2d.Tile = bmp.tile;
            var value4: Float = p.x - bmp.tile.width * 0.5;
            var bmpTile2: h2d.Tile = bmp.tile;
            this.addWaterShore(value4, p.y, bmp.tile.width, p.scrollX);
        }
        var y1: Float = this.horizonY + 72.0;
        p = super.createParallax(Const.DP_FOREGROUND, 1.24, cast 1);
        p.x = b[1];
        p.y = y1 + 3.0;
        var bmp1: h2d.Bitmap = new h2d.Bitmap(this.level.slib.getTile("frontBoat", 0, 0.5, 1.0, null), p);
        bmp1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(bmp1, "MainFrontWalls");
        var reflected2: Reflected = new Reflected(y1);
        (cast bmp1.addShader(reflected2) : Reflected);
        this.addWaterShore(p.x - bmp1.tile.width * 0.5, p.y, bmp1.tile.width, p.scrollX);
    }
}
