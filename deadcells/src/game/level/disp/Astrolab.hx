// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.RandDeck;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.SizedTileDecks.SizedTileDeck;
import libs.heaps.SizedTileDecks.SizedTileDecks;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.tilemap.Compare;
import libs.tilemap.Corner;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import light.Scatterer;
import shader.GlowKey;
import shader.NormalMap;

class Astrolab extends BiomeDisp {
    public var torchPoints: Array<h2d.col.Point>;
    public var clouds: Array<ParallaxElement>;
    public var sprites: Array<HSprite>;
    public var bgPool: ParticlePool;
    public var bgParticles: HSpriteBatch;
    public var groupBackStructures: StaticGeometryGroup;
    public var shelfDeck: RandDeck;
    public var starAccu: Float;

    public function new(p: pr.Level, map: LevelMap) {
        this.starAccu = 0.0;
        super(p, map, (cast Data.level.byId.get("Astrolab") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<{ var gates: Int; var level: String; }>; var parallax: Array<DynElem>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        Assets.loadAtlas(DynamicLoadAtlas.FxLibrarian);
        this.floorStampOffset = 5;
        this.bigFrontCornerMinHei = 4;
        this.torchPoints = ([] : Array<h2d.col.Point>);
        this.clouds = ([] : Array<ParallaxElement>);
        this.groupBackStructures = new StaticGeometryGroup([this.level.slib], null);
        this.groupBackStructures.setBlendMode(h2d.BlendMode.None);
        super.applyGroupLayerConf(this.groupBackStructures, "MainBackWalls");
        var glowAnimationMask: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        var var87: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var87[0] = cast { inner: 54015, outer: 1282546, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
        var colorsData1: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var87);
        var backWallsGlowShader: GlowKey = new GlowKey(colorsData1);
        this.groupBackWalls.addShader(backWallsGlowShader);
        var var96: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var96[0] = cast { inner: 65412, outer: 1816985 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var96);
        var backStructuresGlowShader: GlowKey = new GlowKey(colorsData);
        this.groupBackStructures.addShader(backStructuresGlowShader);
        super.addGroupToScroller(this.groupBackStructures, Const.DP_ROOM_WALLS_BG);
        var var107: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var107[0] = cast { inner: 65412, outer: 1816985, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
        colorsData = cast hl.types.ArrayObj.alloc(var107);
        var posterGlowShader: GlowKey = new GlowKey(colorsData);
        this.groupBackWallProps.addShader(posterGlowShader);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.bgPool = new ParticlePool(assetsFx2.pages[0], 256, 60);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.bgParticles = new HSpriteBatch(assetsFx.pages[0], null);
        this.bgParticles.blendMode = h2d.BlendMode.Add;
        this.bgParticles.hasRotationScale = true;
        this.shelfDeck = new RandDeck(this.rng.random);
        var groups: haxe.ds.StringMap<Dynamic> = this.level.slib.groups;
        var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (k.hasNext()) {
            var k1: String;
            k1 = k.next();
            var frames: Array<Dynamic> = (groups.get(k1) : LibGroup).frames;
            if (k1 == "shelf") {
                var framesLength: Int = frames.length;
                for (i in 0...framesLength) {
                    if (frames[i] != null) {
                        this.shelfDeck.push(this.level.slib.getTile(k1, i, 0.5, 1.0, null));
                    }
                }
            }
            if (k1 == "whatnot") {
                var framesLength2: Int = frames.length;
                for (i in 0...framesLength2) {
                    if (frames[i] != null) {
                        this.shelfDeck.push(this.level.slib.getTile(k1, i, 0.5, 2.0, null));
                    }
                }
            }
        }
        this.shelfDeck.shuffle();
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxLibrarian);
        this.groupBackStructures.dispose();
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
    }

    public override function decorateRoom(r: Room): Void {
        var mcx: Int;
        var mcy: Int;
        var mCustomId: String;
        var t: h2d.Tile;
        var var35: Null<Float>;
        var var36: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            mcx = r.x + m.cx;
            mcy = r.y + m.cy;
            mCustomId = m.customId;
            switch (mCustomId) {
                case "alcoveBig":
                    t = this.level.slib.getTile("alcoveBig", 0, (null : libs.heaps.slib.TileFlipMode));
                    super.addPixelTile(this.groupBackWallProps, t, mcx * 24, mcy * 24, 262144, null, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var var35: Int;
        var decoGrid2: Array<Int>;
        var var38: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var var11: DecoFlag = DecoFlag.BgWallHole;
        var var12: Int = xmin + 1;
        var var28: Int = ymin + 1;
        var var30: Int = xmax - xmin - 2;
        var var32: Int = ymax - ymin - 1;
        for (var33 in 0...var32) {
            for (var20 in 0...var30) {
                var35 = var12 + var20 + (var28 + var33) * arg0Lmap.wid;
                decoGrid2 = arg0Lmap.decoGrid;
                var38 = 1 << Type.enumIndex(var11);
                decoGrid2[var35] = decoGrid2[var35] | var38;
            }
        }
    }, null, null);
                case "astrolabEntrance":
                    t = this.level.slib.getTile("alcovesmall", 3, (null : libs.heaps.slib.TileFlipMode));
                    super.addPixelTile(this.groupBackWallProps, t, mcx * 24, mcy * 24, 262144, null, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var var27: Int;
        var decoGrid2: Array<Int>;
        var var30: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var var11: DecoFlag = DecoFlag.BgWallHole;
        var var12: Int = xmax - xmin;
        var var14: Int = ymax - ymin;
        for (var15 in 0...var14) {
            for (var18 in 0...var12) {
                var27 = xmin + var18 + (ymin + var15) * arg0Lmap.wid;
                decoGrid2 = arg0Lmap.decoGrid;
                var30 = 1 << Type.enumIndex(var11);
                decoGrid2[var27] = decoGrid2[var27] | var30;
            }
        }
    }, null, null);
                case "bridgeArch":
                    var35 = 0.0;
                    var36 = 1.0;
                    if (var36 == null) {
                        var36 = 0.0;
                    }
                    if (var35 == null) {
                        var35 = 0.0;
                    }
                    e = new HSprite(this.level.slib, "bridgeArch", 0, null);
                    if (null != null) {
                        null.addChild(e);
                    }
                    ePivot = e.pivot;
                    ePivot.centerFactorX = cast(var35, Float);
                    ePivot.centerFactorY = cast(var36, Float);
                    ePivot.usingFactor = true;
                    ePivot.isUndefined = false;
                    if (null != null) {
                        e.smooth = null;
                    }
                    e.blendMode = h2d.BlendMode.None;
                    e.posChanged = true;
                    e.x = mcx * 24;
                    e.posChanged = true;
                    e.y = (mcy + 1) * 24;
                    this.level.scroller.addChildAt(e, Const.DP_ROOM_WALLS_BG);
                    this.sprites.push(e);
                    e.posChanged = true;
                    e.scaleX = m.dir;
                    (cast e.getShader(NormalMap) : NormalMap).scale__.x = e.scaleX;
                default:
                    continue;
            }
        }
        this.fxTorch = "fxTorchYellow";
    }

    public override function canStampOn(df: Int): Bool {
        return super.canStampOn(df) && df & 2 == 0;
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var ncolSelector: Selector = new Selector(8, 154, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        for (r in rects) {
            var onGround: Bool;
            onGround = true;
            var var65: Int;
            var65 = r.x + r.wid;
            var cx: Int;
            for (cx in r.x...var65) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var67: Int;
                var67 = r.y + r.hei;
                var var74: Int = (cx >= 0 && cx < lmap2.wid && var67 >= 0 && var67 < lmap2.hei ? lmap2.decoGrid[cx + var67 * lmap2.wid] : 0);
                if (var74 & 64 == 0) {
                    onGround = false;
                    break;
                }
            }
            var nwindows: Int;
            var windowWid: Int;
            var cy: Int;
            var t: h2d.Tile;
            var left: Bool;
            if (onGround && r.wid >= 8 && r.hei >= 9) {
                nwindows = Math.floor(r.wid / 8.0);
                windowWid = Math.floor(r.wid / nwindows);
                for (i in 0...nwindows) {
                    cx = r.x + windowWid * i + (windowWid >> 1) - 4;
                    cy = r.y + r.hei - 1;
                    t = super.addTile(this.groupBackWallProps, "alcoveBig", cx, cy, 0.0, 1.0, 0.0, 1.0, 262144, 2359312, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var var35: Int;
        var decoGrid2: Array<Int>;
        var var38: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var var11: DecoFlag = DecoFlag.BgWallHole;
        var var12: Int = xmin + 1;
        var var28: Int = ymin + 1;
        var var30: Int = xmax - xmin - 2;
        var var32: Int = ymax - ymin - 1;
        for (var33 in 0...var32) {
            for (var20 in 0...var30) {
                var35 = var12 + var20 + (var28 + var33) * arg0Lmap.wid;
                decoGrid2 = arg0Lmap.decoGrid;
                var38 = 1 << Type.enumIndex(var11);
                var varrmw0: Int;
                varrmw0 = decoGrid2[var35];
                decoGrid2[var35] = varrmw0 | var38;
            }
        }
    }, null, null, null);
                    var var47: Bool;
                    if (t != null) {
                        var rng2: Rand;
                        rng2 = this.rng;
                        var var112: Float;
                        var112 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var112;
                        var47 = ((Std.int(var112) & 1073741823) : Int) % 100 < 66;
                    } else {
                        var47 = false;
                    }
                    if (var47) {
                        var rng3: Rand;
                        rng3 = this.rng;
                        var var123: Float;
                        var123 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var123;
                        left = ((Std.int(var123) & 1073741823) : Int) % 100 < 50;
                        t = super.addTile(this.groupBackWallProps, "telescope" + (left ? "Left" : ""), cx + (left ? 2 : 7), cy, 0.5, 1.0, 0.5, 1.0, 524288, 16384, null, null, null, null);
                    }
                }
            } else {
                if (onGround && r.wid >= 12 && r.hei >= 5) {
                    nwindows = Math.floor(r.wid / 12.0);
                    windowWid = Math.floor(r.wid / nwindows);
                    for (i in 0...nwindows) {
                        cx = r.x + windowWid * i + (windowWid >> 1) - 5;
                        cy = r.y + r.hei - 1;
                        t = super.addTile(this.groupBackWallProps, "alcoveMedium", cx, cy, 0.0, 1.0, 0.0, 1.0, 262144, 2359296, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var var31: Int;
        var decoGrid2: Array<Int>;
        var var34: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var var11: DecoFlag = DecoFlag.BgWallHole;
        var var12: Int = xmin + 1;
        var var28: Int = xmax - xmin - 2;
        var var15: Int = ymax - ymin;
        for (var16 in 0...var15) {
            for (var19 in 0...var28) {
                var31 = var12 + var19 + (ymin + var16) * arg0Lmap.wid;
                decoGrid2 = arg0Lmap.decoGrid;
                var34 = 1 << Type.enumIndex(var11);
                var varrmw0: Int;
                varrmw0 = decoGrid2[var31];
                decoGrid2[var31] = varrmw0 | var34;
            }
        }
    }, null, null, null);
                        var var207: Bool;
                        if (t != null) {
                            var rng4: Rand;
                            rng4 = this.rng;
                            var var200: Float;
                            var200 = (rng4.seed * 16807.0) % 2147483647.0;
                            rng4.seed = var200;
                            var207 = ((Std.int(var200) & 1073741823) : Int) % 100 < 66;
                        } else {
                            var207 = false;
                        }
                        if (var207) {
                            var rng5: Rand;
                            rng5 = this.rng;
                            var var213: Float;
                            var213 = (rng5.seed * 16807.0) % 2147483647.0;
                            rng5.seed = var213;
                            left = ((Std.int(var213) & 1073741823) : Int) % 100 < 50;
                            t = super.addTile(this.groupBackWallProps, "telescope" + (left ? "Left" : ""), cx + (left ? 2 : 7), cy, 0.5, 1.0, 0.5, 1.0, 524288, 16384, null, null, null, null);
                        }
                    }
                } else {
                    if (r.wid >= 5 && r.hei >= 6) {
                        nwindows = Math.floor(r.hei / 6.0);
                        var windowHei: Int;
                        windowHei = Math.floor(r.hei / nwindows);
                        for (i in 0...nwindows) {
                            cx = r.x + (r.wid - 5 >> 1);
                            cy = r.y + 1 + i * windowHei;
                            super.addTile(this.groupBackWallProps, "alcovesmall", cx, cy, 0.0, 0.0, 0.0, 0.0, 262144, 2359296, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var var27: Int;
        var decoGrid2: Array<Int>;
        var var30: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var var11: DecoFlag = DecoFlag.BgWallHole;
        var var12: Int = xmax - xmin;
        var var14: Int = ymax - ymin;
        for (var15 in 0...var14) {
            for (var18 in 0...var12) {
                var27 = xmin + var18 + (ymin + var15) * arg0Lmap.wid;
                decoGrid2 = arg0Lmap.decoGrid;
                var30 = 1 << Type.enumIndex(var11);
                var varrmw0: Int;
                varrmw0 = decoGrid2[var27];
                decoGrid2[var27] = varrmw0 | var30;
            }
        }
    }, null, null, null);
                        }
                    }
                }
            }
        }
        if (this.lmap.id == "Astrolab") {
            var topDecks: Array<SizedTileDeck> = SizedTileDecks.fromGroup(this.level.slib, "concaveTop", 0.0, 0.0, this.rng.random);
            var botDecks: Array<SizedTileDeck> = SizedTileDecks.fromGroup(this.level.slib, "flyingButress", 0.0, 1.0, this.rng.random);
            var innerSel: Selector = new Selector(0, 72, Compare.Equal, 64, null);
            var outerSel: Selector = new Selector(64, 64, Compare.Equal, 0, null);
            var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
            for (c in corners) {
                var flip: Bool;
                flip = false;
                var t1: { var hei: Int; var tile: h2d.Tile; var wid: Int; };
                t1 = null;
                var var321: Int;
                var321 = Type.enumIndex(c.type);
                switch (var321) {
                    case 0:
                        t1 = (topDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
                    case 1:
                        t1 = (topDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
                        flip = true;
                    case 2:
                        t1 = (botDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
                        flip = true;
                    case 3:
                        t1 = (botDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
                }
                if (t1 == null) {
                    continue;
                }
                var t1Tile: h2d.Tile;
                t1Tile = t1.tile;
                var t2: h2d.Tile;
                t2 = t1.tile.clone();
                if (flip) {
                    t2.flipX();
                }
                var abortFlags: Int;
                abortFlags = 64;
                super.addPixelTile(this.groupBackStructures, t2, c.x * 24, c.y * 24, null, abortFlags, null, null, null, null);
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0 || z.gFlags & 8 == 0 || z.flags & 2097152 != 0) {
            return;
        }
        if (z.hasGround && z.flags & 16 == 0) {
            if (z.xmax - z.xmin >= 10 && z.ymax - z.ymin >= 5) {
                this.addBigShelves(z);
            } else {
                if (z.xmax - z.xmin >= 5 && z.ymax - z.ymin >= 5 && z.flags & 2048 == 0) {
                    this.addMedShelf(z);
                } else {
                    if (z.xmax - z.xmin >= 4 && z.ymax - z.ymin >= 5) {
                        this.addBigPoster(z);
                    } else {
                        if (z.xmax - z.xmin >= 3 && z.ymax - z.ymin >= 5) {
                            var rng2: Rand;
                            rng2 = this.rng;
                            var var61: Float;
                            var61 = (rng2.seed * 16807.0) % 2147483647.0;
                            rng2.seed = var61;
                            if (((Std.int(var61) & 1073741823) : Int) % 100 > 50) {
                                this.addMedPoster(z);
                            } else {
                                this.addSmallShelf(z);
                            }
                        } else {
                            if (z.xmax - z.xmin >= 2 && z.ymax - z.ymin >= 5) {
                                this.addDecoTorch(z);
                            }
                        }
                    }
                }
            }
        } else {
            if (z.hasCeiling && z.xmax - z.xmin >= 2 && z.ymax - z.ymin >= 4) {
                this.addCandlePendulum(z);
            }
        }
    }

    public override function renderStructures(): Void {
        super.renderStructures();
        if (this.lmap.id == "Astrolab" || this.lmap.id == "Observatory") {
            var var6: hl.NativeArray<{ var angleSize: Int; var tileName: String; }> = new hl.NativeArray<{ var angleSize: Int; var tileName: String; }>(3);
            var6[0] = cast { tileName: "convexTop_big", angleSize: 8 };
            var6[1] = cast { tileName: "convexTop_medium", angleSize: 5 };
            var6[2] = cast { tileName: "convexTop_small", angleSize: 2 };
            var topCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = cast hl.types.ArrayObj.alloc(var6);
            var var95: hl.NativeArray<{ var angleSize: Int; var tileName: String; }> = new hl.NativeArray<{ var angleSize: Int; var tileName: String; }>(2);
            var95[0] = cast { tileName: "convexBot_medium", angleSize: 5 };
            var95[1] = cast { tileName: "convexBot_small", angleSize: 2 };
            var botCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = cast hl.types.ArrayObj.alloc(var95);
            var innerSel: Selector = new Selector(64, 192, Compare.Equal, 0, null);
            var outerSel: Selector = new Selector(0, 72, Compare.Equal, 0, null);
            var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
            for (c in corners) {
                var hdir: Int;
                hdir = 0;
                var vdir: Int;
                vdir = 0;
                var var25: Int;
                var25 = Type.enumIndex(c.type);
                switch (var25) {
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
                        var t: h2d.Tile;
                        t = this.level.slib.getTileRandom(ct.tileName, 0.0, (vdir > 0 ? 1.0 : 0.0), this.rng.random, null);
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
                            t.flipX();
                        }
                        var px: Int;
                        px = (c.x + dx) * 24;
                        var py: Int;
                        py = (c.y + dy) * 24;
                        var xmin: Int;
                        xmin = Math.floor((px + t.dx) / 24.0);
                        var ymin: Int;
                        ymin = Math.floor((py + t.dy) / 24.0);
                        var xmax: Int;
                        xmax = Math.ceil((px + t.dx + t.width) / 24.0);
                        var ymax: Int;
                        ymax = Math.ceil((py + t.dy + t.height) / 24.0);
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
                                var var177: Int;
                                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                                    var177 = lmap3.decoGrid[cx + cy * lmap3.wid];
                                } else {
                                    var177 = 0;
                                }
                                var var70: Bool;
                                if (var177 & 64 == 0) {
                                    var lmap2: LevelMap;
                                    lmap2 = this.lmap;
                                    var var192: Int;
                                    if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                                        var192 = lmap2.decoGrid[cx + cy * lmap2.wid];
                                    } else {
                                        var192 = 0;
                                    }
                                    var70 = var192 & 2 != 0;
                                } else {
                                    var70 = true;
                                }
                                var var72: Bool;
                                if (!var70) {
                                    if (ct.tileName == "convexTop_small") {
                                        var lmap4: LevelMap;
                                        lmap4 = this.lmap;
                                        var var210: Int;
                                        if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                                            var210 = lmap4.decoGrid[cx + cy * lmap4.wid];
                                        } else {
                                            var210 = 0;
                                        }
                                        var72 = var210 & 536870912 != 0;
                                    } else {
                                        var72 = false;
                                    }
                                } else {
                                    var72 = true;
                                }
                                if (var72) {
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
                                if (cx >= xminIgnore && cx < xmaxIgnore && cy >= yminIgnore && cy < ymaxIgnore) {
                                    continue;
                                }
                                var lmap5: LevelMap;
                                lmap5 = this.lmap;
                                var wid2: Int;
                                wid2 = lmap5.wid;
                                var var225: Int;
                                var225 = cx + cy * lmap5.wid;
                                var decoGrid2: Array<Int>;
                                decoGrid2 = lmap5.decoGrid;
                                var varrmw0: Int;
                                varrmw0 = decoGrid2[var225];
                                decoGrid2[var225] = varrmw0 | 2;
                            }
                        }
                        super.addPixelTile(this.groupBackStructures, t, px, py + (vdir > 0 ? 2 : 0), null, null, null, null, null, null);
                        break;
                    }
                }
            }
        }
    }

    public function addBigShelves(z: DecoZone): Void {
        var n: Int = Std.int((z.xmax - z.xmin) / 6.0);
        if (n == 0) {
            return;
        }
        var dx: Int = this.level.slib.getTile("shelf", 0, 0.5, 1.0, null).width;
        var margin: Float = ((z.xmax - z.xmin) * 24 - n * dx) / (n + 1);
        var py: Int = z.ymax * 24;
        var ly: Int = py - 72;
        for (i in 0...n) {
            var tile: h2d.Tile;
            tile = this.shelfDeck.pop();
            var px: Int;
            px = Std.int(z.xmin * 24 + (margin + dx) * (i + 1) - (dx >> 1));
            super.addPixelTile(this.groupBackWallProps, tile, px, py, 786432, null, null, null, null, null);
            var lx: Int;
            if (i < n - 1) {
                lx = px + (Std.int(dx + margin) >> 1);
                super.addTorch(lx, ly, this.level.slib.getTileRandom("torchBack", 0.5, 0.33, this.rng.random, null), false);
            }
            if (n == 1) {
                var var106: Int;
                var106 = Std.int(((z.xmax - z.xmin) * 24 - dx) * 0.25 + dx * 0.45);
                var rng2: Rand;
                rng2 = this.rng;
                var var112: Float;
                var112 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var112;
                lx = px + var106 * (((Std.int(var112) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                super.addTorch(lx, ly, this.level.slib.getTileRandom("torchBack", 0.5, 0.33, this.rng.random, null));
            }
        }
    }

    public function addMedShelf(z: DecoZone): Void {
        var tile: h2d.Tile = this.level.slib.getTileRandom("shelfMedium", 0.5, 1.0, this.rng.random, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        super.addPixelTile(this.groupBackWallProps, tile, px, py, 786432, null, null, null, null, null);
        var var56: Int = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
        var rng2: Rand = this.rng;
        var var62: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var62;
        var lx: Float = px + var56 * (((Std.int(var62) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
        var ly: Int = py - 72;
        super.addTorch(lx, ly, this.level.slib.getTileRandom("torchBack", 0.5, 0.33, this.rng.random, null));
    }

    public function addSmallShelf(z: DecoZone): Void {
        var tile: h2d.Tile = this.level.slib.getTileRandom("shelfSmall", 0.5, 1.0, this.rng.random, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        super.addPixelTile(this.groupBackWallProps, tile, px, py, 786432, null, null, null, null, null);
    }

    public function addBigPoster(z: DecoZone): Void {
        var tile: h2d.Tile = this.level.slib.getTileRandom("posterBig", 0.5, 0.5, this.rng.random, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Float = (z.ymax + z.ymin) * 0.5 * 24.0;
        super.addPixelTile(this.groupBackWallProps, tile, px, py, 262144, null, null, null, null, null);
    }

    public function addMedPoster(z: DecoZone): Void {
        var tile: h2d.Tile = this.level.slib.getTileRandom("posterMedium", 0.5, 0.5, this.rng.random, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Float = (z.ymax + z.ymin) * 0.5 * 24.0;
        super.addPixelTile(this.groupBackWallProps, tile, px, py, 262144, null, null, null, null, null);
    }

    public function addDecoTorch(z: DecoZone): Void {
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = (z.ymax - 3) * 24;
        var p: h2d.col.Point = new h2d.col.Point(px, py);
        for (op in this.torchPoints) {
            var var36: Float;
            var36 = op.x - p.x;
            var var38: Float;
            var38 = op.y - p.y;
            if (Math.sqrt(var36 * var36 + var38 * var38) < 192.0) {
                return;
            }
        }
        this.torchPoints.push(p);
        super.addTorch(px, py, this.level.slib.getTileRandom("torchBack", 0.5, 0.33, this.rng.random, null));
    }

    public function addCandlePendulum(z: DecoZone): Void {
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Float = (z.ymax + z.ymin) * 0.5 * 24.0;
        var rng2: Rand = this.rng;
        var var27: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var27;
        (new en.deco.CandlePendulum(this.level, px + (-12.0 + ((Std.int(var27) & 1073741823) : Int) % 10007 / 10007.0 * 24.0), py)).init();
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        var scrollY: Float = 0.02;
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.02, 0.02);
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("skyGradient", 0, cast 0, cast 0, null), p);
        var var22: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        sky.posChanged = true;
        sky.scaleX = ((pBounds.xMax - pBounds.xMin - var22) * p.scrollX + var22) / sky.tile.width;
        var22 = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        sky.posChanged = true;
        sky.scaleY = ((pBounds2.yMax - pBounds2.yMin - var22) * p.scrollY + var22) / sky.tile.height;
        sky.blendMode = h2d.BlendMode.None;
        var sx: Float = 0.03;
        var sy: Float = 0.03;
        p = super.createParallax(Const.DP_BACKGROUND, sx, sy);
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.5;
        p.posChanged = true;
        p.y = (lmapBounds.yMax - lmapBounds.yMin) * 0.5;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(atlas.pages[0], p);
        hSpriteBatch.blendMode = h2d.BlendMode.Alpha;
        var var38: Null<Int> = 0;
        var var115: Null<Float> = 0.5;
        var var117: Null<Float> = 0.5;
        if (var117 == null) {
            var117 = 0.0;
        }
        if (var115 == null) {
            var115 = 0.0;
        }
        if (var38 == null) {
            var38 = 0;
        }
        if (hSpriteBatch.tile.isDisposed() && atlas.pages.length == 1) {
            hSpriteBatch.tile.setTexture(atlas.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(hSpriteBatch, atlas, "galaxie", var38);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var115, Float);
        pivot2.centerFactorY = cast(var117, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        var viewport: Viewport = this.level.viewport;
        var viewportWid: Float = viewport.wid;
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var wid: Float = (lmapBounds3.xMax - lmapBounds3.xMin - viewportWid) * sx + viewportWid;
        var viewportHei: Float = viewport.hei;
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        var hei: Float = (lmapBounds4.yMax - lmapBounds4.yMin - viewportHei) * sy + viewportHei;
        var nstars: Int = Std.int(wid * hei / 576.0);
        var i: Int = 0;
        while (i < nstars) {
            i++;
            var var145: Null<Int> = 0;
            var var147: Null<Float> = cast 0;
            var var149: Null<Float> = cast 0;
            if (var149 == null) {
                var149 = 0.0;
            }
            if (var147 == null) {
                var147 = 0.0;
            }
            if (var145 == null) {
                var145 = 0;
            }
            if (hSpriteBatch.tile.isDisposed() && atlas.pages.length == 1) {
                hSpriteBatch.tile.setTexture(atlas.pages[0].innerTex);
            }
            var e: HSpriteBE = new HSpriteBE(hSpriteBatch, atlas, "bg/star", var145);
            var ePivot: SpritePivot = e.pivot;
            ePivot.centerFactorX = cast(var147, Float);
            ePivot.centerFactorY = cast(var149, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            e.updateTile();
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var var176: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var176;
            var var182: Float = ((Std.int(var176) & 1073741823) : Int) % 10007 / 10007.0;
            var var185: Int = Type.enumIndex(Type.typeof(6405550));
            var var229: Int;
            switch (var185) {
                case 1:
                    var var189: Float = 6405550 >>> 16;
                    var var62: Float = var189 + ((14155417 >>> 16) - var189) * var182;
                    var var198: Float = 6405550 >>> 8 & 255;
                    var var64: Float = var198 + ((14155417 >>> 8 & 255) - var198) * var182;
                    var var207: Float = 6405550 & 255;
                    var var66: Float = var207 + ((14155417 & 255) - var207) * var182;
                    var var217: Int = Std.int((var62 > 0.0 ? var62 + 0.5 : (var62 < 0.0 ? var62 - 0.5 : 0.0))) << 16;
                    var var69: Int = Std.int((var64 > 0.0 ? var64 + 0.5 : (var64 < 0.0 ? var64 - 0.5 : 0.0)));
                    var69 = var69 << 8;
                    var var223: Int = var217 | var69;
                    var69 = Std.int((var66 > 0.0 ? var66 + 0.5 : (var66 < 0.0 ? var66 - 0.5 : 0.0)));
                    var229 = var223 | var69;
                case 4:
                    var var71: { var b: Int; var g: Int; var r: Int; } = cast 6405550;
                    var var72: { var b: Int; var g: Int; var r: Int; } = cast 14155417;
                    var var233: Float = (var182 < 0.0 ? 0.0 : (var182 > 1.0 ? 1.0 : var182));
                    var var235: Float = var233;
                    var var244: Int = Std.int(var71.r + (var72.r - var71.r) * var233);
                    var var253: Int = Std.int(var71.g + (var72.g - var71.g) * var233);
                    var229 = cast({ r: var244, g: var253, b: Std.int(var71.b + (var72.b - var71.b) * var233) }, Int);
                default:
                    throw "error";
            }
            var var266: Float = 16777215 >>> 16;
            var var271: Float = ((((var229 >>> 16 : UInt))) - var266) * 1.0;
            var var272: Float = var266 + var271;
            e.r = Std.int((var266 + var271 > 0.0 ? var272 + 0.5 : (var272 < 0.0 ? var272 - 0.5 : 0.0))) / 255.0;
            var var287: Float = 16777215 >>> 8 & 255;
            var var295: Float = var287 + ((((var229 >>> 8 & 255 : UInt))) - var287) * 1.0;
            e.g = Std.int((var295 > 0.0 ? var295 + 0.5 : (var295 < 0.0 ? var295 - 0.5 : 0.0))) / 255.0;
            var var308: Float = 16777215 & 255;
            var var313: Float = (((var229 & 255 : UInt)) - var308) * 1.0;
            var var314: Float = var308 + var313;
            e.b = Std.int((var308 + var313 > 0.0 ? var314 + 0.5 : (var314 < 0.0 ? var314 - 0.5 : 0.0))) / 255.0;
            var rng4: Rand = this.rng;
            var seed3: Float = rng4.seed;
            var var328: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var328;
            var var342: Float = Std.int(((Std.int(var328) & 1073741823) : Int) % 10007 / 10007.0 * wid - wid * 0.5);
            var rng3: Rand = this.rng;
            var seed4: Float = rng3.seed;
            var var347: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var347;
            var var361: Float = Std.int(((Std.int(var347) & 1073741823) : Int) % 10007 / 10007.0 * hei - hei * 0.5);
            e.x = var342;
            e.y = var361;
            var rng5: Rand = this.rng;
            var seed5: Float = rng5.seed;
            var var367: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var367;
            e.a = 0.5 + ((Std.int(var367) & 1073741823) : Int) % 10007 / 10007.0 * 0.5;
        }
        p = super.createParallax(Const.DP_BACKGROUND, 0.04, 0.04);
        var lmapBounds5: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds6: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds5.xMax - lmapBounds5.xMin) * 0.33;
        p.posChanged = true;
        p.y = (lmapBounds6.yMax - lmapBounds6.yMin) * 0.33;
        var scat: Scatterer = new Scatterer(p);
        var sun: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/moon", 0, 0.5, 0.5, null), scat);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        sun.blendMode = h2d.BlendMode.None;
        p = super.createParallax(Const.DP_BACKGROUND, 0.045, 0.045);
        var lmapBounds7: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds8: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds7.xMax - lmapBounds7.xMin) * 0.5;
        p.posChanged = true;
        p.y = (lmapBounds8.yMax - lmapBounds8.yMin) * 0.5;
        p.addChild(this.bgParticles);
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var p1: ParallaxBatch = super.createParallaxBatch(atlas.pages[0], Const.DP_BACKGROUND);
        var nlayers: Int = 12;
        var var32: Float;
        var onSkyCloudAdd: (({ var py: Float; }, Int) -> Void) = function(e, i: Int) {
        var var40: Int;
        var ePy: Float = e.py;
        var arg0Rng: Rand = this.rng;
        var var7: Null<Bool> = true;
        if (var7 == null) {
            var7 = false;
        }
        var var20: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
        arg0Rng.seed = var20;
        var lmapBounds: Float = ((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 * 192.0;
        if (cast(var7, Bool)) {
            var var32: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
            arg0Rng.seed = var32;
            var40 = ((Std.int(var32) & 1073741823) : Int) % 2 * 2 - 1;
        } else {
            var40 = 1;
        }
        e.py = ePy + lmapBounds * var40;
    };
        var dy: Int = 96;
        for (i in 0...nlayers) {
            var var435: Float;
            var435 = -0.3 * (i / (nlayers - 1)) + 0.5;
            var32 = i;
            var32 /= nlayers - 1;
            scrollY = -0.30000000000000004 * var32 + 0.4;
            var l: ParallaxLayer;
            l = p1.createLayer(nlayers - i, var435, scrollY);
            var var445: Array<h2d.Tile>;
            var445 = ([] : Array<h2d.Tile>);
            for (var449 in (atlas.groups.get("cloud") : LibGroup).anim) {
                var445.push(atlas.getTile("bg/" + "cloud", var449, 0.0, 0.5, null));
            }
            var lmapBounds9: h2d.col.Bounds;
            lmapBounds9 = this.lmap.bounds;
            var yMin2: Float;
            yMin2 = lmapBounds9.yMin;
            var var461: Float;
            var461 = lmapBounds9.yMax - lmapBounds9.yMin;
            var var465: Float;
            var465 = dy / scrollY;
            var var470: Null<Float>;
            var470 = 0.7;
            var rngRandom: ((Int) -> Int);
            rngRandom = this.rng.random;
            var var87: ((ParallaxElement, Int) -> Void);
            var87 = onSkyCloudAdd;
            l.hfill(var445, var461 * 0.75 - var465, null, null, var470, rngRandom, var87);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var viewport: Viewport = this.level.viewport;
        this.starAccu += this.tmod;
        while (this.starAccu > 16.0) {
            var px: Float = Math.random() * viewport.wid * 2.5 - viewport.wid * 0.5;
            var py: Float = Math.random() * viewport.hei * 0.25 - viewport.hei * 0.75;
            var pa: Float = Math.PI * 0.75;
            var pspeed: Float = 10.0 + Math.random() * 10.0;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var p: HParticle = this.bgPool.alloc(this.bgParticles, assetsFxTile._whiteLineGrad[Std.random(assetsFxTile._whiteLineGrad.length)], px, py, false, null, null);
            p.moveAng(pa, pspeed);
            p.rotation = p.getMoveAng() - Math.PI;
            p.scaleX = 2.0;
            p.dsX = 10.0;
            p.dsFrict = 0.89;
            p.scaleXMul = 0.85;
            p.set_lifeS(0.4);
            p.a = 0.08;
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.0 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.0;
            p.animYr = 0.5;
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var p2: HParticle = this.bgPool.alloc(this.bgParticles, assetsFxTile2._fxSmallStar[Std.random(assetsFxTile2._fxSmallStar.length)], px, py, false, null, null);
            p2.moveAng(pa, pspeed);
            p2.set_lifeS(0.35);
            var p2T: h2d.Tile = p2.t;
            p2T.dx = -Std.int(0.5 * p2T.width);
            p2T.dy = -Std.int(0.5 * p2T.height);
            p2.animXr = 0.5;
            p2.animYr = 0.5;
            p2.alphaFlicker = 0.8;
            p2.a = 0.1;
            var random2: Float = Math.random();
            var var147: Int = Type.enumIndex(Type.typeof(64767));
            var c: Int;
            switch (var147) {
                case 1:
                    var var150: Float = 64767 >>> 16;
                    var var155: Float = var150 + ((16774656 >>> 16) - var150) * random2;
                    var var160: Float = 64767 >>> 8 & 255;
                    var var37: Float = var160 + ((16774656 >>> 8 & 255) - var160) * random2;
                    var var169: Float = 64767 & 255;
                    var var39: Float = var169 + ((16774656 & 255) - var169) * random2;
                    c = Std.int((var155 > 0.0 ? var155 + 0.5 : (var155 < 0.0 ? var155 - 0.5 : 0.0))) << 16 | Std.int((var37 > 0.0 ? var37 + 0.5 : (var37 < 0.0 ? var37 - 0.5 : 0.0))) << 8 | Std.int((var39 > 0.0 ? var39 + 0.5 : (var39 < 0.0 ? var39 - 0.5 : 0.0)));
                case 4:
                    var var44: { var b: Int; var g: Int; var r: Int; } = cast 64767;
                    var var45: { var b: Int; var g: Int; var r: Int; } = cast 16774656;
                    var var197: Float = (random2 < 0.0 ? 0.0 : (random2 > 1.0 ? 1.0 : random2));
                    var var199: Float = var197;
                    var var208: Int = Std.int(var44.r + (var45.r - var44.r) * var197);
                    var var217: Int = Std.int(var44.g + (var45.g - var44.g) * var197);
                    c = cast({ r: var208, g: var217, b: Std.int(var44.b + (var45.b - var44.b) * var197) }, Int);
                default:
                    throw "error";
            }
            var var231: Float = 16777215 >>> 16;
            var var237: Float = var231 + ((((c >>> 16 : UInt))) - var231) * 1.0;
            p.r = Std.int((var237 > 0.0 ? var237 + 0.5 : (var237 < 0.0 ? var237 - 0.5 : 0.0))) / 255.0;
            var var252: Float = 16777215 >>> 8 & 255;
            var var260: Float = var252 + ((((c >>> 8 & 255 : UInt))) - var252) * 1.0;
            p.g = Std.int((var260 > 0.0 ? var260 + 0.5 : (var260 < 0.0 ? var260 - 0.5 : 0.0))) / 255.0;
            var var273: Float = 16777215 & 255;
            var var279: Float = var273 + (((c & 255 : UInt)) - var273) * 1.0;
            p.b = Std.int((var279 > 0.0 ? var279 + 0.5 : (var279 < 0.0 ? var279 - 0.5 : 0.0))) / 255.0;
            var var292: Float = 16777215 >>> 16;
            var var298: Float = var292 + ((((c >>> 16 : UInt))) - var292) * 1.0;
            p2.r = Std.int((var298 > 0.0 ? var298 + 0.5 : (var298 < 0.0 ? var298 - 0.5 : 0.0))) / 255.0;
            var var313: Float = 16777215 >>> 8 & 255;
            var var321: Float = var313 + ((((c >>> 8 & 255 : UInt))) - var313) * 1.0;
            p2.g = Std.int((var321 > 0.0 ? var321 + 0.5 : (var321 < 0.0 ? var321 - 0.5 : 0.0))) / 255.0;
            var var334: Float = 16777215 & 255;
            var var340: Float = var334 + (((c & 255 : UInt)) - var334) * 1.0;
            p2.b = Std.int((var340 > 0.0 ? var340 + 0.5 : (var340 < 0.0 ? var340 - 0.5 : 0.0))) / 255.0;
            this.starAccu -= 16.0;
        }
        this.bgPool.update(this.tmod * 0.5, null);
    }

    public override function getStampWallThreshold(): Float {
        return 0.6;
    }
}
