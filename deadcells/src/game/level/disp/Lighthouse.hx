// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoTransition;
import level.DecoTypes.DecoZone;
import level.DynamicBiomeDisp;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.ScrollerMovementDirection;
import libs.RandDeck;
import libs.RandMap;
import libs.heaps.HParticle;
import libs.heaps.SizedTileDecks.SizedTileDeck;
import libs.heaps.SizedTileDecks.SizedTileDecks;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Lib;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.tilemap.Compare;
import libs.tilemap.Corner;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.Segment;
import libs.tilemap.SplitMode;
import light.Scatterer;
import light.TopFx;
import light.Water;
import shader.Foggy;
import shader.GlowKey;
import shader.GradientHiLo;
import shader.LScatContrib;
import shader.NormalMap;
import shader.ReflectIgnored;
import shader.Reflected;
import shader.SSReflection;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import libs.heaps.Emitter;

class Lighthouse extends DynamicBiomeDisp {
    public var waterBounds: h2d.col.Bounds;
    public var reflectY: Float;
    public var frontY: Float;
    public var horizonCY: Int;
    public var horizonY: Float;
    public var centerX: Float;
    public var ratio: Float;
    public var sbWaterFx: HSpriteBatch;
    public var sbLightWindows: HSpriteBatch;
    public var tileRoses: Array<HSpriteBE>;
    public var sbRoses: HSpriteBatch;
    public var groupAlpha: StaticGeometryGroup;
    public var sbAddTop: TopFx;
    public var sbTop: TopFx;
    public var sbTopSmog: TopFx;
    public var sbTopSmogEmitter: HSpriteBatch;
    public var sbBottom: HSpriteBatch;
    public var manager: en.AmazonManager;
    public var ideck: RandDeck<Int>;
    public var fireUnitWidth: Int;
    public var glowShader: GlowKey;
    public var tw2: Tweenie;
    public var reflectedHero: Bool;
    public var fireSB: HSpriteBatch;
    public var fire2SB: HSpriteBatch;
    public var fireSBBack: HSpriteBatch;
    public var smogEmitter: Emitter;
    public var smogEmitterVerticalOffsetCase: Float;
    public var flameFxArray: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var flameFxArray2: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var smogFx: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var flameFxBackArray: Array<{ var baseScale: Float; var hbe: HSpriteBE; }>;
    public var fireMaxEntities: Int;
    public var incFlamePool: Int;
    public var fireVerticalRange: Int;
    public var fireMinSpeedForVerticalRange: Float;
    public var fireMaxSpeedForVerticalRange: Float;
    public var smogGradientSB: HSpriteBatch;
    public var smogGradient: HSpriteBE;
    public var smogGradientSquare: HSpriteBE;
    public var smogGradientName: String;
    public var smogGradientSquareName: String;
    public var smogGradientImageWidth: Int;
    public var smogGradientImageHeight: Int;
    public var smogGradientHeight: Float;
    public var smogGradientSquareImageHeight: Int;
    public var smogGradientSquareHeight: Float;
    public var smogGradientOffset: Float;
    public var smogGradientColor: Int;
    public var smogGradientMaxAlpha: Float;
    public var smogGradientFrontSB: HSpriteBatch;
    public var smogGradientFront: HSpriteBE;
    public var smogGradientFrontSquare: HSpriteBE;
    public var smogGradientFrontHeight: Float;
    public var smogGradientFrontSquareHeight: Float;
    public var smogGradientFrontOffset: Float;
    public var smogGradientFrontColor: Int;
    public var smogGradientFrontMaxAlpha: Float;
    public var smogGradientStarted: Bool;
    public var smogGradiengBossRoomScale: Float;
    public var smogGradiengBossRoomAlpha: Float;
    public var fireDarkColor: Int;
    public var fireLightColor: Int;

