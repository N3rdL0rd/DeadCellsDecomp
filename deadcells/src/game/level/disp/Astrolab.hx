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
import libs.heaps.slib.SpriteLib;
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
    public var shelfDeck: RandDeck<h2d.Tile>;
    public var starAccu: Float;

    public function new(p: pr.Level, map: LevelMap) {
        this.starAccu = 0.0;
        super(p, map, (cast Data.level.byId.get("Astrolab") : Rows.LevelRow2).parallax);
        Assets.loadAtlas(DynamicLoadAtlas.FxLibrarian);
        this.floorStampOffset = 5;
        this.bigFrontCornerMinHei = 4;
        this.torchPoints = ([] : Array<h2d.col.Point>);
        this.clouds = ([] : Array<ParallaxElement>);
        this.groupBackStructures = new StaticGeometryGroup([this.level.slib], null);
        this.groupBackStructures.setBlendMode(h2d.BlendMode.None);
        super.applyGroupLayerConf(this.groupBackStructures, "MainBackWalls");
        var glowAnimationMask: h3d.mat.Texture = hxd.Res.rgbCloud.toTexture();
        var colorsData2: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: 54015, outer: (1282546 : Null<Int>), animationTextureMask: glowAnimationMask, animationSpeed: (0.049999999999999996 : Null<Float>), animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) }];
        var backWallsGlowShader: GlowKey = new GlowKey(colorsData2);
        this.groupBackWalls.addShader(backWallsGlowShader);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: 65412, outer: (1816985 : Null<Int>) }];
        var backStructuresGlowShader: GlowKey = new GlowKey(colorsData);
        this.groupBackStructures.addShader(backStructuresGlowShader);
        super.addGroupToScroller(this.groupBackStructures, Const.DP_ROOM_WALLS_BG);
        colorsData = [{ inner: 65412, outer: (1816985 : Null<Int>), animationTextureMask: glowAnimationMask, animationSpeed: (0.049999999999999996 : Null<Float>), animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) }];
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
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (k.hasNext()) {
            var k2: String;
            k2 = k.next();
            var frames: Array<libs.heaps.slib.SpriteLib.FrameData> = (groups.get(k2) : LibGroup).frames;
            if (k2 == "shelf") {
                var framesLength: Int = frames.length;
                for (i in 0...framesLength) {
                    if (frames[i] != null) {
                        this.shelfDeck.push(this.level.slib.getTile(k2, i, 0.5, 1.0, null));
                    }
                }
            }
            if (k2 == "whatnot") {
                var framesLength2: Int = frames.length;
                for (i in 0...framesLength2) {
                    if (frames[i] != null) {
                        this.shelfDeck.push(this.level.slib.getTile(k2, i, 0.5, 2.0, null));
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

    public override function decorateRoom(r: Room): Void { var self: Astrolab = this; super.decorateRoom(r); for (m in r.getMarkersOfType("CustomDeco")) { var mcx: Int = r.x + m.cx; var mcy: Int = r.y + m.cy; switch (m.customId) { case "alcoveBig": { var t: h2d.Tile = this.level.slib.getTile("alcoveBig", 0, (null : libs.heaps.slib.TileFlipMode)); super.addPixelTile(this.groupBackWallProps, t, mcx * 24, mcy * 24, 262144, null, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) { var lmap: LevelMap = this.lmap; var bgWallHole: DecoFlag = DecoFlag.BgWallHole; var nextXmin: Int = xmin + 1; var nextYmin: Int = ymin + 1; var n3: Int = xmax - xmin - 2; var prevDiff: Int = ymax - ymin - 1; for (i in 0...prevDiff) { for (i2 in 0...n3) { var centerFactorX: Int = nextXmin + i2 + (nextYmin + i) * lmap.wid; var decoGrid: Array<Int> = lmap.decoGrid; var n5: Int = 1 << Type.enumIndex(bgWallHole); var varrmw: Int = decoGrid[centerFactorX]; decoGrid[centerFactorX] = varrmw | n5; } } }, null, null); } case "astrolabEntrance": { var t: h2d.Tile = this.level.slib.getTile("alcovesmall", 3, (null : libs.heaps.slib.TileFlipMode)); super.addPixelTile(this.groupBackWallProps, t, mcx * 24, mcy * 24, 262144, null, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) { var lmap: LevelMap = this.lmap; var bgWallHole: DecoFlag = DecoFlag.BgWallHole; var diff: Int = xmax - xmin; var diff2: Int = ymax - ymin; for (i3 in 0...diff2) { for (i4 in 0...diff) { var idx: Int = xmin + i4 + (ymin + i3) * lmap.wid; var decoGrid: Array<Int> = lmap.decoGrid; var n3: Int = 1 << Type.enumIndex(bgWallHole); var varrmw: Int = decoGrid[idx]; decoGrid[idx] = varrmw | n3; } } }, null, null); } case "bridgeArch": { var centerFactorX: Null<Float> = 0.0; var centerFactorY: Null<Float> = 1.0; var ns: Null<Bool> = null; var np: Null<h2d.Object> = null; if (centerFactorY == null) { centerFactorY = 0.0; } if (centerFactorX == null) { centerFactorX = 0.0; } var e: HSprite = new HSprite(self.level.slib, "bridgeArch", 0, null); if (np != null) { np.addChild(e); } var ePivot: SpritePivot = e.pivot; ePivot.centerFactorX = cast(centerFactorX, Float); ePivot.centerFactorY = cast(centerFactorY, Float); ePivot.usingFactor = true; ePivot.isUndefined = false; if (ns != null) { e.smooth = ns; } e.blendMode = h2d.BlendMode.None; e.x = mcx * 24; e.y = (mcy + 1) * 24; self.level.scroller.addChildAt(e, Const.DP_ROOM_WALLS_BG); self.sprites.push(e); e.scaleX = m.dir; (cast e.getShader(NormalMap) : NormalMap).scale.x = e.scaleX; } } } this.fxTorch = "fxTorchYellow"; }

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
            var n: Int;
            n = r.x + r.wid;
            var cx: Int;
            for (cx in r.x...n) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var n2: Int;
                n2 = r.y + r.hei;
                var decoGrid3: Int = (cx >= 0 && cx < lmap.wid && n2 >= 0 && n2 < lmap.hei ? lmap.decoGrid[cx + n2 * lmap.wid] : 0);
                if (decoGrid3 & 64 == 0) {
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
        var idx: Int;
        var decoGrid: Array<Int>;
        var n4: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var bgWallHole: DecoFlag = DecoFlag.BgWallHole;
        var nextXmin: Int = xmin + 1;
        var nextYmin: Int = ymin + 1;
        var n7: Int = xmax - xmin - 2;
        var prevDiff: Int = ymax - ymin - 1;
        for (i2 in 0...prevDiff) {
            for (i3 in 0...n7) {
                idx = nextXmin + i3 + (nextYmin + i2) * arg0Lmap.wid;
                decoGrid = arg0Lmap.decoGrid;
                n4 = 1 << Type.enumIndex(bgWallHole);
                var varrmw: Int;
                varrmw = decoGrid[idx];
                decoGrid[idx] = varrmw | n4;
            }
        }
    }, null, null, null);
                    var rollOk: Bool;
                    if (t != null) {
                        var rng2: Rand;
                        rng2 = this.rng;
                        var seed: Float;
                        seed = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = seed;
                        rollOk = ((Std.int(seed) & 1073741823) : Int) % 100 < 66;
                    } else {
                        rollOk = false;
                    }
                    if (rollOk) {
                        var rng3: Rand;
                        rng3 = this.rng;
                        var seed2: Float;
                        seed2 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = seed2;
                        left = ((Std.int(seed2) & 1073741823) : Int) % 100 < 50;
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
        var idx: Int;
        var decoGrid: Array<Int>;
        var n10: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var bgWallHole: DecoFlag = DecoFlag.BgWallHole;
        var nextXmin: Int = xmin + 1;
        var n6: Int = xmax - xmin - 2;
        var diff: Int = ymax - ymin;
        for (i4 in 0...diff) {
            for (i5 in 0...n6) {
                idx = nextXmin + i5 + (ymin + i4) * arg0Lmap.wid;
                decoGrid = arg0Lmap.decoGrid;
                n10 = 1 << Type.enumIndex(bgWallHole);
                var varrmw: Int;
                varrmw = decoGrid[idx];
                decoGrid[idx] = varrmw | n10;
            }
        }
    }, null, null, null);
                        var rollOk: Bool;
                        if (t != null) {
                            var rng4: Rand;
                            rng4 = this.rng;
                            var seed3: Float;
                            seed3 = (rng4.seed * 16807.0) % 2147483647.0;
                            rng4.seed = seed3;
                            rollOk = ((Std.int(seed3) & 1073741823) : Int) % 100 < 66;
                        } else {
                            rollOk = false;
                        }
                        if (rollOk) {
                            var rng5: Rand;
                            rng5 = this.rng;
                            var seed4: Float;
                            seed4 = (rng5.seed * 16807.0) % 2147483647.0;
                            rng5.seed = seed4;
                            left = ((Std.int(seed4) & 1073741823) : Int) % 100 < 50;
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
        var idx: Int;
        var decoGrid: Array<Int>;
        var n7: Int;
        var arg0Lmap: LevelMap = this.lmap;
        var bgWallHole: DecoFlag = DecoFlag.BgWallHole;
        var diff: Int = xmax - xmin;
        var diff2: Int = ymax - ymin;
        for (i in 0...diff2) {
            for (i6 in 0...diff) {
                idx = xmin + i6 + (ymin + i) * arg0Lmap.wid;
                decoGrid = arg0Lmap.decoGrid;
                n7 = 1 << Type.enumIndex(bgWallHole);
                var varrmw: Int;
                varrmw = decoGrid[idx];
                decoGrid[idx] = varrmw | n7;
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
                var t: { var hei: Int; var tile: h2d.Tile; var wid: Int; };
                t = null;
                var enumIndex: Int;
                enumIndex = Type.enumIndex(c.type);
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
                var t1Tile: h2d.Tile;
                t1Tile = t.tile;
                var t2: h2d.Tile;
                t2 = t.tile.clone();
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
                            var rng: Rand;
                            rng = this.rng;
                            var seed: Float;
                            seed = (rng.seed * 16807.0) % 2147483647.0;
                            rng.seed = seed;
                            if (((Std.int(seed) & 1073741823) : Int) % 100 > 50) {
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
            var topCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = ([{ tileName: "convexTop_big", angleSize: 8 }, { tileName: "convexTop_medium", angleSize: 5 }, { tileName: "convexTop_small", angleSize: 2 }] : Array<{ var angleSize: Int; var tileName: String; }>);
            var botCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = ([{ tileName: "convexBot_medium", angleSize: 5 }, { tileName: "convexBot_small", angleSize: 2 }] : Array<{ var angleSize: Int; var tileName: String; }>);
            var innerSel: Selector = new Selector(64, 192, Compare.Equal, 0, null);
            var outerSel: Selector = new Selector(0, 72, Compare.Equal, 0, null);
            var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
            for (c in corners) {
                var hdir: Int;
                hdir = 0;
                var vdir: Int;
                vdir = 0;
                var enumIndex: Int;
                enumIndex = Type.enumIndex(c.type);
                switch (enumIndex) {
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
                cornerTiles = (vdir > 0 ? topCornerTiles : botCornerTiles);
                for (ct in cornerTiles) {
                    var levelSlib: SpriteLib;
                    levelSlib = this.level.slib;
                    var tileName: String = ct.tileName;
                    var zero: Int = 0;
                    if (tileName != null && zero >= 0 && levelSlib.groups.exists(tileName) && (levelSlib.groups.get(tileName) : LibGroup).frames.length > zero && c.wid >= ct.angleSize && c.hei >= ct.angleSize) {
                        var t: h2d.Tile;
                        t = this.level.slib.getTileRandom(ct.tileName, 0.0, (vdir > 0 ? 1.0 : 0.0), this.rng.random, null);
                        var dx: Int;
                        dx = (hdir > 0 ? -ct.angleSize : ct.angleSize);
                        var dy: Int;
                        dy = (vdir > 0 ? ct.angleSize : -ct.angleSize);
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
                        xminIgnore = (hdir > 0 ? xmin : xmax - ct.angleSize);
                        var xmaxIgnore: Int;
                        xmaxIgnore = (hdir > 0 ? xmin + ct.angleSize : xmax);
                        var yminIgnore: Int;
                        yminIgnore = (vdir > 0 ? ymax - ct.angleSize : ymin);
                        var ymaxIgnore: Int;
                        ymaxIgnore = (vdir > 0 ? ymax : ymin + ct.angleSize);
                        var valid: Bool;
                        valid = true;
                        for (cy in ymin...ymax) {
                            for (cx in xmin...xmax) {
                                if (cx >= xminIgnore && cx < xmaxIgnore && cy >= yminIgnore && cy < ymaxIgnore) {
                                    continue;
                                }
                                var lmap3: LevelMap;
                                lmap3 = this.lmap;
                                var decoGrid3: Int;
                                decoGrid3 = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                                var flag: Bool;
                                if (decoGrid3 & 64 == 0) {
                                    var lmap2: LevelMap;
                                    lmap2 = this.lmap;
                                    var decoGrid4: Int;
                                    decoGrid4 = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                                    flag = decoGrid4 & 2 != 0;
                                } else {
                                    flag = true;
                                }
                                var flag2: Bool;
                                if (!flag) {
                                    if (ct.tileName == "convexTop_small") {
                                        var lmap4: LevelMap;
                                        lmap4 = this.lmap;
                                        var decoGrid5: Int;
                                        decoGrid5 = (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[cx + cy * lmap4.wid] : 0);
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
                                if (cx >= xminIgnore && cx < xmaxIgnore && cy >= yminIgnore && cy < ymaxIgnore) {
                                    continue;
                                }
                                var lmap5: LevelMap;
                                lmap5 = this.lmap;
                                var cellIdx: Int;
                                cellIdx = cx + cy * lmap5.wid;
                                var decoGrid: Array<Int>;
                                decoGrid = lmap5.decoGrid;
                                var varrmw: Int;
                                varrmw = decoGrid[cellIdx];
                                decoGrid[cellIdx] = varrmw | 2;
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
                var n2: Int;
                n2 = Std.int(((z.xmax - z.xmin) * 24 - dx) * 0.25 + dx * 0.45);
                var rng: Rand;
                rng = this.rng;
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                lx = px + n2 * (((Std.int(seed) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                super.addTorch(lx, ly, this.level.slib.getTileRandom("torchBack", 0.5, 0.33, this.rng.random, null));
            }
        }
    }

    public function addMedShelf(z: DecoZone): Void {
        var tile: h2d.Tile = this.level.slib.getTileRandom("shelfMedium", 0.5, 1.0, this.rng.random, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        super.addPixelTile(this.groupBackWallProps, tile, px, py, 786432, null, null, null, null, null);
        var n: Int = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var lx: Float = px + n * (((Std.int(seed) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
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
            var dx: Float;
            dx = op.x - p.x;
            var dy: Float;
            dy = op.y - p.y;
            if (Math.sqrt(dx * dx + dy * dy) < 192.0) {
                return;
            }
        }
        this.torchPoints.push(p);
        super.addTorch(px, py, this.level.slib.getTileRandom("torchBack", 0.5, 0.33, this.rng.random, null));
    }

    public function addCandlePendulum(z: DecoZone): Void {
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Float = (z.ymax + z.ymin) * 0.5 * 24.0;
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        (new en.deco.CandlePendulum(this.level, px + (-12.0 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 24.0), py)).init();
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        {
            var scrollY: Float = 0.02;
            var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.02, 0.02);
            var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("skyGradient", 0, cast 0, cast 0, null), p);
            {
                var vwid: Float = p.vwid;
                var pBounds: h2d.col.Bounds = p.bounds;
                sky.scaleX = ((pBounds.xMax - pBounds.xMin - vwid) * p.scrollX + vwid) / sky.tile.width;
            }
            {
                var vwid = p.vhei;
                var pBounds2: h2d.col.Bounds = p.bounds;
                sky.scaleY = ((pBounds2.yMax - pBounds2.yMin - vwid) * p.scrollY + vwid) / sky.tile.height;
            }
            sky.blendMode = h2d.BlendMode.None;
            {
                var sx: Float = 0.03;
                var sy: Float = 0.03;
                p = super.createParallax(Const.DP_BACKGROUND, sx, sy);
                var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
                var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
                p.x = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.5;
                p.y = (lmapBounds.yMax - lmapBounds.yMin) * 0.5;
                if (atlas.pages.length > 1) {
                    throw "Cannot access tile when there is multiple pages";
                }
                var sb: HSpriteBatch = new HSpriteBatch(atlas.pages[0], p);
                sb.blendMode = h2d.BlendMode.Alpha;
                var n: Null<Int> = 0;
                var centerFactorX: Null<Float> = 0.5;
                var centerFactorY: Null<Float> = 0.5;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n == null) {
                    n = 0;
                }
                if (sb.tile.isDisposed() && atlas.pages.length == 1) {
                    sb.tile.setTexture(atlas.pages[0].innerTex);
                }
                var hSpriteBE: HSpriteBE = new HSpriteBE(sb, atlas, "galaxie", n);
                var pivot: SpritePivot = hSpriteBE.pivot;
                pivot.centerFactorX = cast(centerFactorX, Float);
                pivot.centerFactorY = cast(centerFactorY, Float);
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                hSpriteBE.updateTile();
                var viewport: Viewport = this.level.viewport;
                var viewportWid: Float = viewport.wid;
                var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
                var wid: Float = (lmapBounds3.xMax - lmapBounds3.xMin - viewportWid) * sx + viewportWid;
                var viewportHei: Float = viewport.hei;
                var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
                var hei: Float = (lmapBounds4.yMax - lmapBounds4.yMin - viewportHei) * sy + viewportHei;
                var nstars: Int = Std.int(wid * hei / 576.0);
                for (i in 0...nstars) {
                    var n2: Null<Int> = 0;
                    var centerFactorX2: Null<Float> = cast 0;
                    var centerFactorY2: Null<Float> = cast 0;
                    if (centerFactorY2 == null) {
                        centerFactorY2 = 0.0;
                    }
                    if (centerFactorX2 == null) {
                        centerFactorX2 = 0.0;
                    }
                    if (n2 == null) {
                        n2 = 0;
                    }
                    if (sb.tile.isDisposed() && atlas.pages.length == 1) {
                        sb.tile.setTexture(atlas.pages[0].innerTex);
                    }
                    var e: HSpriteBE = new HSpriteBE(sb, atlas, "bg/star", n2);
                    var ePivot: SpritePivot = e.pivot;
                    ePivot.centerFactorX = cast(centerFactorX2, Float);
                    ePivot.centerFactorY = cast(centerFactorY2, Float);
                    ePivot.usingFactor = true;
                    ePivot.isUndefined = false;
                    e.updateTile();
                    var rng2: Rand = this.rng;
                    var seed2: Float = rng2.seed;
                    var seed: Float = (seed2 * 16807.0) % 2147483647.0;
                    rng2.seed = seed;
                    var value: Float = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0;
                    var enumIndex: Int = Type.enumIndex(Type.typeof(6405550));
                    var n3: Int = switch (enumIndex) {
                        case 1:
                            var rpFirst:UInt = cast(6405550, UInt);
                            var rpLast:UInt = cast(14155417, UInt);
                            var red: Float = rpFirst >>> 16;
                            var mixedRed: Float = red + ((rpLast >>> 16) - red) * value;
                            var green: Float = rpFirst >>> 8 & 255;
                            var mixedGreen: Float = green + ((rpLast >>> 8 & 255) - green) * value;
                            var value6: Float = rpFirst & 255;
                            var value7: Float = value6 + ((rpLast & 255) - value6) * value;
                            var n4: Int = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16;
                            var n5: Int = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8;
                            var n6: Int = n4 | n5;
                            n6 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
                        case 4:
                            var info: { var b: Int; var g: Int; var r: Int; } = cast 6405550;
                            var info2: { var b: Int; var g: Int; var r: Int; } = cast 14155417;
                            var value8: Float = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
                            var value9: Float = value8;
                            var n7: Int = Std.int(info.r + (info2.r - info.r) * value8);
                            var n8: Int = Std.int(info.g + (info2.g - info.g) * value8);
                            cast({ r: n7, g: n8, b: Std.int(info.b + (info2.b - info.b) * value8) }, Int);
                        default:
                            throw "error";
                    };
                    var rtChannelWeight: Float = 1.0;
                    var red: Float = (((16777215 : UInt) >>> 16) : UInt);
                    var value11: Float = (((n3 >>> 16) : UInt) - red) * rtChannelWeight;
                    var value12: Float = red + value11;
                    e.r = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
                    var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                    var mixedGreen: Float = green + (((n3 >>> 8 & 255) : UInt) - green) * rtChannelWeight;
                    e.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
                    var blue: Float = (((16777215 : UInt) & 255) : UInt);
                    var value16: Float = (((n3 & 255) : UInt) - blue) * rtChannelWeight;
                    var value17: Float = blue + value16;
                    e.b = Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0))) / 255.0;
                    var rng4: Rand = this.rng;
                    var seed3: Float = rng4.seed;
                    var seed7: Float = (seed3 * 16807.0) % 2147483647.0;
                    rng4.seed = seed7;
                    var x: Float = Std.int(((Std.int(seed7) & 1073741823) : Int) % 10007 / 10007.0 * wid - wid * 0.5);
                    var rng3: Rand = this.rng;
                    var seed4: Float = rng3.seed;
                    var seed9: Float = (seed4 * 16807.0) % 2147483647.0;
                    rng3.seed = seed9;
                    var y: Float = Std.int(((Std.int(seed9) & 1073741823) : Int) % 10007 / 10007.0 * hei - hei * 0.5);
                    e.x = x;
                    e.y = y;
                    var rng5: Rand = this.rng;
                    var seed5: Float = rng5.seed;
                    var seed10: Float = (seed5 * 16807.0) % 2147483647.0;
                    rng5.seed = seed10;
                    e.a = 0.5 + ((Std.int(seed10) & 1073741823) : Int) % 10007 / 10007.0 * 0.5;
                }
            }
            p = super.createParallax(Const.DP_BACKGROUND, 0.04, 0.04);
            var lmapBounds5: h2d.col.Bounds = this.lmap.bounds;
            var lmapBounds6: h2d.col.Bounds = this.lmap.bounds;
            p.x = (lmapBounds5.xMax - lmapBounds5.xMin) * 0.33;
            p.y = (lmapBounds6.yMax - lmapBounds6.yMin) * 0.33;
            var scat: Scatterer = new Scatterer(p);
            var sun: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/moon", 0, 0.5, 0.5, null), scat);
            super.applyScatterConf(scat, this.lmap.biome.scatterConf);
            sun.blendMode = h2d.BlendMode.None;
            p = super.createParallax(Const.DP_BACKGROUND, 0.045, 0.045);
            var lmapBounds7: h2d.col.Bounds = this.lmap.bounds;
            var lmapBounds8: h2d.col.Bounds = this.lmap.bounds;
            p.x = (lmapBounds7.xMax - lmapBounds7.xMin) * 0.5;
            p.y = (lmapBounds8.yMax - lmapBounds8.yMin) * 0.5;
            p.addChild(this.bgParticles);
            if (atlas.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
        }
        var p: ParallaxBatch = super.createParallaxBatch(atlas.pages[0], Const.DP_BACKGROUND);
        var nlayers: Int = 12;
        var onSkyCloudAdd: (({ var py: Float; }, Int) -> Void) = function(e, i: Int) {
        var n9: Int;
        var ePy: Float = e.py;
        var arg0Rng: Rand = this.rng;
        var flag: Null<Bool> = true;
        if (flag == null) {
            flag = false;
        }
        var seed6: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
        arg0Rng.seed = seed6;
        var lmapBounds: Float = ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * 192.0;
        if (cast(flag, Bool)) {
            var seed8: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
            arg0Rng.seed = seed8;
            n9 = ((Std.int(seed8) & 1073741823) : Int) % 2 * 2 - 1;
        } else {
            n9 = 1;
        }
        e.py = ePy + lmapBounds * n9;
    };
        var dy: Int = 96;
        for (i in 0...nlayers) {
            var scrollX: Float;
            scrollX = -0.3 * (i / (nlayers - 1)) + 0.5;
            var scrollY = -0.30000000000000004 * (i / (nlayers - 1)) + 0.4;
            var l: ParallaxLayer;
            l = p.createLayer(nlayers - i, scrollX, scrollY);
            var tiles: Array<h2d.Tile>;
            tiles = ([] : Array<h2d.Tile>);
            for (item in (atlas.groups.get("cloud") : LibGroup).anim) {
                tiles.push(atlas.getTile("bg/" + "cloud", item, 0.0, 0.5, null));
            }
            var lmapBounds9: h2d.col.Bounds;
            lmapBounds9 = this.lmap.bounds;
            l.hfill(tiles, (lmapBounds9.yMax - lmapBounds9.yMin) * 0.75 - dy / scrollY, null, null, 0.7, this.rng.random, onSkyCloudAdd);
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
            var random: Float = Math.random();
            var enumIndex: Int = Type.enumIndex(Type.typeof(64767));
            var c: Int;
            switch (enumIndex) {
                case 1:
                    var red: Float = 64767 >>> 16;
                    var mixedRed: Float = red + ((16774656 >>> 16) - red) * random;
                    var green: Float = 64767 >>> 8 & 255;
                    var mixedGreen: Float = green + ((16774656 >>> 8 & 255) - green) * random;
                    var value5: Float = 64767 & 255;
                    var value6: Float = value5 + ((16774656 & 255) - value5) * random;
                    c = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
                case 4:
                    var info: { var b: Int; var g: Int; var r: Int; } = cast 64767;
                    var info2: { var b: Int; var g: Int; var r: Int; } = cast 16774656;
                    var random3: Float = (random < 0.0 ? 0.0 : (random > 1.0 ? 1.0 : random));
                    var random4: Float = random3;
                    var n: Int = Std.int(info.r + (info2.r - info.r) * random3);
                    var n2: Int = Std.int(info.g + (info2.g - info.g) * random3);
                    c = cast({ r: n, g: n2, b: Std.int(info.b + (info2.b - info.b) * random3) }, Int);
                default:
                    throw "error";
            }
            var rtChannelWeight58: Float = 1.0;
            var red: Float = (((16777215 : UInt) >>> 16) : UInt);
            var mixedRed: Float = red + (((c >>> 16) : UInt) - red) * rtChannelWeight58;
            p.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
            var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var mixedGreen: Float = green + (((c >>> 8 & 255) : UInt) - green) * rtChannelWeight58;
            p.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
            var blue: Float = (((16777215 : UInt) & 255) : UInt);
            var mixedBlue: Float = blue + (((c & 255) : UInt) - blue) * rtChannelWeight58;
            p.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
            var rtChannelWeight67: Float = 1.0;
            var red2: Float = (((16777215 : UInt) >>> 16) : UInt);
            var mixedRed2: Float = red2 + (((c >>> 16) : UInt) - red2) * rtChannelWeight67;
            p2.r = Std.int((mixedRed2 > 0.0 ? mixedRed2 + 0.5 : (mixedRed2 < 0.0 ? mixedRed2 - 0.5 : 0.0))) / 255.0;
            var green2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var mixedGreen2: Float = green2 + (((c >>> 8 & 255) : UInt) - green2) * rtChannelWeight67;
            p2.g = Std.int((mixedGreen2 > 0.0 ? mixedGreen2 + 0.5 : (mixedGreen2 < 0.0 ? mixedGreen2 - 0.5 : 0.0))) / 255.0;
            var blue2: Float = (((16777215 : UInt) & 255) : UInt);
            var mixedBlue2: Float = blue2 + (((c & 255) : UInt) - blue2) * rtChannelWeight67;
            p2.b = Std.int((mixedBlue2 > 0.0 ? mixedBlue2 + 0.5 : (mixedBlue2 < 0.0 ? mixedBlue2 - 0.5 : 0.0))) / 255.0;
            this.starAccu -= 16.0;
        }
        this.bgPool.update(this.tmod * 0.5, null);
    }

    public override function getStampWallThreshold(): Float {
        return 0.6;
    }
}
