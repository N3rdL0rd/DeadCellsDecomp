// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.Cliff;
import libs.heaps.Emitter;
import libs.Rand;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;
import light.Water;
import shader.SSReflection;

class GardenerStage extends Cliff {
    public var speedMult: Float;
    public var oldSpeedMult: Float;
    public var sbFront: HSpriteBatch;
    public var sbBrumeFront: HSpriteBatch;
    public var sbRoses: HSpriteBatch;
    public var tileRoses: Array<HSpriteBE>;
    public var outsideRatio: Float;
    public var transitionTime: Float;
    public var rosePerCase: Int;
    public var customParallaxBounds: h2d.col.Bounds;
    public var vitrauxPos: h2d.col.Point;

    public function new(p: pr.Level, map: LevelMap, biome: String, biome_outside: String) {
        this.rosePerCase = 3;
        this.transitionTime = 2.0;
        this.outsideRatio = 1.0;
        super(p, map, biome, biome_outside);
        this.parallaxInfo = cast (cast Data.level.byId.get("GardenerStage") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax;
        this.speedMult = 1.0;
        this.oldSpeedMult = 1.0;
        var tw: Tweenie = new Tweenie(60.0);
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbFront = new HSpriteBatch(levelSlib.pages[0], null);
        var levelSlib2: SpriteLib = this.level.slib;
        if (levelSlib2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBrumeFront = new HSpriteBatch(levelSlib2.pages[0], null);
        var levelMap: LevelMap = this.level.map;
        var bounds2: h2d.col.Bounds = new h2d.col.Bounds();
        var var28: Bool = true;
        for (var32 in levelMap.rooms) {
            for (var34 in (cast var32.markers : Array<Marker>)) {
                if (var34.kind == "ReflectWater") {
                    var var85: Int;
                    var85 = var32.x + var34.cx;
                    var var87: Int;
                    var87 = var32.y + var34.cy;
                    if (var28 || var85 < bounds2.xMin) {
                        bounds2.xMin = var85;
                    }
                    if (var28 || var87 < bounds2.yMin) {
                        bounds2.yMin = var87;
                    }
                    if (var28 || bounds2.xMax < var85 + var34.width) {
                        bounds2.xMax = var85 + var34.width;
                    }
                    if (var28 || bounds2.yMax < var87 + var34.height) {
                        bounds2.yMax = var87 + var34.height;
                    }
                    var28 = false;
                }
            }
        }
        this.water = bounds2;
        this.horizonY = this.water.yMin * 24.0;
        this.mainY = this.horizonY + 24.0 + 2.0;
        this.frontY = this.water.yMax * 24.0;
        this.level.map.viewportRect.yMax = 65;
        this.tileRoses = ([] : Array<HSpriteBE>);
        var s: TopFx = new TopFx(null);
        this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbWaterFx = new HSpriteBatch(assetsFx.pages[0], s);
        this.sbWaterFx.hasRotationScale = true;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var bounds3: h2d.col.Bounds = new h2d.col.Bounds();
        bounds3.xMin = lmapBounds.xMin;
        bounds3.yMin = lmapBounds.yMin;
        bounds3.xMax = lmapBounds.xMax;
        bounds3.yMax = lmapBounds.yMax;
        this.customParallaxBounds = bounds3;
        this.customParallaxBounds.yMax = this.horizonY + 120.0;
    }

    public override function addWater(): Void {
        var w: Water = new Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        w.shader.normal__ = t;
        var tileBackStretch: h2d.Tile = this.level.slib.getTile("backWater", 0, (null : libs.heaps.slib.TileFlipMode)).clone();
        var gStretch: h2d.Bitmap = new h2d.Bitmap(tileBackStretch, w);
        gStretch.posChanged = true;
        gStretch.x = 0.0;
        gStretch.posChanged = true;
        gStretch.y = this.horizonY + 24.0 + 2.0;
        gStretch.posChanged = true;
        gStretch.scaleY = (this.frontY - this.horizonY) / tileBackStretch.height;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var var66: Int = Math.ceil(lmapBounds.xMax - lmapBounds.xMin);
        gStretch.posChanged = true;
        gStretch.scaleX = var66;
        gStretch.posChanged = true;
        gStretch.x = 0.0;
        gStretch.set_tileWrap(true);
        gStretch.blendMode = h2d.BlendMode.None;
        var tile: h2d.Tile = this.level.slib.getTile("bridgeWaterGradient", 0, (null : libs.heaps.slib.TileFlipMode)).clone();
        var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
        g.posChanged = true;
        g.x = 0.0;
        g.posChanged = true;
        g.y = this.horizonY + 24.0 + 2.0;
        g.posChanged = true;
        g.scaleY = (this.frontY - this.horizonY) / tile.height;
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var var100: Int = Math.ceil(lmapBounds2.xMax - lmapBounds2.xMin);
        g.posChanged = true;
        g.scaleX = var100;
        g.posChanged = true;
        g.x = 0.0;
        g.set_tileWrap(true);
        g.blendMode = h2d.BlendMode.None;
        (cast g.addShader(w.shader) : SSReflection);
        this.level.scroller.hasReflectBg = true;
        this.level.scroller.reflectFarY = this.horizonY;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.reflectedDefaultY = this.mainY;
        this.level.scroller.addChildAt(w, Const.DP_FOREGROUND);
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
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var var37: Null<Float> = lmapBounds3.xMax - lmapBounds3.xMin;
        var var42: Null<Float> = this.frontY - this.horizonY;
        e.x = 0.0;
        e.y = this.horizonY + 24.0;
        if (var37 != null) {
            e.wid = cast(var37, Float);
        }
        if (var42 != null) {
            e.hei = cast(var42, Float);
        }
        if (var42 == null && var37 != null) {
            e.hei = cast(var37, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 8) {
            i++;
            var var6: GardenerStage = this;
            var level2: pr.Level = var6.level;
            var levelViewport: Viewport = var6.level.viewport;
            var wid2: Int = levelViewport.wid;
            var var23: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var var24: GardenerStage = this;
            var level3: pr.Level = var24.level;
            var levelViewport2: Viewport = var24.level.viewport;
            var realX2: Float = levelViewport2.realX;
            var wid3: Int = levelViewport2.wid;
            var wid4: Float = levelViewport2.wid;
            var var34: Float = Math.random() * (realX2 + wid4 * 0.5 + 100.0 - var23);
            var x: Float = var23 + var34;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var var38: Emitter = e;
            var hei2: Float = var38.hei;
            var levelFx2: Float = y3 + var38.hei;
            var var42: Float = Math.random() * (levelFx2 - 1.0 - y2);
            var y: Float = y2 + var42;
            var var43: Emitter = e;
            var y4: Float = var43.y;
            var var45: Float = y - var43.y;
            var var46: Emitter = e;
            var hei3: Float = var46.hei;
            var z: Float = var45 / var46.hei;
            var var48: GardenerStage = this;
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
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        var var47: Null<Float> = lmapBounds4.xMax - lmapBounds4.xMin;
        var var48: Null<Float> = this.frontY - this.horizonY;
        e1.x = 0.0;
        e1.y = this.horizonY + 24.0;
        if (var47 != null) {
            e1.wid = cast(var47, Float);
        }
        if (var48 != null) {
            e1.hei = cast(var48, Float);
        }
        if (var48 == null && var47 != null) {
            e1.hei = cast(var47, Float);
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

    public override function render(): Void {
        super.render();
        this.addWater();
        this.renderFrontRocks();
    }

    public override function addScroller(z: DecoZone): Void {
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            var px: Int;
            px = mcx * 24;
            var py: Int;
            py = mcy * 24;
            var width: Int;
            width = m.width * 24;
            var height: Int;
            height = m.height * 24;
            var mCustomId: String;
            mCustomId = m.customId;
            var beGlow: HSpriteBE;
            switch (mCustomId) {
                case "arbre":
                    super.addTile(this.groupBackWallProps2, m.customId, mcx - 1, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeBrokenLeft":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeBrokenRight":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeCollumn1":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeCollumn2":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeLeft":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeMiddle":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "bridgeRight":
                    super.addTile(this.groupFrontWalls, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "brumeBack":
                    this.level.fx.addBrumeEmitter(px, py, width, height, false);
                case "brumeFront":
                    this.level.fx.addBrumeEmitter(px, py, width, height, true);
                case "domeEXT":
                    super.addTile(this.groupFrontWalls, m.customId, mcx - 1, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "domebackwall":
                    super.addTile(this.groupBackWalls, m.customId, mcx - 2, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "fiolle":
                    super.addTile(this.groupAlpha, m.customId, mcx, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "peinturevitraux":
                    super.addTile(this.groupBackWallProps, m.customId, mcx - 7, mcy, m.xr, m.yr, null, null, null, null, null, null, null, null);
                case "roses":
                    this.addRoses(m.width, mcx - 1, mcy, m.xr, m.yr, false);
                case "rosesArena":
                    this.addRoses(m.width, mcx - 1, mcy, m.xr, m.yr, true);
                case "vitrauxRAYS":
                    beGlow = super.addFX("vitrauxRAYS", mcx - 7, mcy - 4, m.xr, m.yr);
                    this.vitrauxPos = new h2d.col.Point((mcx - 7) * 24 + 5, (mcy - 4) * 24);
                    beGlow.x = this.vitrauxPos.x;
                    beGlow.y = this.vitrauxPos.y;
                default:
                    continue;
            }
        }
    }

    public function addRoses(width: Int, _cx: Int, _cy: Int, _xr: Float, _yr: Float, arena: Bool = false): Void {
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbRoses = new HSpriteBatch(levelSlib.pages[0], null);
        this.sbRoses.hasRotationScale = true;
        if (arena) {
            this.rosePerCase = 4;
        }
        for (i in 0...width) {
            if (!arena) {
                this.rosePerCase = Std.random(3);
            }
            var j: Int;
            j = 0;
            var rosePerCase2: Int;
            rosePerCase2 = this.rosePerCase;
            while (j < rosePerCase2) {
                j++;
                var randString: String;
                randString = Std.string(Std.random(5));
                var levelSlib2: SpriteLib;
                levelSlib2 = this.level.slib;
                var sbRoses2: HSpriteBatch;
                sbRoses2 = this.sbRoses;
                var string2: String;
                string2 = Std.string(randString);
                var var60: String;
                var60 = "Rose" + string2;
                var var28: Null<Int>;
                var28 = 0;
                var var30: Null<Float>;
                var30 = 0.5;
                var var31: Null<Float>;
                var31 = 1.0;
                if (var31 == null) {
                    var31 = 0.0;
                }
                if (var30 == null) {
                    var30 = 0.0;
                }
                if (var28 == null) {
                    var28 = 0;
                }
                var tile2: h2d.Tile;
                tile2 = sbRoses2.tile;
                var isDisposed2: Bool;
                isDisposed2 = sbRoses2.tile.isDisposed();
                if (isDisposed2 && levelSlib2.pages.length == 1) {
                    sbRoses2.tile.setTexture(levelSlib2.pages[0].innerTex);
                }
                var hSpriteBE: HSpriteBE;
                hSpriteBE = new HSpriteBE(sbRoses2, levelSlib2, var60, var28);
                var pivot2: SpritePivot;
                pivot2 = hSpriteBE.pivot;
                pivot2.centerFactorX = cast(var30, Float);
                pivot2.centerFactorY = cast(var31, Float);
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

    public override function getCurrentNearBorderRatio(clamped: Bool = true): Float {
        return this.outsideRatio;
    }

    public override function getNearBorderRatioAtPos(px: Float, py: Float, clamped: Bool = true): Float {
        return this.getCurrentNearBorderRatio();
    }

    public override function getParallaxBounds(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): h2d.col.Bounds {
        if (StringTools.startsWith(inf.name, "GS_Cloud")) {
            return this.lmap.bounds;
        }
        return this.customParallaxBounds;
    }

    public override function renderParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
        var var27: h2d.BlendMode = cast null;
        var infName: String;
        var index: Int;
        if (inf.name != "GS_Cloud0_FX" && inf.name != "GS_Cloud1_FX" && inf.name != "GS_Cloud2_FX" && inf.name != "GS_Cloud3_FX") {
            super.renderParallax(inf, parallaxName);
        } else {
            var p: Parallax = super.createParallax(Const.DP_BACKGROUND, inf.scrollX, inf.scrollY);
            var levelSlib: SpriteLib = this.level.slib;
            if (levelSlib.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var hSpriteBatch: HSpriteBatch = new HSpriteBatch(levelSlib.pages[0], p);
            var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
            var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
            hSpriteBatch.posChanged = true;
            hSpriteBatch.x = (lmapBounds.xMax - lmapBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
            hSpriteBatch.posChanged = true;
            hSpriteBatch.y = (lmapBounds2.yMax - lmapBounds2.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int);
            hSpriteBatch.hasRotationScale = true;
            var infBlendMode: Int = inf.blendMode;
            switch (infBlendMode) {
                case 0:
                    var27 = h2d.BlendMode.None;
                case 1:
                    var27 = h2d.BlendMode.Alpha;
                case 2:
                    var27 = h2d.BlendMode.Add;
                case 3:
                    var27 = h2d.BlendMode.AlphaAdd;
                case 4:
                    var27 = h2d.BlendMode.SoftAdd;
                case 5:
                    var27 = h2d.BlendMode.Multiply;
                case 6:
                    var27 = h2d.BlendMode.Erase;
                case 7:
                    var27 = h2d.BlendMode.Screen;
                case 8:
                    var27 = h2d.BlendMode.Sub;
                case 9:
                    var27 = h2d.BlendMode.Max;
                case 10:
                    var27 = h2d.BlendMode.Min;
            }
            hSpriteBatch.blendMode = var27;
            if (inf.name == "GS_Cloud0_FX") {
                this.frontLightningFxInf = { spriteBatch: hSpriteBatch, inf: inf };
            } else {
                infName = inf.name;
                switch (infName) {
                    case "GS_Cloud1_FX":
                        index = 2;
                    case "GS_Cloud2_FX":
                        index = 1;
                    case "GS_Cloud3_FX":
                        index = 0;
                    default:
                        throw "Shouldn't be happening";
                }
                this.lightningFxInf[index] = { spriteBatch: hSpriteBatch, inf: inf };
            }
        }
    }

    public override function onAddParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, p: Parallax, pg: ParallaxGroup): Void {
        if (inf.name != "GS_Cloud1_Lighted" && inf.name != "GS_LighthouseSea1_LightedB" && inf.name != "GS_Cloud2_Lighted" && inf.name != "GS_Cloud3_Lighted") {
            if (inf.name == "GS_Cloud0_Lighted" || inf.name == "GS_BoatsSea0_Lighted" || inf.name == "GS_BoatsSea1_Lighted" || inf.name == "GS_LighthouseSea1_LightedF" || inf.name == "GS_LightningGradient") {
                if (this.lightningParallaxes[3] == null) {
                    this.lightningParallaxes[3] = { parallaxes: ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>), curAlpha: 0.0, isBackgroundLayer: false };
                }
                var data: { @:optional var maxAlpha: Null<Float>; @:optional var parallax: Parallax; @:optional var parallaxGroup: ParallaxGroup; };
                data = { parallax: p, parallaxGroup: pg, maxAlpha: inf.props.alpha };
                if (inf.name != "GS_LightningGradient") {
                    this.lightningParallaxes[3].parallaxes.push(data);
                }
                this.frontLightningParallaxes.push(data);
            }
        } else {
            var infName: String = inf.name;
            var index: Int;
            switch (infName) {
                case "GS_Cloud2_Lighted":
                    index = 1;
                case "GS_Cloud3_Lighted":
                    index = 0;
                case "GS_Cloud1_Lighted", "GS_LighthouseSea1_LightedB":
                    index = 2;
                default:
                    throw "Shouldn't be happening";
            }
            if (this.lightningParallaxes[index] == null) {
                this.lightningParallaxes[index] = { parallaxes: ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>), curAlpha: 0.0, isBackgroundLayer: true };
            }
            this.lightningParallaxes[index].parallaxes.push(cast { parallax: p, parallaxGroup: pg, maxAlpha: inf.props.alpha });
        }
    }

    public override function renderFrontRocks(): Void {
        var levelSlib: SpriteLib = this.level.slib;
        if (0 < 0 || !levelSlib.groups.exists("rockGard") || (levelSlib.groups.get("rockGard") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "rockGard";
        }
        var frames: Int = (levelSlib.groups.get("rockGard") : LibGroup).frames.length;
        var n: Int = 55;
        var pos: Array<Array<Float>> = ([] : Array<Array<Float>>);
        var var26: Float;
        var var32: Float;
        for (i in 0...n) {
            var lmapBounds: h2d.col.Bounds;
            lmapBounds = this.lmap.bounds;
            var var23: Float;
            var23 = lmapBounds.xMax;
            var var25: Float;
            var25 = lmapBounds.xMin;
            var23 -= var25;
            var25 = i;
            var25 /= n;
            var23 *= var25;
            var rng2: Rand;
            rng2 = this.rng;
            var lmapBounds2: h2d.col.Bounds;
            lmapBounds2 = this.lmap.bounds;
            var25 = lmapBounds2.xMax;
            var26 = lmapBounds2.xMin;
            var25 -= var26;
            var25 *= 0.6;
            var25 /= n;
            var var29: Null<Bool>;
            var29 = true;
            if (var29 == null) {
                var29 = false;
            }
            var26 = rng2.seed;
            var26 = rng2.seed * 16807.0;
            var26 %= 2147483647.0;
            rng2.seed = var26;
            var32 = ((Std.int(var26) & 1073741823) : Int) % 10007;
            var32 /= 10007.0;
            var32 *= var25;
            var var34: Float;
            var var33: Int;
            var var83: Int;
            if (cast(var29, Bool)) {
                var34 = rng2.seed;
                var34 = rng2.seed * 16807.0;
                var34 %= 2147483647.0;
                rng2.seed = var34;
                var33 = Std.int(var34);
                var33 = var33 & 1073741823;
                var33 = var33 % 2;
                var33 *= 2;
                var33 -= 1;
                var83 = var33;
            } else {
                var83 = 1;
            }
            var rng3: Rand;
            rng3 = this.rng;
            var water2: h2d.col.Bounds;
            water2 = this.water;
            var34 = water2.yMax;
            var yMin2: Float;
            yMin2 = water2.yMin;
            var34 -= water2.yMin;
            var34 += 2.0;
            var33 = Std.int(var34);
            var seed2: Float;
            seed2 = rng3.seed;
            var var89: Float;
            var89 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var89;
            var var39: hl.Bytes;
            var39 = new hl.Bytes(16);
            var39.setF64(0 << 3, var23 + var32 * var83);
            var39.setF64(0 + 1 << 3, 2 + ((Std.int(var89) & 1073741823) : Int) % ((var33 - 2 + 1) : Int));
            pos.push(cast hl.types.ArrayBase.allocF64(var39, 2));
        }
        var var47: ((Dynamic, Dynamic) -> Int);
        if (__anon_33011 == null) {
            var47 = null;
        } else {
            var47 = __anon_33011;
        }
        pos.sort(var47);
        var posLength: Int = pos.length;
        for (i in 0...posLength) {
            var frame: Int;
            frame = i % frames;
            if (frame == 1) {
                continue;
            }
            var t: h2d.Tile;
            t = this.level.slib.getTile("rockGard", frame, 0.5, 1.0, null);
            var var113: Int;
            var113 = Const.DP_FOREGROUND;
            var32 = pos[i][1];
            var32 *= 0.08;
            var p: Parallax;
            p = super.createParallax(var113, 1.0 + var32, cast 1);
            var26 = this.horizonY;
            var32 = pos[i][1];
            var32 *= 24.0;
            var26 += var32;
            var26 += 3.0;
            p.posChanged = true;
            p.x = pos[i][0];
            p.posChanged = true;
            p.y = var26;
            var bmp: h2d.Bitmap;
            bmp = new h2d.Bitmap(t, p);
            bmp.color = new h3d.Vector(0.5, 0.5, 0.8, 1.0);
            bmp.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(bmp, "MainFrontWalls");
        }
    }

    public override function updateBiomeFx(): Void {
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero == null) {
            return;
        }
        if (hero.cd == null) {
            return;
        }
        if (hero.cd.fastCheck.exists(264241152)) {
            return;
        }
        var cx: Int;
        var cy: Int;
        if (hero.cy > 58 && !hero.cd.fastCheck.exists(264241152)) {
            hero.onFatalFallStart();
            this.level.fx.waterHeavyHit((hero.cx + hero.xr) * 24.0, (this.water.yMin + 1.0) * 24.0);
            return;
        }
        var tileRoses2: Array<HSpriteBE>;
        tileRoses2 = cast this.tileRoses;
        var i: Int;
        for (e in tileRoses2) {
            var var83: Float;
            var83 = (hero.cx + hero.xr) * 24.0;
            var var89: Float;
            var89 = (hero.cy + hero.yr) * 24.0;
            var eX: Float;
            eX = e.x;
            var var91: Float;
            var91 = e.y + 10.0;
            var dist: Float;
            dist = Math.sqrt((var83 - eX) * (var83 - eX) + (var89 - var91) * (var89 - var91));
            if (dist > 16.0) {
                continue;
            }
            var var37: Bool;
            if (dist <= 16.0 && Math.abs(hero.dx) > 0.0) {
                if (hero._level != null) {
                    var var28: LevelMap;
                    if (hero._level == null) {
                        var28 = null;
                    } else {
                        var28 = hero._level.map;
                    }
                    if (var28 != null) {
                        var var103: LevelMap;
                        if (hero._level == null) {
                            var103 = null;
                        } else {
                            var103 = hero._level.map;
                        }
                        var heroCx: Int;
                        heroCx = hero.cx;
                        var var107: Int;
                        var107 = hero.cy + 1;
                        var var133: LevelMap;
                        var var135: Int;
                        var var136: Int;
                        if (heroCx < 0 || heroCx >= var103.wid || var107 < 0 || var107 >= var103.hei || var103.collisions[heroCx + var107 * var103.wid] & 1 != 0) {
                            var heroYr: Float;
                            heroYr = hero.yr;
                            var var31: LevelMap;
                            if (hero._level == null) {
                                var31 = null;
                            } else {
                                var31 = hero._level.map;
                            }
                            var var26: Float;
                            var26 = hero.xr;
                            var26 = var31.getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr);
                            if (heroYr >= var26 && hero.dy == 0.0) {
                                var37 = true;
                            } else {
                                if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                    if (hero._level == null) {
                                        var133 = null;
                                    } else {
                                        var133 = hero._level.map;
                                    }
                                    var135 = hero.cx;
                                    var136 = hero.cy;
                                    if (var135 >= 0 && var135 < var133.wid && var136 >= 0 && var136 < var133.hei) {
                                        var37 = var133.collisions[var135 + var136 * var133.wid] & 512 != 0;
                                    } else {
                                        var37 = false;
                                    }
                                } else {
                                    var37 = false;
                                }
                            }
                        } else {
                            if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                if (hero._level == null) {
                                    var133 = null;
                                } else {
                                    var133 = hero._level.map;
                                }
                                var135 = hero.cx;
                                var136 = hero.cy;
                                if (var135 >= 0 && var135 < var133.wid && var136 >= 0 && var136 < var133.hei) {
                                    var37 = var133.collisions[var135 + var136 * var133.wid] & 512 != 0;
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                        }
                    } else {
                        var37 = false;
                    }
                } else {
                    var37 = false;
                }
            } else {
                var37 = false;
            }
            if (var37) {
                var r: Float;
                r = 0.2 + Math.random() * 0.45;
                var fakeDx: Float;
                fakeDx = 0.2 + Math.random() * 0.45;
                if (e.rotation == 0.0) {
                    var levelTw: Tweenie;
                    levelTw = this.level.tw;
                    var var44: (Void -> Dynamic);
                    var44 = () -> e.rotation;
                    var var45: (Void -> Float);
                    if (var44 == null) {
                        var45 = null;
                    } else {
                        var45 = () -> cast(var44(), Float);
                    }
                    var var46: ((Dynamic) -> Void);
                    var46 = (_setV) -> e.rotation = cast(_setV, Float);
                    var var47: ((Float) -> Void);
                    var47 = var46;
                    var _tween: Tween;
                    _tween = levelTw.create_(var45, var47, null, Math.PI / 2.75 * (-1 + Std.random(3)), TType.TElasticEnd, 400.0);
                }
                i = 0;
                var random2: Int;
                random2 = Std.random(2);
                while (i < random2) {
                    i++;
                    this.level.fx.swampRosesPetals((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0, 8661076, -2.5);
                }
            }
        }
        var var53: Room;
        if (hero._level == null) {
            var53 = null;
        } else {
            var var191: LevelMap;
            if (hero._level == null) {
                var191 = null;
            } else {
                var191 = hero._level.map;
            }
            var53 = var191.getRoomAt(hero.cx, hero.cy);
        }
        if (var53 == null) {
            return;
        }
        var var196: Room;
        if (hero._level == null) {
            var196 = null;
        } else {
            var var198: LevelMap;
            if (hero._level == null) {
                var198 = null;
            } else {
                var198 = hero._level.map;
            }
            var196 = var198.getRoomAt(hero.cx, hero.cy);
        }
        var isInside: Bool = var196.hasMarker("BossSpot", null);
        var var203: Room;
        if (hero._level == null) {
            var203 = null;
        } else {
            var var205: LevelMap;
            if (hero._level == null) {
                var205 = null;
            } else {
                var205 = hero._level.map;
            }
            var203 = var205.getRoomAt(hero.cx, hero.cy);
        }
        if (var203.hasMarker("HiddenTrigger", null)) {
            isInside = true;
        }
        var speed: Float = this.tmod / this.transitionTime / 10.0;
        this.outsideRatio += (isInside ? -1 : 1) * speed;
        this.outsideRatio = Math.max(0.0, this.outsideRatio);
        this.outsideRatio = Math.min(1.0, this.outsideRatio);
        if (!isInside) {
            var ConstGRID: Int = 24;
            var var229: Int = 10 + Std.random(11);
            var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
            var indexX: Int = Std.int((lmapBounds.xMax - lmapBounds.xMin) / 24.0);
            i = 0;
            while (i < var229) {
                i++;
                cx = Std.random(indexX + 1);
                var var243: Int;
                var243 = Std.int(this.water.yMin + 1.0);
                var random3: Int;
                random3 = Std.random(Std.int(this.water.yMax) - var243 + 1);
                cy = var243 + random3;
                this.level.fx.waterSmallHit(cx * 24, cy * 24, false);
            }
        }
        super.updateBiomeFx();
    }

    public override function decorateLevel(): Void {
    }

    public static function __anon_33011(a: Array<Float>, b: Array<Float>): Int {
        if (a[1] < b[1]) {
            return -1;
        }
        return (b[1] < a[1] ? 1 : 0);
    }
}