    public function new(p: pr.Level, m: LevelMap, biome1: String, biome2: String) {
        this.fireLightColor = 16777164;
        this.fireDarkColor = 60047;
        this.smogGradiengBossRoomAlpha = 0.9;
        this.smogGradiengBossRoomScale = 0.25;
        this.smogGradientStarted = false;
        this.smogGradientFrontMaxAlpha = 1.0;
        this.smogGradientFrontColor = 0;
        this.smogGradientFrontOffset = 72.0;
        this.smogGradientFrontSquareHeight = 640.0;
        this.smogGradientFrontHeight = 144.0;
        this.smogGradientMaxAlpha = 1.0;
        this.smogGradientColor = 0;
        this.smogGradientOffset = -36.0;
        this.smogGradientSquareHeight = 640.0;
        this.smogGradientSquareImageHeight = 2;
        this.smogGradientHeight = 168.0;
        this.smogGradientImageHeight = 2;
        this.smogGradientImageWidth = 128;
        this.smogGradientSquareName = "fxSquareWhite";
        this.smogGradientName = "alphaRamp";
        this.fireMaxSpeedForVerticalRange = 2.0;
        this.fireMinSpeedForVerticalRange = 1.0;
        this.fireVerticalRange = 3;
        this.incFlamePool = -1;
        this.fireMaxEntities = 50;
        this.flameFxBackArray = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.smogFx = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.flameFxArray2 = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.flameFxArray = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.smogEmitterVerticalOffsetCase = -2.0;
        this.reflectedHero = false;
        this.fireUnitWidth = 15;
        this.ideck = new RandDeck(null);
        Assets.loadAtlas(DynamicLoadAtlas.FxServante);
        var blendConf: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; } = { blendLights: true, blendCamDust: true, blendCamFog: true, blendAmbientFog: true, blendAmbient: true, blendGroundSmoke: true, blendShadows: true };
        this.tileRoses = ([] : Array<HSpriteBE>);
        super(p, m, biome1, biome2, blendConf, (cast Data.level.byId.get("Lighthouse") : Rows.LevelRow2).parallax);
        this.tw = new Tweenie(60.0);
        this.tw2 = new Tweenie(60.0);
        this.groupAlpha = new StaticGeometryGroup([this.level.slib], null);
        this.groupAlpha.setBlendMode(h2d.BlendMode.Alpha);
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
        this.waterBounds = bounds;
        this.horizonY = this.waterBounds.yMin - 48.0;
        this.reflectY = this.waterBounds.yMin * 24.0;
        this.frontY = this.waterBounds.yMax * 24.0;
        super.addGroupToScroller(this.groupAlpha, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupAlpha, ScrollerMovementDirection.Under);
        super.moveGroupInScroller(this.groupBackProps, ScrollerMovementDirection.Under);
        this.sbAddTop = new TopFx(null);
        this.sbAddTop.blendMode = h2d.BlendMode.Add;
        this.level.scroller.addChildAt(this.sbAddTop, Const.DP_FOREGROUND_FX);
        this.sbTop = new TopFx(null);
        this.level.scroller.addChildAt(this.sbTop, Const.DP_FOREGROUND_FX);
        this.sbTopSmog = new TopFx(null);
        this.level.scroller.addChildAt(this.sbTopSmog, Const.DP_FOREGROUND_FX);
        var levelSlib2: SpriteLib = this.level.slib;
        if (levelSlib2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbRoses = new HSpriteBatch(levelSlib2.pages[0], null);
        this.sbRoses.hasRotationScale = true;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbTopSmogEmitter = new HSpriteBatch(assetsFx.pages[0], this.sbTopSmog);
        this.sbTopSmogEmitter.hasRotationScale = true;
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbLightWindows = new HSpriteBatch(levelSlib.pages[0], null);
        this.sbLightWindows.hasRotationScale = true;
        this.sbLightWindows.blendMode = h2d.BlendMode.Add;
        (cast this.sbLightWindows.addShader(new ReflectIgnored()) : ReflectIgnored);
        this.level.scroller.addChildAt(this.sbLightWindows, Const.DP_ROOM_BACK);
        this.level.scroller.under(this.sbLightWindows);
        super.moveGroupInScroller(this.groupBackProps, ScrollerMovementDirection.Under);
        this.fxTorch = "fxTorchYellow";
        this.fxCauldron = "fxTorchBlue";
        this.fxBrasero = "fxTorchYellow";
        var s: TopFx = new TopFx(null);
        this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbWaterFx = new HSpriteBatch(assetsFx2.pages[0], s);
        this.sbWaterFx.hasRotationScale = true;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 3400932, outer: 2599080 }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.glowShader = new GlowKey(colorsData);
        this.groupBackWallProps.addShader(this.glowShader);
        if (this.level.listCurrentQuadElements != null) {
            for (entity in this.level.listCurrentQuadElements) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var entityCx: Int;
                entityCx = entity.cx;
                var entityCy: Int;
                entityCy = entity.cy;
                var decoGrid: Array<Int>;
                decoGrid = lmap.decoGrid;
                var wid3: Int;
                wid3 = lmap.wid;
                var n: Int;
                n = entityCx + entityCy * lmap.wid;
                var wid2: Int;
                wid2 = lmap.wid;
                decoGrid[n] = lmap.decoGrid[entityCx + entityCy * lmap.wid] | 262144;
            }
        }
        this.computeHorizonY();
        var randDeckFireWidthMin: Int = Std.int(this.level.viewport.wid / 2.0 / this.fireUnitWidth) * -1;
        var randDeckFireWidthMax: Int = Std.int(this.level.viewport.wid / 2.0 / this.fireUnitWidth);
        for (i in randDeckFireWidthMin...randDeckFireWidthMax) {
            this.ideck.push(i);
        }
        this.ideck.shuffle();
    }

    public static function invLerp(a: Float, b: Float, value: Float, clamp: Bool = false): Float {
        var val: Float = (value - a) / (b - a);
        if (clamp) {
            if (val < 0.0) {
                return 0.0;
            }
            return (val > 1.0 ? 1.0 : val);
        }
        return val;
    }

    public function computeHorizonY(): Void {
        var rooms: Array<Room> = cast this.lmap.rooms;
        var entranceRooms: Array<Room> = ([] : Array<Room>);
        for (room in rooms) {
            if (room.name == "start") {
                entranceRooms.push(room);
            }
        }
        if (entranceRooms.length > 0) {
            var entranceRoom: Room = entranceRooms[0];
            var entrance: Marker = entranceRoom.getMarker("SpecialEquipment", null);
            this.horizonCY = this.lmap.getGroundY(entranceRoom.x + entrance.cx, entranceRoom.y + entrance.cy) + 1;
            this.centerX = (entranceRoom.x + entrance.cx + entrance.width / 2.0) * 24.0;
        } else {
            this.horizonCY = 0;
        }
        this.horizonY = this.horizonCY * 24;
    }

    public function addWater(): Void {
        var w: Water = new Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        w.shader.normal = t;
        var tile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/lighthouseWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        tile.setSize(Math.ceil(lmapBounds.xMax - lmapBounds.xMin), tile.height);
        var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
        g.x = 0.0;
        g.y = this.reflectY;
        g.scaleY = (this.frontY - this.reflectY) / tile.height;
        g.set_tileWrap(true);
        g.blendMode = h2d.BlendMode.None;
        (cast g.addShader(w.shader) : SSReflection);
        this.level.scroller.hasReflectBg = false;
        this.level.scroller.reflectFarY = this.reflectY;
        this.level.scroller.reflectedDefaultY = this.reflectY + 48.0;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.addChildAt(w, Const.DP_BACKGROUND);
        var y: Float = this.reflectY + 24.0;
        var levelFx: Fx = this.level.fx;
        var nx: Null<Float> = null;
        var ny: Null<Float> = null;
        var nt: Null<Float> = null;
        var e: Emitter = new Emitter("waterWave", 60);
        if (nx != null) {
            e.x = cast(nx, Float);
        }
        if (ny != null) {
            e.y = cast(ny, Float);
        }
        if (nt != null) {
            e.tickS = cast(nt, Float);
        }
        e.padding = 100;
        levelFx.emitters.push(e);
        e.activeCond = () -> {
        var viewport: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || (viewport.x - (viewport.wid >> 1) - padding) > x2 + e.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || (viewport.y - (viewport.hei >> 1) - padding) > y2 + e.hei) {
            return false;
        }
        return true;
    };
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var wid: Null<Float> = lmapBounds2.xMax - lmapBounds2.xMin;
        var hei3: Null<Float> = this.frontY - this.reflectY;
        e.x = 0.0;
        e.y = this.reflectY + 48.0;
        if (wid != null) {
            e.wid = cast(wid, Float);
        }
        if (hei3 != null) {
            e.hei = cast(hei3, Float);
        }
        if (hei3 == null && wid != null) {
            e.hei = cast(wid, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 15) {
            i++;
            var levelViewport: Viewport = this.level.viewport;
            var value: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var levelViewport2: Viewport = this.level.viewport;
            var varMaxX: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
            var x: Float = value + Math.random() * (varMaxX - value);
            var y2: Float = e.y;
            var y3: Float = e.y;
            var hei: Float = e.hei;
            var top: Float = y3 + hei - 1.0;
            var y: Float = y2 + Math.random() * (top - y2);
            var z: Float = (y - e.y) / e.hei;
            this.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
        return;
    };
        var levelFx2: Fx = this.level.fx;
        var nx1: Null<Float> = null;
        var ny1: Null<Float> = null;
        var nt1: Null<Float> = null;
        var e1: Emitter = new Emitter("waterHalo", 60);
        if (nx1 != null) {
            e1.x = cast(nx1, Float);
        }
        if (ny1 != null) {
            e1.y = cast(ny1, Float);
        }
        if (nt1 != null) {
            e1.tickS = cast(nt1, Float);
        }
        e1.padding = 100;
        levelFx2.emitters.push(e1);
        e1.activeCond = () -> {
        var viewport: Viewport = levelFx2.viewport;
        var x2: Float = e1.x;
        var y2: Float = e1.y;
        var padding: Int = e1.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || (viewport.x - (viewport.wid >> 1) - padding) > x2 + e1.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || (viewport.y - (viewport.hei >> 1) - padding) > y2 + e1.hei) {
            return false;
        }
        return true;
    };
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var wid2: Null<Float> = lmapBounds3.xMax - lmapBounds3.xMin;
        var hei4: Null<Float> = this.frontY - this.reflectY;
        e1.x = 0.0;
        e1.y = this.reflectY;
        if (wid2 != null) {
            e1.wid = cast(wid2, Float);
        }
        if (hei4 != null) {
            e1.hei = cast(hei4, Float);
        }
        if (hei4 == null && wid2 != null) {
            e1.hei = cast(wid2, Float);
        }
        e1.tickS = 0.25;
        e1.onUpdate = () -> {
        var levelViewport: Viewport = this.level.viewport;
        var value2: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
        var levelViewport2: Viewport = this.level.viewport;
        var value3: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
        var x: Float = value2 + Math.random() * (value3 - value2);
        var y2: Float = e1.y;
        var y3: Float = e1.y;
        var hei: Float = e1.hei;
        var top: Float = y3 + hei - 1.0;
        var y: Float = y2 + Math.random() * (top - y2);
        var z: Float = (y - e1.y) / e1.hei;
        this.level.fx.waterHalo(this.sbWaterFx, x, y, z, null);
        return;
    };
    }

    public function renderRockBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var self: Lighthouse = this;
        var levelSlib: SpriteLib = this.level.slib;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in (levelSlib.groups.get("bgRock") : LibGroup).anim) {
            tiles.push(self.level.slib.getTile("bgRock", item, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = tiles;
        var nlayers: Int = 2;
        for (i in 0...nlayers) {
            var y: Float = this.reflectY - 48.0 + (i + 1) * 24;
            var p: ParallaxBatch = super.createParallaxBatch(t, Const.DP_BACKGROUND);
            (cast p.addShader(new Reflected(y)) : Reflected);
            p.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(p, "MainFrontWalls", false, this.ratio);
            var sx: Float = 0.995 + i * 0.015;
            var l: ParallaxLayer = p.createLayer(0, sx, 1.0);
            l.hfill(rocks, y + 2.0, cast 0, (this.lmap.wid * 24 : Float), 0.5, this.rng.random, null);
        }
    }

    public function renderForeground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var this2: Lighthouse = this;
        var levelSlib: SpriteLib = this.level.slib;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in (levelSlib.groups.get("waterRock") : LibGroup).anim) {
            tiles.push(this2.level.slib.getTile("waterRock", item, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = tiles;
        var nlayers: Int = 3;
        var p: ParallaxBatch;
        var sx: Float;
        var l: ParallaxLayer;
        for (i in 0...nlayers) {
            var y: Float = this.reflectY - 48.0 + (i + 1) * 24;
            p = super.createParallaxBatch(t, Const.DP_FOREGROUND_FX);
            (cast p.addShader(new Reflected(y)) : Reflected);
            p.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(p, "MainFrontWalls", false, this.ratio);
            sx = 1.1 + i * 0.1;
            l = p.createLayer(0, sx, 1.0);
            l.hfill(rocks, y + 96.0, cast 0, (this.lmap.wid * 24 : Float), 0.8, this.rng.random, null);
        }
    }

    public override function render(): Void {
        if (this.rendered) {
            return;
        }
        this.renderRockBackground();
        this.renderForeground();
        super.render();
        this.renderBackground();
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBottom = new HSpriteBatch(levelSlib.pages[0], null);
        this.level.scroller.addChildAt(this.sbBottom, Const.DP_BACKGROUND);
        this.level.scroller.over(this.sbBottom);
        var fxLevelFire: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
        if (fxLevelFire.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fireSBBack = new HSpriteBatch(fxLevelFire.pages[0], this.sbBottom);
        var fireSBBack: HSpriteBatch = this.fireSBBack;
        fireSBBack.x = 0.0;
        fireSBBack.y = 0.0;
        this.fireSBBack.hasRotationScale = true;
        (cast this.fireSBBack.addShader(new GradientHiLo(this.fireDarkColor, this.fireLightColor, null)) : GradientHiLo);
        var ncolSelector: Selector = new Selector(8, 9175194, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var rectangles: Array<Rectangle> = ([] : Array<Rectangle>);
        for (rect in rects) {
            if (rect.wid >= 3 && rect.hei >= 3) {
                rectangles.push(rect);
            }
        }
        rects = rectangles;
        for (r in rects) {
            super.addTorch((r.x + r.wid * 0.5) * 24.0, (r.y + r.hei - 2) * 24, null);
        }
        for (customDeco in this.customDecos) {
            if (customDeco.spriteName == "fxQueenArenaFlame" && customDeco.sprite != null) {
                var normalMapShader: NormalMap;
                normalMapShader = (cast customDeco.sprite.getShader(NormalMap) : NormalMap);
                customDeco.sprite.removeShader(normalMapShader);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxServante);
        this.groupAlpha.dispose();
        if (this.fireSB != null) {
            var fireSB2: HSpriteBatch = this.fireSB;
            if (fireSB2 != null && fireSB2.parent != null) {
                fireSB2.parent.removeChild(fireSB2);
            }
        }
        if (this.fire2SB != null) {
            var fire2SB2: HSpriteBatch = this.fire2SB;
            if (fire2SB2 != null && fire2SB2.parent != null) {
                fire2SB2.parent.removeChild(fire2SB2);
            }
        }
        if (this.fireSBBack != null) {
            var fireSBBack: HSpriteBatch = this.fireSBBack;
            if (fireSBBack != null && fireSBBack.parent != null) {
                fireSBBack.parent.removeChild(fireSBBack);
            }
        }
        var sbLightWindows: HSpriteBatch = this.sbLightWindows;
        if (sbLightWindows != null && sbLightWindows.parent != null) {
            sbLightWindows.parent.removeChild(sbLightWindows);
        }
        var sbTop: TopFx = this.sbTop;
        if (sbTop != null && sbTop.parent != null) {
            sbTop.parent.removeChild(sbTop);
        }
        var sbTopSmog: TopFx = this.sbTopSmog;
        if (sbTopSmog != null && sbTopSmog.parent != null) {
            sbTopSmog.parent.removeChild(sbTopSmog);
        }
        var sbTopSmogEmitter: HSpriteBatch = this.sbTopSmogEmitter;
        if (sbTopSmogEmitter != null && sbTopSmogEmitter.parent != null) {
            sbTopSmogEmitter.parent.removeChild(sbTopSmogEmitter);
        }
        var sbAddTop: TopFx = this.sbAddTop;
        if (sbAddTop != null && sbAddTop.parent != null) {
            sbAddTop.parent.removeChild(sbAddTop);
        }
        if (this.sbBottom != null) {
            var sbBottom: HSpriteBatch = this.sbBottom;
            if (sbBottom != null && sbBottom.parent != null) {
                sbBottom.parent.removeChild(sbBottom);
            }
        }
        this.flameFxArray = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.flameFxArray2 = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.smogFx = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        this.flameFxBackArray = ([] : Array<{ var baseScale: Float; var hbe: HSpriteBE; }>);
        Assets.disposeAtlas(DynamicLoadAtlas.LevelFire);
    }

    public function get_minXBgWallPx(): Int {
        return this.manager.fireMinX * 24;
    }

    public function get_maxXBgWallPx(): Int {
        return this.manager.fireMaxX * 24;
    }

    public function initFire(): Void {
        this.initSmogGradient(false);
        var fxLevelFire: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
        if (fxLevelFire.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fireSB = new HSpriteBatch(fxLevelFire.pages[0], this.sbAddTop);
        var fireSB2: HSpriteBatch = this.fireSB;
        fireSB2.x = 0.0;
        fireSB2.y = 0.0;
        this.fireSB.hasRotationScale = true;
        this.fireSB.blendMode = h2d.BlendMode.Add;
        (cast this.fireSB.addShader(new GradientHiLo(this.fireDarkColor, this.fireLightColor, null)) : GradientHiLo);
        if (fxLevelFire.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fire2SB = new HSpriteBatch(fxLevelFire.pages[0], this.sbTop);
        var fire2SB2: HSpriteBatch = this.fire2SB;
        fire2SB2.x = 0.0;
        fire2SB2.y = 0.0;
        this.fire2SB.hasRotationScale = true;
        (cast this.fire2SB.addShader(new GradientHiLo(this.fireDarkColor, this.fireLightColor, null)) : GradientHiLo);
        this.initSmogGradient(true);
        this.smogEmitter = this.level.fx.addSmogEmitter(0.0, 0.0, 0.0, 0.0, true, this.sbTopSmogEmitter);
    }

    public function initSmogGradient(isFront: Bool): Void {
        if (this.manager == null || pr.Game.ME.isBossRush()) {
            return;
        }
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx.pages[0], ((isFront ? this.sbTopSmog : this.sbAddTop)));
        hSpriteBatch.hasRotationScale = true;
        hSpriteBatch.alpha = 0.0;
        if (isFront) {
            this.smogGradientFrontSB = hSpriteBatch;
        } else {
            this.smogGradientSB = hSpriteBatch;
        }
        var assetsFx2: SpriteLib = Assets.fx;
        var gradientName: String = this.smogGradientName;
        if (hSpriteBatch.tile.isDisposed() && assetsFx2.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var newSmogGradient: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx2, gradientName, 0);
        var newSmogGradientPivot: SpritePivot = newSmogGradient.pivot;
        newSmogGradientPivot.centerFactorX = 0.0;
        newSmogGradientPivot.centerFactorY = 0.0;
        newSmogGradientPivot.usingFactor = true;
        newSmogGradientPivot.isUndefined = false;
        newSmogGradient.updateTile();
        var newSmogGradientPivot2: SpritePivot = newSmogGradient.pivot;
        newSmogGradientPivot2.centerFactorX = 1.0;
        newSmogGradientPivot2.centerFactorY = 0.5;
        newSmogGradientPivot2.usingFactor = true;
        newSmogGradientPivot2.isUndefined = false;
        newSmogGradient.updateTile();
        {
        var smogGradientFrontColor: Int;
        smogGradientFrontColor = (isFront ? this.smogGradientFrontColor : this.smogGradientColor);
        var rtChannelWeight39: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        newSmogGradient.r = libs.MLib.round(value + (((smogGradientFrontColor >>> 16) : UInt) - value) * rtChannelWeight39) / 255.0;
        var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        newSmogGradient.g = libs.MLib.round(value2 + (((smogGradientFrontColor >>> 8 & 255) : UInt) - value2) * rtChannelWeight39) / 255.0;
        var value3: Float = (((16777215 : UInt) & 255) : UInt);
        newSmogGradient.b = libs.MLib.round(value3 + (((smogGradientFrontColor & 255) : UInt) - value3) * rtChannelWeight39) / 255.0;
        }
        newSmogGradient.rotation = 1.5707963267948966;
        newSmogGradient.scaleX = ((isFront ? this.smogGradientFrontHeight : this.smogGradientHeight)) / this.smogGradientImageWidth;
        if (this.manager.smogGradientInBossFightMode) {
            newSmogGradient.scaleX *= this.smogGradiengBossRoomScale;
        }
        newSmogGradient.scaleY = this.level.viewport.wid * 2 / this.smogGradientImageHeight;
        if (isFront) {
            this.smogGradientFront = newSmogGradient;
        } else {
            this.smogGradient = newSmogGradient;
        }
        var assetsFx3: SpriteLib = Assets.fx;
        var squareName: String = this.smogGradientSquareName;
        if (hSpriteBatch.tile.isDisposed() && assetsFx3.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx3.pages[0].innerTex);
        }
        var newSmogGradientSquare: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx3, squareName, 0);
        var newSmogGradientSquarePivot: SpritePivot = newSmogGradientSquare.pivot;
        newSmogGradientSquarePivot.centerFactorX = 0.0;
        newSmogGradientSquarePivot.centerFactorY = 0.0;
        newSmogGradientSquarePivot.usingFactor = true;
        newSmogGradientSquarePivot.isUndefined = false;
        newSmogGradientSquare.updateTile();
        var newSmogGradientSquarePivot2: SpritePivot = newSmogGradientSquare.pivot;
        newSmogGradientSquarePivot2.centerFactorX = 0.5;
        newSmogGradientSquarePivot2.centerFactorY = 0.0;
        newSmogGradientSquarePivot2.usingFactor = true;
        newSmogGradientSquarePivot2.isUndefined = false;
        newSmogGradientSquare.updateTile();
        {
        var smogGradientFrontColor2: Int = (isFront ? this.smogGradientFrontColor : this.smogGradientColor);
        var rtChannelWeight77: Float = 1.0;
        var value4: Float = (((16777215 : UInt) >>> 16) : UInt);
        newSmogGradientSquare.r = libs.MLib.round(value4 + (((smogGradientFrontColor2 >>> 16) : UInt) - value4) * rtChannelWeight77) / 255.0;
        var value5: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        newSmogGradientSquare.g = libs.MLib.round(value5 + (((smogGradientFrontColor2 >>> 8 & 255) : UInt) - value5) * rtChannelWeight77) / 255.0;
        var value6: Float = (((16777215 : UInt) & 255) : UInt);
        newSmogGradientSquare.b = libs.MLib.round(value6 + (((smogGradientFrontColor2 & 255) : UInt) - value6) * rtChannelWeight77) / 255.0;
        }
        newSmogGradientSquare.scaleX = this.level.viewport.wid * 2;
        newSmogGradientSquare.scaleY = ((isFront ? this.smogGradientFrontSquareHeight : this.smogGradientSquareHeight)) / this.smogGradientSquareImageHeight;
        if (isFront) {
            this.smogGradientFrontSquare = newSmogGradientSquare;
        } else {
            this.smogGradientSquare = newSmogGradientSquare;
        }
    }

    public function addFire(cx: Int, cy: Int): Void {
        inline function rnd(min: Float, max: Float): Float {
            return min + Math.random() * (max - min);
        }
        var fxLevelFire: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
        var _tween: Tween;
        if (this.flameFxArray.length <= this.fireMaxEntities) {
            var randomPick1: String = switch (Std.random(3)) {
                case 0: "fxLHFireSmall/fxLHFireSmall";
                case 1: "fxLHFire1/fxLHFire1";
                case 2: "fxLHFire2/fxLHFire2";
                default: "fxLHFire1/fxLHFire";
            }
            var fireSB2: HSpriteBatch = this.fireSB;
            if (fireSB2.tile.isDisposed() && fxLevelFire.pages.length == 1) {
                fireSB2.tile.setTexture(fxLevelFire.pages[0].innerTex);
            }
            var fx1: HSpriteBE = new HSpriteBE(fireSB2, fxLevelFire, randomPick1, 0);
            var fx1Pivot: SpritePivot = fx1.pivot;
            fx1Pivot.centerFactorX = 0.0;
            fx1Pivot.centerFactorY = 0.0;
            fx1Pivot.usingFactor = true;
            fx1Pivot.isUndefined = false;
            fx1.updateTile();
            if (fx1._animManager == null) {
                fx1._animManager = new AnimManager(fx1);
                if (fx1.batch != null) {
                    fx1.batch.hasUpdate = true;
                }
                if (fx1.onAnimManAlloc != null) {
                    fx1.onAnimManAlloc(fx1._animManager);
                }
            }
            fx1._animManager.play(randomPick1, 99999, null);
            var fx1Pivot2: SpritePivot = fx1.pivot;
            fx1Pivot2.centerFactorX = 0.5;
            fx1Pivot2.centerFactorY = 0.5;
            fx1Pivot2.usingFactor = true;
            fx1Pivot2.isUndefined = false;
            fx1.updateTile();
            fx1.scaleX = rnd(0.7, 0.9);
            fx1.scaleY = rnd(0.7, 0.9);
            fx1.x = cx * 24 + rnd(-12.0, 12.0);
            fx1.y = cy * 24 - 12.0;
            if (fx1._animManager == null) {
                fx1._animManager = new AnimManager(fx1);
                if (fx1.batch != null) {
                    fx1.batch.hasUpdate = true;
                }
                if (fx1.onAnimManAlloc != null) {
                    fx1.onAnimManAlloc(fx1._animManager);
                }
            }
            var animManager: AnimManager = fx1._animManager;
            var rnd2: Float = rnd(0.4, 0.6);
            if (!animManager.destroyed && animManager.stack.length > 0) {
                animManager.stack[animManager.stack.length - 1].speed = rnd2;
            }
            fx1.a = 0.0;
            _tween = this.tw.create_(function(): Dynamic { return fx1.a; }, function(_setV: Dynamic): Void { fx1.a = cast(_setV, Float); }, null, 1.0, TType.TEaseIn, 250.0);
            this.flameFxArray.push({ hbe: fx1, baseScale: fx1.scaleY });
            var randomPick3: String = switch (Std.random(3)) {
                case 0: "fxLHFireSmall/fxLHFireSmall";
                case 1: "fxLHFire1/fxLHFire1";
                case 2: "fxLHFire2/fxLHFire2";
                default: "fxLHFire1/fxLHFire";
            }
            var fire2SB2: HSpriteBatch = this.fire2SB;
            if (fire2SB2.tile.isDisposed() && fxLevelFire.pages.length == 1) {
                fire2SB2.tile.setTexture(fxLevelFire.pages[0].innerTex);
            }
            var fx3: HSpriteBE = new HSpriteBE(fire2SB2, fxLevelFire, randomPick3, 0);
            var fx3Pivot: SpritePivot = fx3.pivot;
            fx3Pivot.centerFactorX = 0.0;
            fx3Pivot.centerFactorY = 0.0;
            fx3Pivot.usingFactor = true;
            fx3Pivot.isUndefined = false;
            fx3.updateTile();
            if (fx3._animManager == null) {
                fx3._animManager = new AnimManager(fx3);
                if (fx3.batch != null) {
                    fx3.batch.hasUpdate = true;
                }
                if (fx3.onAnimManAlloc != null) {
                    fx3.onAnimManAlloc(fx3._animManager);
                }
            }
            fx3._animManager.play(randomPick3, 99999, null);
            var fx3Pivot2: SpritePivot = fx3.pivot;
            fx3Pivot2.centerFactorX = 0.5;
            fx3Pivot2.centerFactorY = 0.5;
            fx3Pivot2.usingFactor = true;
            fx3Pivot2.isUndefined = false;
            fx3.updateTile();
            fx3.scaleX = rnd(0.7, 0.9);
            fx3.scaleY = rnd(0.7, 0.9);
            fx3.x = cx * 24 + rnd(-12.0, 12.0);
            fx3.y = cy * 24;
            if (fx3._animManager == null) {
                fx3._animManager = new AnimManager(fx3);
                if (fx3.batch != null) {
                    fx3.batch.hasUpdate = true;
                }
                if (fx3.onAnimManAlloc != null) {
                    fx3.onAnimManAlloc(fx3._animManager);
                }
            }
            var animManager2: AnimManager = fx3._animManager;
            var rnd3: Float = rnd(0.4, 0.6);
            if (!animManager2.destroyed && animManager2.stack.length > 0) {
                animManager2.stack[animManager2.stack.length - 1].speed = rnd3;
            }
            fx3.a = 0.0;
            _tween = this.tw.create_(function(): Dynamic { return fx3.a; }, function(_setV: Dynamic): Void { fx3.a = cast(_setV, Float); }, null, rnd(0.3, 0.6), TType.TEaseIn, 250.0);
            this.flameFxArray2.push({ hbe: fx3, baseScale: fx1.scaleY });
            var randomPick2: String = switch (Std.random(3)) {
                case 0: "fxLHFireSmall/fxLHFireSmall";
                case 1: "fxLHFire1/fxLHFire1";
                case 2: "fxLHFire2/fxLHFire2";
                default: "fxLHFire1/fxLHFire";
            }
            var fireSBBack: HSpriteBatch = this.fireSBBack;
            if (fireSBBack.tile.isDisposed() && fxLevelFire.pages.length == 1) {
                fireSBBack.tile.setTexture(fxLevelFire.pages[0].innerTex);
            }
            var fx2: HSpriteBE = new HSpriteBE(fireSBBack, fxLevelFire, randomPick2, 0);
            var fx2Pivot: SpritePivot = fx2.pivot;
            fx2Pivot.centerFactorX = 0.0;
            fx2Pivot.centerFactorY = 0.0;
            fx2Pivot.usingFactor = true;
            fx2Pivot.isUndefined = false;
            fx2.updateTile();
            if (fx2._animManager == null) {
                fx2._animManager = new AnimManager(fx2);
                if (fx2.batch != null) {
                    fx2.batch.hasUpdate = true;
                }
                if (fx2.onAnimManAlloc != null) {
                    fx2.onAnimManAlloc(fx2._animManager);
                }
            }
            fx2._animManager.play(randomPick2, 99999, null);
            var fx2Pivot2: SpritePivot = fx2.pivot;
            fx2Pivot2.centerFactorX = 0.5;
            fx2Pivot2.centerFactorY = 0.5;
            fx2Pivot2.usingFactor = true;
            fx2Pivot2.isUndefined = false;
            fx2.updateTile();
            fx2.scaleX = rnd(0.7, 0.9);
            fx2.scaleY = rnd(0.7, 0.9);
            fx2.x = cx * 24 + rnd(-12.0, 12.0);
            fx2.y = cy * 24 - 120;
            if (fx2._animManager == null) {
                fx2._animManager = new AnimManager(fx2);
                if (fx2.batch != null) {
                    fx2.batch.hasUpdate = true;
                }
                if (fx2.onAnimManAlloc != null) {
                    fx2.onAnimManAlloc(fx2._animManager);
                }
            }
            var animManager3: AnimManager = fx2._animManager;
            var rnd4: Float = rnd(0.4, 0.6);
            if (!animManager3.destroyed && animManager3.stack.length > 0) {
                animManager3.stack[animManager3.stack.length - 1].speed = rnd4;
            }
            fx2.a = 0.0;
            _tween = this.tw2.create_(function(): Dynamic { return fx2.a; }, function(_setV: Dynamic): Void { fx2.a = cast(_setV, Float); }, null, 1.0, TType.TEaseIn, 250.0);
            this.flameFxBackArray.push({ hbe: fx2, baseScale: fx2.scaleY });
        } else {
            this.incFlamePool++;
            var fireFx: { var baseScale: Float; var hbe: HSpriteBE; } = this.flameFxArray[this.incFlamePool];
            var fireFxHbe: HSpriteBE = fireFx.hbe;
            fireFxHbe.x = cx * 24 + rnd(-12.0, 12.0);
            fireFxHbe.y = cy * 24 - 12.0;
            fireFx.hbe.a = 0.0;
            _tween = this.tw.create_(function(): Dynamic { return fireFx.hbe.a; }, function(_setV: Dynamic): Void { fireFx.hbe.a = cast(_setV, Float); }, null, 1.0, TType.TEaseIn, 250.0);
            var fireFx2: { var baseScale: Float; var hbe: HSpriteBE; } = this.flameFxArray2[this.incFlamePool];
            var fireFx2Hbe: HSpriteBE = fireFx2.hbe;
            fireFx2Hbe.x = cx * 24 + rnd(-12.0, 12.0);
            fireFx2Hbe.y = cy * 24 - 12.0;
            fireFx2.hbe.a = 0.0;
            _tween = this.tw.create_(function(): Dynamic { return fireFx2.hbe.a; }, function(_setV: Dynamic): Void { fireFx2.hbe.a = cast(_setV, Float); }, null, rnd(0.3, 0.6), TType.TEaseIn, 250.0);
            var fireFxBack: { var baseScale: Float; var hbe: HSpriteBE; } = this.flameFxBackArray[this.incFlamePool];
            var fireFxBackHbe: HSpriteBE = fireFxBack.hbe;
            fireFxBackHbe.x = cx * 24 + rnd(-12.0, 12.0);
            fireFxBackHbe.y = cy * 24 - 120;
            fireFxBack.hbe.a = 0.0;
            _tween = this.tw2.create_(function(): Dynamic { return fireFxBack.hbe.a; }, function(_setV: Dynamic): Void { fireFxBack.hbe.a = cast(_setV, Float); }, null, 1.0, TType.TEaseIn, 250.0);
            if (this.incFlamePool >= this.flameFxArray.length - 1) {
                this.incFlamePool = 0;
            }
        }
        var n: Int = 2;
        var i: Int;
        var p: HParticle;
        for (i in 0...n) {
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            p = this.level.fx.allocTop(assetsFxTile._fxDotLarge[Std.random(assetsFxTile._fxDotLarge.length)], cx * 24 + Math.random() * 15.0 * (Std.random(2) * 2 - 1), cy * 24 - (40.0 + Math.random() * 30.0), (null : { var __alloc: Int; }));
            p.colorize(65509);
            p.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 1.0);
            p.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
            p.dy = -(1.0 + Math.random() * 2.0);
            p.gx = Math.random() * 0.02;
            p.alphaFlicker = 0.6;
            p.frictX = 0.97;
            p.frictY = 0.999;
            p.set_delayS((Math.random() * 0.05 + 0.2 * i / n : Float));
            p.set_lifeS(0.3 + Math.random() * 0.7);
        }
        i = 0;
        while (i < n) {
            i++;
            var dispTile = this.level.fx.getDisplaceTile("dispFire");
            var owner = this.level.fx;
            p = owner.allocExternal(this.level.fx.topDisplaceSb, dispTile, cx * 24 + Math.random() * 4.0 * (Std.random(2) * 2 - 1), cy * 24 - (80.0 + Math.random() * 40.0), (null : { var __alloc: Int; }));
            p.setFadeS(0.07 + Math.random() * 0.01999999999999999, 0.5, 0.5);
            p.rotation = Math.random() * 6.28;
            p.dr = (0.02 + Math.random() * 0.009999999999999998) * (Std.random(2) * 2 - 1);
            p.scaleX = p.scaleY = 0.6 + (Math.random() * 0.30000000000000004 : Float);
            p.scaleMul = 0.985;
            p.dx = 0.1 + Math.random() * 0.19999999999999998;
            p.dy = -(0.4 + Math.random() * 0.7000000000000001);
            p.set_lifeS(1.0 + Math.random() * 0.10000000000000009);
        }
    }

    public function startSmogGradient(): Void {
        if (this.manager == null || pr.Game.ME.isBossRush()) {
            return;
        }
        this.smogGradientStarted = true;
        this.smogGradientSB.alpha = 0.0;
        var tw2: Tweenie = this.tw;

        var _tween: Tween = tw2.create_(function(): Dynamic { return this.smogGradientSB.alpha; }, function(_setV: Dynamic): Void { this.smogGradientSB.alpha = cast(_setV, Float); }, null, this.smogGradientMaxAlpha * (this.manager.smogGradientInBossFightMode ? this.smogGradiengBossRoomAlpha : 1.0), TType.TEaseIn, 1500.0);
        this.smogGradientFrontSB.alpha = 0.0;
        var tw3: Tweenie = this.tw;

        _tween = tw3.create_(function(): Dynamic { return this.smogGradientFrontSB.alpha; }, function(_setV: Dynamic): Void { this.smogGradientFrontSB.alpha = cast(_setV, Float); }, null, this.smogGradientFrontMaxAlpha, TType.TEaseIn, 1500.0);
    }

    public function setSmogGradientBossFightMode(inBossFight: Bool): Void {
        if (this.manager == null || this.manager.get_allAmazonsDefeated() || pr.Game.ME.isBossRush()) {
            return;
        }
        this.manager.smogGradientInBossFightMode = inBossFight;
        var _tween: Tween;
        if (inBossFight) {
            var tw2: Tweenie = this.tw;
            _tween = tw2.create_(function(): Dynamic { return this.smogGradientSB.alpha; }, function(_setV: Dynamic): Void { this.smogGradientSB.alpha = cast(_setV, Float); }, null, this.smogGradientMaxAlpha * this.smogGradiengBossRoomAlpha, TType.TEaseIn, 1500.0);
            var tw3: Tweenie = this.tw;
            _tween = tw3.create_(function(): Dynamic { return this.smogGradient.scaleX; }, function(_setV: Dynamic): Void { this.smogGradient.scaleX = cast(_setV, Float); }, null, this.smogGradientHeight / this.smogGradientImageWidth * this.smogGradiengBossRoomScale, TType.TEaseIn, 1500.0);
        } else {
            var tw4: Tweenie = this.tw;
            _tween = tw4.create_(function(): Dynamic { return this.smogGradientSB.alpha; }, function(_setV: Dynamic): Void { this.smogGradientSB.alpha = cast(_setV, Float); }, null, this.smogGradientMaxAlpha, TType.TEaseIn, 1500.0);
            var tw5: Tweenie = this.tw;
            _tween = tw5.create_(function(): Dynamic { return this.smogGradient.scaleX; }, function(_setV: Dynamic): Void { this.smogGradient.scaleX = cast(_setV, Float); }, null, this.smogGradientHeight / this.smogGradientImageWidth, TType.TEaseIn, 1500.0);
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0 || !z.hasGround) {
            return;
        }
        if (z.gFlags & 8 != 0 && z.flags & 16 == 0 && z.xmax - z.xmin >= 3 && z.ymax - z.ymin >= 5) {
            this.addAlcoves(z);
        }
    }

    public function addAlcoves(z: DecoZone): Void {
	var size: Int = 7;
	var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
	if (nalcoves == 0) {
		return;
	}
	var tile: h2d.Tile = this.level.slib.getTileRandom("lighthouseAlcoveSmall", 0.5, 1.0, this.rng.random, null);
	tile = this.level.slib.getTileRandom("lighthouseAlcoveSmall", 0.5, 1.0, this.rng.random, null);
	var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
	var floorY: Int = z.ymax * 24;
	var px: Int = z.xmin;
	for (i in 0...nalcoves) {
		var levelSlib: SpriteLib = this.level.slib;
		var rngRandom: ((Int) -> Int) = this.rng.random;
		var zero: Int = 0;
		if ("lighthouseAlcoveSmall" == null || zero < 0 || !levelSlib.groups.exists("lighthouseAlcoveSmall") || (levelSlib.groups.get("lighthouseAlcoveSmall") : LibGroup).frames.length <= zero) {
			throw "Unknown group " + "lighthouseAlcoveSmall";
		}
		var rngRandom2: ((Int) -> Int) = (rngRandom == null ? Std.random : rngRandom);
		var frame: Int = 0;
		frame = rngRandom2(levelSlib.groups.get("lighthouseAlcoveSmall").frames.length);
		tile = this.level.slib.getTile("lighthouseAlcoveSmall", frame, 0.5, 1.0, null);
		px = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
		var t: h2d.Tile = super.addPixelTile(this.groupBackWallProps, tile, px, floorY, 786432, null, null, null, null, null);
		if (t == null) {
			continue;
		}
	}
	var lmap: LevelMap = this.lmap;
	var bgWallHole: DecoFlag = DecoFlag.BgWallHole;
	var n: Int = Std.int(px / 24) - 2;
	var n2: Int = z.ymin + 1;
	var w: Int = 4;
	var h: Int = 4;
	for (i2 in 0...w) {
		for (i3 in 0...h) {
			var n3: Int = n + i3 + (n2 + i2) * lmap.wid;
			var decoGrid: Array<Int> = lmap.decoGrid;
			var n4: Int = 1 << Type.enumIndex(bgWallHole);
			var varrmw: Int;
			varrmw = decoGrid[n3];
			decoGrid[n3] = varrmw | n4;
		}
	}
}

    public override function decorateLevel(): Void {
        var rpSelf = this;
        var ncolSelector: Selector = new Selector(8, 65738, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var rectangles: Array<Rectangle> = ([] : Array<Rectangle>);
        var rpI = 0;
        var rpRects = rects;
        while (rpI < rpRects.length) {
            var rpRect = rpRects[rpI];
            rpI++;
            if (rpRect.y + rpRect.hei < rpSelf.horizonCY) {
                rectangles.push(rpRect);
            }
        }
        rects = rectangles;
        for (r in rects) {
            if (!this.placeHoleInRect(r, 8, 10, ["brisureBigA"]) && !this.placeHoleInRect(r, 5, 7, ["brisureMediumA", "brisureMediumB", "brisureMediumC"]) && !this.placeHoleInRect(r, 8, 4, ["brisureSmallA", "brisureSmallB"]) && Std.random(7) > 2) {
                this.placeWindowsInRect(r, 3, "windowBot", 1, "windowMid", 2, "windowTop", 2);
            }
        }
        var ncolSelector1: Selector = new Selector(65536, 8716362, Compare.Equal, 0, null);
        var rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Vertical);
        var rectangles2: Array<Rectangle> = ([] : Array<Rectangle>);
        var rpI = 0;
        var rpRects = rects;
        while (rpI < rpRects.length) {
            var rpRect2 = rpRects[rpI];
            rpI++;
            if (rpRect2.hei > 4 && rpRect2.x > 0 && rpRect2.x < rpSelf.lmap.wid - 1) {
                rectangles2.push(rpRect2);
            }
        }
        rects = rectangles2;
        for (r in rects) {
            this.placeHoleInRect(r, 5, 6, ["sideBrisure"]);
        }
        super.decorateLevel();
        this.manager = (pr.Level.inlineL41(this.level.entitiesByClass, 26020) : Array<en.AmazonManager>)[0];
        if (this.manager != null && !pr.Game.ME.isBossRush()) {
            var bind: (Void -> Void) = this.setSmogGradientBossFightMode.bind(true);
            this.manager.onBossFightCinematicStarted = bind;
            var bind2: (Void -> Void) = this.setSmogGradientBossFightMode.bind(false);
            this.manager.onBossFightRoomLeft = bind2;
        }
        this.initFire();
        var topDecks: Array<SizedTileDeck> = SizedTileDecks.fromGroup(this.level.slib, "wallTopConcave", 0.0, 0.0, this.rng.random);
        var botDecks: Array<SizedTileDeck> = SizedTileDecks.fromGroup(this.level.slib, "wallBottomConcave", 0.0, 1.0, this.rng.random);
        var innerSel: Selector = new Selector(0, 72, Compare.Equal, 266306, null);
        var outerSel: Selector = new Selector(4194304, 266306, Compare.Equal, 0, null);
        var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
        var c: Corner;
        var t1: h2d.Tile;
        var tile: h2d.Tile;
        for (c_it in corners) {
            c = c_it;
            var flip: Bool = false;
            var t: { var hei: Int; var tile: h2d.Tile; var wid: Int; };
            t = null;
            var enumIndex: Int = Type.enumIndex(c.type);
            switch (enumIndex) {
                case 0:
                    t = (topDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
                case 1:
                    t = (topDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
                    flip = true;
                case 2:
                    t = (botDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
                    flip = true;
                case 3:
                    t = (botDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
            }
            if (t == null) {
                continue;
            }
            var tTile: h2d.Tile = t.tile;
            t1 = tTile.clone();
            if (flip) {
                t1.flipX();
            }
            var abortFlags: Int = 64;
            var offsetX: Int = 0;
            if (!flip) {
                offsetX -= 2;
            }
            super.addPixelTile(this.groupGameplayProps, t1, c.x * 24 + offsetX, c.y * 24, null, abortFlags, null, null, null, null);
        }
        var topCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = [{ tileName: "wallTopCornerSmall", angleSize: 2 }, { tileName: "wallTopCornerMedium", angleSize: 3 }];
        var botCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = [{ tileName: "wallCornerSmall", angleSize: 2 }, { tileName: "wallCornerMedium", angleSize: 3 }];
        var innerSel1: Selector = new Selector(64, 266434, Compare.Equal, 0, null);
        var outerSel1: Selector = new Selector(0, 266314, Compare.Equal, 0, null);
        var corners = this.lmap.parser.getCorners(innerSel1, outerSel1, true);
        var xmin: Int;
        var ymin: Int;
        var xmax: Int;
        var ymax: Int;
        for (c in corners) {
            var hdir: Int = 0;
            var vdir: Int = 0;
            var enumIndex2: Int = Type.enumIndex(c.type);
            switch (enumIndex2) {
                case 0:
                    hdir = -1;
                    vdir = 1;
                case 1:
                    hdir = 1;
                    vdir = 1;
                case 2:
                    hdir = 1;
                    vdir = -1;
                case 3:
                    hdir = -1;
                    vdir = -1;
            }
            var cornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = (vdir > 0 ? topCornerTiles : botCornerTiles);
            for (ct in cornerTiles) {
                var levelSlib: SpriteLib = this.level.slib;
                var rpName = ct.tileName;
                var rpFrame = 0;
                if (!(rpName != null && rpFrame >= 0 && levelSlib.groups.exists(rpName) && rpFrame < (levelSlib.groups.get(rpName) : LibGroup).frames.length && c.wid >= ct.angleSize && c.hei >= ct.angleSize)) continue;
                var t1 = this.level.slib.getTileRandom(ct.tileName, 0.0, (vdir > 0 ? 1.0 : 0.0), this.rng.random, null);
                var dx: Int = (hdir > 0 ? -ct.angleSize : ct.angleSize);
                var dy: Int = (vdir > 0 ? ct.angleSize : -ct.angleSize);
                if (hdir < 0) {
                    t1.flipX();
                }
                var px: Int = (c.x + dx) * 24;
                var py: Int = (c.y + dy) * 24;
                var t1Dx: Int = t1.dx;
                xmin = Math.floor((px + t1Dx) / 24.0);
                var t1Dy: Int = t1.dy;
                ymin = Math.floor((py + t1Dy) / 24.0);
                var t1Dx2: Int = t1.dx;
                var n: Int = px + t1Dx2;
                var t1Width: Int = t1.width;
                xmax = Math.ceil((n + t1Width) / 24.0);
                var t1Dy2: Int = t1.dy;
                var n2: Int = py + t1Dy2;
                var t1Height: Int = t1.height;
                ymax = Math.ceil((n2 + t1Height) / 24.0);
                var xminIgnore: Int = (hdir > 0 ? xmin : xmax - ct.angleSize);
                var xmaxIgnore: Int = (hdir > 0 ? xmin + ct.angleSize : xmax);
                var yminIgnore: Int = (vdir > 0 ? ymax - ct.angleSize : ymin);
                var ymaxIgnore: Int = (vdir > 0 ? ymax : ymin + ct.angleSize);
                var valid: Bool = true;
                for (cy in ymin...ymax) {
                    for (cx in xmin...xmax) {
                        if (cx >= xminIgnore && cx < xmaxIgnore && cy >= yminIgnore && cy < ymaxIgnore) {
                            continue;
                        }
                        var lmap3: LevelMap = this.lmap;
                        var decoGrid3: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                        var flag: Bool;
                        if (decoGrid3 & 64 == 0) {
                            var lmap2: LevelMap = this.lmap;
                            var decoGrid4: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                            flag = decoGrid4 & 2 != 0;
                        } else {
                            flag = true;
                        }
                        var flag2: Bool;
                        if (!flag) {
                            if (ct.tileName == "convexTop_small") {
                                var lmap4: LevelMap = this.lmap;
                                var decoGrid5: Int = (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[cx + cy * lmap4.wid] : 0);
                                flag2 = decoGrid5 & 536870912 != 0;
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = true;
                        }
                        if (flag2) {
                            valid = false;
                            break;
                        }
                    }
                    if (!valid) {
                        break;
                    }
                }
                if (!valid) {
                    continue;
                }
                for (cy in ymin...ymax) {
                    for (cx in xmin...xmax) {
                        if (cx >= xminIgnore && cx < xmaxIgnore && cy >= yminIgnore && cy < ymaxIgnore || cx < 0 || cy < 0) {
                            continue;
                        }
                        var lmap5: LevelMap = this.lmap;
                        var wid2: Int = lmap5.wid;
                        var n3: Int = cx + cy * wid2;
                        var decoGrid: Array<Int> = lmap5.decoGrid;
                        var varrmw: Int = decoGrid[n3];
                        decoGrid[n3] = varrmw | 2;
                    }
                }
                super.addPixelTile(this.groupGameplayProps, t1, px, py + (vdir > 0 ? 2 : 0), null, null, null, null, null, null);
                break;
            }
        }
        this.addWallDeco(3);
        this.addWallDeco(1);
        ncolSelector = new Selector(768, 525128, Compare.Equal, 0, null);
        var rects = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var rectangles3: Array<Rectangle> = ([] : Array<Rectangle>);
        var rpI = 0;
        var rpRects = rects;
        while (rpI < rpRects.length) {
            var rpRect3 = rpRects[rpI];
            rpI++;
            if (rpSelf.lmap.getRoomAt(rpRect3.x, rpRect3.y + rpRect3.hei + 1) != null) {
                rectangles3.push(rpRect3);
            }
        }
        rects = rectangles3;
        for (r in rects) {
            for (x in r.x...r.x + r.wid) {
                var flag3: Bool;
                if (x == r.x) {
                    var lmap6: LevelMap = this.lmap;
                    var n4: Int = x - 1;
                    var n5: Int = r.y + r.hei;
                    var flag4: Bool = (n4 >= 0 && n4 < lmap6.wid && n5 >= 0 && n5 < lmap6.hei ? lmap6.collisions[n4 + n5 * lmap6.wid] & 225 == 1 : true);
                    flag3 = !flag4;
                } else {
                    flag3 = false;
                }
                var flag5: Bool;
                if (!flag3) {
                    if (x == r.x + r.wid - 1) {
                        var lmap7: LevelMap = this.lmap;
                        var n6: Int = x + 1;
                        var n7: Int = r.y + r.hei;
                        var flag6: Bool = (n6 >= 0 && n6 < lmap7.wid && n7 >= 0 && n7 < lmap7.hei ? lmap7.collisions[n6 + n7 * lmap7.wid] & 225 == 1 : true);
                        flag5 = !flag6;
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
                if (flag5) {
                    tile = this.level.slib.getTileRandom("balustrade_corner", 0.0, 1.0, this.rng.random, null);
                    if (x != r.x) {
                        tile.flipX();
                    }
                    super.addPixelTile(this.groupMainProps, tile, (x + (x != r.x ? 1 : 0)) * 24, (r.y + r.hei) * 24, null, null, null, null, null, null);
                } else {
                    super.addTile(this.groupMainProps, "balustrade", x, r.y + r.hei - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                }
            }
        }
        for (x1 in 1...(this.lmap.wid - 1)) {
            var lmap8: LevelMap = this.lmap;
            var n8: Int = this.horizonCY - 1;
            var decoGrid6: Int = (x1 >= 0 && x1 < lmap8.wid && n8 >= 0 && n8 < lmap8.hei ? lmap8.decoGrid[x1 + n8 * lmap8.wid] : 0);
            var flag7: Bool;
            if (decoGrid6 & 256 != 0) {
                var lmap9: LevelMap = this.lmap;
                var n9: Int = this.horizonCY - 1;
                var decoGrid7: Int = (x1 >= 0 && x1 < lmap9.wid && n9 >= 0 && n9 < lmap9.hei ? lmap9.decoGrid[x1 + n9 * lmap9.wid] : 0);
                flag7 = decoGrid7 & 65536 != 0;
            } else {
                flag7 = false;
            }
            var flag8: Bool;
            if (flag7) {
                var lmap10: LevelMap = this.lmap;
                var n10: Int = this.horizonCY - 1;
                var decoGrid8: Int = (x1 >= 0 && x1 < lmap10.wid && n10 >= 0 && n10 < lmap10.hei ? lmap10.decoGrid[x1 + n10 * lmap10.wid] : 0);
                flag8 = decoGrid8 & 512 != 0;
            } else {
                flag8 = false;
            }
            if (flag8 && this.lmap.getRoomAt(x1, this.horizonCY - 1) == null) {
                var lmap11: LevelMap = this.lmap;
                var n11: Int = x1 - 1;
                var n12: Int = this.horizonCY - 1;
                var left: Bool = (n11 >= 0 && n11 < lmap11.wid && n12 >= 0 && n12 < lmap11.hei ? lmap11.collisions[n11 + n12 * lmap11.wid] & 225 == 1 : true);
                var z: DecoZone = new DecoZone(null, null, null, null);
                z.xmin = (left ? x1 : x1 - 11);
                z.xmax = (!left ? x1 : x1 - 11);
                z.ymin = this.horizonCY - 17;
                z.ymax = this.horizonCY;
                z.init(this.lmap);
                var checkX: Int = x1 + (left ? -1 : 1);
                var ys: Array<Int> = ([] : Array<Int>);
                for (y in this.horizonCY - 17...this.horizonCY) {
                    ys.push(y);
                }
                var rpYs = ([] : Array<Int>);
                var rpI = 0;
                var rpPositions = ys;
                while (rpI < rpPositions.length) {
                    var rpPosition = rpPositions[rpI];
                    rpI++;
                    var lmap12: LevelMap = rpSelf.lmap;
                    var flag9: Bool = (checkX >= 0 && checkX < lmap12.wid && rpPosition >= 0 && rpPosition < lmap12.hei ? lmap12.collisions[checkX + rpPosition * lmap12.wid] & 225 == 1 : true);
                    if (!flag9) {
                        rpYs.push(rpPosition);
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
        var wallSel: Selector = new Selector(64, 262208, Compare.Equal, null, null);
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
                    t = this.level.slib.getTileRandom("wallSide", cast 1, cast 0, this.rng.random, null);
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

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        var m: Marker = null;
        for (m_it in r.getMarkersOfType("LoreDeco")) {
            m = m_it;
            var lmap: LevelMap;
            lmap = this.lmap;
            var n: Int;
            n = r.x + m.cx;
            var n2: Int;
            n2 = r.y + m.cy;
            if (!(lmap.hasColl(n, n2))) {
                continue;
            }
            if (m.customId == "wallRun_launcher" && m.offset == "BottomLeft") {
                this.lmap.addSpot(9, r.x + m.cx + 1, r.y + m.cy);
                this.lmap.addSpot(19, r.x + m.cx + 1, r.y + m.cy);
            }
            if (m.customId == "wallRunRight_launcher" && m.offset == "BottomRight") {
                this.lmap.addSpot(10, r.x + m.cx - 1, r.y + m.cy);
                this.lmap.addSpot(20, r.x + m.cx - 1, r.y + m.cy);
            }
        }
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            var mCustomId: String;
            mCustomId = m.customId;
            if (mCustomId == null) {
                super.addTile(this.groupMainProps, m.customId, mcx, mcy, m.xr, m.yr, 0.0, 0.0, null, null, null, null, m.offset, null);
            } else {
                if (mCustomId == "roses") {
                    this.addRoses(m.width, mcx - 1, mcy, m.xr, m.yr);
                } else {
                    super.addTile(this.groupMainProps, m.customId, mcx, mcy, m.xr, m.yr, 0.0, 0.0, null, null, null, null, m.offset, null);
                }
            }
        }
    }

    public function addRoses(width: Int, _cx: Int, _cy: Int, _xr: Float, _yr: Float): Void {
        for (i in 0...width) {
            var rosePerCase: Int;
            rosePerCase = Std.random(3);
            var j: Int;
            j = 0;
            while (j < rosePerCase) {
                j++;
                var randString: String;
                randString = Std.string(Std.random(5));
                var levelSlib: SpriteLib;
                levelSlib = this.level.slib;
                var sbRoses: HSpriteBatch;
                sbRoses = this.sbRoses;
                var string: String;
                string = Std.string(randString);
                var str: String;
                str = "Rose" + string;
                var n: Null<Int>;
                n = 0;
                var centerFactorX: Null<Float>;
                centerFactorX = 0.5;
                var centerFactorY: Null<Float>;
                centerFactorY = 1.0;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n == null) {
                    n = 0;
                }
                var tile: h2d.Tile;
                tile = sbRoses.tile;
                var isDisposed: Bool;
                isDisposed = sbRoses.tile.isDisposed();
                if (isDisposed && levelSlib.pages.length == 1) {
                    sbRoses.tile.setTexture(levelSlib.pages[0].innerTex);
                }
                var hSpriteBE: HSpriteBE;
                hSpriteBE = new HSpriteBE(sbRoses, levelSlib, str, n);
                var pivot: SpritePivot;
                pivot = hSpriteBE.pivot;
                pivot.centerFactorX = cast(centerFactorX, Float);
                pivot.centerFactorY = cast(centerFactorY, Float);
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                hSpriteBE.updateTile();
                var posX: Float;
                posX = (_cx + i + 1) * 24 + (_xr + (-0.5 + Math.random())) * 24.0;
                var posY: Float;
                posY = _cy * 24 + (_yr + 0.8 + Math.random() * 0.3) * 24.0;
                hSpriteBE.x = posX;
                hSpriteBE.y = posY;
                this.tileRoses.push(hSpriteBE);
            }
        }
        this.level.scroller.addChildAt(this.sbRoses, Const.DP_FOREGROUND);
        this.level.scroller.under(this.sbRoses);
    }

    public function placeHoleInRect(r: Rectangle, winW: Int, winH: Int, names: Array<String>): Bool {
        var winMargin: Int;
        var index: Int;
        if (r.wid >= winW && r.hei >= winH) {
            var nWindows: Int = Math.floor(r.wid / winW);
            var windowWid: Int = Math.floor(r.wid / nWindows);
            winMargin = Math.floor((r.wid - windowWid * nWindows) / 2.0);
            if (names.length == 1) {
                index = 0;
            } else {
                index = Std.random(names.length - 1 + 1);
            }
        } else {
            return false;
        }
        var brisureGlow: HSpriteBE = this.addWindowFX(names[index] + "Glow", r.x, r.y + r.hei + 1, 0.0, 1.0);
        super.addTile(this.groupBackWalls, names[index], r.x + winMargin, r.y + r.hei - 1, 0.0, 1.0, 0.0, 1.0, 262160, 327872, null, null, null, null);
        return true;
    }

    public function placeWindowsInRect(r: Rectangle, winW: Int, nameBot: String, botHei: Int, nameMid: String, midHei: Int, nameTop: String, topHei: Int): Bool {
        var winH: Int = botHei + midHei + topHei;
        var windowWid: Int;
        var winMargin: Int;
        var n: Int;
        var nWindows2: Int;
        if (r.wid >= winW && r.hei >= winH) {
            var nWindows: Int = Math.floor(r.wid / winW);
            windowWid = Math.floor(r.wid / nWindows);
            winMargin = Math.floor((r.wid - windowWid * nWindows) / 2.0);
            n = 0;
            nWindows2 = nWindows;
        } else {
            return false;
        }
        for (i in n...nWindows2) {
            var cx: Int;
            cx = r.x + winMargin + windowWid * i + (windowWid >> 1) - (winW >> 1);
            var cy: Int;
            cy = r.y + r.hei - 1;
            this.placeWindow(cx, cy, r.hei, winW, nameBot, botHei, nameMid, midHei, nameTop, topHei);
        }
        return true;
    }

    public function placeWindow(cx: Int, cy: Int, hei: Int, wid: Int, nameBot: String, botHei: Int, nameMid: String, midHei: Int, nameTop: String, topHei: Int): Void {
        var room: Room = this.lmap.getRoomAt(cx, cy);
        var marker: Marker = room.getMarkerOfTypeAt("BgWall", cx, cy);
        var leftSide: String = "";
        if (marker.cx + room.x + marker.width / 2.0 < cx) {
            leftSide = "Left";
        }
        var beGlowBot: HSpriteBE = this.addWindowFX(nameBot + "Glow" + leftSide, cx, cy, 0.0, 0.0);
        super.addTile(this.groupBackWalls, nameBot + leftSide, cx, cy, 0.0, 1.0, 0.0, 1.0, 16, 327876, null, null, null, null);
        super.disableDecoratorAt(cx, cy, 5, botHei + midHei + topHei);
        var remainingHei: Int = hei - botHei;
        cy -= botHei;
        while (remainingHei >= topHei + midHei) {
            var beGlowMid: HSpriteBE = this.addWindowFX(nameMid + "Glow" + leftSide, cx, cy, 0.0, 1.0);
            super.addTile(this.groupBackWalls, nameMid + leftSide, cx, cy, 0.0, 1.0, 0.0, 1.0, 16, 327876, null, null, null, null);
            remainingHei -= midHei;
            cy -= midHei;
        }
        var beGlowTop: HSpriteBE = this.addWindowFX(nameTop + "Glow" + leftSide, cx, cy, 0.0, 1.0);
        super.addTile(this.groupBackWalls, nameTop + leftSide, cx, cy, 0.0, 1.0, 0.0, 1.0, 16, 327872, null, null, null, null);
    }

    public function addWindowFX(k: String, cx: Int, cy: Int, xr: Float, yr: Float): HSpriteBE {
        var levelSlib: SpriteLib = this.level.slib;
        var sbLightWindows: HSpriteBatch = this.sbLightWindows;
        var n: Null<Int> = 0;
        var xr2: Null<Float> = xr;
        var yr2: Null<Float> = yr;
        if (yr2 == null) {
            yr2 = 0.0;
        }
        if (xr2 == null) {
            xr2 = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        if (sbLightWindows.tile.isDisposed() && levelSlib.pages.length == 1) {
            sbLightWindows.tile.setTexture(levelSlib.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbLightWindows, levelSlib, k, n);
        var pivot: SpritePivot = hSpriteBE.pivot;
        pivot.centerFactorX = cast(xr2, Float);
        pivot.centerFactorY = cast(yr2, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        hSpriteBE.updateTile();
        var x: Float = Std.int((cx + xr) * 24.0);
        var y: Int = Std.int((cy + yr) * 24.0);
        hSpriteBE.x = x;
        hSpriteBE.y = y;
        hSpriteBE.a = 1.0 - this.getBlendRatioFrom(0.0, cy * 24) + 0.1;
        return hSpriteBE;
    }

    public function renderBackground(): Void {
        var waterBounds: h2d.col.Bounds = this.waterBounds;
        if (!(waterBounds.xMin >= waterBounds.xMax) && !(waterBounds.yMin >= waterBounds.yMax)) {
            this.addWater();
        }
    }

    public override function renderWallTransitions(): Void {
        var transitions: Array<DecoTransition> = super.listWallTransitions();
        for (t in transitions) {
            var tname: String;
            tname = "wallTr";
            var wid: Int;
            wid = t.xmax - t.xmin;
            var hei: Int;
            hei = t.ymax - t.ymin;
            if (t.dir == Direction.Left || t.dir == Direction.Right) {
                if (wid >= 3) {
                    var str: String;
                    str = tname + "Big";
                    tname = str;
                    wid = 3;
                } else {
                    if (wid >= 2) {
                        var str2: String;
                        str2 = tname + "Medium";
                        tname = str2;
                        wid = 2;
                    } else {
                        var str3: String;
                        str3 = tname + "Small";
                        tname = str3;
                        wid = 1;
                    }
                }
            }
            if (t.dir == Direction.Up || t.dir == Direction.Down) {
                var str4: String;
                str4 = tname + "Vert";
                tname = str4;
                hei = 1;
            }
            var cx: Int;
            cx = t.xmin;
            var cy: Int;
            cy = t.ymin;
            var tx: Int;
            tx = cx;
            var ty: Int;
            ty = cy;
            var enumIndex: Int;
            enumIndex = Type.enumIndex(t.dir);
            switch (enumIndex) {
                case 0:
                    cy = t.ymax - hei;
                    ty = cy;
                case 1:
                    tname = tname + "Down";
                    ty = cy - 1;
                case 2:
                    tname = tname + "Left";
                    cx = t.xmax - wid;
                    tx = cx;
                case 3:
                    tx = cx - 1;
            }
            var tn: String;
            if (t.dir == Direction.Left || t.dir == Direction.Right) {
                var heights: Array<Int>;
                heights = ([] : Array<Int>);
                var thei: Int;
                thei = hei;
                while (thei > 0) {
                    var h: Int;
                    h = 1;
                    if (thei >= 5) {
                        h = 5;
                    } else {
                        if (thei >= 3) {
                            h = 3;
                        }
                    }
                    heights.push(h);
                    thei -= h;
                }
                Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
                while (heights.length > 0) {
                    var h2: Null<Int>;
                    h2 = heights.pop();
                    tn = tname + (h2 == null ? null : Std.string(h2));
                    super.addTile(this.groupBackWalls, tn, tx, ty, null, null, null, null, null, null, null, null, null, null);
                    ty += cast(h2, Int);
                }
            } else {
                var widths: Array<Int>;
                widths = ([] : Array<Int>);
                var twid: Int;
                twid = wid;
                var w: Int;
                while (twid > 0) {
                    w = 1;
                    if (twid >= 3) {
                        w = 3;
                    }
                    widths.push(w);
                    twid -= w;
                }
                Lib.shuffleArray((cast widths : Array<Dynamic>), this.rng.random);
                while (widths.length > 0) {
                    var w2: Null<Int>;
                    w2 = widths.pop();
                    tn = tname + (w2 == null ? null : Std.string(w2));
                    super.addTile(this.groupBackWalls, tn, tx, ty, null, null, null, null, null, null, null, null, null, null);
                    tx += cast(w2, Int);
                }
            }
            for (ty in cy...cy + hei) {
                for (tx in cx...cx + wid) {
                    var lmap: LevelMap;
                    lmap = this.lmap;
                    var n: Int;
                    n = tx + ty * lmap.wid;
                    var decoGrid: Array<Int>;
                    decoGrid = lmap.decoGrid;
                    var cur: Int;
                    cur = decoGrid[n];
                    decoGrid[n] = cur | 16;
                }
            }
        }
    }

    public override function createLightWalls(): Void {
        super.createLightWalls();
        var ncolSelector: Selector = new Selector(8, 88, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        for (r in rects) {
            if (r.wid > 3 && r.hei > 3) {
                var _ratio: Float;
                _ratio = 1.0 - r.y / this.lmap.hei;
                super.addLight((r.x + r.wid * 0.5) * 24.0, (r.y + r.hei * 0.5) * 24.0, 13330723, 4.5, 5.5, 0.0, true);
            }
        }
    }

    public override function renderBackWalls(): Void {
        var self = this;
        for (room in this.lmap.rooms) {
            for (bgWall in room.getMarkersOfType("BgWall")) {
                var n: Int;
                n = bgWall.cy + bgWall.height;
                for (y in bgWall.cy...n) {
                    var n2: Int;
                    n2 = bgWall.cx + bgWall.width;
                    for (x in bgWall.cx...n2) {
                        var type: String;
                        type = "backWall";
                        if (x == bgWall.cx && y == bgWall.cy) {
                            type = "bgWallBorderCornerLeft";
                        } else {
                            if (x == bgWall.cx + bgWall.width - 1 && y == bgWall.cy) {
                                type = "bgWallBorderCornerRight";
                            } else {
                                if (x == bgWall.cx) {
                                    type = "bgWallBorderLeft";
                                } else {
                                    if (x == bgWall.cx + bgWall.width - 1) {
                                        type = "bgWallBorderRight";
                                    }
                                }
                            }
                        }
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var n3: Int;
                        n3 = x + room.x;
                        var n4: Int;
                        n4 = y + room.y;
                        var decoGrid3: Int = (n3 >= 0 && n3 < lmap3.wid && n4 >= 0 && n4 < lmap3.hei ? lmap3.decoGrid[n3 + n4 * lmap3.wid] : 0);
                        var hasHole: Bool;
                        hasHole = decoGrid3 & 16 != 0;
                        if (hasHole) {
                            continue;
                        }
                        if (type.indexOf("Border", null) != -1) {
                            var lmap2: LevelMap;
                            lmap2 = this.lmap;
                            var n5: Int;
                            n5 = x + room.x + (y + room.y) * lmap2.wid;
                            var decoGrid: Array<Int>;
                            decoGrid = lmap2.decoGrid;
                            var varrmw: Int;
                            varrmw = decoGrid[n5];
                            decoGrid[n5] = varrmw | 2;
                        }
                        super.addTile(this.groupBackWalls, type, x + room.x, y + room.y, null, null, null, null, null, null, null, null, null, null);
                    }
                }
            }
        }
        this.renderLadders();
        var availableStamps: RandDeck<{ var size: Int; var id: String; }> = new RandDeck(this.rng.random);
        var levelSlib: SpriteLib = self.level.slib;
        if (0 >= 0 && levelSlib.groups.exists("stampWallSmall") && (levelSlib.groups.get("stampWallSmall") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 1, id: "stampWallSmall" });
        }
        var levelSlib2: SpriteLib = self.level.slib;
        if (0 >= 0 && levelSlib2.groups.exists("stampWallMedium") && (levelSlib2.groups.get("stampWallMedium") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 2, id: "stampWallMedium" });
        }
        var levelSlib3: SpriteLib = self.level.slib;
        if (0 >= 0 && levelSlib3.groups.exists("stampWallBig") && (levelSlib3.groups.get("stampWallBig") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 3, id: "stampWallBig" });
        }
        var levelSlib4: SpriteLib = self.level.slib;
        if (0 >= 0 && levelSlib4.groups.exists("stampWallHuge") && (levelSlib4.groups.get("stampWallHuge") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 4, id: "stampWallHuge" });
        }
        var levelSlib5: SpriteLib = self.level.slib;
        if (0 >= 0 && levelSlib5.groups.exists("stampWallGigantic") && (levelSlib5.groups.get("stampWallGigantic") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 6, id: "stampWallGigantic" });
        }
        if (availableStamps.size > 0) {
            var perlin: hxd.Perlin = new hxd.Perlin();
            var scale: Float = 0.3;
            var threshold: Float = super.getStampWallThreshold();
            var lmapHei: Int = this.lmap.hei;
            for (cy in 0...lmapHei) {
                var lmapWid: Int;
                lmapWid = this.lmap.wid;
                for (cx in 0...lmapWid) {
                    var p: Float;
                    p = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 3) + 1.0) * 0.5;
                    if (p >= threshold) {
                        continue;
                    }
                    var i: Int;
                    i = 0;
                    var availableStampsSize: Int;
                    availableStampsSize = availableStamps.size;
                    while (i < availableStampsSize) {
                        i++;
                        var s: { var id: String; var size: Int; };
                        s = availableStamps.pop();
                        if (this.addWallStamp(cx, cy, s.size, s.id)) {
                            break;
                        }
                    }
                }
            }
        }
    }

    public override function renderLadders(): Void {
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var df: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                var flag: Bool;
                if (df & 16384 != 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var decoGrid: Int = (cx >= 0 && cx < lmap2.wid && cy + 1 >= 0 && cy + 1 < lmap2.hei ? lmap2.decoGrid[cx + (cy + 1) * lmap2.wid] : 0);
                    flag = decoGrid & 16384 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    if (lmap4.hasColl(cx, cy + 1)) {
                        super.addTile(this.groupGameplayProps, "chainDown", cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                    } else {
                        super.addTile(this.groupGameplayProps, "chainHanging", cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                    }
                } else {
                    if (df & 16384 != 0 && df & 128 == 0) {
                        super.addTile(this.groupGameplayProps, "chain", cx, cy, 0.5, cast 0, 0.5, null, null, null, null, null, null, null);
                    } else {
                        if (df & 32768 != 0) {
                            if (df & 24 == 8) {
                                super.addTile(this.groupGameplayProps, "chainUp", cx, cy, 0.5, cast 1, 0.5, cast 1, null, null, null, null, null, null);
                            } else {
                                super.addTile(this.groupGameplayProps, "chainAnchor", cx, cy, 0.5, cast 1, 0.5, cast 1, null, null, null, null, null, null);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function addWallStamp(cx: Int, cy: Int, size: Int, id: String): Bool {
        var lmap: LevelMap = this.lmap;
        var decoGrid: Int = (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei ? lmap.decoGrid[cx + cy * lmap.wid] : 0);
        if (decoGrid & 2 != 0) {
            return false;
        }
        return super.addWallStamp(cx, cy, size, id);
    }

    public override function generateParallax(inf: Rows.LevelParallaxRow): Parallax {
        var none: h2d.BlendMode;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
        limitBounds.xMin = lmapBounds.xMin;
        limitBounds.yMin = lmapBounds.yMin;
        limitBounds.xMax = lmapBounds.xMax;
        limitBounds.yMax = lmapBounds.yMax;
        var tile: h2d.Tile = this.level.slib.getTileRandom(inf.tileName, inf.pivotX, inf.pivotY, this.rng.random, null);
        if (inf.props.aboveSurface == true) {
            var horizon: Float = this.horizonY - tile.height * (1.0 - inf.pivotY);
            limitBounds.yMax = limitBounds.yMin + horizon;
        } else {
            if (inf.props.aboveSurface == false) {
                limitBounds.yMin = this.horizonY + 24.0;
            }
        }
        var p: Parallax = super.createBoundedParallax(super.getDepthFromInfos(inf), limitBounds, inf.scrollX, inf.scrollY);
        p.x = (limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int) + ((cast(inf.props.customCentered, Bool) ? this.centerX : 0.0));
        p.y = (limitBounds.yMax - limitBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int) + limitBounds.yMin;
        var bitmap: h2d.Bitmap;
        if (inf.scatter) {
            var scatterer: Scatterer = new Scatterer(p);
            bitmap = new h2d.Bitmap(tile, scatterer);
            super.applyScatterConf(scatterer, this.lmap.biome.scatterConf);
        } else {
            bitmap = new h2d.Bitmap(tile, p);
        }
        if (inf.scaling.type != 0) {
            if (inf.scaling.type == 1) {
                var vwid: Float = p.vwid;
                bitmap.scaleX = ((limitBounds.xMax - limitBounds.xMin - vwid) * p.scrollX + vwid) / tile.width;
                var vhei: Float = p.vhei;
                bitmap.scaleY = ((limitBounds.yMax - limitBounds.yMin - vhei) * p.scrollY + vhei) / tile.height;
            }
            bitmap.scaleX *= cast(((cast(inf.scaling.scaleX, Float) > 0.0 ? inf.scaling.scaleX : cast 1)), Float);
            bitmap.scaleY *= cast(((cast(inf.scaling.scaleY, Float) > 0.0 ? inf.scaling.scaleY : cast 1)), Float);
        }
        if (inf.props.flipY == true) {
            tile.flipY();
        }
        if (inf.props.flipX == true) {
            tile.flipX();
        }
        switch ((inf.blendMode : SwitchCases.BlendModeCase)) {
            case 0:
                none = h2d.BlendMode.None;
            case 1:
                none = h2d.BlendMode.Alpha;
            case 2:
                none = h2d.BlendMode.Add;
            case 3:
                none = h2d.BlendMode.AlphaAdd;
            case 4:
                none = h2d.BlendMode.SoftAdd;
            case 5:
                none = h2d.BlendMode.Multiply;
            case 6:
                none = h2d.BlendMode.Erase;
            case 7:
                none = h2d.BlendMode.Screen;
            case 8:
                none = h2d.BlendMode.Sub;
            case 9:
                none = h2d.BlendMode.Max;
            case 10:
                none = h2d.BlendMode.Min;
        }
        bitmap.blendMode = none;
        if (inf.color != null) {
            var bitmapColor: h3d.Vector = bitmap.color;
            var n: Int = -16777216 | cast(inf.color, Int);
            bitmapColor.x = (n >> 16 & 255) / 255.0;
            bitmapColor.y = (n >> 8 & 255) / 255.0;
            bitmapColor.z = (n & 255) / 255.0;
            bitmapColor.w = (n >>> 24) / 255.0;
        }
        if (inf.props.alpha != null) {
            bitmap.alpha = cast(inf.props.alpha, Float);
        }
        if (inf.reflected) {
            (cast bitmap.addShader(new Reflected(this.level.scroller.reflectFarY)) : Reflected);
        }
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                super.initCloudShader();
            }
            var bitmapColor2: h3d.Vector = bitmap.color;
            var cloudColor: h3d.Vector = this.cloudColor;
            bitmapColor2.x = cloudColor.x;
            bitmapColor2.y = cloudColor.y;
            bitmapColor2.z = cloudColor.z;
            bitmapColor2.w = cloudColor.w;
            (cast bitmap.addShader(this.cloudShader) : Foggy);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            super.applyLayerConf(bitmap, (inf : Data.Level_parallax).layer.id, false, this.ratio);
        }
        return p;
    }

    public override function generateParallaxGroup(inf: Rows.LevelParallaxRow): ParallaxGroup {
        var self = this;
        var none: h2d.BlendMode;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
        limitBounds.xMin = lmapBounds.xMin;
        limitBounds.yMin = lmapBounds.yMin;
        limitBounds.xMax = lmapBounds.xMax;
        limitBounds.yMax = lmapBounds.yMax;
        if (inf.props.aboveSurface == true) {
            var horizon: Float = this.horizonY;
            limitBounds.yMax = limitBounds.yMin + horizon;
        } else {
            if (inf.props.aboveSurface == false) {
                limitBounds.yMin = this.horizonY + 24.0;
            }
        }
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var p: ParallaxGroup = super.createBoundedParallaxGroup(levelSlib.pages[0], super.getDepthFromInfos(inf), limitBounds, null, inf.scrollX, inf.scrollY, null, null);
        p.x = (limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        p.y = (limitBounds.yMax - limitBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int) + limitBounds.yMin;
        var infBlendMode: Int = inf.blendMode;
        switch ((infBlendMode : SwitchCases.BlendModeCase)) {
            case 0:
                none = h2d.BlendMode.None;
            case 1:
                none = h2d.BlendMode.Alpha;
            case 2:
                none = h2d.BlendMode.Add;
            case 3:
                none = h2d.BlendMode.AlphaAdd;
            case 4:
                none = h2d.BlendMode.SoftAdd;
            case 5:
                none = h2d.BlendMode.Multiply;
            case 6:
                none = h2d.BlendMode.Erase;
            case 7:
                none = h2d.BlendMode.Screen;
            case 8:
                none = h2d.BlendMode.Sub;
            case 9:
                none = h2d.BlendMode.Max;
            case 10:
                none = h2d.BlendMode.Min;
        }
        p.blendMode = none;
        if (inf.color != null) {
            var pColor: h3d.Vector = p.color;
            var infColor: Int = cast(inf.color, Int);
            pColor.x = (infColor >> 16 & 255) / 255.0;
            pColor.y = (infColor >> 8 & 255) / 255.0;
            pColor.z = (infColor & 255) / 255.0;
            pColor.w = (infColor >>> 24) / 255.0;
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            p.alpha = cast(propsAlpha, Float);
        }
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                super.initCloudShader();
            }
            var pColor2: h3d.Vector = p.color;
            var cloudColor: h3d.Vector = this.cloudColor;
            pColor2.x = cloudColor.x;
            pColor2.y = cloudColor.y;
            pColor2.z = cloudColor.z;
            pColor2.w = cloudColor.w;
            (cast p.addShader(this.cloudShader) : Foggy);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            super.applyLayerConf(p, (inf : Data.Level_parallax).layer.id, false, this.ratio);
        }
        var levelSlib2: SpriteLib = this.level.slib;
        var infTileName: String = inf.tileName;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in ((infTileName == null ? levelSlib2.currentGroup : levelSlib2.groups.get(infTileName))).anim) {
            var tile: h2d.Tile = self.level.slib.getTile(inf.tileName, item, inf.pivotX, inf.pivotY, null);
            if (inf.props.flipY == true) {
                tile.flipY();
            }
            if (inf.props.flipX == true) {
                tile.flipX();
            }
            tiles.push(tile);
        }
        if (inf.fill.hfill != 0) {
            var onAdd: ((Float, Float, Int) -> Void) = null;
            if (inf.fill.vfill != 0) {
                var parallaxOnAddCallback: ((Float, Null<Float>, Int) -> Void) = super.getParallaxOnAddCallback(p, tiles, inf);
                var parallaxOnAddCallback2: ((Float, Float, Int) -> Void) = parallaxOnAddCallback;
                onAdd = parallaxOnAddCallback2;
            }
            if (inf.fill.hfill == 1) {
                var density: Null<Float> = (cast(inf.fill.densityX, Float) > 0.0 ? inf.fill.densityX : 1.0);
                p.hfill(tiles, cast(inf.fill.offsetY, Float), null, null, density, this.rng.random, onAdd);
            } else {
                if (inf.fill.hfill == 2) {
                    p.hfillRand(tiles, cast(inf.fill.offsetY, Float), null, null, cast(inf.fill.minSpaceX, Int), cast(inf.fill.maxSpaceX, Int), this.rng.random, onAdd, (null : h2d.Tile));
                }
            }
        } else {
            if (inf.fill.vfill != 0) {
                super.parallaxVFill(p, tiles, inf, this.rng.random, null);
            }
        }
        return p;
    }

    public override function renderParallax(infos: Rows.LevelParallaxRow, parallaxName: String): Void {
        var self = this;
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        if (infos.name.indexOf("boreal", null) != -1) {
            super.renderParallax(infos, parallaxName);
        } else {
            if (infos.name == "clouds" || parallaxName == "clouds") {
                var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
                var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
                limitBounds.xMin = lmapBounds.xMin;
                limitBounds.yMin = lmapBounds.yMin;
                limitBounds.xMax = lmapBounds.xMax;
                limitBounds.yMax = lmapBounds.yMax;
                var horizon: Float = this.horizonY;
                limitBounds.yMax = limitBounds.yMin + horizon;
                var p: ParallaxBatch = new ParallaxBatch(t, limitBounds, this.level.viewport, null);
                this.level.scroller.addChildAt(p, Const.DP_BACKGROUND);
                p.hasRotationScale = false;
                this.parallaxes.insert(5, p);
                super.applyLayerConf(p, "BackgroundFar", true, this.ratio);
                (cast p.addShader(new LScatContrib(0.25)) : LScatContrib);
                p.blendMode = h2d.BlendMode.Alpha;
                var pivotX: Null<Float> = null;
                var pivotY: Null<Float> = null;
                var str: String = "bg/" + "cloud";
                var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
                for (item in ((str == null ? atlas.currentGroup : atlas.groups.get(str))).anim) {
                    tiles.push(atlas.getTile(str, item, pivotX, pivotY));
                }
                var cloudTiles: Array<h2d.Tile> = tiles;
                var cloudAvgArea: Float = 0.0;
                var cloudMinScrollX: Float = infos.scrollX;
                var cloudMinScrollY: Float = infos.scrollY;
                for (c in cloudTiles) {
                    cloudAvgArea += c.width * c.height;
                }
                cloudAvgArea /= cloudTiles.length;
                var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
                var xMax: Float = lmapBounds2.xMax - lmapBounds2.xMin;
                var yMax: Float = this.horizonY - 200.0;
                var bounds: h2d.col.Bounds = new h2d.col.Bounds();
                bounds.xMin = 0.0;
                bounds.yMin = 0.0;
                bounds.xMax = xMax;
                bounds.yMax = yMax;
                var density: Float = 0.33;
                var nclouds: Int = Std.int((bounds.xMax - bounds.xMin) * (bounds.yMax - bounds.yMin) / cloudAvgArea * cloudMinScrollX * density);
                var points: Array<h2d.col.Point> = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, 0.0, 0.0, bounds.xMax - bounds.xMin, bounds.yMax - bounds.yMin, nclouds);
                var diag: h2d.col.Voronoi.Diagram = this.voronoi.compute(points, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                var layers: Array<ParallaxLayer> = ([] : Array<ParallaxLayer>);
                layers.push(p.createLayer(0, cloudMinScrollX, cloudMinScrollY));
                layers.push(p.createLayer(0, cloudMinScrollX + 0.1, cloudMinScrollY + 0.1));
                layers.push(p.createLayer(0, cloudMinScrollX + 0.2, cloudMinScrollY + 0.2));
                for (p1 in points) {
                    var l: ParallaxLayer = this.rng.arrayPick(cast layers);
                    var tileName: String = "bg/" + "cloud";
                    var e: ParallaxElement = l.alloc(atlas.getTileRandom(tileName, 0.5, 0.5, self.rng.random, null));
                    e.setPosition(p1.x, p1.y);
                }
            } else {
                if (infos.name != "bulbi" && parallaxName != "bulbi") {
                    if (this.lmap == null || this.lmap.rooms[0] == null || !this.lmap.rooms[0].isInZBranch() || !cast(infos.props.disableInZDoor, Bool)) {
                        super.renderParallax(infos, parallaxName);
                    }
                } else {
                    super.renderParallax(infos, parallaxName);
                }
            }
        }
    }

    public function heroLightUpdate(): Void {
        pr.Game.ME.hero.selfLight.setConf("Hero");
        if (this.reflectedHero == false) {
            pr.Game.ME.hero.spr.removeShader((cast pr.Game.ME.hero.spr.getShader(Reflected) : Reflected));
            (cast pr.Game.ME.hero.spr.addShader(new Reflected(this.reflectY + 72.0)) : Reflected);
            this.reflectedHero = true;
        }
    }

    public override function getBlendRatioAt(_arg: Float, py: Float): Float {
        var ratio: Float = 1.0 - this.level.viewport.y / (this.level.map.hei * 24);
        if (ratio < 0.0) {
            return 0.0;
        }
        return (ratio > 1.0 ? 1.0 : ratio);
    }

    public function getBlendRatioFrom(_arg: Float, py: Float): Float {
        var ratio: Float = 1.0 - py / (this.level.map.hei * 24);
        if (ratio < 0.0) {
            return 0.0;
        }
        return (ratio > 1.0 ? 1.0 : ratio);
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.ratio = super.getViewportBlendRatio();
        var hero: en.Hero = pr.Game.ME.hero;
        for (e in this.tileRoses) {
            var value: Float;
            value = (hero.cx + hero.xr) * 24.0;
            var value2: Float;
            value2 = (hero.cy + hero.yr) * 24.0;
            var eX: Float;
            eX = e.x;
            var value3: Float;
            value3 = e.y + 10.0;
            var dist: Float;
            dist = Math.sqrt((value - eX) * (value - eX) + (value2 - value3) * (value2 - value3));
            if (dist > 16.0) {
                continue;
            }
            var flag: Bool;
            if (dist <= 16.0 && Math.abs(hero.dx) > 0.0) {
                if (hero._level != null) {
                    var levelMap: LevelMap = (hero._level == null ? null : hero._level.map);
                    if (levelMap != null) {
                        var levelMap2: LevelMap = (hero._level == null ? null : hero._level.map);
                        var heroCx: Int;
                        heroCx = hero.cx;
                        var n: Int;
                        n = hero.cy + 1;
                        var levelMap3: LevelMap;
                        var cx: Int;
                        var cy: Int;
                        if ((heroCx >= 0 && heroCx < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[heroCx + n * levelMap2.wid] & 1 != 0 : true) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0) {
                            flag = true;
                        } else {
                            if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                if (hero._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = hero._level.map;
                                }
                                cx = hero.cx;
                                cy = hero.cy;
                                flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
                var r: Float;
                r = 0.2 + Math.random() * 0.45;
                var fakeDx: Float;
                fakeDx = 0.2 + Math.random() * 0.45;
                if (e.rotation == 0.0) {
                    var levelTw: Tweenie;
                    levelTw = this.level.tw;

                    var _tween: Tween;
                    _tween = levelTw.create_(function(): Dynamic { return e.rotation; }, function(_setV: Dynamic): Void { e.rotation = cast(_setV, Float); }, null, Math.PI / 2.75 * (-1 + Std.random(3)), TType.TElasticEnd, 400.0);
                }
                var i: Int;
                i = 0;
                var random: Int;
                random = Std.random(2);
                while (i < random) {
                    i++;
                    this.level.fx.swampRosesPetals((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, 8661076, -2.5);
                }
            }
        }
    }

    public override function update(): Void {
        this.tw2.update(this.tmod);
        var flameFxArrayLength: Int = this.flameFxArray.length;
        for (i in 0...flameFxArrayLength) {
            var value: Float;
            value = this.flameFxArray[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxArray[i].baseScale = (value < 0.5 ? 0.5 : (value > 1.5 ? 1.5 : value));
        }
        var flameFxArray2Length: Int = this.flameFxArray2.length;
        for (i in 0...flameFxArray2Length) {
            var value2: Float;
            value2 = this.flameFxArray2[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxArray2[i].baseScale = (value2 < 0.5 ? 0.5 : (value2 > 1.5 ? 1.5 : value2));
        }
        var flameFxBackArrayLength: Int = this.flameFxBackArray.length;
        for (i in 0...flameFxBackArrayLength) {
            var value3: Float;
            value3 = this.flameFxBackArray[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxBackArray[i].baseScale = (value3 < 0.5 ? 0.5 : (value3 > 1.5 ? 1.5 : value3));
        }
    }

    public override function postUpdate(): Void {
        var hero: en.Hero = pr.Game.ME.hero;
        super.postUpdate();
        super.updateAmbianceBlends();
        if (hero == null) {
            return;
        }
        var selfLightOnUpdate: (Void -> Void) = hero.selfLight.onUpdate;
        if (selfLightOnUpdate != this.heroLightUpdate) {
            hero.selfLight.onUpdate = this.heroLightUpdate;
        }
        if (this.manager == null || this.manager.fireTargetY == -1.0 || pr.Game.ME.isBossRush()) {
            return;
        }
        if (!this.smogGradientStarted) {
            this.startSmogGradient();
        }
        var smogGradientSB2: HSpriteBatch = this.smogGradientSB;
        smogGradientSB2.x = this.level.viewport.x;
        smogGradientSB2.y = this.manager.fireTargetY + this.smogGradientOffset;
        var smogGradientFrontSB2: HSpriteBatch = this.smogGradientFrontSB;
        smogGradientFrontSB2.x = this.level.viewport.x;
        smogGradientFrontSB2.y = this.manager.fireTargetY + this.smogGradientFrontOffset;
        var smogEmitter: Emitter = this.smogEmitter;
        var minXBgWallPx: Float = this.get_minXBgWallPx();
        var y: Float = this.manager.fireTargetY + this.smogEmitterVerticalOffsetCase * 24.0;
        var wid: Null<Float> = (this.get_maxXBgWallPx() - this.get_minXBgWallPx() : Float);
        smogEmitter.x = minXBgWallPx;
        smogEmitter.y = y;
        if (wid != null) {
            smogEmitter.wid = cast(wid, Float);
        }
        smogEmitter.hei = 1.0;
        var cd2: Cooldown = this.cd;
        var value: Float = 0.025 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(117440512)) {
            flag = true;
        } else {
            cd2._setF(117440512, value, true, null);
            flag = false;
        }
        if (!flag && this.manager.canPlaceFire) {
            var value2: Float = (this.manager.currentFireSpeed - this.fireMinSpeedForVerticalRange) / (this.fireMaxSpeedForVerticalRange - this.fireMinSpeedForVerticalRange);
            var maxDownCoeff: Float = 1.0 - (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
            var offsetY: Int = Std.random(Std.int(maxDownCoeff * this.fireVerticalRange) + 1);
            this.addFire(Std.int(this.manager.fireMinX + 1 + Std.random(this.manager.fireMaxX - this.manager.fireMinX - 1 - 1 + 1)), Std.int(this.manager.fireTargetY / 24.0) + offsetY);
        }
        var paddingBefore: Float = 0.05;
        var paddingAfter: Float = 0.1;
        for (i in 0...this.flameFxArray.length) {
            var ratioFx: Float;
            ratioFx = i / this.flameFxArray.length;
            var ratioFlame: Float;
            ratioFlame = Lighthouse.invLerp(0.0, 0.5, 1.0);
            var fx: HSpriteBE;
            fx = this.flameFxArray[i].hbe;
            var fx2: HSpriteBE;
            fx2 = this.flameFxArray[i].hbe;
            var fxback: HSpriteBE;
            fxback = this.flameFxArray[i].hbe;
            var scale: Float;
            scale = 0.0;
            if (ratioFlame >= ratioFx) {
                scale = 2.5 - Lighthouse.invLerp(ratioFx, ratioFx + paddingAfter, ratioFlame, true);
            } else {
                scale = 2.5 * Lighthouse.invLerp(ratioFx - paddingBefore, ratioFx, ratioFlame, true);
            }
            fx.scaleY = this.flameFxArray[i].baseScale * scale;
            fx2.scaleY = this.flameFxArray2[i].baseScale * scale;
            fxback.scaleY = this.flameFxBackArray[i].baseScale * scale;
        }
        if (this.manager.fireStarted) {
            for (e in this.level.entities) {
                if (!e.destroyed && e.isOutOfGame && this.canBeDestroy(e) && this.manager.fireTargetY < (e.cy + e.yr) * 24.0 - e.hei * 0.5) {
                    e.destroy();
                }
            }
        }
    }

    public function canBeDestroy(e: Entity): Bool {
        if (!Std.is(e, en.AmazonManager) && !Std.is(e, en.Hero) && !Std.is(e, en.Mob)) {
            return !Std.is(e, en.inter.VineLadder);
        }
        return false;
    }

    public override function canPlaceLoreDeco(m: Marker, casePosX: Int, casePosY: Int, pivotX: Null<Float>, pivotY: Null<Float>, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), _templateFlip: Null<Bool>, dir: Null<Int>, ratio: Float = 0.5, reload: Bool = false): Bool {
        if (pivotX == null) {
            0.0;
        }
        if (pivotY == null) {
            0.0;
        }
        if (_templateFlip == null) {
            false;
        }
        if (dir == null) {
            1;
        }
        if (m.customId != "wallRun_launcher" && m.customId != "wallRunRight_launcher") {
            return true;
        }
        var lmap: LevelMap = this.lmap;
        var collision: Int;
        if (casePosX >= 0 && casePosX < lmap.wid && casePosY >= 0 && casePosY < lmap.hei) {
            collision = lmap.collisions[casePosX + casePosY * lmap.wid];
        } else {
            return true;
        }
        return collision & 1 != 0;
    }
}
