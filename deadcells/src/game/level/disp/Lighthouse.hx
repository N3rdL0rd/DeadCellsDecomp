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
import libs.misc.TType;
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
    public var ideck: RandDeck;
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
        super(p, m, biome1, biome2, blendConf, (cast Data.level.byId.get("Lighthouse") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        this.tw = new Tweenie(60.0);
        this.tw2 = new Tweenie(60.0);
        this.groupAlpha = new StaticGeometryGroup([this.level.slib], null);
        this.groupAlpha.setBlendMode(h2d.BlendMode.Alpha);
        var levelMap: LevelMap = this.level.map;
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        var var127: Bool = true;
        for (var37 in levelMap.rooms) {
            for (var39 in (cast var37.markers : Array<Marker>)) {
                if (var39.kind == "ReflectWater") {
                    var var139: Int;
                    var139 = var37.x + var39.cx;
                    var var141: Int;
                    var141 = var37.y + var39.cy;
                    if (var127 || var139 < bounds.xMin) {
                        bounds.xMin = var139;
                    }
                    if (var127 || var141 < bounds.yMin) {
                        bounds.yMin = var141;
                    }
                    if (var127 || bounds.xMax < var139 + var39.width) {
                        bounds.xMax = var139 + var39.width;
                    }
                    if (var127 || bounds.yMax < var141 + var39.height) {
                        bounds.yMax = var141 + var39.height;
                    }
                    var127 = false;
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
        var var278: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var278[0] = cast { inner: 3400932, outer: 2599080 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var278);
        this.glowShader = new GlowKey(colorsData);
        this.groupBackWallProps.addShader(this.glowShader);
        if (this.level.listCurrentQuadElements != null) {
            for (entity in this.level.listCurrentQuadElements) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var entityCx: Int;
                entityCx = entity.cx;
                var entityCy: Int;
                entityCy = entity.cy;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var wid3: Int;
                wid3 = lmap2.wid;
                var var297: Int;
                var297 = entityCx + entityCy * lmap2.wid;
                var wid2: Int;
                wid2 = lmap2.wid;
                decoGrid2[var297] = lmap2.decoGrid[entityCx + entityCy * lmap2.wid] | 262144;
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
        for (var11 in rooms) {
            if (var11.name == "start") {
                entranceRooms.push(var11);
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
        t.set_wrap(h3d.mat.Wrap.Repeat);
        w.shader.normal__ = t;
        var tile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/lighthouseWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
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
        this.level.scroller.reflectedDefaultY = this.reflectY + 48.0;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.addChildAt(w, Const.DP_BACKGROUND);
        var y: Float = this.reflectY + 24.0;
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
        var var38: Null<Float> = this.frontY - this.reflectY;
        e.x = 0.0;
        e.y = this.reflectY + 48.0;
        if (var32 != null) {
            e.wid = cast(var32, Float);
        }
        if (var38 != null) {
            e.hei = cast(var38, Float);
        }
        if (var38 == null && var32 != null) {
            e.hei = cast(var32, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 15) {
            i++;
            var var6: Lighthouse = this;
            var level2: pr.Level = var6.level;
            var levelViewport: Viewport = var6.level.viewport;
            var wid2: Int = levelViewport.wid;
            var var23: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var var24: Lighthouse = this;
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
            var var46: Emitter = e;
            var hei3: Float = var46.hei;
            var z: Float = var45 / var46.hei;
            var var48: Lighthouse = this;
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
        var var43: Null<Float> = lmapBounds3.xMax - lmapBounds3.xMin;
        var var44: Null<Float> = this.frontY - this.reflectY;
        e1.x = 0.0;
        e1.y = this.reflectY;
        if (var43 != null) {
            e1.wid = cast(var43, Float);
        }
        if (var44 != null) {
            e1.hei = cast(var44, Float);
        }
        if (var44 == null && var43 != null) {
            e1.hei = cast(var43, Float);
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

    public function renderRockBackground(): Void {
        var y: Float;
        var p: ParallaxBatch;
        var sx: Float;
        var l: ParallaxLayer;
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var levelSlib: SpriteLib = this.level.slib;
        var var58: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var62 in (levelSlib.groups.get("bgRock") : LibGroup).anim) {
            var58.push(this.level.slib.getTile("bgRock", var62, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = var58;
        var nlayers: Int = 2;
        for (i in 0...nlayers) {
            y = this.reflectY - 48.0 + (i + 1) * 24;
            p = super.createParallaxBatch(t, Const.DP_BACKGROUND);
            (cast p.addShader(new Reflected(y)) : Reflected);
            p.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(p, "MainFrontWalls", false, this.ratio);
            sx = 0.995 + i * 0.015;
            l = p.createLayer(0, sx, 1.0);
            l.hfill(rocks, y + 2.0, cast 0, (this.lmap.wid * 24 : Float), 0.5, this.rng.random, null);
        }
    }

    public function renderForeground(): Void {
        var y: Float;
        var p: ParallaxBatch;
        var sx: Float;
        var l: ParallaxLayer;
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var levelSlib: SpriteLib = this.level.slib;
        var var58: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var62 in (levelSlib.groups.get("waterRock") : LibGroup).anim) {
            var58.push(this.level.slib.getTile("waterRock", var62, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = var58;
        var nlayers: Int = 3;
        for (i in 0...nlayers) {
            y = this.reflectY - 48.0 + (i + 1) * 24;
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
        var fireSBBack2: HSpriteBatch = this.fireSBBack;
        fireSBBack2.posChanged = true;
        fireSBBack2.x = 0.0;
        fireSBBack2.posChanged = true;
        fireSBBack2.y = 0.0;
        this.fireSBBack.hasRotationScale = true;
        (cast this.fireSBBack.addShader(new GradientHiLo(this.fireDarkColor, this.fireLightColor, null)) : GradientHiLo);
        var ncolSelector: Selector = new Selector(8, 9175194, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var var31: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var34 in rects) {
            if (var34.wid >= 3 && var34.hei >= 3) {
                var31.push(var34);
            }
        }
        rects = var31;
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
            var fireSBBack2: HSpriteBatch = this.fireSBBack;
            if (fireSBBack2 != null && fireSBBack2.parent != null) {
                fireSBBack2.parent.removeChild(fireSBBack2);
            }
        }
        var sbLightWindows2: HSpriteBatch = this.sbLightWindows;
        if (sbLightWindows2 != null && sbLightWindows2.parent != null) {
            sbLightWindows2.parent.removeChild(sbLightWindows2);
        }
        var sbTop2: TopFx = this.sbTop;
        if (sbTop2 != null && sbTop2.parent != null) {
            sbTop2.parent.removeChild(sbTop2);
        }
        var sbTopSmog2: TopFx = this.sbTopSmog;
        if (sbTopSmog2 != null && sbTopSmog2.parent != null) {
            sbTopSmog2.parent.removeChild(sbTopSmog2);
        }
        var sbTopSmogEmitter2: HSpriteBatch = this.sbTopSmogEmitter;
        if (sbTopSmogEmitter2 != null && sbTopSmogEmitter2.parent != null) {
            sbTopSmogEmitter2.parent.removeChild(sbTopSmogEmitter2);
        }
        var sbAddTop2: TopFx = this.sbAddTop;
        if (sbAddTop2 != null && sbAddTop2.parent != null) {
            sbAddTop2.parent.removeChild(sbAddTop2);
        }
        if (this.sbBottom != null) {
            var sbBottom2: HSpriteBatch = this.sbBottom;
            if (sbBottom2 != null && sbBottom2.parent != null) {
                sbBottom2.parent.removeChild(sbBottom2);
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
        fireSB2.posChanged = true;
        fireSB2.x = 0.0;
        fireSB2.posChanged = true;
        fireSB2.y = 0.0;
        this.fireSB.hasRotationScale = true;
        this.fireSB.blendMode = h2d.BlendMode.Add;
        (cast this.fireSB.addShader(new GradientHiLo(this.fireDarkColor, this.fireLightColor, null)) : GradientHiLo);
        if (fxLevelFire.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fire2SB = new HSpriteBatch(fxLevelFire.pages[0], this.sbTop);
        var fire2SB2: HSpriteBatch = this.fire2SB;
        fire2SB2.posChanged = true;
        fire2SB2.x = 0.0;
        fire2SB2.posChanged = true;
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
        var var16: h2d.Tile = assetsFx.pages[0];
        var var18: TopFx;
        if (isFront) {
            var18 = this.sbTopSmog;
        } else {
            var18 = this.sbAddTop;
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(var16, var18);
        hSpriteBatch.hasRotationScale = true;
        hSpriteBatch.alpha = 0.0;
        if (isFront) {
            this.smogGradientFrontSB = hSpriteBatch;
        } else {
            this.smogGradientSB = hSpriteBatch;
        }
        var assetsFx2: SpriteLib = Assets.fx;
        var smogGradientName2: String = this.smogGradientName;
        if (hSpriteBatch.tile.isDisposed() && assetsFx2.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var newSmogGradient: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx2, smogGradientName2, 0);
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
        var var68: Int;
        if (isFront) {
            var68 = this.smogGradientFrontColor;
        } else {
            var68 = this.smogGradientColor;
        }
        var var30: Float = 16777215 >>> 16;
        var var31: Float = var30 + ((var68 >>> 16) - var30) * 1.0;
        newSmogGradient.r = Std.int((var31 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) / 255.0;
        var var88: Float = 16777215 >>> 8 & 255;
        var var95: Float = var88 + ((var68 >>> 8 & 255) - var88) * 1.0;
        newSmogGradient.g = Std.int((var95 > 0.0 ? var95 + 0.5 : (var95 < 0.0 ? var95 - 0.5 : 0.0))) / 255.0;
        var var107: Float = 16777215 & 255;
        var var112: Float = var107 + ((var68 & 255) - var107) * 1.0;
        newSmogGradient.b = Std.int((var112 > 0.0 ? var112 + 0.5 : (var112 < 0.0 ? var112 - 0.5 : 0.0))) / 255.0;
        newSmogGradient.rotation = 1.5707963267948966;
        var var122: Float;
        if (isFront) {
            var122 = this.smogGradientFrontHeight;
        } else {
            var122 = this.smogGradientHeight;
        }
        newSmogGradient.scaleX = var122 / this.smogGradientImageWidth;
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
        var smogGradientSquareName2: String = this.smogGradientSquareName;
        if (hSpriteBatch.tile.isDisposed() && assetsFx3.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx3.pages[0].innerTex);
        }
        var newSmogGradientSquare: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx3, smogGradientSquareName2, 0);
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
        var var164: Int;
        if (isFront) {
            var164 = this.smogGradientFrontColor;
        } else {
            var164 = this.smogGradientColor;
        }
        var var168: Float = 16777215 >>> 16;
        var var174: Float = var168 + ((var164 >>> 16) - var168) * 1.0;
        newSmogGradientSquare.r = Std.int((var174 > 0.0 ? var174 + 0.5 : (var174 < 0.0 ? var174 - 0.5 : 0.0))) / 255.0;
        var var189: Float = 16777215 >>> 8 & 255;
        var var197: Float = var189 + ((var164 >>> 8 & 255) - var189) * 1.0;
        newSmogGradientSquare.g = Std.int((var197 > 0.0 ? var197 + 0.5 : (var197 < 0.0 ? var197 - 0.5 : 0.0))) / 255.0;
        var var210: Float = 16777215 & 255;
        var var216: Float = var210 + ((var164 & 255) - var210) * 1.0;
        newSmogGradientSquare.b = Std.int((var216 > 0.0 ? var216 + 0.5 : (var216 < 0.0 ? var216 - 0.5 : 0.0))) / 255.0;
        newSmogGradientSquare.scaleX = this.level.viewport.wid * 2;
        var var232: Float;
        if (isFront) {
            var232 = this.smogGradientFrontSquareHeight;
        } else {
            var232 = this.smogGradientSquareHeight;
        }
        newSmogGradientSquare.scaleY = var232 / this.smogGradientSquareImageHeight;
        if (isFront) {
            this.smogGradientFrontSquare = newSmogGradientSquare;
        } else {
            this.smogGradientSquare = newSmogGradientSquare;
        }
    }

    public function addFire(cx: Int, cy: Int): Void {
        var fxLevelFire: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
        var _tween: Tween;
        if (this.fireMaxEntities >= this.flameFxArray.length) {
            var random2: Int = Std.random(3);
            var randomPick1: String = switch (random2) {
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
            fx1.scaleX = 0.7 + Math.random() * 0.20000000000000007;
            fx1.scaleY = 0.7 + Math.random() * 0.20000000000000007;
            var var111: Float = -12.0 + Math.random() * 24.0;
            fx1.x = cx * 24 + var111;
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
            var var129: AnimManager = fx1._animManager;
            var var134: Float = 0.4 + Math.random() * 0.19999999999999996;
            if (!var129.destroyed && var129.stack.length > 0) {
                var129.stack[var129.stack.length - 1].speed = var134;
            }
            fx1.a = 0.0;
            var tw3: Tweenie = this.tw;
            var var39: (Void -> Dynamic) = () -> fx1.a;
            var var40: (Void -> Float);
            if (var39 == null) {
                var40 = null;
            } else {
                var40 = () -> cast(var39(), Float);
            }
            var var41: ((Dynamic) -> Void) = (_setV) -> fx1.a = cast(_setV, Float);
            var var42: ((Float) -> Void);
            var42 = var41;
            _tween = tw3.create_(var40, var42, null, 1.0, TType.TEaseIn, 250.0);
            this.flameFxArray.push(cast { hbe: fx1, baseScale: fx1.scaleY });
            var random3: Int = Std.random(3);
            var randomPick3: String = switch (random3) {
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
            fx3.scaleX = 0.7 + Math.random() * 0.20000000000000007;
            fx3.scaleY = 0.7 + Math.random() * 0.20000000000000007;
            var var205: Float = -12.0 + Math.random() * 24.0;
            fx3.x = cx * 24 + var205;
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
            var var221: AnimManager = fx3._animManager;
            var var226: Float = 0.4 + Math.random() * 0.19999999999999996;
            if (!var221.destroyed && var221.stack.length > 0) {
                var221.stack[var221.stack.length - 1].speed = var226;
            }
            fx3.a = 0.0;
            var tw4: Tweenie = this.tw;
            var var242: (Void -> Dynamic) = () -> fx3.a;
            var var243: (Void -> Float);
            if (var242 == null) {
                var243 = null;
            } else {
                var243 = () -> cast(var242(), Float);
            }
            var var244: ((Dynamic) -> Void) = (_setV) -> fx3.a = cast(_setV, Float);
            var var245: ((Float) -> Void);
            var245 = var244;
            _tween = tw4.create_(var243, var245, null, 0.3 + Math.random() * 0.3, TType.TEaseIn, 250.0);
            this.flameFxArray2.push(cast { hbe: fx3, baseScale: fx1.scaleY });
            var random4: Int = Std.random(3);
            var randomPick2: String = switch (random4) {
                case 0: "fxLHFireSmall/fxLHFireSmall";
                case 1: "fxLHFire1/fxLHFire1";
                case 2: "fxLHFire2/fxLHFire2";
                default: "fxLHFire1/fxLHFire";
            }
            var fireSBBack2: HSpriteBatch = this.fireSBBack;
            if (fireSBBack2.tile.isDisposed() && fxLevelFire.pages.length == 1) {
                fireSBBack2.tile.setTexture(fxLevelFire.pages[0].innerTex);
            }
            var fx2: HSpriteBE = new HSpriteBE(fireSBBack2, fxLevelFire, randomPick2, 0);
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
            fx2.scaleX = 0.7 + Math.random() * 0.20000000000000007;
            fx2.scaleY = 0.7 + Math.random() * 0.20000000000000007;
            var var313: Float = -12.0 + Math.random() * 24.0;
            fx2.x = cx * 24 + var313;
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
            var var331: AnimManager = fx2._animManager;
            var var336: Float = 0.4 + Math.random() * 0.19999999999999996;
            if (!var331.destroyed && var331.stack.length > 0) {
                var331.stack[var331.stack.length - 1].speed = var336;
            }
            fx2.a = 0.0;
            var tw22: Tweenie = this.tw2;
            var var352: (Void -> Dynamic) = () -> fx2.a;
            var var353: (Void -> Float);
            if (var352 == null) {
                var353 = null;
            } else {
                var353 = () -> cast(var352(), Float);
            }
            var var354: ((Dynamic) -> Void) = (_setV) -> fx2.a = cast(_setV, Float);
            var var355: ((Float) -> Void);
            var355 = var354;
            _tween = tw22.create_(var353, var355, null, 1.0, TType.TEaseIn, 250.0);
            this.flameFxBackArray.push(cast { hbe: fx2, baseScale: fx2.scaleY });
        } else {
            this.incFlamePool++;
            var fireFx: { var baseScale: Float; var hbe: HSpriteBE; } = this.flameFxArray[this.incFlamePool];
            var fireFxHbe: HSpriteBE = fireFx.hbe;
            var var379: Float = Math.random() * 24.0;
            fireFxHbe.x = cx * 24 + (-12.0 + var379);
            fireFxHbe.y = cy * 24 - 12.0;
            fireFx.hbe.a = 0.0;
            var tw5: Tweenie = this.tw;
            var var390: (Void -> Dynamic) = () -> fireFx.hbe.a;
            var var391: (Void -> Float);
            if (var390 == null) {
                var391 = null;
            } else {
                var391 = () -> cast(var390(), Float);
            }
            var var392: ((Dynamic) -> Void) = (_setV) -> fireFx.hbe.a = cast(_setV, Float);
            var var393: ((Float) -> Void);
            var393 = var392;
            _tween = tw5.create_(var391, var393, null, 1.0, TType.TEaseIn, 250.0);
            var fireFx2: { var baseScale: Float; var hbe: HSpriteBE; } = this.flameFxArray2[this.incFlamePool];
            var fireFx2Hbe: HSpriteBE = fireFx2.hbe;
            var var412: Float = Math.random() * 24.0;
            fireFx2Hbe.x = cx * 24 + (-12.0 + var412);
            fireFx2Hbe.y = cy * 24 - 12.0;
            fireFx2.hbe.a = 0.0;
            var tw6: Tweenie = this.tw;
            var var423: (Void -> Dynamic) = () -> fireFx2.hbe.a;
            var var424: (Void -> Float);
            if (var423 == null) {
                var424 = null;
            } else {
                var424 = () -> cast(var423(), Float);
            }
            var var425: ((Dynamic) -> Void) = (_setV) -> fireFx2.hbe.a = cast(_setV, Float);
            var var426: ((Float) -> Void);
            var426 = var425;
            _tween = tw6.create_(var424, var426, null, 0.3 + Math.random() * 0.3, TType.TEaseIn, 250.0);
            var fireFxBack: { var baseScale: Float; var hbe: HSpriteBE; } = this.flameFxBackArray[this.incFlamePool];
            var fireFxBackHbe: HSpriteBE = fireFxBack.hbe;
            var var449: Float = Math.random() * 24.0;
            fireFxBackHbe.x = cx * 24 + (-12.0 + var449);
            fireFxBackHbe.y = cy * 24 - 120;
            fireFxBack.hbe.a = 0.0;
            var tw23: Tweenie = this.tw2;
            var var460: (Void -> Dynamic) = () -> fireFxBack.hbe.a;
            var var461: (Void -> Float);
            if (var460 == null) {
                var461 = null;
            } else {
                var461 = () -> cast(var460(), Float);
            }
            var var462: ((Dynamic) -> Void) = (_setV) -> fireFxBack.hbe.a = cast(_setV, Float);
            var var463: ((Float) -> Void);
            var463 = var462;
            _tween = tw23.create_(var461, var463, null, 1.0, TType.TEaseIn, 250.0);
            if (this.incFlamePool >= this.flameFxArray.length - 1) {
                this.incFlamePool = 0;
            }
        }
        var n: Int = 2;
        var i: Int;
        var p: HParticle;
        for (i in 0...n) {
            var assetsFxTile: tool.FxTileCache;
            assetsFxTile = Assets.fxTile;
            var levelFx: Fx;
            levelFx = this.level.fx;
            var var478: Array<Dynamic>;
            var478 = assetsFxTile._fxDotLarge;
            p = levelFx.allocTop(assetsFxTile._fxDotLarge[Std.random(assetsFxTile._fxDotLarge.length)], cx * 24 + Math.random() * 15.0 * (Std.random(2) * 2 - 1), cy * 24 - (40.0 + Math.random() * 30.0), (null : { var __alloc: Int; }));
            var var511: Float;
            var511 = 16777215 >>> 16;
            var var517: Float;
            var517 = ((65509 >>> 16) - var511) * 1.0;
            var var518: Float;
            var518 = var511 + var517;
            p.r = Std.int((var511 + var517 > 0.0 ? var518 + 0.5 : (var518 < 0.0 ? var518 - 0.5 : 0.0))) / 255.0;
            var var533: Float;
            var533 = 16777215 >>> 8 & 255;
            var var542: Float;
            var542 = var533 + ((65509 >>> 8 & 255) - var533) * 1.0;
            p.g = Std.int((var542 > 0.0 ? var542 + 0.5 : (var542 < 0.0 ? var542 - 0.5 : 0.0))) / 255.0;
            var var555: Float;
            var555 = 16777215 & 255;
            var var561: Float;
            var561 = ((65509 & 255) - var555) * 1.0;
            var var562: Float;
            var562 = var555 + var561;
            p.b = Std.int((var555 + var561 > 0.0 ? var562 + 0.5 : (var562 < 0.0 ? var562 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.7 + Math.random() * 0.30000000000000004, 0.0, 1.0);
            p.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
            p.dy = -(1.0 + Math.random() * 2.0);
            p.gx = Math.random() * 0.02;
            p.alphaFlicker = 0.6;
            p.frictX = 0.97;
            p.frictY = 0.999;
            var var610: Float;
            var610 = Math.random() * 0.05 + 0.2 * i / n;
            var pFps: Int;
            pFps = p.fps;
            var pFps2: Float;
            pFps2 = p.fps;
            var var613: Float;
            var613 = var610 * pFps2;
            var var615: Float;
            var615 = (var610 * pFps2 < 0.0 ? 0.0 : var613);
            p.visible = !p.killed && var615 <= 0.0;
            p.delayF = var615;
            p.set_lifeS(0.3 + Math.random() * 0.7);
        }
        i = 0;
        while (i < n) {
            i++;
            var t: tool.FxTileCache.FxTile = this.level.fx.getDisplaceTile("dispFire");
            p = this.level.fx.allocExternal(this.level.fx.topDisplaceSb, t, cx * 24 + Math.random() * 4.0 * (Std.random(2) * 2 - 1), cy * 24 - (80.0 + Math.random() * 40.0), (null : { var __alloc: Int; }));
            p.setFadeS(0.07 + Math.random() * 0.01999999999999999, 0.5, 0.5);
            p.rotation = Math.random() * 6.28;
            p.dr = (0.02 + Math.random() * 0.009999999999999998) * (Std.random(2) * 2 - 1);
            var var685: Float = Math.random() * 0.30000000000000004;
            p.scaleX = p.scaleY = 0.6 + var685;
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
        var var10: (Void -> Dynamic) = () -> this.smogGradientSB.alpha;
        var var11: (Void -> Float);
        if (var10 == null) {
            var11 = null;
        } else {
            var11 = () -> cast(var10(), Float);
        }
        var var12: ((Dynamic) -> Void) = (_setV) -> this.smogGradientSB.alpha = cast(_setV, Float);
        var var13: ((Float) -> Void);
        var13 = var12;
        var smogGradientMaxAlpha2: Float = this.smogGradientMaxAlpha;
        var var15: Float;
        if (this.manager.smogGradientInBossFightMode) {
            var15 = this.smogGradiengBossRoomAlpha;
        } else {
            var15 = 1.0;
        }
        var _tween: Tween = tw2.create_(var11, var13, null, smogGradientMaxAlpha2 * var15, TType.TEaseIn, 1500.0);
        this.smogGradientFrontSB.alpha = 0.0;
        var tw3: Tweenie = this.tw;
        var var29: (Void -> Dynamic) = () -> this.smogGradientFrontSB.alpha;
        var var30: (Void -> Float);
        if (var29 == null) {
            var30 = null;
        } else {
            var30 = () -> cast(var29(), Float);
        }
        var var31: ((Dynamic) -> Void) = (_setV) -> this.smogGradientFrontSB.alpha = cast(_setV, Float);
        var var32: ((Float) -> Void);
        var32 = var31;
        _tween = tw3.create_(var30, var32, null, this.smogGradientFrontMaxAlpha, TType.TEaseIn, 1500.0);
    }

    public function setSmogGradientBossFightMode(inBossFight: Bool): Void {
        if (this.manager == null || this.manager.get_allAmazonsDefeated() || pr.Game.ME.isBossRush()) {
            return;
        }
        this.manager.smogGradientInBossFightMode = inBossFight;
        var _tween: Tween;
        if (inBossFight) {
            var tw2: Tweenie = this.tw;
            var var9: (Void -> Dynamic) = () -> this.smogGradientSB.alpha;
            var var10: (Void -> Float);
            if (var9 == null) {
                var10 = null;
            } else {
                var10 = () -> cast(var9(), Float);
            }
            var var11: ((Dynamic) -> Void) = (_setV) -> this.smogGradientSB.alpha = cast(_setV, Float);
            var var12: ((Float) -> Void);
            var12 = var11;
            _tween = tw2.create_(var10, var12, null, this.smogGradientMaxAlpha * this.smogGradiengBossRoomAlpha, TType.TEaseIn, 1500.0);
            var tw3: Tweenie = this.tw;
            var var27: (Void -> Dynamic) = () -> this.smogGradient.scaleX;
            var var28: (Void -> Float);
            if (var27 == null) {
                var28 = null;
            } else {
                var28 = () -> cast(var27(), Float);
            }
            var var29: ((Dynamic) -> Void) = (_setV) -> this.smogGradient.scaleX = cast(_setV, Float);
            var var30: ((Float) -> Void);
            var30 = var29;
            _tween = tw3.create_(var28, var30, null, this.smogGradientHeight / this.smogGradientImageWidth * this.smogGradiengBossRoomScale, TType.TEaseIn, 1500.0);
        } else {
            var tw4: Tweenie = this.tw;
            var var42: (Void -> Dynamic) = () -> this.smogGradientSB.alpha;
            var var43: (Void -> Float);
            if (var42 == null) {
                var43 = null;
            } else {
                var43 = () -> cast(var42(), Float);
            }
            var var44: ((Dynamic) -> Void) = (_setV) -> this.smogGradientSB.alpha = cast(_setV, Float);
            var var45: ((Float) -> Void);
            var45 = var44;
            _tween = tw4.create_(var43, var45, null, this.smogGradientMaxAlpha, TType.TEaseIn, 1500.0);
            var tw5: Tweenie = this.tw;
            var var53: (Void -> Dynamic) = () -> this.smogGradient.scaleX;
            var var54: (Void -> Float);
            if (var53 == null) {
                var54 = null;
            } else {
                var54 = () -> cast(var53(), Float);
            }
            var var55: ((Dynamic) -> Void) = (_setV) -> this.smogGradient.scaleX = cast(_setV, Float);
            var var56: ((Float) -> Void);
            var56 = var55;
            _tween = tw5.create_(var54, var56, null, this.smogGradientHeight / this.smogGradientImageWidth, TType.TEaseIn, 1500.0);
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
            var levelSlib: SpriteLib;
            levelSlib = this.level.slib;
            var rngRandom: ((Int) -> Int);
            rngRandom = this.rng.random;
            if (0 < 0 || !levelSlib.groups.exists("lighthouseAlcoveSmall") || (levelSlib.groups.get("lighthouseAlcoveSmall") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "lighthouseAlcoveSmall";
            }
            var var38: ((Int) -> Int);
            var38 = (rngRandom == null ? Std.random : rngRandom);
            var groups2: haxe.ds.StringMap<LibGroup>;
            groups2 = levelSlib.groups;
            var get2: LibGroup;
            get2 = levelSlib.groups.get("lighthouseAlcoveSmall");
            var frames2: Array<Dynamic>;
            frames2 = get2.frames;
            var frame: Int;
            frame = var38(get2.frames.length);
            tile = this.level.slib.getTile("lighthouseAlcoveSmall", frame, 0.5, 1.0, null);
            var var41: Float;
            var41 = z.xmin * 24;
            var tileWidth: Int;
            tileWidth = tile.width;
            var var110: Float;
            var110 = var41 + (margin + tile.width) * (i + 1);
            var tileWidth2: Int;
            tileWidth2 = tile.width;
            px = Std.int(var110 - (tile.width >> 1));
            var t: h2d.Tile;
            t = super.addPixelTile(this.groupBackWallProps, tile, px, floorY, 786432, null, null, null, null, null);
            if (t == null) {
                continue;
            }
        }
        var lmap2: LevelMap = this.lmap;
        var var53: DecoFlag = DecoFlag.BgWallHole;
        var var124: Int = Std.int(px / 24) - 2;
        var var126: Int = z.ymin + 1;
        for (var129 in 0...4) {
            for (var55 in 0...4) {
                var var132: Int;
                var132 = var124 + var55 + (var126 + var129) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var var135: Int;
                var135 = 1 << Type.enumIndex(var53);
                decoGrid2[var132] = decoGrid2[var132] | var135;
            }
        }
    }

    public override function decorateLevel(): Void {
        var ncolSelector: Selector = new Selector(8, 65738, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var var15: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var20 in rects) {
            if (var20.y + var20.hei < this.horizonCY) {
                var15.push(var20);
            }
        }
        rects = var15;
        var r: Rectangle = null;
        for (r_it in rects) {
            r = r_it;
            if (!this.placeHoleInRect(r, 8, 10, ["brisureBigA"]) && !this.placeHoleInRect(r, 5, 7, ["brisureMediumA", "brisureMediumB", "brisureMediumC"]) && !this.placeHoleInRect(r, 8, 4, ["brisureSmallA", "brisureSmallB"]) && Std.random(7) > 2) {
                this.placeWindowsInRect(r, 3, "windowBot", 1, "windowMid", 2, "windowTop", 2);
            }
        }
        var ncolSelector1: Selector = new Selector(65536, 8716362, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Vertical);
        var var170: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var175 in rects) {
            if (var175.hei > 4 && var175.x > 0 && var175.x < this.lmap.wid - 1) {
                var170.push(var175);
            }
        }
        rects = var170;
        var r: Rectangle = null;
        for (r_it in rects) {
            r = r_it;
            this.placeHoleInRect(r, 5, 6, ["sideBrisure"]);
        }
        super.decorateLevel();
        this.manager = (pr.Level.inlineL41(this.level.entitiesByClass, 26020) : Array<Dynamic>)[0];
        if (this.manager != null && !pr.Game.ME.isBossRush()) {
            var var35: (Void -> Void) = () -> __anon_33068(this.setSmogGradientBossFightMode);
            this.manager.onBossFightCinematicStarted = var35;
            var var36: (Void -> Void) = () -> __anon_33069(this.setSmogGradientBossFightMode);
            this.manager.onBossFightRoomLeft = var36;
        }
        this.initFire();
        var topDecks: Array<SizedTileDeck> = SizedTileDecks.fromGroup(this.level.slib, "wallTopConcave", 0.0, 0.0, this.rng.random);
        var botDecks: Array<SizedTileDeck> = SizedTileDecks.fromGroup(this.level.slib, "wallBottomConcave", 0.0, 1.0, this.rng.random);
        var innerSel: Selector = new Selector(0, 72, Compare.Equal, 266306, null);
        var outerSel: Selector = new Selector(4194304, 266306, Compare.Equal, 0, null);
        var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
        var c: Corner = null;
        var t1: h2d.Tile;
        var tile: h2d.Tile;
        for (c_it in corners) {
            c = c_it;
            var flip: Bool;
            flip = false;
            var t: { var hei: Int; var tile: h2d.Tile; var wid: Int; };
            t = null;
            var var241: Int;
            var241 = Type.enumIndex(c.type);
            switch (var241) {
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
            var tTile: h2d.Tile;
            tTile = t.tile;
            t1 = t.tile.clone();
            if (flip) {
                t1.flipX();
            }
            var abortFlags: Int;
            abortFlags = 64;
            var offsetX: Int;
            offsetX = 0;
            if (!flip) {
                offsetX -= 2;
            }
            super.addPixelTile(this.groupGameplayProps, t1, c.x * 24 + offsetX, c.y * 24, null, abortFlags, null, null, null, null);
        }
        var var283: hl.NativeArray<{ var angleSize: Int; var tileName: String; }> = new hl.NativeArray<{ var angleSize: Int; var tileName: String; }>(2);
        var283[0] = cast { tileName: "wallTopCornerSmall", angleSize: 2 };
        var283[1] = cast { tileName: "wallTopCornerMedium", angleSize: 3 };
        var topCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = cast hl.types.ArrayObj.alloc(var283);
        var var293: hl.NativeArray<{ var angleSize: Int; var tileName: String; }> = new hl.NativeArray<{ var angleSize: Int; var tileName: String; }>(2);
        var293[0] = cast { tileName: "wallCornerSmall", angleSize: 2 };
        var293[1] = cast { tileName: "wallCornerMedium", angleSize: 3 };
        var botCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = cast hl.types.ArrayObj.alloc(var293);
        var innerSel1: Selector = new Selector(64, 266434, Compare.Equal, 0, null);
        var outerSel1: Selector = new Selector(0, 266314, Compare.Equal, 0, null);
        corners = this.lmap.parser.getCorners(innerSel1, outerSel1, true);
        var xmin: Int;
        var ymin: Int;
        var xmax: Int;
        var ymax: Int;
        for (c in corners) {
            var hdir: Int;
            hdir = 0;
            var vdir: Int;
            vdir = 0;
            var var323: Int;
            var323 = Type.enumIndex(c.type);
            switch (var323) {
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
            var cornerTiles: Array<{ var angleSize: Int; var tileName: String; }>;
            if (vdir > 0) {
                cornerTiles = topCornerTiles;
            } else {
                cornerTiles = botCornerTiles;
            }
            for (ct in cornerTiles) {
                var levelSlib: SpriteLib;
                levelSlib = this.level.slib;
                if (ct.tileName != null && 0 >= 0 && levelSlib.groups.exists(ct.tileName) && (levelSlib.groups.get(ct.tileName) : LibGroup).frames.length > 0 && c.wid >= ct.angleSize && c.hei >= ct.angleSize) {
                    t1 = this.level.slib.getTileRandom(ct.tileName, 0.0, (vdir > 0 ? 1.0 : 0.0), this.rng.random, null);
                    var dx: Int;
                    if (hdir > 0) {
                        dx = -ct.angleSize;
                    } else {
                        dx = ct.angleSize;
                    }
                    var dy: Int;
                    if (vdir > 0) {
                        dy = ct.angleSize;
                    } else {
                        dy = -ct.angleSize;
                    }
                    if (hdir < 0) {
                        t1.flipX();
                    }
                    var px: Int;
                    px = (c.x + dx) * 24;
                    var py: Int;
                    py = (c.y + dy) * 24;
                    var t1Dx: Int;
                    t1Dx = t1.dx;
                    var var71: Float;
                    var71 = px + t1.dx;
                    var71 /= 24.0;
                    xmin = Math.floor(var71);
                    var t1Dy: Int;
                    t1Dy = t1.dy;
                    var71 = py + t1.dy;
                    var71 /= 24.0;
                    ymin = Math.floor(var71);
                    var t1Dx2: Int;
                    t1Dx2 = t1.dx;
                    var var365: Int;
                    var365 = px + t1.dx;
                    var t1Width: Int;
                    t1Width = t1.width;
                    var71 = var365 + t1.width;
                    var71 /= 24.0;
                    xmax = Math.ceil(var71);
                    var t1Dy2: Int;
                    t1Dy2 = t1.dy;
                    var var368: Int;
                    var368 = py + t1.dy;
                    var t1Height: Int;
                    t1Height = t1.height;
                    var71 = var368 + t1.height;
                    var71 /= 24.0;
                    ymax = Math.ceil(var71);
                    var xminIgnore: Int;
                    if (hdir > 0) {
                        xminIgnore = xmin;
                    } else {
                        xminIgnore = xmax - ct.angleSize;
                    }
                    var xmaxIgnore: Int;
                    if (hdir > 0) {
                        xmaxIgnore = xmin + ct.angleSize;
                    } else {
                        xmaxIgnore = xmax;
                    }
                    var yminIgnore: Int;
                    if (vdir > 0) {
                        yminIgnore = ymax - ct.angleSize;
                    } else {
                        yminIgnore = ymin;
                    }
                    var ymaxIgnore: Int;
                    if (vdir > 0) {
                        ymaxIgnore = ymax;
                    } else {
                        ymaxIgnore = ymin + ct.angleSize;
                    }
                    var valid: Bool;
                    valid = true;
                    for (cy in ymin...ymax) {
                        for (cx in xmin...xmax) {
                            if (cx >= xminIgnore && cx < xmaxIgnore && cy >= yminIgnore && cy < ymaxIgnore) {
                                continue;
                            }
                            var lmap3: LevelMap;
                            lmap3 = this.lmap;
                            var var382: Int;
                            if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                                var382 = lmap3.decoGrid[cx + cy * lmap3.wid];
                            } else {
                                var382 = 0;
                            }
                            var var93: Bool;
                            if (var382 & 64 == 0) {
                                var lmap2: LevelMap;
                                lmap2 = this.lmap;
                                var var397: Int;
                                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                                    var397 = lmap2.decoGrid[cx + cy * lmap2.wid];
                                } else {
                                    var397 = 0;
                                }
                                var93 = var397 & 2 != 0;
                            } else {
                                var93 = true;
                            }
                            var var95: Bool;
                            if (!var93) {
                                if (ct.tileName == "convexTop_small") {
                                    var lmap4: LevelMap;
                                    lmap4 = this.lmap;
                                    var var416: Int;
                                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                                        var416 = lmap4.decoGrid[cx + cy * lmap4.wid];
                                    } else {
                                        var416 = 0;
                                    }
                                    var95 = var416 & 536870912 != 0;
                                } else {
                                    var95 = false;
                                }
                            } else {
                                var95 = true;
                            }
                            if (var95) {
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
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            var wid2: Int;
                            wid2 = lmap5.wid;
                            var var433: Int;
                            var433 = cx + cy * lmap5.wid;
                            var decoGrid2: Array<Int>;
                            decoGrid2 = lmap5.decoGrid;
                            decoGrid2[var433] = decoGrid2[var433] | 2;
                        }
                    }
                    var71 = px;
                    super.addPixelTile(this.groupGameplayProps, t1, var71, py + (vdir > 0 ? 2 : 0), null, null, null, null, null, null);
                    break;
                }
            }
        }
        this.addWallDeco(3);
        this.addWallDeco(1);
        ncolSelector = new Selector(768, 525128, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var var470: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var475 in rects) {
            if (this.lmap.getRoomAt(var475.x, var475.y + var475.hei + 1) != null) {
                var470.push(var475);
            }
        }
        rects = var470;
        for (r in rects) {
            var var494: Int;
            var494 = r.x + r.wid;
            for (x in r.x...var494) {
                var var518: Bool;
                if (x == r.x) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var var498: Int;
                    var498 = x - 1;
                    var var501: Int;
                    var501 = r.y + r.hei;
                    var var92: Bool;
                    if (var498 >= 0 && var498 < lmap6.wid && var501 >= 0 && var501 < lmap6.hei) {
                        var92 = lmap6.collisions[var498 + var501 * lmap6.wid] & 225 == 1;
                    } else {
                        var92 = true;
                    }
                    var518 = !var92;
                } else {
                    var518 = false;
                }
                var var547: Bool;
                if (!var518) {
                    if (x == r.x + r.wid - 1) {
                        var lmap7: LevelMap;
                        lmap7 = this.lmap;
                        var var526: Int;
                        var526 = x + 1;
                        var var529: Int;
                        var529 = r.y + r.hei;
                        var var546: Bool;
                        if (var526 >= 0 && var526 < lmap7.wid && var529 >= 0 && var529 < lmap7.hei) {
                            var546 = lmap7.collisions[var526 + var529 * lmap7.wid] & 225 == 1;
                        } else {
                            var546 = true;
                        }
                        var547 = !var546;
                    } else {
                        var547 = false;
                    }
                } else {
                    var547 = true;
                }
                if (var547) {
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
        var var599: Int = this.lmap.wid - 1;
        for (x1 in 1...var599) {
            var lmap8: LevelMap;
            lmap8 = this.lmap;
            var var603: Int;
            var603 = this.horizonCY - 1;
            var var613: Int;
            if (x1 >= 0 && x1 < lmap8.wid && var603 >= 0 && var603 < lmap8.hei) {
                var613 = lmap8.decoGrid[x1 + var603 * lmap8.wid];
            } else {
                var613 = 0;
            }
            var var640: Bool;
            if (var613 & 256 != 0) {
                var lmap9: LevelMap;
                lmap9 = this.lmap;
                var var623: Int;
                var623 = this.horizonCY - 1;
                var var633: Int;
                if (x1 >= 0 && x1 < lmap9.wid && var623 >= 0 && var623 < lmap9.hei) {
                    var633 = lmap9.decoGrid[x1 + var623 * lmap9.wid];
                } else {
                    var633 = 0;
                }
                var640 = var633 & 65536 != 0;
            } else {
                var640 = false;
            }
            var var661: Bool;
            if (var640) {
                var lmap10: LevelMap;
                lmap10 = this.lmap;
                var var644: Int;
                var644 = this.horizonCY - 1;
                var var654: Int;
                if (x1 >= 0 && x1 < lmap10.wid && var644 >= 0 && var644 < lmap10.hei) {
                    var654 = lmap10.decoGrid[x1 + var644 * lmap10.wid];
                } else {
                    var654 = 0;
                }
                var661 = var654 & 512 != 0;
            } else {
                var661 = false;
            }
            if (var661 && this.lmap.getRoomAt(x1, this.horizonCY - 1) == null) {
                var lmap11: LevelMap;
                lmap11 = this.lmap;
                var var669: Int;
                var669 = x1 - 1;
                var var672: Int;
                var672 = this.horizonCY - 1;
                var left: Bool;
                if (var669 >= 0 && var669 < lmap11.wid && var672 >= 0 && var672 < lmap11.hei) {
                    left = lmap11.collisions[var669 + var672 * lmap11.wid] & 225 == 1;
                } else {
                    left = true;
                }
                var z: DecoZone;
                z = new DecoZone(null, null, null, null);
                z.xmin = (left ? x1 : x1 - 11);
                z.xmax = (!left ? x1 : x1 - 11);
                z.ymin = this.horizonCY - 17;
                z.ymax = this.horizonCY;
                z.init(this.lmap);
                var checkX: Int;
                checkX = x1 + (left ? -1 : 1);
                var ys: Array<Int>;
                ys = ([] : Array<Int>);
                var horizonCY2: Int;
                horizonCY2 = this.horizonCY;
                for (y in this.horizonCY - 17...horizonCY2) {
                    ys.push(y);
                }
                ys = ([] : Array<Int>);
                for (var717 in ys) {
                    var lmap12: LevelMap;
                    lmap12 = this.lmap;
                    var var737: Bool;
                    if (checkX >= 0 && checkX < lmap12.wid && var717 >= 0 && var717 < lmap12.hei) {
                        var737 = lmap12.collisions[checkX + var717 * lmap12.wid] & 225 == 1;
                    } else {
                        var737 = true;
                    }
                    if (!var737) {
                        ys.push(var717);
                    }
                }
            }
        }
    }

    public function addWallDeco(dir: Int): Void {
        var rmap: RandMap;
        var th: Float;
        var i: Int;
        var var29: Float;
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
                var29 = rmap.data[i];
                if (var29 >= th) {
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
            var lmap2: LevelMap;
            lmap2 = this.lmap;
            var var36: Int;
            var36 = r.x + m.cx;
            var var38: Int;
            var38 = r.y + m.cy;
            if (!(var36 < 0 || var36 >= lmap2.wid || var38 < 0 || var38 >= lmap2.hei || lmap2.collisions[var36 + var38 * lmap2.wid] & 1 != 0)) {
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
                var sbRoses2: HSpriteBatch;
                sbRoses2 = this.sbRoses;
                var string2: String;
                string2 = Std.string(randString);
                var var46: String;
                var46 = "Rose" + string2;
                var var21: Null<Int>;
                var21 = 0;
                var var23: Null<Float>;
                var23 = 0.5;
                var var24: Null<Float>;
                var24 = 1.0;
                if (var24 == null) {
                    var24 = 0.0;
                }
                if (var23 == null) {
                    var23 = 0.0;
                }
                if (var21 == null) {
                    var21 = 0;
                }
                var tile2: h2d.Tile;
                tile2 = sbRoses2.tile;
                var isDisposed2: Bool;
                isDisposed2 = sbRoses2.tile.isDisposed();
                if (isDisposed2 && levelSlib.pages.length == 1) {
                    sbRoses2.tile.setTexture(levelSlib.pages[0].innerTex);
                }
                var hSpriteBE: HSpriteBE;
                hSpriteBE = new HSpriteBE(sbRoses2, levelSlib, var46, var21);
                var pivot2: SpritePivot;
                pivot2 = hSpriteBE.pivot;
                pivot2.centerFactorX = cast(var23, Float);
                pivot2.centerFactorY = cast(var24, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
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
        var var34: Int;
        var var17: Int;
        if (r.wid >= winW && r.hei >= winH) {
            var nWindows: Int = Math.floor(r.wid / winW);
            windowWid = Math.floor(r.wid / nWindows);
            winMargin = Math.floor((r.wid - windowWid * nWindows) / 2.0);
            var34 = 0;
            var17 = nWindows;
        } else {
            return false;
        }
        for (i in var34...var17) {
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
        var sbLightWindows2: HSpriteBatch = this.sbLightWindows;
        var var11: Null<Int> = 0;
        var var13: Null<Float> = xr;
        var var14: Null<Float> = yr;
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var11 == null) {
            var11 = 0;
        }
        if (sbLightWindows2.tile.isDisposed() && levelSlib.pages.length == 1) {
            sbLightWindows2.tile.setTexture(levelSlib.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbLightWindows2, levelSlib, k, var11);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var13, Float);
        pivot2.centerFactorY = cast(var14, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        var var48: Float = Std.int((cx + xr) * 24.0);
        var var52: Int = Std.int((cy + yr) * 24.0);
        hSpriteBE.x = var48;
        hSpriteBE.y = var52;
        hSpriteBE.a = 1.0 - this.getBlendRatioFrom(0.0, cy * 24) + 0.1;
        return hSpriteBE;
    }

    public function renderBackground(): Void {
        var waterBounds2: h2d.col.Bounds = this.waterBounds;
        if (!(waterBounds2.xMin >= waterBounds2.xMax) && !(waterBounds2.yMin >= waterBounds2.yMax)) {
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
                    var var14: String;
                    var14 = tname + "Big";
                    tname = var14;
                    wid = 3;
                } else {
                    if (wid >= 2) {
                        var var55: String;
                        var55 = tname + "Medium";
                        tname = var55;
                        wid = 2;
                    } else {
                        var var58: String;
                        var58 = tname + "Small";
                        tname = var58;
                        wid = 1;
                    }
                }
            }
            if (t.dir == Direction.Up || t.dir == Direction.Down) {
                var var65: String;
                var65 = tname + "Vert";
                tname = var65;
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
            var var18: Int;
            var18 = Type.enumIndex(t.dir);
            var var71: String;
            var var74: String;
            switch (var18) {
                case 0:
                    cy = t.ymax - hei;
                    ty = cy;
                case 1:
                    var71 = tname + "Down";
                    tname = var71;
                    ty = cy - 1;
                case 2:
                    var74 = tname + "Left";
                    tname = var74;
                    cx = t.xmax - wid;
                    tx = cx;
                case 3:
                    tx = cx - 1;
            }
            var tn: String;
            if (t.dir != Direction.Left && t.dir != Direction.Right) {
                var widths: Array<Int>;
                widths = ([] : Array<Int>);
                var twid: Int;
                twid = wid;
                var w: Null<Int>;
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
                    w = widths.pop();
                    var var110: String;
                    if (w == null) {
                        var110 = null;
                    } else {
                        var110 = Std.string(w);
                    }
                    tn = tname + var110;
                    super.addTile(this.groupBackWalls, tn, tx, ty, null, null, null, null, null, null, null, null, null, null);
                    tx += cast(w, Int);
                }
            } else {
                var heights: Array<Int>;
                heights = ([] : Array<Int>);
                var thei: Int;
                thei = hei;
                while (thei > 0) {
                    var h1: Int;
                    h1 = 1;
                    if (thei >= 5) {
                        h1 = 5;
                    } else {
                        if (thei >= 3) {
                            h1 = 3;
                        }
                    }
                    heights.push(h1);
                    thei -= h1;
                }
                Lib.shuffleArray((cast heights : Array<Dynamic>), this.rng.random);
                while (heights.length > 0) {
                    var h: Null<Int>;
                    h = heights.pop();
                    var var93: String;
                    if (h == null) {
                        var93 = null;
                    } else {
                        var93 = Std.string(h);
                    }
                    tn = tname + var93;
                    super.addTile(this.groupBackWalls, tn, tx, ty, null, null, null, null, null, null, null, null, null, null);
                    ty += cast(h, Int);
                }
            }
            var var126: Int;
            var126 = cy + hei;
            for (ty in cy...var126) {
                var var40: Int;
                var40 = cx + wid;
                for (tx in cx...var40) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var wid2: Int;
                    wid2 = lmap2.wid;
                    var var42: Int;
                    var42 = tx + ty * lmap2.wid;
                    var decoGrid2: Array<Int>;
                    decoGrid2 = lmap2.decoGrid;
                    decoGrid2[var42] = decoGrid2[var42] | 16;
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
        for (room in this.lmap.rooms) {
            for (bgWall in room.getMarkersOfType("BgWall")) {
                var var69: Int;
                var69 = bgWall.cy + bgWall.height;
                for (y in bgWall.cy...var69) {
                    var var70: Int;
                    var70 = bgWall.cx + bgWall.width;
                    for (x in bgWall.cx...var70) {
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
                        var var19: Int;
                        var19 = x + room.x;
                        var var89: Int;
                        var89 = y + room.y;
                        var var96: Int;
                        if (var19 >= 0 && var19 < lmap3.wid && var89 >= 0 && var89 < lmap3.hei) {
                            var96 = lmap3.decoGrid[var19 + var89 * lmap3.wid];
                        } else {
                            var96 = 0;
                        }
                        var hasHole: Bool;
                        hasHole = var96 & 16 != 0;
                        if (hasHole) {
                            continue;
                        }
                        if (type.indexOf("Border", null) != -1) {
                            var lmap2: LevelMap;
                            lmap2 = this.lmap;
                            var var110: Int;
                            var110 = x + room.x + (y + room.y) * lmap2.wid;
                            var decoGrid2: Array<Int>;
                            decoGrid2 = lmap2.decoGrid;
                            decoGrid2[var110] = decoGrid2[var110] | 2;
                        }
                        super.addTile(this.groupBackWalls, type, x + room.x, y + room.y, null, null, null, null, null, null, null, null, null, null);
                    }
                }
            }
        }
        this.renderLadders();
        var availableStamps: RandDeck = new RandDeck(this.rng.random);
        var levelSlib: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib.groups.exists("stampWallSmall") && (levelSlib.groups.get("stampWallSmall") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 1, id: "stampWallSmall" });
        }
        var levelSlib2: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib2.groups.exists("stampWallMedium") && (levelSlib2.groups.get("stampWallMedium") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 2, id: "stampWallMedium" });
        }
        var levelSlib3: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib3.groups.exists("stampWallBig") && (levelSlib3.groups.get("stampWallBig") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 3, id: "stampWallBig" });
        }
        var levelSlib4: SpriteLib = this.level.slib;
        if (0 >= 0 && levelSlib4.groups.exists("stampWallHuge") && (levelSlib4.groups.get("stampWallHuge") : LibGroup).frames.length > 0) {
            availableStamps.push({ size: 4, id: "stampWallHuge" });
        }
        var levelSlib5: SpriteLib = this.level.slib;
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
                        var sId: String;
                        sId = s.id;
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
                var df: Int;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                    df = lmap3.decoGrid[cx + cy * lmap3.wid];
                } else {
                    df = 0;
                }
                var var15: Bool;
                if (df & 16384 != 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var53: Int;
                    if (cx >= 0 && cx < lmap2.wid && cy + 1 >= 0 && cy + 1 < lmap2.hei) {
                        var53 = lmap2.decoGrid[cx + (cy + 1) * lmap2.wid];
                    } else {
                        var53 = 0;
                    }
                    var15 = var53 & 16384 == 0;
                } else {
                    var15 = false;
                }
                if (var15) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    if (cx < 0 || cx >= lmap4.wid || cy + 1 < 0 || cy + 1 >= lmap4.hei || lmap4.collisions[cx + (cy + 1) * lmap4.wid] & 1 != 0) {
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
        var lmap2: LevelMap = this.lmap;
        var var17: Int;
        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
            var17 = lmap2.decoGrid[cx + cy * lmap2.wid];
        } else {
            var17 = 0;
        }
        if (var17 & 2 != 0) {
            return false;
        }
        return super.addWallStamp(cx, cy, size, id);
    }

    public override function generateParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Parallax {
        var var36: h2d.BlendMode = cast null;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
        limitBounds.xMin = lmapBounds.xMin;
        limitBounds.yMin = lmapBounds.yMin;
        limitBounds.xMax = lmapBounds.xMax;
        limitBounds.yMax = lmapBounds.yMax;
        var tile: h2d.Tile = this.level.slib.getTileRandom(inf.tileName, inf.pivotX, inf.pivotY, this.rng.random, null);
        if (inf.props.aboveSurface == true) {
            limitBounds.yMax = limitBounds.yMin + (this.horizonY - tile.height * (1.0 - inf.pivotY));
        } else {
            if (inf.props.aboveSurface == false) {
                limitBounds.yMin = this.horizonY + 24.0;
            }
        }
        var p: Parallax = super.createBoundedParallax(super.getDepthFromInfos(inf), limitBounds, inf.scrollX, inf.scrollY);
        p.posChanged = true;
        var var21: Float = (limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        var var63: Float;
        if (cast(inf.props.customCentered, Bool)) {
            var63 = this.centerX;
        } else {
            var63 = 0.0;
        }
        var21 += var63;
        p.x = var21;
        p.posChanged = true;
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
                var21 = p.vwid;
                bitmap.posChanged = true;
                bitmap.scaleX = ((limitBounds.xMax - limitBounds.xMin - var21) * p.scrollX + var21) / tile.width;
                var21 = p.vhei;
                bitmap.posChanged = true;
                bitmap.scaleY = ((limitBounds.yMax - limitBounds.yMin - var21) * p.scrollY + var21) / tile.height;
            }
            bitmap.posChanged = true;
            var21 = bitmap.scaleX;
            var var103: Null<Float>;
            if (cast(inf.scaling.scaleX, Float) > 0.0) {
                var103 = inf.scaling.scaleX;
            } else {
                var103 = cast 1;
            }
            var21 *= cast(var103, Float);
            bitmap.scaleX = var21;
            bitmap.posChanged = true;
            var21 = bitmap.scaleY;
            var var112: Null<Float>;
            if (cast(inf.scaling.scaleY, Float) > 0.0) {
                var112 = inf.scaling.scaleY;
            } else {
                var112 = cast 1;
            }
            var21 *= cast(var112, Float);
            bitmap.scaleY = var21;
        }
        if (inf.props.flipY == true) {
            tile.flipY();
        }
        if (inf.props.flipX == true) {
            tile.flipX();
        }
        var infBlendMode: Int = inf.blendMode;
        switch (infBlendMode) {
            case 0:
                var36 = h2d.BlendMode.None;
            case 1:
                var36 = h2d.BlendMode.Alpha;
            case 2:
                var36 = h2d.BlendMode.Add;
            case 3:
                var36 = h2d.BlendMode.AlphaAdd;
            case 4:
                var36 = h2d.BlendMode.SoftAdd;
            case 5:
                var36 = h2d.BlendMode.Multiply;
            case 6:
                var36 = h2d.BlendMode.Erase;
            case 7:
                var36 = h2d.BlendMode.Screen;
            case 8:
                var36 = h2d.BlendMode.Sub;
            case 9:
                var36 = h2d.BlendMode.Max;
            case 10:
                var36 = h2d.BlendMode.Min;
        }
        bitmap.blendMode = var36;
        if (inf.color != null) {
            var bitmapColor: h3d.Vector = bitmap.color;
            var var137: Int = -16777216 | cast(inf.color, Int);
            bitmapColor.x = (var137 >> 16 & 255) / 255.0;
            bitmapColor.y = (var137 >> 8 & 255) / 255.0;
            bitmapColor.z = (var137 & 255) / 255.0;
            bitmapColor.w = (var137 >>> 24) / 255.0;
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            bitmap.alpha = cast(propsAlpha, Float);
        }
        if (inf.reflected) {
            var reflected2: Reflected = new Reflected(this.level.scroller.reflectFarY);
            (cast bitmap.addShader(reflected2) : Reflected);
        }
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                super.initCloudShader();
            }
            var bitmapColor2: h3d.Vector = bitmap.color;
            var cloudColor2: h3d.Vector = this.cloudColor;
            bitmapColor2.x = cloudColor2.x;
            bitmapColor2.y = cloudColor2.y;
            bitmapColor2.z = cloudColor2.z;
            bitmapColor2.w = cloudColor2.w;
            (cast bitmap.addShader(this.cloudShader) : Foggy);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            super.applyLayerConf(bitmap, (inf : Data.Level_parallax).layer.id, false, this.ratio);
        }
        return p;
    }

    public override function generateParallaxGroup(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): ParallaxGroup {
        var var31: h2d.BlendMode = cast null;
        var var43: LibGroup;
        var tile2: h2d.Tile;
        var parallaxOnAddCallback: ((Float, Null<Float>, Int) -> Void);
        var var56: ((Float, Float, Int) -> Void);
        var density: Null<Float>;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
        limitBounds.xMin = lmapBounds.xMin;
        limitBounds.yMin = lmapBounds.yMin;
        limitBounds.xMax = lmapBounds.xMax;
        limitBounds.yMax = lmapBounds.yMax;
        if (inf.props.aboveSurface == true) {
            limitBounds.yMax = limitBounds.yMin + this.horizonY;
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
        p.posChanged = true;
        p.x = (limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        p.posChanged = true;
        p.y = (limitBounds.yMax - limitBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int) + limitBounds.yMin;
        var infBlendMode: Int = inf.blendMode;
        switch (infBlendMode) {
            case 0:
                var31 = h2d.BlendMode.None;
            case 1:
                var31 = h2d.BlendMode.Alpha;
            case 2:
                var31 = h2d.BlendMode.Add;
            case 3:
                var31 = h2d.BlendMode.AlphaAdd;
            case 4:
                var31 = h2d.BlendMode.SoftAdd;
            case 5:
                var31 = h2d.BlendMode.Multiply;
            case 6:
                var31 = h2d.BlendMode.Erase;
            case 7:
                var31 = h2d.BlendMode.Screen;
            case 8:
                var31 = h2d.BlendMode.Sub;
            case 9:
                var31 = h2d.BlendMode.Max;
            case 10:
                var31 = h2d.BlendMode.Min;
        }
        p.blendMode = var31;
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
            var cloudColor2: h3d.Vector = this.cloudColor;
            pColor2.x = cloudColor2.x;
            pColor2.y = cloudColor2.y;
            pColor2.z = cloudColor2.z;
            pColor2.w = cloudColor2.w;
            (cast p.addShader(this.cloudShader) : Foggy);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            super.applyLayerConf(p, (inf : Data.Level_parallax).layer.id, false, this.ratio);
        }
        var levelSlib2: SpriteLib = this.level.slib;
        var infTileName: String = inf.tileName;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        if (infTileName == null) {
            var43 = levelSlib2.currentGroup;
        } else {
            var43 = levelSlib2.groups.get(infTileName);
        }
        for (var110 in var43.anim) {
            tile2 = this.level.slib.getTile(inf.tileName, var110, inf.pivotX, inf.pivotY, null);
            if (inf.props.flipY == true) {
                tile2.flipY();
            }
            if (inf.props.flipX == true) {
                tile2.flipX();
            }
            tiles.push(tile2);
        }
        if (inf.fill.hfill != 0) {
            var onAdd: ((Float, Float, Int) -> Void) = null;
            if (inf.fill.vfill != 0) {
                parallaxOnAddCallback = super.getParallaxOnAddCallback(p, tiles, inf);
                var56 = parallaxOnAddCallback;
                onAdd = var56;
            }
            if (inf.fill.hfill == 1) {
                if (cast(inf.fill.densityX, Float) > 0.0) {
                    density = inf.fill.densityX;
                } else {
                    density = 1.0;
                }
                p.hfill(tiles, cast(inf.fill.offsetY, Float), null, null, density, this.rng.random, onAdd);
            } else {
                if (inf.fill.hfill == 2) {
                    p.hfillRand(tiles, cast(inf.fill.offsetY, Float), null, null, cast(inf.fill.minSpaceX, Int), cast(inf.fill.maxSpaceX, Int), this.rng.random, onAdd, 0.0, null);
                }
            }
        } else {
            if (inf.fill.vfill != 0) {
                super.parallaxVFill(p, tiles, inf, this.rng.random, null);
            }
        }
        return p;
    }

    public override function renderParallax(infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
        var lmapBounds: h2d.col.Bounds;
        var limitBounds: h2d.col.Bounds;
        var p: ParallaxBatch;
        var var99: String;
        var var102: Array<h2d.Tile>;
        var var40: LibGroup;
        var cloudTiles: Array<h2d.Tile>;
        var cloudAvgArea: Float;
        var cloudMinScrollX: Float;
        var cloudMinScrollY: Float;
        var lmapBounds2: h2d.col.Bounds;
        var var120: Float;
        var var122: Float;
        var bounds: h2d.col.Bounds;
        var density: Float;
        var nclouds: Int;
        var points: Array<h2d.col.Point>;
        var diag: h2d.col.Voronoi.Diagram;
        var layers: Array<ParallaxLayer>;
        var l: ParallaxLayer;
        var e: ParallaxElement;
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        if (infos.name.indexOf("boreal", null) != -1) {
            super.renderParallax(infos, parallaxName);
        } else {
            if (infos.name != "clouds" && parallaxName != "clouds") {
                if (infos.name != "bulbi" && parallaxName != "bulbi") {
                    if (this.lmap != null) {
                        if (this.lmap.rooms[0] != null) {
                            if (!this.lmap.rooms[0].isInZBranch() || !cast(infos.props.disableInZDoor, Bool)) {
                                super.renderParallax(infos, parallaxName);
                            }
                        } else {
                            super.renderParallax(infos, parallaxName);
                        }
                    } else {
                        super.renderParallax(infos, parallaxName);
                    }
                } else {
                    super.renderParallax(infos, parallaxName);
                }
            } else {
                lmapBounds = this.lmap.bounds;
                limitBounds = new h2d.col.Bounds();
                limitBounds.xMin = lmapBounds.xMin;
                limitBounds.yMin = lmapBounds.yMin;
                limitBounds.xMax = lmapBounds.xMax;
                limitBounds.yMax = lmapBounds.yMax;
                limitBounds.yMax = limitBounds.yMin + this.horizonY;
                p = new ParallaxBatch(t, limitBounds, this.level.viewport, null);
                this.level.scroller.addChildAt(p, Const.DP_BACKGROUND);
                p.hasRotationScale = false;
                this.parallaxes.insert(5, p);
                super.applyLayerConf(p, "BackgroundFar", true, this.ratio);
                (cast p.addShader(new LScatContrib(0.25)) : LScatContrib);
                p.blendMode = h2d.BlendMode.Alpha;
                var99 = "bg/" + "cloud";
                var102 = ([] : Array<h2d.Tile>);
                if (var99 == null) {
                    var40 = atlas.currentGroup;
                } else {
                    var40 = atlas.groups.get(var99);
                }
                for (var105 in var40.anim) {
                    var102.push(atlas.getTile(var99, var105, (null : libs.heaps.slib.TileFlipMode)));
                }
                cloudTiles = var102;
                cloudAvgArea = 0.0;
                cloudMinScrollX = infos.scrollX;
                cloudMinScrollY = infos.scrollY;
                for (c in cloudTiles) {
                    cloudAvgArea += c.width * c.height;
                }
                cloudAvgArea /= cloudTiles.length;
                lmapBounds2 = this.lmap.bounds;
                var120 = lmapBounds2.xMax - lmapBounds2.xMin;
                var122 = this.horizonY - 200.0;
                bounds = new h2d.col.Bounds();
                bounds.xMin = 0.0;
                bounds.yMin = 0.0;
                bounds.xMax = var120;
                bounds.yMax = var122;
                density = 0.33;
                nclouds = Std.int((bounds.xMax - bounds.xMin) * (bounds.yMax - bounds.yMin) / cloudAvgArea * cloudMinScrollX * density);
                points = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, 0.0, 0.0, bounds.xMax - bounds.xMin, bounds.yMax - bounds.yMin, nclouds);
                diag = this.voronoi.compute(points, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
                layers = ([] : Array<ParallaxLayer>);
                layers.push(p.createLayer(0, cloudMinScrollX, cloudMinScrollY));
                layers.push(p.createLayer(0, cloudMinScrollX + 0.1, cloudMinScrollY + 0.1));
                layers.push(p.createLayer(0, cloudMinScrollX + 0.2, cloudMinScrollY + 0.2));
                for (p1 in points) {
                    l = this.rng.arrayPick((cast layers : Array<Dynamic>));
                    e = l.alloc(atlas.getTileRandom("bg/" + "cloud", 0.5, 0.5, this.rng.random, null));
                    e.setPosition(p1.x, p1.y);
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
            var var54: Float;
            var54 = (hero.cx + hero.xr) * 24.0;
            var var59: Float;
            var59 = (hero.cy + hero.yr) * 24.0;
            var eX: Float;
            eX = e.x;
            var var61: Float;
            var61 = e.y + 10.0;
            var dist: Float;
            dist = Math.sqrt((var54 - eX) * (var54 - eX) + (var59 - var61) * (var59 - var61));
            if (dist > 16.0) {
                continue;
            }
            var var32: Bool;
            if (dist <= 16.0 && Math.abs(hero.dx) > 0.0) {
                if (hero._level != null) {
                    var var21: LevelMap;
                    if (hero._level == null) {
                        var21 = null;
                    } else {
                        var21 = hero._level.map;
                    }
                    if (var21 != null) {
                        var var72: LevelMap;
                        if (hero._level == null) {
                            var72 = null;
                        } else {
                            var72 = hero._level.map;
                        }
                        var heroCx: Int;
                        heroCx = hero.cx;
                        var var76: Int;
                        var76 = hero.cy + 1;
                        var var100: LevelMap;
                        var var102: Int;
                        var var103: Int;
                        if (heroCx < 0 || heroCx >= var72.wid || var76 < 0 || var76 >= var72.hei || var72.collisions[heroCx + var76 * var72.wid] & 1 != 0) {
                            var heroYr: Float;
                            heroYr = hero.yr;
                            var var25: LevelMap;
                            if (hero._level == null) {
                                var25 = null;
                            } else {
                                var25 = hero._level.map;
                            }
                            var var18: Float;
                            var18 = hero.xr;
                            var18 = var25.getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr);
                            if (heroYr >= var18 && hero.dy == 0.0) {
                                var32 = true;
                            } else {
                                if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                    if (hero._level == null) {
                                        var100 = null;
                                    } else {
                                        var100 = hero._level.map;
                                    }
                                    var102 = hero.cx;
                                    var103 = hero.cy;
                                    var32 = var102 >= 0 && var102 < var100.wid && var103 >= 0 && var103 < var100.hei && var100.collisions[var102 + var103 * var100.wid] & 512 != 0;
                                } else {
                                    var32 = false;
                                }
                            }
                        } else {
                            if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                if (hero._level == null) {
                                    var100 = null;
                                } else {
                                    var100 = hero._level.map;
                                }
                                var102 = hero.cx;
                                var103 = hero.cy;
                                var32 = var102 >= 0 && var102 < var100.wid && var103 >= 0 && var103 < var100.hei && var100.collisions[var102 + var103 * var100.wid] & 512 != 0;
                            } else {
                                var32 = false;
                            }
                        }
                    } else {
                        var32 = false;
                    }
                } else {
                    var32 = false;
                }
            } else {
                var32 = false;
            }
            if (var32) {
                var r: Float;
                r = 0.2 + Math.random() * 0.45;
                var fakeDx: Float;
                fakeDx = 0.2 + Math.random() * 0.45;
                if (e.rotation == 0.0) {
                    var levelTw: Tweenie;
                    levelTw = this.level.tw;
                    var var39: (Void -> Dynamic);
                    var39 = () -> e.rotation;
                    var var40: (Void -> Float);
                    if (var39 == null) {
                        var40 = null;
                    } else {
                        var40 = () -> cast(var39(), Float);
                    }
                    var var41: ((Dynamic) -> Void);
                    var41 = (_setV) -> e.rotation = cast(_setV, Float);
                    var var42: ((Float) -> Void);
                    var42 = var41;
                    var _tween: Tween;
                    _tween = levelTw.create_(var40, var42, null, Math.PI / 2.75 * (-1 + Std.random(3)), TType.TElasticEnd, 400.0);
                }
                var i: Int;
                i = 0;
                var random2: Int;
                random2 = Std.random(2);
                while (i < random2) {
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
            var var28: Float;
            var28 = this.flameFxArray[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxArray[i].baseScale = (var28 < 0.5 ? 0.5 : (var28 > 1.5 ? 1.5 : var28));
        }
        var flameFxArray2Length: Int = this.flameFxArray2.length;
        for (i in 0...flameFxArray2Length) {
            var var59: Float;
            var59 = this.flameFxArray2[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxArray2[i].baseScale = (var59 < 0.5 ? 0.5 : (var59 > 1.5 ? 1.5 : var59));
        }
        var flameFxBackArrayLength: Int = this.flameFxBackArray.length;
        for (i in 0...flameFxBackArrayLength) {
            var var90: Float;
            var90 = this.flameFxBackArray[i].baseScale + (0.01 + Math.random() * 0.01) * (Std.random(2) * 2 - 1);
            this.flameFxBackArray[i].baseScale = (var90 < 0.5 ? 0.5 : (var90 > 1.5 ? 1.5 : var90));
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
        smogGradientSB2.posChanged = true;
        smogGradientSB2.x = this.level.viewport.x;
        smogGradientSB2.posChanged = true;
        smogGradientSB2.y = this.manager.fireTargetY + this.smogGradientOffset;
        var smogGradientFrontSB2: HSpriteBatch = this.smogGradientFrontSB;
        smogGradientFrontSB2.posChanged = true;
        smogGradientFrontSB2.x = this.level.viewport.x;
        smogGradientFrontSB2.posChanged = true;
        smogGradientFrontSB2.y = this.manager.fireTargetY + this.smogGradientFrontOffset;
        var smogEmitter2: Emitter = this.smogEmitter;
        var minXBgWallPx: Float = this.get_minXBgWallPx();
        var var79: Float = this.manager.fireTargetY + this.smogEmitterVerticalOffsetCase * 24.0;
        var var21: Null<Float> = (this.get_maxXBgWallPx() - this.get_minXBgWallPx() : Float);
        smogEmitter2.x = minXBgWallPx;
        smogEmitter2.y = var79;
        if (var21 != null) {
            smogEmitter2.wid = cast(var21, Float);
        }
        smogEmitter2.hei = 1.0;
        var cd2: Cooldown = this.cd;
        var var87: Float = 0.025 * this.cd.baseFps;
        var var25: Bool;
        if (cd2.fastCheck.exists(117440512)) {
            var25 = true;
        } else {
            cd2._setCd(117440512, var87, null);
            var25 = false;
        }
        if (!var25 && this.manager.canPlaceFire) {
            var var131: Float = (this.manager.currentFireSpeed - this.fireMinSpeedForVerticalRange) / (this.fireMaxSpeedForVerticalRange - this.fireMinSpeedForVerticalRange);
            var maxDownCoeff: Float = 1.0 - (var131 < 0.0 ? 0.0 : (var131 > 1.0 ? 1.0 : var131));
            var offsetY: Int = Std.random(Std.int(maxDownCoeff * this.fireVerticalRange) + 1);
            this.addFire(Std.int(this.manager.fireMinX + 1 + Std.random(this.manager.fireMaxX - this.manager.fireMinX - 1 - 1 + 1)), Std.int(this.manager.fireTargetY / 24.0) + offsetY);
        }
        var paddingBefore: Float = 0.05;
        var paddingAfter: Float = 0.1;
        var flameFxArrayLength: Int = this.flameFxArray.length;
        for (i in 0...flameFxArrayLength) {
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
        var lmap2: LevelMap = this.lmap;
        var var33: Int;
        if (casePosX >= 0 && casePosX < lmap2.wid && casePosY >= 0 && casePosY < lmap2.hei) {
            var33 = lmap2.collisions[casePosX + casePosY * lmap2.wid];
        } else {
            return true;
        }
        return var33 & 1 != 0;
    }

    public static function __anon_33068(f: ((Bool) -> Void)): Void {
        f(true);
    }

    public static function __anon_33069(f: ((Bool) -> Void)): Void {
        f(false);
    }
}
