// This file has been completely decompiled.
package level.disp;

import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.InsectType;
import libs.Delayer;
import libs.Rand;
import libs.RandMap;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.Segment;
import libs.tilemap.SplitMode;
import light.LightedLayers;
import light.TopFx;
import light.Water;
import shader.Foggy;
import shader.GlowKey;
import shader.RedirectToDisplace;
import shader.Reflected;
import shader.SSReflection;
import steam.Api;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_18919;
import level.BiomeDisp;
import libs.heaps.Emitter;

class SwampHeart extends BiomeDisp {
    public var water: h2d.col.Bounds;
    public var horizonY: Float;
    public var mainY: Float;
    public var frontY: Float;
    public var boats: Array<{ var e: ParallaxElement; var r: Float; var s: Float; }>;
    public var sbWaterFx: HSpriteBatch;
    public var sbPollenFx: HSpriteBatch;
    public var sbDisplaceFx: HSpriteBatch;
    public var mTickVfxTop: HSpriteBatch;
    public var mTickVfxNormal: HSpriteBatch;
    public var parallaxVFillName: String;
    public var flyingInsects: Array<{ var cd: Float; var dx: Float; var dy: Float; var hbe: HSpriteBE; var type: InsectType; }>;
    public var swampSeq: Int;

    public function new(p: pr.Level, map: LevelMap) {
        this.swampSeq = 0;
        super(p, map, (cast Data.level.byId.get("SwampHeart") : Rows.LevelRow2).parallax);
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
        var wateryr: Float = 0.0;
        for (r in this.level.map.rooms) {
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "ReflectWater") {
                    wateryr = Math.max(wateryr, m.yr);
                }
            }
        }
        this.horizonY = (this.water.yMin + wateryr) * 24.0;
        this.mainY = this.horizonY;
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
        this.sbPollenFx = this.level.fx.createExternalBatch();
        this.level.scroller.addChildAt(this.sbPollenFx, Const.DP_ROOM_WALLS_BG);
        var ctx: h2d.Object = new h2d.Object(null);
        this.level.scroller.addChildAt(ctx, Const.DP_ROOM_WALLS_FX);
        var assetsFxDisplace: SpriteLib = Assets.fxDisplace;
        if (assetsFxDisplace.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbDisplaceFx = new HSpriteBatch(assetsFxDisplace.pages[0], ctx);
        this.sbDisplaceFx.hasRotationScale = true;
        this.sbDisplaceFx.smooth = true;
        (cast this.sbDisplaceFx.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        var fxMamaTick: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxMamaTick);
        if (fxMamaTick != null) {
            if (fxMamaTick.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.mTickVfxTop = new HSpriteBatch(fxMamaTick.pages[0], null);
            this.mTickVfxTop.hasRotationScale = true;
            this.level.scroller.addChildAt(this.mTickVfxTop, Const.DP_FOREGROUND_FX);
            if (fxMamaTick.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.mTickVfxNormal = new HSpriteBatch(fxMamaTick.pages[0], null);
            this.mTickVfxNormal.hasRotationScale = true;
            this.level.scroller.addChildAt(this.mTickVfxTop, Const.DP_FOREGROUND);
        }
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
        this.junkMode = JunkMode.None;
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: cast(this.lmap.infos.props.propsInnerGlow, Int), outer: this.lmap.infos.props.propsOuterGlow };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        var glowShader: GlowKey = new GlowKey(colorsData);
        this.groupBackWallProps.addShader(glowShader);
        this.flyingInsects = new Array();
        this.flipPlantsVertically = false;
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
        this.renderForeground();
    }

    public function addWater(): Void {
        var _capturedThis: level.disp.SwampHeart = this;
        var w: light.Water = new light.Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        w.shader.normal = t;
        var tile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/swampHeartWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        tile.setSize(Math.ceil(lmapBounds.xMax - lmapBounds.xMin), tile.height);
        var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
        g.x = 0.0;
        g.y = this.horizonY;
        g.scaleY = (this.frontY - this.horizonY) / tile.height;
        g.set_tileWrap(true);
        g.blendMode = h2d.BlendMode.None;
        (cast ((g : h2d.Drawable).addShader(w.shader)) : shader.SSReflection);
        this.level.scroller.hasReflectBg = false;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.reflectFarY = this.horizonY;
        this.level.scroller.reflectedDefaultY = this.horizonY;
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
        var e: libs.heaps.Emitter = new libs.heaps.Emitter("waterWave", 60);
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
        while (i < 8) {
            i++;
            var this2: level.disp.SwampHeart = this;
            var level2: pr.Level = this2.level;
            var levelViewport: Viewport = this2.level.viewport;
            var wid2: Int = levelViewport.wid;
            var value2: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var this3: level.disp.SwampHeart = this;
            var level3: pr.Level = this3.level;
            var levelViewport2: Viewport = this3.level.viewport;
            var realX2: Float = levelViewport2.realX;
            var wid3: Int = levelViewport2.wid;
            var wid4: Float = levelViewport2.wid;
            var wid5: Float = Math.random() * (realX2 + wid4 * 0.5 + 100.0 - value2);
            var x: Float = value2 + wid5;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var emitter: libs.heaps.Emitter = e;
            var hei2: Float = emitter.hei;
            var hei: Float = y3 + emitter.hei;
            var value3: Float = Math.random() * (hei - 1.0 - y2);
            var y: Float = y2 + value3;
            var emitter2: libs.heaps.Emitter = e;
            var y4: Float = emitter2.y;
            var hei4: Float = y - emitter2.y;
            var emitter3: libs.heaps.Emitter = e;
            var hei3: Float = emitter3.hei;
            var z: Float = hei4 / emitter3.hei;
            var this4: level.disp.SwampHeart = this;
            var level4: pr.Level = this4.level;
            this4.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
    };
        var levelFx2: Fx = this.level.fx;
        var x4: Null<Float> = null;
        var y6: Null<Float> = null;
        var tickS2: Null<Float> = null;
        var e1: libs.heaps.Emitter = new libs.heaps.Emitter("waterHalo", 60);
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
    }

    public function renderForeground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var self: SwampHeart = this;
        var levelSlib: SpriteLib = this.level.slib;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in (levelSlib.groups.get("waterJunk/waterJunk") : LibGroup).anim) {
            tiles.push(self.level.slib.getTile("waterJunk/waterJunk", item, 0.0, 1.0, null));
        }
        var waterJunk: Array<h2d.Tile> = tiles;
        var nlayers: Int = 3;
        var p: ParallaxBatch = super.createParallaxBatch(t, Const.DP_FOREGROUND);
        p.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p, "MainFrontWalls");
        var l: ParallaxLayer;
        var y: Float;
        var from: Float;
        var to: Float;
        for (i in 0...nlayers) {
            var sx: Float = 1.0 + i * 0.1;
            l = p.createLayer(0, sx, 1.0);
            var value: Float = (this.water.yMin + i + 2.0) * 24.0;
            var rng2: Rand = this.rng;
            var flag: Null<Bool> = true;
            if (flag == null) {
                flag = false;
            }
            var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            var n: Int = (Std.int(seed) & 1073741823) % 10007;
            var value2: Float = n / 10007.0 * 6.0;
            var n2: Int;
            if (cast(flag, Bool)) {
                var seed2: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed2;
                n2 = ((Std.int(seed2) & 1073741823) : Int) % 2 * 2 - 1;
            } else {
                n2 = 1;
            }
            y = value + value2 * n2;
            var rng3: Rand = this.rng;
            var seed3: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed3;
            from = (this.water.xMin + (3 + ((Std.int(seed3) & 1073741823) : Int) % 5)) * 24.0;
            var rng4: Rand = this.rng;
            var seed4: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = seed4;
            to = (this.water.xMax + ((Std.int(seed4) & 1073741823) : Int) % 5) * 24.0;
            var randMin: Int = -10;
            var randMax: Int = 150;
            l.hfillRand(waterJunk, y, from, to, randMin, randMax, this.rng.random);
        }
        var self2: SwampHeart = this;
        var levelSlib2: SpriteLib = this.level.slib;
        var tiles2: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item2 in (levelSlib2.groups.get("waterRock") : LibGroup).anim) {
            tiles2.push(self2.level.slib.getTile("waterRock", item2, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = tiles2;
        var self3: SwampHeart = this;
        var levelSlib3: SpriteLib = this.level.slib;
        var boats: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item3 in (levelSlib3.groups.get("boat") : LibGroup).anim) {
            boats.push(self3.level.slib.getTile("boat", item3, 0.0, 1.0, null));
        }
        var rocksAndBoats: Array<h2d.Tile> = rocks.concat(boats);
        nlayers = 3;
        for (i in 0...nlayers) {
            p = super.createParallaxBatch(t, Const.DP_FOREGROUND);
            p.blendMode = h2d.BlendMode.None;
            var s: Reflected = new Reflected((i + 4 + this.water.yMin) * 24.0);
            (cast p.addShader(s) : Reflected);
            super.applyLayerConf(p, "MainFrontWalls");
            var sx: Float = 1.0 + i * 0.1;
            l = p.createLayer(0, sx, 1.0);
            y = (this.water.yMin + i + 2.0) * 24.0;
            var rng5: Rand = this.rng;
            var seed5: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = seed5;
            from = (this.water.xMin + (3 + ((Std.int(seed5) & 1073741823) : Int) % 5)) * 24.0;
            var rng6: Rand = this.rng;
            var seed6: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = seed6;
            to = (this.water.xMax + ((Std.int(seed6) & 1073741823) : Int) % 5) * 24.0;
            l.hfill(i > 0 ? rocksAndBoats : rocks, y + 3.0, from, to, 0.1 * (nlayers - i) / (nlayers - 1), this.rng.random, null);
        }
        this.createInsects(InsectType.Big, 1);
        this.createInsects(InsectType.Medium, 3);
    }

    public override function update(): Void {
        if (!this.cd.fastCheck.exists(675282944)) {
            var cd2: Cooldown = this.cd;
            cd2._setCd(675282944, Math.POSITIVE_INFINITY * this.cd.baseFps, false, null);
            var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
            if (installMaskCacheDirty) {
                var installMask: Int;
                installMask = 0;
                var n: Int;
                n = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                installMaskCacheDirty = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            var badSeed: tool.DLCId = tool.DLCId.BadSeed;
            switch (badSeed) {
                case RiseOfTheGiant:
                    installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                case Purple:
                    installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
            }
            if (!installMaskCacheDirty) {
                this.delayer.addS(null, function() {
        var installMaskCacheDirty2: Bool = tool.DLC.installMaskCacheDirty;
        if (installMaskCacheDirty2) {
            var installMask2: Int = 0;
            var n2: Int = 1;
            for (allEnum2 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum2))) {
                    installMask2 = installMask2 | n2;
                }
                n2 = n2 << 1;
            }
            tool.DLC.installMask = installMask2;
            installMaskCacheDirty2 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var badSeed2: tool.DLCId = tool.DLCId.BadSeed;
        switch (badSeed2) {
            case RiseOfTheGiant:
                installMaskCacheDirty2 = tool.DLC.installMask & 1 != 0;
            case BadSeed:
                installMaskCacheDirty2 = tool.DLC.installMask & 2 != 0;
            case FatalFalls:
                installMaskCacheDirty2 = tool.DLC.installMask & 4 != 0;
            case TheQueenAndTheSea:
                installMaskCacheDirty2 = tool.DLC.installMask & 8 != 0;
            case Purple:
                installMaskCacheDirty2 = tool.DLC.installMask & 16 != 0;
        }
        if (!installMaskCacheDirty2) {
            this.spawnPirates();
        }
    }, 10.0 + 10.0 * (null == null ? Math.random() : (null : () -> Dynamic)()));
            }
        }
        super.update();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        for (insect in this.flyingInsects) {
            insect.hbe.visible = false;
            var cd: Float;
            cd = insect.cd - 1.0;
            insect.cd = cd;
            if (cd > 0.0) {
                continue;
            }
            if (insect.cd == 0.0) {
                this.resetInsect(insect);
            }
            insect.hbe.visible = true;
            insect.dy = Math.sin(Math.PI * insect.cd / 100.0) * 0.5;
            var x: Float;
            x = insect.hbe.x + insect.dx * this.tmod;
            var y: Float;
            y = insect.hbe.y + insect.dy * this.tmod;
            var insectHbe: HSpriteBE;
            insectHbe = insect.hbe;
            insectHbe.x = x;
            insectHbe.y = y;
            var flag: Bool;
            if (insect.dx > 0.0) {
                var levelViewport: Viewport;
                levelViewport = this.level.viewport;
                flag = x > levelViewport.realX + levelViewport.wid * 0.5 + 50.0;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (!flag) {
                if (insect.dx < 0.0) {
                    var levelViewport2: Viewport;
                    levelViewport2 = this.level.viewport;
                    flag2 = x < levelViewport2.realX - levelViewport2.wid * 0.5 - 50.0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
            if (flag2) {
                insect.cd = 50 + Std.random(351);
            }
        }
    }

    public override function parallaxHFill(p: ParallaxGroup, tiles: Array<h2d.Tile>, inf: Rows.LevelParallaxRow, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), y: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
        this.parallaxVFillName = inf.name == "SHTreeE" ? null : inf.tileName;
        super.parallaxHFill(p, cast tiles, inf, rng, onAdd, this.horizonY, null);
    }

    public override function getParallaxOnAddCallback(p: ParallaxGroup, tiles: Array<h2d.Tile>, inf: Rows.LevelParallaxRow): ((Float, Null<Float>, Int) -> Void) {
        var fn: ((Float, Float, Int) -> Void) = (function(value: Float, __a1: Float, __a2: Int): Void {
            var vTiles: Array<h2d.Tile> = cast tiles;
            var props2: Rows.LevelParallaxRowProps = inf.props;
            if (props2.vFillAngle != null) {
                vTiles = [this.level.slib.getTile(this.parallaxVFillName, __a2, 0.0, 1.0, null)];
            } else {
                if (this.parallaxVFillName != null) {
                    var str: String;
                    str = '${this.parallaxVFillName}_${__a2}_Top';
                    var this2: SwampHeart;
                    this2 = this;
                    var levelSlib: SpriteLib;
                    levelSlib = this.level.slib;
                    var tiles2: Array<h2d.Tile>;
                    tiles2 = ([] : Array<h2d.Tile>);
                    for (item in (str == null ? levelSlib.currentGroup : levelSlib.groups.get(str)).anim) {
                        tiles2.push(this2.level.slib.getTile(str, item, 0.0, 1.0, null));
                    }
                    vTiles = cast tiles2;
                }
            }
            var props3: Rows.LevelParallaxRowProps = inf.props;
            var xOffset: Float = (props3.vFillAngle != null ? -tiles[__a2].height * Math.tan(cast(inf.props.vFillAngle, Float) * 0.01745329238) : 0.0);
            p.vfill(vTiles, value, __a1 - tiles[__a2].height, p.bounds.yMin, null, this.rng.random, null, xOffset);
        });
        var fn2: ((Float, Null<Float>, Int) -> Void);
        fn2 = fn;
        return fn2;
    }

    public override function initCloudShader(): Void {
        super.initCloudShader();
        this.cloudShader.speed = 0.033;
        this.cloudShader.contrib = 0.75;
        var cloudShader: Foggy = this.cloudShader;
        cloudShader.mode = 2;
        this.cloudShader.alpha = 0.5;
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        var cd2: Cooldown = this.cd;
        var flag: Bool;
        var cd90: Cooldown = this.cd;
        var value: Float = (0.5 + Math.random() * 0.4) * cd90.baseFps;
        if (cd2.fastCheck.exists(683671552)) {
            flag = true;
        } else {
            cd2._setCd(683671552, value, false, null);
            flag = false;
        }
        if (!flag) {
            var swampSeq: Int = ++this.swampSeq;
            var z: Float = (swampSeq % 2 == 0 ? 0.3 + Math.random() * 0.2 : 0.1 + Math.random() * 0.1);
            var levelFx: Fx = this.level.fx;
            var value2: Null<Float> = cast 24;
            if (value2 == null) {
                value2 = 200.0;
            }
            var viewport2: Viewport = levelFx.viewport;
            var value3: Float = viewport2.realX - viewport2.wid * 0.5 - cast(value2, Float);
            var viewport3: Viewport = levelFx.viewport;
            var value4: Float = viewport3.realX + viewport3.wid * 0.5 + cast(value2, Float);
            var px: Float = value3 + Math.random() * (value4 - value3) + levelFx.viewport.dx * 65.0;
            var levelViewport: Viewport = this.level.viewport;
            var py: Float = levelViewport.realY - levelViewport.hei * 0.5 - 24.0 + this.level.viewport.dy * 65.0;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var p: HParticle = this.level.fx.allocExternal(this.sbPollenFx, assetsFxTile._Swamp_Pollen[Std.random(assetsFxTile._Swamp_Pollen.length)], px, py, (null : { var __alloc: Int; }));
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            p.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 10.0 + Math.random() * 2.5);
            p.scaleX = p.scaleY = 0.5;
            p.dx = (0.1 + Math.random() * 0.19999999999999998) * -1.0;
            p.dy = 0.3 + Math.random() * 0.10000000000000003;
            p.gx = Math.random() * 0.005;
            p.gy = Math.random() * 0.005;
            p.dr = Math.PI * 0.01;
            p.set_lifeS(2.5 + Math.random() * 2.5);
            p.data0 = z;
            p.onUpdate = this.level.fx._parallax;
        }
        var cd3: Cooldown = this.cd;
        var value5: Float = 0.1 * this.cd.baseFps;
        var flag2: Bool;
        if (cd3.fastCheck.exists(687865856)) {
            flag2 = true;
        } else {
            cd3._setCd(687865856, value5, false, null);
            flag2 = false;
        }
        if (!flag2) {
            var i: Int = 0;
            while (i < 10) {
                i++;
                var levelViewport2: Viewport;
                levelViewport2 = this.level.viewport;
                var value6: Float;
                value6 = levelViewport2.realX - levelViewport2.wid * 0.5 - 300.0;
                var levelViewport3: Viewport;
                levelViewport3 = this.level.viewport;
                var hiX: Float = levelViewport3.realX + levelViewport3.wid * 0.5 + 300.0;
                var x: Float = value6 + Math.random() * (hiX - value6);
                var value7: Float;
                value7 = this.level.scroller.reflectFarY - 24.0;
                var value8: Float;
                value8 = this.level.scroller.reflectNearY - 10.0;
                var value9: Float;
                value9 = Math.random() * (value8 - value7);
                var y: Float;
                y = value7 + value9;
                var levelViewport4: Viewport;
                levelViewport4 = this.level.viewport;
                var value10: Float;
                value10 = x - levelViewport4.x;
                var value11: Float;
                value11 = (value10 < 0.0 ? -value10 : value10);
                var flag3: Bool;
                if ((levelViewport4.wid >> 1) + 240 >= value11) {
                    var value12: Float;
                    value12 = y - levelViewport4.y;
                    flag3 = (value12 < 0.0 ? -value12 : value12) <= ((levelViewport4.hei >> 1) + 240 : Float);
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    this.level.fx.swampInsects(x, y, 0);
                }
            }
        }
        var cd4: Cooldown = this.cd;
        var value13: Float = 0.2 * this.cd.baseFps;
        var flag4: Bool;
        if (cd4.fastCheck.exists(692060160)) {
            flag4 = true;
        } else {
            cd4._setCd(692060160, value13, false, null);
            flag4 = false;
        }
        var flag5: Bool;
        if (!flag4) {
            var levelViewport5: Viewport = this.level.viewport;
            flag5 = this.level.scroller.reflectFarY - 300.0 <= levelViewport5.realY + levelViewport5.hei * 0.5;
        } else {
            flag5 = false;
        }
        if (flag5) {
            var k: Int = 0;
            var value14: Float = this.level.viewport.wid / 24.0;
            var n: Int;
            if (value14 > 0.0) {
                var n2: Int;
                n2 = Std.int(value14 + 0.5);
                n = (n2 < value14 ? n2 + 1 : n2);
            } else {
                if (value14 < 0.0) {
                    var n3: Int;
                    n3 = Std.int(value14 - 0.5);
                    n = (n3 < value14 ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            while (k < n) {
                var i: Int = k;
                k++;
                var levelViewport6: Viewport;
                levelViewport6 = this.level.viewport;
                var cx: Int;
                cx = Std.int((levelViewport6.realX - levelViewport6.wid * 0.5) / 24.0) + i;
                var cy: Int;
                cy = Std.int(this.level.scroller.reflectFarY / 24.0) - 1;
                var flag6: Bool;
                if (!(this.lmap.hasCollEq(cx, cy, 225, 1))) {
                    flag6 = !(this.lmap.hasCollEq(cx - 1, cy, 225, 1));
                } else {
                    flag6 = false;
                }
                var flag7: Bool;
                if (flag6) {
                    flag7 = !(this.lmap.hasCollEq(cx + 1, cy, 225, 1));
                } else {
                    flag7 = false;
                }
                if (flag7) {
                    this.level.fx.dispSwamp((cx + 0.5) * 24.0, cy * 24, this.sbDisplaceFx);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbPollenFx: HSpriteBatch = this.sbPollenFx;
        if (sbPollenFx != null && sbPollenFx.parent != null) {
            sbPollenFx.parent.removeChild(sbPollenFx);
        }
        var sbWaterFx: HSpriteBatch = this.sbWaterFx;
        if (sbWaterFx != null && sbWaterFx.parent != null) {
            sbWaterFx.parent.removeChild(sbWaterFx);
        }
        var sbDisplaceFx: HSpriteBatch = this.sbDisplaceFx;
        if (sbDisplaceFx != null && sbDisplaceFx.parent != null) {
            sbDisplaceFx.parent.removeChild(sbDisplaceFx);
        }
        var mTickVfxTop: HSpriteBatch = this.mTickVfxTop;
        if (mTickVfxTop != null && mTickVfxTop.parent != null) {
            mTickVfxTop.parent.removeChild(mTickVfxTop);
        }
        var mTickVfxNormal: HSpriteBatch = this.mTickVfxNormal;
        if (mTickVfxNormal != null && mTickVfxNormal.parent != null) {
            mTickVfxNormal.parent.removeChild(mTickVfxNormal);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.FxMamaTick);
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        this.createInsects(InsectType.Small, 5);
        this.addWater();
        this.addWallDeco(3);
        this.addWallDeco(1);
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.5;
        var threshold: Float = 0.25;
        var selector: Selector = new Selector(64, 285475008, Compare.Equal, null, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
        for (rect in rects) {
            for (x in 0...rect.wid) {
                for (y in 0...rect.hei) {
                    var perlin2: Float = (perlin.perlin(this.level.map.seed, x * scale, y * scale, 4) + 1.0) * 0.5;
                    if (perlin2 < threshold) {
                        var px: Int;
                        px = (rect.x + x) * 24;
                        var py: Int;
                        py = (rect.y + y) * 24;
                        t = this.level.slib.getTileRandom("wallStampBranch", cast 0, cast 0, this.rng.random, null);
                        super.addPixelTile(this.groupFrontWallProps, t, px, py, 262144, 262152, 64, null, null, null);
                    }
                }
            }
        }
    }

    public function addWallDeco(dir: Int): Void {
        var rmap: RandMap;
        var th: Float;
        var i: Int;
        var data: Float;
        var px: Int;
        var py: Int;
        var t: h2d.Tile;
        var hei: Int;
        var noise_freqs: Array<Float> = [1.0, 2.0, 4.0, 8.0, 16.0, 32.0];
        var noise_weights: Array<Float> = [0.2, 0.5, 1.0, 0.7, 0.5, 0.4];
        var density: Float = 0.25;
        var outsideSel: Selector = new Selector(0, 262474, Compare.Equal, null, null);
        var wallSel: Selector = new Selector(64, 64, Compare.Equal, null, null);
        var segs: Array<Segment> = this.lmap.parser.getTransitionSegments(dir, wallSel, outsideSel);
        for (s in segs) {
            rmap = new RandMap(s.b.y - s.a.y, noise_freqs, noise_weights, this.rng.rand);
            th = rmap.getDensityThreshold(density);
            i = 0;
            while (i < s.b.y - s.a.y) {
                data = rmap.data[i];
                if (data >= th) {
                    px = s.a.x * 24;
                    py = (s.a.y + i) * 24;
                    t = this.level.slib.getTileRandom((Math.random() >= 0.7 ? "sideCabin" : "sideBranch"), cast 1, cast 0, this.rng.random, null);
                    if (dir == 1) {
                        t.flipX();
                    }
                    hei = Math.ceil(t.height / 24.0);
                    if (s.b.y - s.a.y - i < hei) {
                        break;
                    }
                    super.addPixelTile(this.groupBackWallProps, t, px, py, 262144, null, null, null, null, null);
                    i += hei;
                } else {
                    i++;
                }
            }
        }
    }

    public function createInsects(type: InsectType, count: Int): Void {
        var str: String = "";
        var group2: String;
        var group: String;
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            str = "Cannot access tile when there is multiple pages";
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(levelSlib.pages[0], null);
        hSpriteBatch.hasRotationScale = true;
        var levelScroller: LightedLayers = this.level.scroller;
        var enumIndex: Int = Type.enumIndex(type);
        switch (enumIndex) {
            case 0:
                enumIndex = Const.DP_FOREGROUND;
            case 1:
                enumIndex = Const.DP_FOREGROUND;
            case 2:
                enumIndex = Const.DP_BACKGROUND;
        }
        levelScroller.addChildAt(hSpriteBatch, enumIndex);
        var i: Int = 0;
        while (i < count) {
            i++;
            switch (type) {
                case Big:
                    group = "insectBig";
                    group2 = group;
                case Medium:
                    group = "insectMedium";
                    group2 = group;
                case Small:
                    group = "insectSmall";
                    group2 = group;
                default:
                    group2 = str;
            }
            var levelSlib2: SpriteLib = this.level.slib;
            if (hSpriteBatch.tile.isDisposed() && levelSlib2.pages.length == 1) {
                hSpriteBatch.tile.setTexture(levelSlib2.pages[0].innerTex);
            }
            var hbe: HSpriteBE = new HSpriteBE(hSpriteBatch, levelSlib2, group2, 0);
            var hbePivot: SpritePivot = hbe.pivot;
            hbePivot.centerFactorX = 0.0;
            hbePivot.centerFactorY = 0.0;
            hbePivot.usingFactor = true;
            hbePivot.isUndefined = false;
            hbe.updateTile();
            if (hbe._animManager == null) {
                hbe._animManager = new AnimManager(hbe);
                if (hbe.batch != null) {
                    hbe.batch.hasUpdate = true;
                }
                if (hbe.onAnimManAlloc != null) {
                    hbe.onAnimManAlloc(hbe._animManager);
                }
            }
            var animManager: AnimManager = hbe._animManager;
            var play: AnimManager = hbe._animManager.play(group2, null, null);
            play.loop(null);
            if (hbe._animManager == null) {
                hbe._animManager = new AnimManager(hbe);
                if (hbe.batch != null) {
                    hbe.batch.hasUpdate = true;
                }
                if (hbe.onAnimManAlloc != null) {
                    hbe.onAnimManAlloc(hbe._animManager);
                }
            }
            var animManager2: AnimManager = hbe._animManager;
            hbe._animManager.genSpeed = 1.0;
            var hbePivot2: SpritePivot = hbe.pivot;
            hbePivot2.centerFactorX = 0.5;
            hbePivot2.centerFactorY = 0.5;
            hbePivot2.usingFactor = true;
            hbePivot2.isUndefined = false;
            hbe.updateTile();
            var insect: { var cd: Float; var dx: Float; var dy: Float; var hbe: HSpriteBE; var type: InsectType; } = { type: type, hbe: hbe, dx: 1.0, dy: 0.0, cd: 0.0 };
            this.resetInsect(insect);
            this.flyingInsects.push(insect);
        }
    }

    public function resetInsect(insect: { var cd: Float; var dx: Float; var dy: Float; var hbe: HSpriteBE; var type: InsectType; }): Void {
        var dir: Int = 2 * Std.random(2) - 1;
        var speed: Float;
        switch (insect.type) {
            case Big:
                speed = 6.6 + Math.random() * 0.6000000000000005;
            case Medium:
                speed = 4.8 + Math.random() * 0.7000000000000002;
            case Small:
                speed = 2.9 + Math.random() * 0.3999999999999999;
        }
        insect.dx = dir * speed;
        insect.dy = 0.0;
        var insectHbe: HSpriteBE = insect.hbe;
        var x: Float;
        if (insect.dx > 0.0) {
            var levelViewport: Viewport = this.level.viewport;
            x = levelViewport.realX - levelViewport.wid * 0.5 - 50.0;
        } else {
            var levelViewport2: Viewport = this.level.viewport;
            x = levelViewport2.realX + levelViewport2.wid * 0.5 + 50.0;
        }
        var levelViewport3: Viewport = this.level.viewport;
        var y: Float = levelViewport3.realY - levelViewport3.hei * 0.5;
        var hei: Int = this.level.viewport.hei;
        var rand: Float = 0.2 + Math.random() * 0.39999999999999997;
        insectHbe.x = x;
        insectHbe.y = y + hei * rand;
        insect.hbe.scaleX = (insect.dx > 0.0 ? -1.0 : 1.0);
    }
}
