// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.RandMap;
import libs.heaps.SizedTileDecks.SizedTileDeck;
import libs.heaps.SizedTileDecks.SizedTileDecks;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.tilemap.Compare;
import libs.tilemap.Corner;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.Segment;
import libs.tilemap.SplitMode;
import light.Scatterer;
import shader.GlowKey;
import shader.LScatContrib;
import shader.NormalMap;

class ClockTower extends BiomeDisp {
    public var biome: String;
    public var sbAlcovesTorches: HSpriteBatch;
    public var gears: Array<Gear>;
    public var sprites: Array<HSprite>;
    public var fogs: Array<h2d.Bitmap>;
    public var glowShader: GlowKey;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        super(p, m, null);
        this.biome = biome;
        this.fxTorch = "fxTorchGreen";
        this.fxCauldron = "fxTorchBlue";
        this.fxBrasero = "fxTorchYellow";
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null) {
            if (fxLevelCandle.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbAlcovesTorches = new HSpriteBatch(fxLevelCandle.pages[0], null);
            this.sbAlcovesTorches.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.sbAlcovesTorches, Const.DP_ROOM_WALLS_FX);
        }
        var var38: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var38[0] = cast { inner: 4438814, outer: 2509740 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var38);
        this.glowShader = new GlowKey(colorsData);
        this.groupFrontWalls.addShader(this.glowShader);
        this.sprites = ([] : Array<HSprite>);
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var ncolSelector: Selector = new Selector(8, 26, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var var18: Float;
        var cx: Int;
        var cy: Int;
        var var6: Int;
        var var20: Int;
        for (r in rects) {
            if (r.wid >= 6 && r.hei >= 8) {
                var18 = r.wid;
                var18 /= 6.0;
                var nwindows: Int;
                nwindows = Math.floor(var18);
                var18 = r.wid;
                var var19: Float;
                var19 = nwindows;
                var18 /= var19;
                var windowWid: Int;
                windowWid = Math.floor(var18);
                for (i in 0...nwindows) {
                    cx = r.x + windowWid * i + (windowWid >> 1) - 3;
                    cy = r.y + r.hei - 1;
                    var remainingHei: Int;
                    remainingHei = r.hei;
                    super.addTile(this.groupBackWalls, "windowBot", cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, 262144, null, null, null, null);
                    remainingHei -= 2;
                    cy -= 2;
                    while (remainingHei >= 9) {
                        super.addTile(this.groupBackWalls, "windowMid", cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, 262144, null, null, null, null);
                        remainingHei -= 3;
                        cy -= 3;
                    }
                    super.addTile(this.groupBackWalls, "windowTop", cx, cy, 0.0, 1.0, 0.0, 1.0, 262160, 262144, null, null, null, null);
                }
            } else {
                if (r.wid >= 6 && r.hei >= 6) {
                    var6 = r.wid;
                    var6 = r.wid >> 1;
                    var var147: Int;
                    var147 = r.x + var6;
                    var6 = r.y;
                    var20 = r.hei;
                    var6 += r.hei >> 1;
                    var6 -= 3;
                    super.addTile(this.groupBackWalls, "windowSquare", var147 - 3, var6, 0.0, 0.0, 0.0, 0.0, 262160, 262144, null, null, null, null);
                }
            }
        }
        var topDecks: Array<SizedTileDeck> = SizedTileDecks.fromGroup(this.level.slib, "concaveTop", 0.0, 0.0, this.rng.random);
        var botDecks: Array<SizedTileDeck> = SizedTileDecks.fromGroup(this.level.slib, "flyingButress", 0.0, 1.0, this.rng.random);
        var innerSel: Selector = new Selector(0, 72, Compare.Equal, 64, null);
        var outerSel: Selector = new Selector(64, 64, Compare.Equal, 0, null);
        var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
        var var183: Int = 0;
        var c: Corner;
        var t1: h2d.Tile;
        while (var183 < corners.length) {
            if ((var183 : UInt) >= (corners.length : UInt)) {
                c = null;
            } else {
                c = corners[var183];
            }
            var183++;
            var flip: Bool = false;
            var t: { var hei: Int; var tile: h2d.Tile; var wid: Int; } = null;
            var var186: Int = Type.enumIndex(c.type);
            switch (var186) {
                case 0:
                    var6 = c.hei;
                    var6 = c.hei * 24;
                    t = (topDecks : SizedTileDecks).getBestFit(c.wid * 24, var6);
                case 1:
                    var6 = c.hei;
                    t = (topDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
                    flip = true;
                case 2:
                    var6 = c.hei;
                    t = (botDecks : SizedTileDecks).getBestFit(c.wid * 24, c.hei * 24);
                    flip = true;
                case 3:
                    var6 = c.hei;
                    var6 = c.hei * 24;
                    t = (botDecks : SizedTileDecks).getBestFit(c.wid * 24, var6);
            }
            if (t == null) {
                continue;
            }
            var tTile: h2d.Tile = t.tile;
            t1 = t.tile.clone();
            if (flip) {
                t1.flipX();
            }
            var abortFlags: Int = 64;
            var6 = c.x;
            var6 = c.x * 24;
            var18 = var6;
            var6 = c.y;
            super.addPixelTile(this.groupFrontWalls, t1, var18, c.y * 24, null, abortFlags, null, null, null, null);
        }
        var var207: hl.NativeArray<{ var angleSize: Int; var tileName: String; }> = new hl.NativeArray<{ var angleSize: Int; var tileName: String; }>(3);
        var207[0] = cast { tileName: "convexTop_big", angleSize: 8 };
        var207[1] = cast { tileName: "convexTop_medium", angleSize: 5 };
        var207[2] = cast { tileName: "convexTop_small", angleSize: 2 };
        var topCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = cast hl.types.ArrayObj.alloc(var207);
        var var221: hl.NativeArray<{ var angleSize: Int; var tileName: String; }> = new hl.NativeArray<{ var angleSize: Int; var tileName: String; }>(2);
        var221[0] = cast { tileName: "convexBot_medium", angleSize: 5 };
        var221[1] = cast { tileName: "convexBot_small", angleSize: 2 };
        var botCornerTiles: Array<{ var angleSize: Int; var tileName: String; }> = cast hl.types.ArrayObj.alloc(var221);
        var innerSel1: Selector = new Selector(0, 72, Compare.NotEqual, 0, null);
        var outerSel1: Selector = new Selector(0, 72, Compare.Equal, 64, null);
        corners = this.lmap.parser.getCorners(innerSel1, outerSel1, true);
        for (c in corners) {
            var hdir: Int;
            hdir = 0;
            var vdir: Int;
            vdir = 0;
            var20 = Type.enumIndex(c.type);
            switch (var20) {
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
            var20 = 0;
            while (true) {
                if (var20 >= cornerTiles.length) {
                    break;
                }
                var ct: { var angleSize: Int; var tileName: String; };
                ct = cornerTiles[var20];
                var20++;
                var levelSlib: SpriteLib;
                levelSlib = this.level.slib;
                if (ct.tileName != null && 0 >= 0 && levelSlib.groups.exists(ct.tileName) && (levelSlib.groups.get(ct.tileName) : LibGroup).frames.length > 0 && c.wid >= ct.angleSize && c.hei >= ct.angleSize) {
                    t1 = this.level.slib.getTileRandom(ct.tileName, 0.0, (vdir > 0 ? 1.0 : 0.0), this.rng.random, null);
                    var var2210: Int;
                    var dx: Int;
                    if (hdir > 0) {
                        var2210 = -ct.angleSize;
                    } else {
                        dx = ct.angleSize;
                        var2210 = dx;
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
                    var var278: Int;
                    var278 = (c.x + var2210) * 24;
                    var var282: Int;
                    var282 = (c.y + dy) * 24;
                    var xmin: Int;
                    xmin = Math.floor((var278 + t1.dx) / 24.0);
                    var ymin: Int;
                    ymin = Math.floor((var282 + t1.dy) / 24.0);
                    var xmax: Int;
                    xmax = Math.ceil((var278 + t1.dx + t1.width) / 24.0);
                    var ymax: Int;
                    ymax = Math.ceil((var282 + t1.dy + t1.height) / 24.0);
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
                            var var314: Int;
                            if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                                var314 = lmap3.decoGrid[cx + cy * lmap3.wid];
                            } else {
                                var314 = 0;
                            }
                            var var84: Bool;
                            if (var314 & 64 == 0) {
                                var lmap2: LevelMap;
                                lmap2 = this.lmap;
                                var var329: Int;
                                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                                    var329 = lmap2.decoGrid[cx + cy * lmap2.wid];
                                } else {
                                    var329 = 0;
                                }
                                var84 = var329 & 2 != 0;
                            } else {
                                var84 = true;
                            }
                            if (var84) {
                                valid = false;
                                break;
                            }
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
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            var wid2: Int;
                            wid2 = lmap4.wid;
                            var var344: Int;
                            var344 = cx + cy * lmap4.wid;
                            var decoGrid2: Array<Int>;
                            decoGrid2 = lmap4.decoGrid;
                            decoGrid2[var344] = decoGrid2[var344] | 2;
                        }
                    }
                    super.addPixelTile(this.groupFrontWalls, t1, var278, var282 + (vdir > 0 ? 2 : 0), null, null, null, null, null, null);
                    break;
                }
            }
        }
        for (dp in this.lmap.listDecoPlatforms(2, 768, 10)) {
            var nramps: Int;
            nramps = Math.floor(dp.wid / 2.0);
            if (nramps < 2) {
                continue;
            }
            var ispace: Int;
            if (nramps % 2 != 0 && nramps > 3) {
                var rng2: Rand;
                rng2 = this.rng;
                var var390: Float;
                var390 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var390;
                ispace = 2 + ((Std.int(var390) & 1073741823) : Int) % ((nramps - 2 - 2 + 1) : Int);
            } else {
                ispace = -1;
            }
            cx = dp.cx;
            for (i in 0...nramps) {
                if (i != nramps - 1 && (i + 1 != ispace || i + 1 >= nramps)) {
                    if (i != 0 && (i - 1 != ispace || i - 1 < 0)) {
                        if (i == ispace) {
                            cx--;
                        } else {
                            super.addTile(this.groupFrontWalls, "ramp", cx, dp.cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                        }
                    } else {
                        super.addTile(this.groupFrontWalls, "rampBrokenL", cx, dp.cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    }
                } else {
                    super.addTile(this.groupFrontWalls, "rampBrokenR", cx, dp.cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                }
                cx += 2;
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        var mcx: Int;
        var mcy: Int;
        var var19: Null<Float>;
        var var20: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        super.decorateRoom(r);
        var normalShader: NormalMap = new NormalMap(this.level.norm);
        for (m in r.getMarkersOfType("CustomDeco")) {
            mcx = r.x + m.cx;
            mcy = r.y + m.cy;
            if (m.customId == "bridgeArch") {
                var19 = 0.0;
                var20 = 1.0;
                if (var20 == null) {
                    var20 = 0.0;
                }
                if (var19 == null) {
                    var19 = 0.0;
                }
                e = new HSprite(this.level.slib, "bridgeArch", 0, null);
                if (null != null) {
                    null.addChild(e);
                }
                ePivot = e.pivot;
                ePivot.centerFactorX = cast(var19, Float);
                ePivot.centerFactorY = cast(var20, Float);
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
                (cast e.addShader(normalShader) : NormalMap);
                (cast e.addShader(this.glowShader) : GlowKey);
                this.level.scroller.addChildAt(e, Const.DP_ROOM_WALLS_BG);
                this.sprites.push(e);
                e.posChanged = true;
                e.scaleX = m.dir;
                (cast e.getShader(NormalMap) : NormalMap).scale__.x = e.scaleX;
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 == 0 && z.hasGround) {
            if (z.gFlags & 8 == 0 || z.flags & 16 != 0) {
                return;
            }
            if (z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
                this.addAlcoves(z);
            } else {
                if (z.xmax - z.xmin >= 8 && z.ymax - z.ymin >= 3) {
                    this.addSmallDoors(z);
                } else {
                    if (z.ymax - z.ymin >= 4 && z.xmax - z.xmin >= 2) {
                        super.addTorch((z.xmax + z.xmin) * 0.5 * 24.0, (z.ymax - 3) * 24, null);
                    }
                }
            }
            return;
        }
    }

    public function addSmallDoors(z: DecoZone): Void {
        var ndoors: Int = Std.int((z.xmax - z.xmin) / 3.0);
        if (ndoors == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile("smallDoor", 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - ndoors * tile.width) / (ndoors + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        for (i in 0...ndoors) {
            var doorX: Int;
            doorX = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            if (i < ndoors - 1) {
                var lightX: Int;
                lightX = doorX + (Std.int(tile.width + margin) >> 1);
                super.addTorch(lightX, lightY, null);
            }
            super.addPixelTile(this.groupBackWallProps, tile, doorX, floorY, 262144, null, null, null, null, null);
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var levelSlib: SpriteLib;
        var rngRandom: ((Int) -> Int);
        var var36: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<FrameData>;
        var frame: Int;
        var zXmin: Int;
        var var41: Int;
        var var102: Int;
        var var39: Float;
        var tileWidth: Int;
        var var42: Float;
        var var104: Int;
        var var107: Float;
        var tileWidth2: Int;
        var var110: Float;
        var px: Int;
        var groupBackWallProps2: StaticGeometryGroup;
        var var45: Null<Int>;
        var t: h2d.Tile;
        var sbAlcovesTorches2: HSpriteBatch;
        var var117: hl.Ref<Int>;
        var var53: hl.Bytes;
        var var119: String;
        var tile2: h2d.Tile;
        var fxLevelCandlePages: Array<h2d.Tile>;
        var var55: h2d.Tile;
        var fx: HSpriteBE;
        var fxPivot: SpritePivot;
        var fxPivot2: SpritePivot;
        var var158: AnimManager;
        var size: Int = 7;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        for (i in 0...nalcoves) {
            levelSlib = this.level.slib;
            rngRandom = this.rng.random;
            if (0 < 0 || !levelSlib.groups.exists("alcove") || (levelSlib.groups.get("alcove") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "alcove";
            }
            var36 = (rngRandom == null ? Std.random : rngRandom);
            groups2 = levelSlib.groups;
            get2 = levelSlib.groups.get("alcove");
            frames2 = cast get2.frames;
            frame = var36(get2.frames.length);
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            zXmin = z.xmin;
            var41 = 24;
            var102 = zXmin * var41;
            var39 = var102;
            tileWidth = tile.width;
            var42 = margin + tile.width;
            var41 = 1;
            var104 = i + var41;
            var107 = var39 + var42 * var104;
            tileWidth2 = tile.width;
            var41 = 1;
            var110 = tileWidth2 >> 1;
            px = Std.int(var107 - var110);
            groupBackWallProps2 = this.groupBackWallProps;
            var41 = 786432;
            var45 = var41;
            t = super.addPixelTile(groupBackWallProps2, tile, px, floorY, var45, null, null, null, null, null);
            if (t == null) {
                continue;
            }
            if (fxLevelCandle != null) {
                sbAlcovesTorches2 = this.sbAlcovesTorches;
                var41 = (frame < 0 ? 0 : (frame > 4 ? 4 : frame));
                var117 = new hl.Ref(var41);
                var53 = Native.n6267_itos(var41, var117);
                var119 = "fxCandleAlcove_" + (@:privateAccess String.__alloc__(var53, var41));
                if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                    tile2 = sbAlcovesTorches2.tile;
                    fxLevelCandlePages = cast fxLevelCandle.pages;
                    var41 = 0;
                    var55 = fxLevelCandlePages[var41];
                    tile2.setTexture(var55.innerTex);
                }
                var41 = 0;
                fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, var119, var41);
                fxPivot = fx.pivot;
                fxPivot.centerFactorX = 0.0;
                fxPivot.centerFactorY = 0.0;
                fxPivot.usingFactor = true;
                fxPivot.isUndefined = false;
                fx.updateTile();
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                fx._animManager.play(var119, 99999, null);
                fxPivot2 = fx.pivot;
                fxPivot2.centerFactorX = 0.5;
                fxPivot2.centerFactorY = 1.0;
                fxPivot2.usingFactor = true;
                fxPivot2.isUndefined = false;
                fx.updateTile();
                fx.x = px;
                fx.y = floorY;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var158 = fx._animManager;
                if (!var158.destroyed && var158.stack.length > 0) {
                    var158.stack[var158.stack.length - 1].speed = (frame != 2 && frame != 3 ? 0.25 : 0.5);
                }
            }
            super.addDecoLight(px, floorY - 24, "Lantern");
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        var lmap2: LevelMap = this.lmap;
        var var19: Int;
        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
            var19 = lmap2.decoGrid[cx + cy * lmap2.wid];
        } else {
            var19 = 0;
        }
        if (var19 & 8 != 0) {
            super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
        }
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        this.fogs = ([] : Array<h2d.Bitmap>);
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.02, 0.02);
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTileRandom("bg/" + "sky", 0.0, 0.0, this.rng.random, null), p);
        var var16: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        sky.posChanged = true;
        sky.scaleX = ((pBounds.xMax - pBounds.xMin - var16) * p.scrollX + var16) / sky.tile.width;
        var16 = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        sky.posChanged = true;
        sky.scaleY = ((pBounds2.yMax - pBounds2.yMin - var16) * p.scrollY + var16) / sky.tile.height;
        sky.blendMode = h2d.BlendMode.None;
        p = super.createParallax(Const.DP_BACKGROUND, 0.04, 0.04);
        var lmapBounds6: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds6.xMax - lmapBounds6.xMin) * 0.33;
        p.posChanged = true;
        p.y = (lmapBounds.yMax - lmapBounds.yMin) * 0.5;
        var scat: Scatterer = new Scatterer(p);
        var sun: h2d.Bitmap = new h2d.Bitmap(atlas.getTileRandom("bg/" + "clockMoon", 0.5, 0.5, this.rng.random, null), scat);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        var sunColor: h3d.Vector = sun.color;
        sunColor.x = 1.0;
        sunColor.y = 0.9176470588235294;
        sunColor.z = 0.7098039215686275;
        sunColor.w = 1.0;
        sun.blendMode = h2d.BlendMode.None;
        var p1: ParallaxBatch = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        p1.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p1, "BackgroundFar");
        var l: ParallaxLayer = p1.createLayer(0, 0.08, 0.08);
        var e: ParallaxElement = l.alloc(atlas.getTileRandom("bg/" + "paralax2", 0.25, 1.0, this.rng.random, null));
        var lmapBounds7: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds8: h2d.col.Bounds = this.lmap.bounds;
        e.setPosition((lmapBounds7.xMax - lmapBounds7.xMin) * 0.5, lmapBounds8.yMax - lmapBounds8.yMin);
        l = p1.createLayer(0, 0.09, 0.09);
        e = l.alloc(atlas.getTileRandom("bg/" + "paralax1", 0.25, 1.0, this.rng.random, null));
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        e.setPosition((lmapBounds2.xMax - lmapBounds2.xMin) * 0.5, lmapBounds3.yMax - lmapBounds3.yMin);
        l = p1.createLayer(0, 0.1, 0.1);
        e = l.alloc(atlas.getTileRandom("bg/" + "paralax0", 0.25, 1.0, this.rng.random, null));
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds5: h2d.col.Bounds = this.lmap.bounds;
        e.setPosition((lmapBounds4.xMax - lmapBounds4.xMin) * 0.5, lmapBounds5.yMax - lmapBounds5.yMin);
        p1 = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        super.applyLayerConf(p1, "BackgroundNear", true);
        (cast p1.addShader(new LScatContrib(0.25)) : LScatContrib);
        p1.blendMode = h2d.BlendMode.Alpha;
        var var221: String = "bg/" + "cloud";
        var var225: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var65: LibGroup;
        if (var221 == null) {
            var65 = atlas.currentGroup;
        } else {
            var65 = atlas.groups.get(var221);
        }
        for (var228 in var65.anim) {
            var225.push(atlas.getTile(var221, var228, (null : libs.heaps.slib.TileFlipMode)));
        }
        var cloudTiles: Array<h2d.Tile> = var225;
        var cloudAvgArea: Float = 0.0;
        var cloudMinScroll: Float = 0.2;
        for (c1 in cloudTiles) {
            cloudAvgArea += c1.width * c1.height;
        }
        cloudAvgArea /= cloudTiles.length;
        var lmapBounds9: h2d.col.Bounds = this.lmap.bounds;
        var var249: Float = (lmapBounds9.xMax - lmapBounds9.xMin) * 0.5;
        var lmapBounds10: h2d.col.Bounds = this.lmap.bounds;
        var var253: Float = lmapBounds10.yMax - lmapBounds10.yMin;
        var bounds: h2d.col.Bounds = new h2d.col.Bounds();
        bounds.xMin = 0.0;
        bounds.yMin = 0.0;
        bounds.xMax = var249;
        bounds.yMax = var253;
        var density: Float = 0.33;
        var nclouds: Int = Std.int((bounds.xMax - bounds.xMin) * (bounds.yMax - bounds.yMin) / cloudAvgArea * cloudMinScroll * density);
        var points: Array<h2d.col.Point> = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, 0.0, 0.0, bounds.xMax - bounds.xMin, bounds.yMax - bounds.yMin, nclouds);
        var diag: h2d.col.Voronoi.Diagram = this.voronoi.compute(points, bounds);
        diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
        diag = tool.VoronoiExt.relax(this.voronoi, diag, bounds);
        var var88: Array<h2d.col.Point> = ([] : Array<h2d.col.Point>);
        for (c in diag.cells) {
            var88.push(tool.VoronoiExt.cellCentroid(c));
        }
        points = var88;
        var layers: Array<ParallaxLayer> = ([] : Array<ParallaxLayer>);
        layers.push(p1.createLayer(0, cloudMinScroll, cloudMinScroll));
        layers.push(p1.createLayer(0, cloudMinScroll + 0.1, cloudMinScroll + 0.1));
        layers.push(p1.createLayer(0, cloudMinScroll + 0.2, cloudMinScroll + 0.2));
        for (p2 in points) {
            l = this.rng.arrayPick((cast layers : Array<Dynamic>));
            e = l.alloc(atlas.getTileRandom("bg/" + "cloud", 0.5, 0.5, this.rng.random, null));
            e.setPosition(p2.x, p2.y);
        }
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e1: h2d.Bitmap = new h2d.Bitmap(atlas.getTileRandom("bg/" + "linearGradientAlpha", 0.0, 0.0, this.rng.random, null), p);
        e1.posChanged = true;
        e1.y = -1.0;
        var pVwid: Float = p.vwid;
        var pBounds3: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleX = ((pBounds3.xMax - pBounds3.xMin - pVwid) * p.scrollX + pVwid) / e1.tile.width;
        var pVhei: Float = p.vhei;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleY = ((pBounds4.yMax - pBounds4.yMin - pVhei) * p.scrollY + pVhei) / e1.tile.height;
        e1.posChanged = true;
        e1.scaleY *= 0.33;
        var e1Color: h3d.Vector = e1.color;
        e1Color.x = 0.7843137254901961;
        e1Color.y = 0.00784313725490196;
        e1Color.z = 0.15294117647058825;
        e1Color.w = 1.0;
        e1.alpha = 0.5;
        var lmapBounds11: h2d.col.Bounds = this.lmap.bounds;
        var var372: Int = Math.ceil(lmapBounds11.xMax - lmapBounds11.xMin);
        var lmapBounds12: h2d.col.Bounds = this.lmap.bounds;
        var fog1: h2d.Bitmap = super.addBgScroller(0, var372, 0, Math.ceil(lmapBounds12.yMax - lmapBounds12.yMin), (cast hxd.Res.get_loader().loadCache("textures/fog.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.45, null, true, null, null);
        this.fogs.push(fog1);
        for (f in this.fogs) {
            var fColor: h3d.Vector;
            fColor = f.color;
            var cloudColor2: h3d.Vector;
            cloudColor2 = this.cloudColor;
            var x2: Float;
            x2 = cloudColor2.x;
            fColor.x = cloudColor2.x;
            var y2: Float;
            y2 = cloudColor2.y;
            fColor.y = cloudColor2.y;
            var z2: Float;
            z2 = cloudColor2.z;
            fColor.z = cloudColor2.z;
            var w2: Float;
            w2 = cloudColor2.w;
            fColor.w = cloudColor2.w;
            f.blendMode = h2d.BlendMode.Add;
        }
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds5: h2d.col.Bounds = p.bounds;
        p.posChanged = true;
        p.x = 0.0;
        p.posChanged = true;
        p.y = pBounds5.yMax - pBounds5.yMin;
        t = atlas.getTileRandom("bg/" + "linearGradientAlpha", 0.0, 0.0, this.rng.random, null);
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        e1 = new h2d.Bitmap(t, p);
        var pVwid2: Float = p.vwid;
        var pBounds6: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleX = ((pBounds6.xMax - pBounds6.xMin - pVwid2) * p.scrollX + pVwid2) / e1.tile.width;
        var pVhei2: Float = p.vhei;
        var pBounds7: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleY = ((pBounds7.yMax - pBounds7.yMin - pVhei2) * p.scrollY + pVhei2) / e1.tile.height;
        e1.posChanged = true;
        e1.scaleY *= 0.33;
        var e1Color2: h3d.Vector = e1.color;
        e1Color2.x = 0.0;
        e1Color2.y = 0.011764705882352941;
        e1Color2.z = 0.43137254901960786;
        e1Color2.w = 1.0;
        e1.alpha = 0.66;
        this.gears = ([] : Array<Gear>);
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(levelSlib.pages[0], null);
        hSpriteBatch.hasRotationScale = true;
        this.level.scroller.addChildAt(hSpriteBatch, Const.DP_ROOM_WALLS_BG);
        hSpriteBatch.smooth = true;
        var ids: Array<String> = ["engrenageSmall", "engrenageMedium", "engrenageBig"];
        var noise_freqs: Array<Float> = [1.0, 2.0, 4.0, 8.0, 16.0, 32.0];
        var noise_weights: Array<Float> = [0.2, 0.5, 1.0, 0.7, 0.5, 0.4];
        var density1: Float = 0.25;
        var nColSel: Selector = new Selector(0, 72, Compare.Equal, null, null);
        var yColSel: Selector = new Selector(64, 64, Compare.Equal, null, null);
        var segs: Array<Segment> = this.lmap.parser.getTransitionSegments(2, yColSel, nColSel);
        var s: Segment = null;
        var th: Float;
        var var99: Int;
        for (s_it in segs) {
            s = s_it;
            var rmap: RandMap;
            rmap = new RandMap(s.b.x - s.a.x, noise_freqs, noise_weights, this.rng.rand);
            th = rmap.getDensityThreshold(density1);
            var var578: Int;
            var578 = s.b.x - s.a.x;
            for (i in 0...var578) {
                var rmapData: Array<Float>;
                rmapData = rmap.data;
                var99 = rmapData.length;
                if (rmapData[i] >= th) {
                    var var98: Int;
                    var98 = s.a.x;
                    var98 = s.a.x + i;
                    var98 *= 24;
                    var var582: Float;
                    var582 = var98;
                    var98 = s.a.y;
                    var98 = s.a.y * 24;
                    var var584: Float;
                    var584 = var98;
                    var arrayPick2: String;
                    arrayPick2 = this.rng.arrayPick((cast ids : Array<Dynamic>));
                    var levelSlib2: SpriteLib;
                    levelSlib2 = this.level.slib;
                    if (hSpriteBatch.tile.isDisposed() && levelSlib2.pages.length == 1) {
                        hSpriteBatch.tile.setTexture(levelSlib2.pages[0].innerTex);
                    }
                    var hSpriteBE: HSpriteBE;
                    hSpriteBE = new HSpriteBE(hSpriteBatch, levelSlib2, arrayPick2, 0);
                    var pivot2: SpritePivot;
                    pivot2 = hSpriteBE.pivot;
                    pivot2.centerFactorX = 0.0;
                    pivot2.centerFactorY = 0.0;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    hSpriteBE.updateTile();
                    if (hSpriteBE._animManager == null) {
                        hSpriteBE._animManager = new AnimManager(hSpriteBE);
                        if (hSpriteBE.batch != null) {
                            hSpriteBE.batch.hasUpdate = true;
                        }
                        if (hSpriteBE.onAnimManAlloc != null) {
                            hSpriteBE.onAnimManAlloc(hSpriteBE._animManager);
                        }
                    }
                    var var607: AnimManager;
                    var607 = hSpriteBE._animManager;
                    hSpriteBE._animManager.genSpeed = 0.25;
                    var pivot3: SpritePivot;
                    pivot3 = hSpriteBE.pivot;
                    pivot3.centerFactorX = 0.5;
                    pivot3.centerFactorY = 0.5;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    hSpriteBE.updateTile();
                    hSpriteBE.x = var582;
                    hSpriteBE.y = var584;
                    var rng2: Rand;
                    rng2 = this.rng;
                    var seed2: Float;
                    seed2 = rng2.seed;
                    var var619: Float;
                    var619 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var619;
                    var99 = Std.int(var619);
                    var99 = var99 & 1073741823;
                    var99 = var99 % 10007;
                    this.gears.push(new Gear(hSpriteBE, 0.1 + var99 / 10007.0 * 0.9));
                }
            }
        }
        segs = this.lmap.parser.getTransitionSegments(1, yColSel, nColSel);
        segs = cast segs.concat(this.lmap.parser.getTransitionSegments(3, yColSel, nColSel));
        for (s in segs) {
            var rmap1: RandMap;
            rmap1 = new RandMap(s.b.y - s.a.y, noise_freqs, noise_weights, this.rng.rand);
            th = rmap1.getDensityThreshold(density1);
            var var654: Int;
            var654 = s.b.y - s.a.y;
            for (i in 0...var654) {
                if (rmap1.data[i] >= th) {
                    var99 = s.a.x;
                    var99 = s.a.x * 24;
                    var var663: Float;
                    var663 = var99;
                    var99 = s.a.y;
                    var99 = s.a.y + i;
                    var99 *= 24;
                    var var666: Float;
                    var666 = var99;
                    var arrayPick3: String;
                    arrayPick3 = this.rng.arrayPick((cast ids : Array<Dynamic>));
                    var levelSlib3: SpriteLib;
                    levelSlib3 = this.level.slib;
                    if (hSpriteBatch.tile.isDisposed() && levelSlib3.pages.length == 1) {
                        hSpriteBatch.tile.setTexture(levelSlib3.pages[0].innerTex);
                    }
                    var hSpriteBE2: HSpriteBE;
                    hSpriteBE2 = new HSpriteBE(hSpriteBatch, levelSlib3, arrayPick3, 0);
                    var pivot4: SpritePivot;
                    pivot4 = hSpriteBE2.pivot;
                    pivot4.centerFactorX = 0.0;
                    pivot4.centerFactorY = 0.0;
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                    hSpriteBE2.updateTile();
                    if (hSpriteBE2._animManager == null) {
                        hSpriteBE2._animManager = new AnimManager(hSpriteBE2);
                        if (hSpriteBE2.batch != null) {
                            hSpriteBE2.batch.hasUpdate = true;
                        }
                        if (hSpriteBE2.onAnimManAlloc != null) {
                            hSpriteBE2.onAnimManAlloc(hSpriteBE2._animManager);
                        }
                    }
                    var var700: AnimManager;
                    var700 = hSpriteBE2._animManager;
                    hSpriteBE2._animManager.genSpeed = 0.25;
                    var pivot5: SpritePivot;
                    pivot5 = hSpriteBE2.pivot;
                    pivot5.centerFactorX = 0.5;
                    pivot5.centerFactorY = 0.5;
                    pivot5.usingFactor = true;
                    pivot5.isUndefined = false;
                    hSpriteBE2.updateTile();
                    hSpriteBE2.x = var663;
                    hSpriteBE2.y = var666;
                    var rng3: Rand;
                    rng3 = this.rng;
                    var seed3: Float;
                    seed3 = rng3.seed;
                    var var712: Float;
                    var712 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var712;
                    this.gears.push(new Gear(hSpriteBE2, 0.1 + ((Std.int(var712) & 1073741823) : Int) % 10007 / 10007.0 * 0.9));
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var sdt: Float = this.tmod / 60.0;
        for (g in this.gears) {
            g.update(sdt);
        }
    }

    public override function clear(): Void {
        super.clear();
        if (this.sbAlcovesTorches != null) {
            var sbAlcovesTorchesChildren: Array<h2d.Object<Dynamic>> = cast this.sbAlcovesTorches.children;
            var length2: Int = sbAlcovesTorchesChildren.length;
            for (var6 in 0...length2) {
                var e: h2d.Object<Dynamic>;
                e = sbAlcovesTorchesChildren[var6];
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbAlcovesTorches2: HSpriteBatch = this.sbAlcovesTorches;
        if (sbAlcovesTorches2 != null && sbAlcovesTorches2.parent != null) {
            sbAlcovesTorches2.parent.removeChild(sbAlcovesTorches2);
        }
        for (s in this.sprites) {
            if (s != null && s.parent != null) {
                s.parent.removeChild(s);
            }
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }

    public override function reloadRenderConf(): Void {
        super.reloadRenderConf();
        if (this.fogs != null) {
            for (f in this.fogs) {
                var fColor: h3d.Vector;
                fColor = f.color;
                var cloudColor2: h3d.Vector;
                cloudColor2 = this.cloudColor;
                fColor.x = cloudColor2.x;
                fColor.y = cloudColor2.y;
                fColor.z = cloudColor2.z;
                fColor.w = cloudColor2.w;
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.biomeClockTower();
    }
}

class Gear {
    public var stepDelay: Float;
    public var stepAngle: Float;
    public var stepTime: Float;
    public var hbe: HSpriteBE;
    public var curTime: Float;
    public var curStart: Float;
    public var curEnd: Float;
    public var cooldown: Float;
    public var isWaiting: Bool;

    public function new(hbe: HSpriteBE, delay: Float) {
        this.hbe = hbe;
        this.stepDelay = delay;
        this.stepAngle = 0.10466666666666667;
        this.stepTime = 0.66;
        this.curTime = 0.0;
        this.curStart = hbe.rotation;
        this.curEnd = hbe.rotation + this.stepAngle;
        this.cooldown = this.stepDelay;
        this.isWaiting = true;
    }

    public function update(dt: Float): Void {
        var remaining: Float = dt;
        while (remaining > 0.0) {
            var var7: Float;
            if (this.isWaiting) {
                var7 = this.updateCooldown(remaining);
            } else {
                var7 = this.updateRotation(remaining);
            }
            remaining -= var7;
        }
    }

    public function updateCooldown(dt: Float): Float {
        this.cooldown -= dt;
        if (this.cooldown > 0.0) {
            return dt;
        }
        var processed: Float = dt + this.cooldown;
        this.cooldown = this.stepDelay;
        this.isWaiting = false;
        return processed;
    }

    public function updateRotation(dt: Float): Float {
        this.curTime += dt;
        if (this.curTime >= this.stepTime) {
            this.hbe.rotation = this.curEnd;
            this.curStart = this.curEnd;
            this.curEnd = this.curStart + this.stepAngle;
            this.isWaiting = true;
            this.curTime = 0.0;
            return dt - (this.curTime - this.stepTime);
        }
        var t: Float = this.curTime / this.stepTime;
        var q: Float = (0.04 - 0.04 / t) * Math.sin(25.0 * t) + 1.0;
        var curStart2: Float = this.curStart;
        this.hbe.rotation = (this.curEnd - curStart2) * q + curStart2;
        return dt;
    }
}
