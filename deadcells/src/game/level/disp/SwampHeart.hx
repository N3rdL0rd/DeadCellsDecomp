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
        var var66: Int;
        var var68: Int;
        this.swampSeq = 0;
        super(p, map, (cast Data.level.byId.get("SwampHeart") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        var levelMap: LevelMap = this.level.map;
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        var var15: Bool = true;
        for (var20 in levelMap.rooms) {
            for (var23 in (cast var20.markers : Array<Marker>)) {
                if (var23.kind == "ReflectWater") {
                    var66 = var20.x + var23.cx;
                    var68 = var20.y + var23.cy;
                    if (var15 || var66 < bounds.xMin) {
                        bounds.xMin = var66;
                    }
                    if (var15 || var68 < bounds.yMin) {
                        bounds.yMin = var68;
                    }
                    if (var15 || bounds.xMax < var66 + var23.width) {
                        bounds.xMax = var66 + var23.width;
                    }
                    if (var15 || bounds.yMax < var68 + var23.height) {
                        bounds.yMax = var68 + var23.height;
                    }
                    var15 = false;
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
        var ctx: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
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
        var var199: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var199[0] = cast { inner: cast(this.lmap.infos.props.propsInnerGlow, Int), outer: this.lmap.infos.props.propsOuterGlow };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var199);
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
        var w: Water = new Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        w.shader.normal__ = t;
        var tile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/swampHeartWaterGradient.png", hxd.res.Image) : hxd.res.Image).toTile().clone();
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
        (cast g.addShader(w.shader) : SSReflection);
        this.level.scroller.hasReflectBg = false;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.reflectFarY = this.horizonY;
        this.level.scroller.reflectedDefaultY = this.horizonY;
        this.level.scroller.addChildAt(w, Const.DP_BACKGROUND);
        var f: TopFx = new TopFx(null);
        this.level.scroller.addChildAt(f, Const.DP_BACKGROUND);
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 1.0);
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.5;
        p.posChanged = true;
        p.y = this.horizonY;
        f.addChild(p);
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
        while (i < 8) {
            i++;
            var var6: SwampHeart = this;
            var level2: pr.Level = var6.level;
            var levelViewport: Viewport = var6.level.viewport;
            var wid2: Int = levelViewport.wid;
            var var23: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var var24: SwampHeart = this;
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
            var var39: Float = y3 + var38.hei;
            var var42: Float = Math.random() * (var39 - 1.0 - y2);
            var y: Float = y2 + var42;
            var var43: Emitter = e;
            var y4: Float = var43.y;
            var var45: Float = y - var43.y;
            var var46: Emitter = e;
            var hei3: Float = var46.hei;
            var z: Float = var45 / var46.hei;
            var var48: SwampHeart = this;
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
        var levelViewport: Viewport = this.level.viewport;
        var var22: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
        var levelViewport2: Viewport = this.level.viewport;
        var levelFx: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
        var x: Float = var22 + Math.random() * (levelFx - var22);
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
    }

    public function renderForeground(): Void {
        var var38: Float;
        var sx: Float;
        var l: ParallaxLayer;
        var rng2: Rand;
        var var46: Null<Bool>;
        var var39: Float;
        var var36: Int;
        var var50: Float;
        var var105: Float;
        var var113: Int;
        var y: Float;
        var rng3: Rand;
        var seed2: Float;
        var var119: Float;
        var from: Float;
        var rng4: Rand;
        var seed3: Float;
        var var133: Float;
        var to: Float;
        var randMin: Int;
        var randMax: Int;
        var var156: Int;
        var s: Reflected;
        var rng5: Rand;
        var seed4: Float;
        var var221: Float;
        var rng6: Rand;
        var seed5: Float;
        var var238: Float;
        var var71: Array<h2d.Tile>;
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var levelSlib: SpriteLib = this.level.slib;
        var var87: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var91 in (levelSlib.groups.get("waterJunk/waterJunk") : LibGroup).anim) {
            var87.push(this.level.slib.getTile("waterJunk/waterJunk", var91, 0.0, 1.0, null));
        }
        var waterJunk: Array<h2d.Tile> = var87;
        var nlayers: Int = 3;
        var p: ParallaxBatch = super.createParallaxBatch(t, Const.DP_FOREGROUND);
        p.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p, "MainFrontWalls");
        for (i in 0...nlayers) {
            var38 = i;
            var38 *= 0.1;
            sx = 1.0 + var38;
            l = p.createLayer(0, sx, 1.0);
            var38 = this.water.yMin;
            var38 = this.water.yMin + i;
            var38 += 2.0;
            var38 *= 24.0;
            rng2 = this.rng;
            var46 = true;
            if (var46 == null) {
                var46 = false;
            }
            var39 = rng2.seed;
            var39 = rng2.seed * 16807.0;
            var39 %= 2147483647.0;
            rng2.seed = var39;
            var36 = Std.int(var39);
            var36 = var36 & 1073741823;
            var36 = var36 % 10007;
            var50 = var36;
            var50 /= 10007.0;
            var50 *= 6.0;
            if (cast(var46, Bool)) {
                var105 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var105;
                var113 = ((Std.int(var105) & 1073741823) : Int) % 2 * 2 - 1;
            } else {
                var113 = 1;
            }
            y = var38 + var50 * var113;
            rng3 = this.rng;
            seed2 = rng3.seed;
            var119 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var119;
            from = (this.water.xMin + 3 + ((Std.int(var119) & 1073741823) : Int) % 5) * 24.0;
            rng4 = this.rng;
            seed3 = rng4.seed;
            var133 = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var133;
            to = (this.water.xMax + ((Std.int(var133) & 1073741823) : Int) % 5) * 24.0;
            randMin = -10;
            randMax = 150;
            l.hfillRand(waterJunk, y, from, to, randMin, randMax, this.rng.random);
        }
        var levelSlib2: SpriteLib = this.level.slib;
        var var61: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var150: Int = 0;
        var anim2: Array<Int> = (levelSlib2.groups.get("waterRock") : LibGroup).anim;
        while (var150 < anim2.length) {
            if ((var150 : UInt) >= (anim2.length : UInt)) {
                var156 = 0;
            } else {
                var156 = anim2[var150];
            }
            var150++;
            var61.push(this.level.slib.getTile("waterRock", var156, 0.0, 1.0, null));
        }
        var rocks: Array<h2d.Tile> = var61;
        var levelSlib3: SpriteLib = this.level.slib;
        var var68: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var176 in (levelSlib3.groups.get("boat") : LibGroup).anim) {
            var68.push(this.level.slib.getTile("boat", var176, 0.0, 1.0, null));
        }
        var rocksAndBoats: Array<h2d.Tile> = cast rocks.concat(var68);
        nlayers = 3;
        for (i in 0...nlayers) {
            p = super.createParallaxBatch(t, Const.DP_FOREGROUND);
            p.blendMode = h2d.BlendMode.None;
            s = new Reflected((i + 4 + this.water.yMin) * 24.0);
            (cast p.addShader(s) : Reflected);
            super.applyLayerConf(p, "MainFrontWalls");
            l = p.createLayer(0, 1.0 + i * 0.1, 1.0);
            y = (this.water.yMin + i + 2.0) * 24.0;
            rng5 = this.rng;
            seed4 = rng5.seed;
            var221 = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var221;
            from = (this.water.xMin + 3 + ((Std.int(var221) & 1073741823) : Int) % 5) * 24.0;
            rng6 = this.rng;
            seed5 = rng6.seed;
            var238 = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var238;
            to = (this.water.xMax + ((Std.int(var238) & 1073741823) : Int) % 5) * 24.0;
            if (i > 0) {
                var71 = rocksAndBoats;
            } else {
                var71 = rocks;
            }
            l.hfill(var71, y + 3.0, from, to, 0.1 * (nlayers - i) / (nlayers - 1), this.rng.random, null);
        }
        this.createInsects(InsectType.Big, 1);
        this.createInsects(InsectType.Medium, 3);
    }

    public override function update(): Void {
        var var58: CdInst;
        var var71: Int;
        var var23: Int;
        var delayer2: Delayer;
        var var113: (Void -> Void);
        var var116: Float;
        if (!this.cd.fastCheck.exists(675282944)) {
            var cd2: Cooldown = this.cd;
            var var39: Float = Math.ffloor(Math.POSITIVE_INFINITY * this.cd.baseFps * 1000.0) / 1000.0;
            var var13: CdInst = cd2._getCdObject(675282944);
            if (var13 == null || var39 >= var13.frames || !false) {
                if (var39 <= 0.0) {
                    if (var13 != null) {
                        cd2.cdList.remove(var13);
                        var13.frames = 0.0;
                        var13.cb = null;
                        cd2.fastCheck.remove(var13.k);
                    }
                } else {
                    cd2.fastCheck.set(675282944, true);
                    if (var13 != null) {
                        var13.frames = var39;
                    } else {
                        cd2.cdList.push(new CdInst(675282944, var39));
                    }
                }
                if (null != null) {
                    if (var39 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var58 = cd2._getCdObject(675282944);
                        if (var58 == null) {
                            throw 'cannot bind onComplete(${675282944}): cooldown ${675282944} isn\'t running';
                        }
                        var58.cb = null;
                    }
                }
            }
            var var70: Bool = tool.DLC.installMaskCacheDirty;
            if (var70) {
                var71 = 0;
                var23 = 1;
                for (var29 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var29))) {
                        var71 = var71 | var23;
                    }
                    var23 = var23 << 1;
                }
                tool.DLC.installMask = var71;
                var70 = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            var var82: Int = Type.enumIndex(tool.DLCId.BadSeed);
            switch (var82) {
                case 0:
                    var70 = tool.DLC.installMask & 1 != 0;
                case 1:
                    var70 = tool.DLC.installMask & 2 != 0;
                case 2:
                    var70 = tool.DLC.installMask & 4 != 0;
                case 3:
                    var70 = tool.DLC.installMask & 8 != 0;
                case 4:
                    var70 = tool.DLC.installMask & 16 != 0;
            }
            if (!var70) {
                delayer2 = this.delayer;
                var113 = function() {
        var var2: Bool = tool.DLC.installMaskCacheDirty;
        if (var2) {
            var var4: Int = 0;
            var var5: Int = 1;
            for (var12 in Type.allEnums(tool.DLCId)) {
                if (Api.isDlcInstalled(tool.DLC.getSteamId(var12))) {
                    var4 = var4 | var5;
                }
                var5 = var5 << 1;
            }
            tool.DLC.installMask = var4;
            var2 = false;
            tool.DLC.installMaskCacheDirty = false;
        }
        var var24: Int = Type.enumIndex(tool.DLCId.BadSeed);
        switch (var24) {
            case 0:
                var2 = tool.DLC.installMask & 1 != 0;
            case 1:
                var2 = tool.DLC.installMask & 2 != 0;
            case 2:
                var2 = tool.DLC.installMask & 4 != 0;
            case 3:
                var2 = tool.DLC.installMask & 8 != 0;
            case 4:
                var2 = tool.DLC.installMask & 16 != 0;
        }
        if (!var2) {
            this.spawnPirates();
        }
    };
                if (null == null) {
                    var116 = Math.random();
                } else {
                    var116 = (null : () -> Dynamic)();
                }
                delayer2.addS(null, var113, 10.0 + 10.0 * var116);
            }
        }
        super.update();
    }

    public override function postUpdate(): Void {
        var var23: Float;
        var x: Float;
        var y: Float;
        var insectHbe: HSpriteBE;
        var levelViewport: Viewport;
        var var18: Bool;
        var levelViewport2: Viewport;
        var var21: Bool;
        super.postUpdate();
        for (insect in this.flyingInsects) {
            insect.hbe.visible = false;
            var23 = insect.cd - 1.0;
            insect.cd = var23;
            if (var23 > 0.0) {
                continue;
            }
            if (insect.cd == 0.0) {
                this.resetInsect(insect);
            }
            insect.hbe.visible = true;
            insect.dy = Math.sin(Math.PI * insect.cd / 100.0) * 0.5;
            x = insect.hbe.x + insect.dx * this.tmod;
            y = insect.hbe.y + insect.dy * this.tmod;
            insectHbe = insect.hbe;
            insectHbe.x = x;
            insectHbe.y = y;
            if (insect.dx > 0.0) {
                levelViewport = this.level.viewport;
                var18 = x > levelViewport.realX + levelViewport.wid * 0.5 + 50.0;
            } else {
                var18 = false;
            }
            if (!var18) {
                if (insect.dx < 0.0) {
                    levelViewport2 = this.level.viewport;
                    var21 = x < levelViewport2.realX - levelViewport2.wid * 0.5 - 50.0;
                } else {
                    var21 = false;
                }
            } else {
                var21 = true;
            }
            if (var21) {
                insect.cd = 50 + Std.random(351);
            }
        }
    }

    public override function parallaxHFill(p: ParallaxGroup, tiles: Array<Dynamic>, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), y: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
        var var14: String;
        if (inf.name == "SHTreeE") {
            var14 = null;
        } else {
            var14 = inf.tileName;
        }
        this.parallaxVFillName = var14;
        super.parallaxHFill(p, cast tiles, inf, rng, onAdd, this.horizonY, null);
    }

    public override function getParallaxOnAddCallback(p: ParallaxGroup, tiles: Array<Dynamic>, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): ((Float, Null<Float>, Int) -> Void) {
        var var6: ((Float, Null<Float>, Int) -> Void);
        var var4: ((Float, Float, Int) -> Void) = (function(__a0: Float, __a1: Float, __a2: Int): Void { __anon_33376(p, cast tiles, inf, this, __a0, __a1, __a2); });
        var6 = var4;
        return var6;
    }

    public override function initCloudShader(): Void {
        super.initCloudShader();
        this.cloudShader.speed__ = 0.033;
        this.cloudShader.contrib__ = 0.75;
        var cloudShader2: Foggy = this.cloudShader;
        cloudShader2.constModified = true;
        cloudShader2.mode__ = 2;
        this.cloudShader.alpha__ = 0.5;
    }

    public override function updateBiomeFx(): Void {
        var var11: Bool;
        var var98: CdInst;
        var z: Float;
        var var54: Bool;
        var var251: CdInst;
        var i: Int;
        var levelViewport2: Viewport;
        var wid2: Int;
        var var276: Float;
        var levelViewport3: Viewport;
        var realX2: Float;
        var wid3: Int;
        var wid4: Float;
        var var289: Float;
        var x: Float;
        var levelScroller: LightedLayers;
        var reflectFarY2: Float;
        var var293: Float;
        var levelScroller2: LightedLayers;
        var reflectNearY2: Float;
        var var298: Float;
        var var301: Float;
        var y: Float;
        var levelViewport4: Viewport;
        var x2: Float;
        var var305: Float;
        var var307: Float;
        var wid5: Int;
        var var314: Float;
        var var58: Bool;
        var var332: Bool;
        var var362: CdInst;
        var var61: Bool;
        var var401: Int;
        var var404: Int;
        var var408: Int;
        var levelViewport6: Viewport;
        var wid6: Int;
        var cx: Int;
        var levelScroller3: LightedLayers;
        var reflectFarY3: Float;
        var cy: Int;
        var lmap2: LevelMap;
        var lmap3: LevelMap;
        var var461: Bool;
        var lmap4: LevelMap;
        var var481: Bool;
        super.updateBiomeFx();
        var cd2: Cooldown = this.cd;
        var var75: Float = (0.5 + Math.random() * 0.4) * this.cd.baseFps;
        if (cd2.fastCheck.exists(683671552)) {
            var11 = true;
        } else {
            var var79: Float = Math.ffloor(var75 * 1000.0) / 1000.0;
            var var14: CdInst = cd2._getCdObject(683671552);
            if (var14 == null || var79 >= var14.frames || !false) {
                if (var79 <= 0.0) {
                    if (var14 != null) {
                        cd2.cdList.remove(var14);
                        var14.frames = 0.0;
                        var14.cb = null;
                        cd2.fastCheck.remove(var14.k);
                    }
                } else {
                    cd2.fastCheck.set(683671552, true);
                    if (var14 != null) {
                        var14.frames = var79;
                    } else {
                        cd2.cdList.push(new CdInst(683671552, var79));
                    }
                }
                if (null != null) {
                    if (var79 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var98 = cd2._getCdObject(683671552);
                        if (var98 == null) {
                            throw 'cannot bind onComplete(${683671552}): cooldown ${683671552} isn\'t running';
                        }
                        var98.cb = null;
                    }
                }
            }
            var11 = false;
        }
        if (!var11) {
            var var111: Int = this.swampSeq + 1;
            this.swampSeq = var111;
            if (var111 % 2 == 0) {
                z = 0.3 + Math.random() * 0.2;
            } else {
                z = 0.1 + Math.random() * 0.1;
            }
            var levelFx: Fx = this.level.fx;
            var var26: Null<Float> = cast 24;
            if (var26 == null) {
                var26 = 200.0;
            }
            var viewport2: Viewport = levelFx.viewport;
            var var131: Float = viewport2.realX - viewport2.wid * 0.5 - cast(var26, Float);
            var viewport3: Viewport = levelFx.viewport;
            var var138: Float = viewport3.realX + viewport3.wid * 0.5 + cast(var26, Float);
            var px: Float = var131 + Math.random() * (var138 - var131) + levelFx.viewport.dx * 65.0;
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
        var var218: Float = 0.1 * this.cd.baseFps;
        if (cd3.fastCheck.exists(687865856)) {
            var54 = true;
        } else {
            var var227: Float = Math.ffloor(var218 * 1000.0) / 1000.0;
            var var230: CdInst = cd3._getCdObject(687865856);
            if (var230 == null || var227 >= var230.frames || !false) {
                if (var227 <= 0.0) {
                    if (var230 != null) {
                        cd3.cdList.remove(var230);
                        var230.frames = 0.0;
                        var230.cb = null;
                        cd3.fastCheck.remove(var230.k);
                    }
                } else {
                    cd3.fastCheck.set(687865856, true);
                    if (var230 != null) {
                        var230.frames = var227;
                    } else {
                        cd3.cdList.push(new CdInst(687865856, var227));
                    }
                }
                if (null != null) {
                    if (var227 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var251 = cd3._getCdObject(687865856);
                        if (var251 == null) {
                            throw 'cannot bind onComplete(${687865856}): cooldown ${687865856} isn\'t running';
                        }
                        var251.cb = null;
                    }
                }
            }
            var54 = false;
        }
        if (!var54) {
            i = 0;
            while (i < 10) {
                i++;
                levelViewport2 = this.level.viewport;
                wid2 = levelViewport2.wid;
                var276 = levelViewport2.realX - levelViewport2.wid * 0.5 - 300.0;
                levelViewport3 = this.level.viewport;
                realX2 = levelViewport3.realX;
                wid3 = levelViewport3.wid;
                wid4 = levelViewport3.wid;
                var289 = Math.random() * (realX2 + wid4 * 0.5 + 300.0 - var276);
                x = var276 + var289;
                levelScroller = this.level.scroller;
                reflectFarY2 = levelScroller.reflectFarY;
                var293 = levelScroller.reflectFarY - 24.0;
                levelScroller2 = this.level.scroller;
                reflectNearY2 = levelScroller2.reflectNearY;
                var298 = levelScroller2.reflectNearY - 10.0;
                var301 = Math.random() * (var298 - var293);
                y = var293 + var301;
                levelViewport4 = this.level.viewport;
                x2 = levelViewport4.x;
                var305 = x - levelViewport4.x;
                var307 = (var305 < 0.0 ? -var305 : var305);
                wid5 = levelViewport4.wid;
                if ((levelViewport4.wid >> 1) + 240 >= var307) {
                    var314 = y - levelViewport4.y;
                    var58 = (var314 < 0.0 ? -var314 : var314) <= ((levelViewport4.hei >> 1) + 240 : Float);
                } else {
                    var58 = false;
                }
                if (var58) {
                    this.level.fx.swampInsects(x, y, 0);
                }
            }
        }
        var cd4: Cooldown = this.cd;
        var var328: Float = 0.2 * this.cd.baseFps;
        if (cd4.fastCheck.exists(692060160)) {
            var332 = true;
        } else {
            var var338: Float = Math.ffloor(var328 * 1000.0) / 1000.0;
            var var341: CdInst = cd4._getCdObject(692060160);
            if (var341 == null || var338 >= var341.frames || !false) {
                if (var338 <= 0.0) {
                    if (var341 != null) {
                        cd4.cdList.remove(var341);
                        var341.frames = 0.0;
                        var341.cb = null;
                        cd4.fastCheck.remove(var341.k);
                    }
                } else {
                    cd4.fastCheck.set(692060160, true);
                    if (var341 != null) {
                        var341.frames = var338;
                    } else {
                        cd4.cdList.push(new CdInst(692060160, var338));
                    }
                }
                if (null != null) {
                    if (var338 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var362 = cd4._getCdObject(692060160);
                        if (var362 == null) {
                            throw 'cannot bind onComplete(${692060160}): cooldown ${692060160} isn\'t running';
                        }
                        var362.cb = null;
                    }
                }
            }
            var332 = false;
        }
        if (!var332) {
            var levelViewport5: Viewport = this.level.viewport;
            var61 = this.level.scroller.reflectFarY - 300.0 <= levelViewport5.realY + levelViewport5.hei * 0.5;
        } else {
            var61 = false;
        }
        if (var61) {
            var var397: Float = this.level.viewport.wid / 24.0;
            if (var397 > 0.0) {
                var401 = Std.int(var397 + 0.5);
                var404 = (var401 < var397 ? var401 + 1 : var401);
            } else {
                if (var397 < 0.0) {
                    var408 = Std.int(var397 - 0.5);
                    var404 = (var408 < var397 ? var408 + 1 : var408);
                } else {
                    var404 = 0;
                }
            }
            for (i in 0...var404) {
                levelViewport6 = this.level.viewport;
                wid6 = levelViewport6.wid;
                cx = Std.int((levelViewport6.realX - levelViewport6.wid * 0.5) / 24.0) + i;
                levelScroller3 = this.level.scroller;
                reflectFarY3 = levelScroller3.reflectFarY;
                cy = Std.int(levelScroller3.reflectFarY / 24.0) - 1;
                lmap2 = this.lmap;
                if (!(cx < 0 || cx >= lmap2.wid || cy < 0 || cy >= lmap2.hei || lmap2.collisions[cx + cy * lmap2.wid] & 225 == 1)) {
                    lmap3 = this.lmap;
                    var461 = !(cx - 1 < 0 || cx - 1 >= lmap3.wid || cy < 0 || cy >= lmap3.hei || lmap3.collisions[cx - 1 + cy * lmap3.wid] & 225 == 1);
                } else {
                    var461 = false;
                }
                if (var461) {
                    lmap4 = this.lmap;
                    var481 = !(cx + 1 < 0 || cx + 1 >= lmap4.wid || cy < 0 || cy >= lmap4.hei || lmap4.collisions[cx + 1 + cy * lmap4.wid] & 225 == 1);
                } else {
                    var481 = false;
                }
                if (var481) {
                    this.level.fx.dispSwamp((cx + 0.5) * 24.0, cy * 24, this.sbDisplaceFx);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbPollenFx2: HSpriteBatch = this.sbPollenFx;
        if (sbPollenFx2 != null && sbPollenFx2.parent != null) {
            sbPollenFx2.parent.removeChild(sbPollenFx2);
        }
        var sbWaterFx2: HSpriteBatch = this.sbWaterFx;
        if (sbWaterFx2 != null && sbWaterFx2.parent != null) {
            sbWaterFx2.parent.removeChild(sbWaterFx2);
        }
        var sbDisplaceFx2: HSpriteBatch = this.sbDisplaceFx;
        if (sbDisplaceFx2 != null && sbDisplaceFx2.parent != null) {
            sbDisplaceFx2.parent.removeChild(sbDisplaceFx2);
        }
        var mTickVfxTop2: HSpriteBatch = this.mTickVfxTop;
        if (mTickVfxTop2 != null && mTickVfxTop2.parent != null) {
            mTickVfxTop2.parent.removeChild(mTickVfxTop2);
        }
        var mTickVfxNormal2: HSpriteBatch = this.mTickVfxNormal;
        if (mTickVfxNormal2 != null && mTickVfxNormal2.parent != null) {
            mTickVfxNormal2.parent.removeChild(mTickVfxNormal2);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.FxMamaTick);
    }

    public function renderBackground(): Void {
        var rectWid: Int;
        var rectHei: Int;
        var mapSeed: Int;
        var var65: Float;
        var var32: Float;
        var perlin2: Float;
        var p: Float;
        var px: Int;
        var py: Int;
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
            rectWid = rect.wid;
            for (x in 0...rectWid) {
                rectHei = rect.hei;
                for (y in 0...rectHei) {
                    mapSeed = this.level.map.seed;
                    var65 = x * scale;
                    var32 = y;
                    var32 *= scale;
                    perlin2 = perlin.perlin(mapSeed, var65, var32, 4);
                    p = (perlin2 + 1.0) * 0.5;
                    if (p < threshold) {
                        px = (rect.x + x) * 24;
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
        var var29: Float;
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
                var29 = rmap.data[i];
                if (var29 >= th) {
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
        var var10: String = "";
        var var101: String;
        var group: String;
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            var10 = "Cannot access tile when there is multiple pages";
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(levelSlib.pages[0], null);
        hSpriteBatch.hasRotationScale = true;
        var levelScroller: LightedLayers = this.level.scroller;
        var var39: Int = Type.enumIndex(type);
        switch (var39) {
            case 0:
                var39 = Const.DP_FOREGROUND;
            case 1:
                var39 = Const.DP_FOREGROUND;
            case 2:
                var39 = Const.DP_BACKGROUND;
        }
        levelScroller.addChildAt(hSpriteBatch, var39);
        var i: Int = 0;
        while (i < count) {
            i++;
            switch (type) {
                case Big:
                    group = "insectBig";
                    var101 = group;
                case Medium:
                    group = "insectMedium";
                    var101 = group;
                case Small:
                    group = "insectSmall";
                    var101 = group;
                default:
                    var101 = var10;
            }
            var levelSlib2: SpriteLib = this.level.slib;
            if (hSpriteBatch.tile.isDisposed() && levelSlib2.pages.length == 1) {
                hSpriteBatch.tile.setTexture(levelSlib2.pages[0].innerTex);
            }
            var hbe: HSpriteBE = new HSpriteBE(hSpriteBatch, levelSlib2, var101, 0);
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
            var var68: AnimManager = hbe._animManager;
            var play2: AnimManager = hbe._animManager.play(var101, null, null);
            play2.loop(null);
            if (hbe._animManager == null) {
                hbe._animManager = new AnimManager(hbe);
                if (hbe.batch != null) {
                    hbe.batch.hasUpdate = true;
                }
                if (hbe.onAnimManAlloc != null) {
                    hbe.onAnimManAlloc(hbe._animManager);
                }
            }
            var var81: AnimManager = hbe._animManager;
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
        var var6: Float = 0.0;
        var var45: Float;
        var var19: Int = 2 * Std.random(2) - 1;
        var var20: Int = Type.enumIndex(insect.type);
        switch (var20) {
            case 0:
                var6 = 6.6 + Math.random() * 0.6000000000000005;
            case 1:
                var6 = 4.8 + Math.random() * 0.7000000000000002;
            case 2:
                var6 = 2.9 + Math.random() * 0.3999999999999999;
        }
        insect.dx = var19 * var6;
        insect.dy = 0.0;
        var insectHbe: HSpriteBE = insect.hbe;
        if (insect.dx > 0.0) {
            var levelViewport: Viewport = this.level.viewport;
            var45 = levelViewport.realX - levelViewport.wid * 0.5 - 50.0;
        } else {
            var levelViewport2: Viewport = this.level.viewport;
            var45 = levelViewport2.realX + levelViewport2.wid * 0.5 + 50.0;
        }
        var levelViewport3: Viewport = this.level.viewport;
        var var63: Float = levelViewport3.realY - levelViewport3.hei * 0.5;
        var viewportHei: Int = this.level.viewport.hei;
        var var69: Float = 0.2 + Math.random() * 0.39999999999999997;
        insectHbe.x = var45;
        insectHbe.y = var63 + viewportHei * var69;
        insect.hbe.scaleX = (insect.dx > 0.0 ? -1.0 : 1.0);
    }

    public static function __anon_33376(p: ParallaxGroup, __cx1: Array<Dynamic>, __cx2: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, __cx3: SwampHeart, tiles: Float, inf: Float, this_: Int): Void {
        var var62: String;
        var var63: SwampHeart;
        var levelSlib2: SpriteLib;
        var var68: Array<h2d.Tile>;
        var var29: LibGroup;
        var xOffset: Float;
        var vTiles: Array<h2d.Tile> = cast __cx1;
        var props2: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; } = __cx2.props;
        if (props2.vFillAngle != null) {
            var var10: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(1);
            var levelSlib: SpriteLib = __cx3.level.slib;
            var var50: SwampHeart = __cx3;
            var10[0] = levelSlib.getTile(var50.parallaxVFillName, this_, 0.0, 1.0, null);
            vTiles = cast hl.types.ArrayObj.alloc(var10);
        } else {
            if (__cx3.parallaxVFillName != null) {
                var62 = '${__cx3.parallaxVFillName}_${this_}_Top';
                var63 = __cx3;
                levelSlib2 = __cx3.level.slib;
                var68 = ([] : Array<h2d.Tile>);
                if (var62 == null) {
                    var29 = levelSlib2.currentGroup;
                } else {
                    var29 = levelSlib2.groups.get(var62);
                }
                for (var33 in var29.anim) {
                    var68.push(var63.level.slib.getTile(var62, var33, 0.0, 1.0, null));
                }
                vTiles = cast var68;
            }
        }
        var props3: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; } = __cx2.props;
        if (props3.vFillAngle != null) {
            xOffset = -__cx1[this_].height * Math.tan(cast(__cx2.props.vFillAngle, Float) * 0.01745329238);
        } else {
            xOffset = 0.0;
        }
        p.vfill(vTiles, tiles, inf - __cx1[this_].height, p.bounds.yMin, null, __cx3.rng.random, null, xOffset);
    }
}
