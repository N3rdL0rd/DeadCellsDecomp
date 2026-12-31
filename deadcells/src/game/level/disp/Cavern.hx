// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoPlatform;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.RandDeck;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager.SpriteLib;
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
import shader.LScatContrib;

class Cavern extends BiomeDisp {
    public var biome: String;
    public var groundFoliageDeck: RandDeck;
    public var rockDeck: RandDeck;
    public var rockCeilingDeck: RandDeck;
    public var glowShader: GlowKey;
    public var scrollerBgs: Array<h2d.Tile>;
    public var scrollerFgs: Array<h2d.Tile>;

    public function new(p: pr.Level, map: LevelMap, biome: String) {
        super(p, map, null);
        this.biome = biome;
        this.groundFoliageDeck = new RandDeck(this.rng.random);
        this.rockDeck = new RandDeck(this.rng.random);
        this.rockCeilingDeck = new RandDeck(this.rng.random);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 65526, outer: 1490149, animationTextureMask: hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image).toTexture() }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.glowShader = new GlowKey(colorsData);
        this.groupMainProps.addShader(this.glowShader);
        this.groupGameplayProps.addShader(this.glowShader);
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var blueRocks: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var rubyRocks: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (k.hasNext()) {
            var k1: String;
            k1 = k.next();
            var frames = (groups.get(k1) : LibGroup).frames;
            if (k1.indexOf("foliageGround", null) == 0) {
                for (i in 0...frames.length) {
                    if (frames[i] != null) {
                        this.groundFoliageDeck.push(this.level.slib.getTile(k1, i, 0.0, 1.0, null));
                    }
                }
            } else {
                if (k1 == "rockCeiling") {
                    for (i in 0...frames.length) {
                        if (frames[i] != null) {
                            this.rockCeilingDeck.push(this.level.slib.getTile(k1, i, 0.0, 0.0, null));
                        }
                    }
                } else {
                    if (k1 == "rockRuby") {
                        var framesLength3: Int;
                        for (i in 0...frames.length) {
                            if (frames[i] != null) {
                                rubyRocks.push(this.level.slib.getTile(k1, i, 0.0, 1.0, null));
                            }
                        }
                    } else {
                        if (k1 == "rock") {
                            var framesLength4: Int;
                            for (i in 0...frames.length) {
                                if (frames[i] != null) {
                                    blueRocks.push(this.level.slib.getTile(k1, i, 0.0, 1.0, null));
                                }
                            }
                        }
                    }
                }
            }
        }
        var rubyRatio: Float = 0.45;
        var nruby: Int = Std.int(rubyRatio * 100.0);
        var nblue: Int = Std.int((1.0 - rubyRatio) * 100.0);
        for (i in 0...nruby) {
            this.rockDeck.push(rubyRocks[i % (rubyRocks.length : Int)]);
        }
        for (i in 0...nblue) {
            this.rockDeck.push(blueRocks[i % (blueRocks.length : Int)]);
        }
        this.rockDeck.shuffle();
        var toTile2: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cavern/archeSmallBg_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var shared: Int = 2;
        var nativeArray: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(shared);
        nativeArray[0] = toTile2;
        var loadCache2: hxd.res.Image = (cast loader.loadCache("scroller/cavern/archeSmallBg_1.png", hxd.res.Image) : hxd.res.Image);
        nativeArray[1] = loadCache2.toTile();
        this.scrollerBgs = cast hl.types.ArrayObj.alloc(nativeArray);
        var toTile3: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cavern/archeSmallFg_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        var loader2: hxd.res.Loader = hxd.Res.get_loader();
        var nativeArray2: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(shared);
        nativeArray2[0] = toTile3;
        var loadCache3: hxd.res.Image = (cast loader2.loadCache("scroller/cavern/archeSmallFg_1.png", hxd.res.Image) : hxd.res.Image);
        nativeArray2[1] = loadCache3.toTile();
        this.scrollerFgs = cast hl.types.ArrayObj.alloc(nativeArray2);
    }

    public override function canStampOn(df: Int): Bool {
        return df & 8 != 0 && df & 16 == 0 && df & 8388608 == 0;
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            var mCustomId: String;
            mCustomId = m.customId;
            switch (mCustomId) {
                case "giantDecoBot":
                    super.addTile(this.groupBackWallProps, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                case "giantDecoTop":
                    super.addTile(this.groupBackWallProps, m.customId, mcx, mcy, m.xr, m.yr, m.xr, m.yr, null, null, null, null, null, null);
                default:
                    continue;
            }
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.8;
        var threshold: Float = 0.55;
        var flags: Int = 16777216;
        for(y in 0...(this.lmap.hei >> 1)) {
            for (x in 0...(this.lmap.wid >> 1)) {
                var cx = x << 1;
                var cy = y << 1;
                var v = 1.0 - Math.pow((this.lmap.blurredCols[cx + cy * this.lmap.wid] - 0.5) * 2.0,1.5);
                if (v <= 0.1) {
                    continue;
                }
                var lmap5: LevelMap = this.lmap;
                var value = if ((cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? (lmap5.collisions[cx + cy * lmap5.wid] & 225 == 1) : true)) {var lmap2 = this.lmap; !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);}else false;
                var flag: Bool;
                if (value) {
                    var lmap6: LevelMap = this.lmap;
                    var value2 = cx + 1;
                    if (value2 >= 0 && value2 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                        flag = lmap6.collisions[value2 + cy * lmap6.wid] & 225 == 1;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var lmap7: LevelMap = this.lmap;
                    var value2 = cx + 1;
                    var flag3: Bool;
                    flag2 = !(value2 >= 0 && value2 < lmap7.wid && cy >= 0 && cy < lmap7.hei && lmap7.collisions[value2 + cy * lmap7.wid] & 64 != 0);
                } else {
                    flag2 = false;
                }
                var flag4: Bool;
                if (flag2) {
                    var lmap8: LevelMap = this.lmap;
                    var value2 = cy + 1;
                    if (cx >= 0 && cx < lmap8.wid && value2 >= 0 && value2 < lmap8.hei) {
                        flag4 = lmap8.collisions[cx + value2 * lmap8.wid] & 225 == 1;
                    } else {
                        flag4 = true;
                    }
                } else {
                    flag4 = false;
                }
                var flag5: Bool;
                if (flag4) {
                    var lmap9: LevelMap = this.lmap;
                    var value2 = cy + 1;
                    var flag6: Bool;
                    flag5 = !(cx >= 0 && cx < lmap9.wid && value2 >= 0 && value2 < lmap9.hei && lmap9.collisions[cx + value2 * lmap9.wid] & 64 != 0);
                } else {
                    flag5 = false;
                }
                var flag7: Bool;
                if (flag5) {
                    var lmap10: LevelMap = this.lmap;
                    var value2 = cx + 1;
                    var value3 = cy + 1;
                    if (value2 >= 0 && value2 < lmap10.wid && value3 >= 0 && value3 < lmap10.hei) {
                        flag7 = lmap10.collisions[value2 + value3 * lmap10.wid] & 225 == 1;
                    } else {
                        flag7 = true;
                    }
                } else {
                    flag7 = false;
                }
                var flag8: Bool;
                if (flag7) {
                    var lmap11: LevelMap = this.lmap;
                    var value2 = cx + 1;
                    var value3 = cy + 1;
                    var flag9: Bool;
                    flag8 = !(value2 >= 0 && value2 < lmap11.wid && value3 >= 0 && value3 < lmap11.hei && lmap11.collisions[value2 + value3 * lmap11.wid] & 64 != 0);
                } else {
                    flag8 = false;
                }
                if (flag8) { var sample = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.4; if (sample > threshold) {
                        var t: h2d.Tile = this.level.slib.getTileRandom("stoneStamp", cast 0, cast 0, this.rng.random, null);
                        super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                    }}
            }
        }
        var innerSel: Selector = new Selector(0, 262210, Compare.Equal, 64, null);
        var outerSel: Selector = new Selector(64, 262216, Compare.Equal, 0, null);
        var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
        for (c in corners) {
            var rng3: Rand = this.rng;
            var seed = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = seed;
            if (((Std.int(seed) & 1073741823) : Int) % 100 < 75) {
                var tName: String;
                var n: Int;
                switch (Type.enumIndex(c.type)) {
                    case 2:
                        tName = (c.wid > 2 && c.hei > 2 ? "rockRightBig" : (c.wid > 1 && c.hei > 1 ? "rockRightMedium" : "rockRightSmall"));
                        super.addTile(this.groupBackWallProps2, tName, c.x - 1, c.y - 1, 1.0, 1.0, 1.0, 1.0, 524288, 524290, null, null, null, null);
                    case 3:
                        tName = (c.wid > 2 && c.hei > 2 ? "rockLeftBig" : (c.wid > 1 && c.hei > 1 ? "rockLeftMedium" : "rockLeftSmall"));
                        super.addTile(this.groupBackWallProps2, tName, c.x, c.y - 1, 0.0, 1.0, 0.0, 1.0, 524288, 524290, null, null, null, null);
                }
            }
        }
        for (dp in this.lmap.listDecoPlatforms(4, 512, 2785282)) {
            super.hfill(this.groupBackWallProps2, this.rockDeck, dp.cx, dp.cy, dp.wid, 0.4);
        }
        for (dp in this.lmap.listDecoPlatforms(4, 4194304, 4098)) {
            super.hfill(this.groupBackWallProps2, this.rockCeilingDeck, dp.cx, dp.cy - 1, dp.wid, 0.6);
        }
        for (dp in this.lmap.listDecoPlatforms(2, 520, 2785298, 2048)) {
            var rng4: Rand = this.rng;
            var value4:Float = dp.cx+1;
            var value5: Float = dp.cx + dp.wid - 1;
            var seed2: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = seed2;
            var px = Std.int((value4 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (value5 - value4)) * 24.0);
            var py = Std.int((dp.cy + 1) * 24); var onOneWay = dp.flags & 2048 != 0; var ch = this.lmap.getCeilY(Std.int(px/24), Std.int(py/24.0 - 1.0),null,null);
            if (this.checkMinLightDist(px, py, 144.0)) {
                var flag10: Bool;
                if (!onOneWay) {
                    var rng2: Rand = this.rng;
                    var seed3: Float = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = seed3;
                    flag10 = ((Std.int(seed3) & 1073741823):Int) % 10007 / 10007.0 < 0.25 && ch > 2;
                } else {
                    flag10 = true;
                }
                if (flag10) {
                    this.addBarrelLantern(px, py);
                } else {
                    this.addMushroom(px, py);
                }
            }
        }
        for (dp in this.lmap.listDecoPlatforms(2, 4194312, 4114)) {
            var rng5: Rand = this.rng;
            var value4:Float = dp.cx+1;
            var value6: Float = dp.cx + dp.wid - 1;
            var seed4: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = seed4;
            var px = Std.int((value4 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (value6 - value4)) * 24.0);
            var py = Std.int((dp.cy + 1) * 24);
            if (this.checkMinLightDist(px, py, 144.0)) {
                this.addMushroom(px, py, true);
            }
        }
        for (dp in this.lmap.listDecoPlatforms(1, 512, 2260994)) {
            super.hfill(this.groupBackProps, this.groundFoliageDeck, dp.cx, dp.cy, dp.wid, 1.0);
        }
        var ncolSelector: Selector = new Selector(0, 320, Compare.Equal, 64, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        for (r in rects) {
            if (r.wid < 4 || r.hei < 3) continue;
            var validLeft: Bool = true;
            var validRight: Bool = true;
            for (cy in r.y...(r.y+r.hei)) {
                var lmap12: LevelMap = this.lmap;
                var n2: Int = r.x - 1;
                if ((n2 >= 0 && n2 < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[n2 + cy * lmap12.wid] : 0) & 64 != 0) {
                    validLeft = false;
                }
                var lmap13: LevelMap = this.lmap;
                var n3: Int = r.x + r.wid;
                if ((n3 >= 0 && n3 < lmap13.wid && cy >= 0 && cy < lmap13.hei ? lmap13.decoGrid[n3 + cy * lmap13.wid] : 0) & 64 != 0) {
                    validRight = false;
                }
                if (!validLeft && !validRight) {
                    break;
                }
            }
            for (i in 0...4) {
                var lmap14: LevelMap = this.lmap;
                var n4: Int = r.x + i;
                var n5: Int = r.y - 1;
                if ((n4 >= 0 && n4 < lmap14.wid && n5 >= 0 && n5 < lmap14.hei ? lmap14.decoGrid[n4 + n5 * lmap14.wid] : 0) & 128 != 0) {
                    validLeft = false;
                }
                var lmap15: LevelMap = this.lmap;
                var n6: Int = r.x + i;
                var n7: Int = r.y + r.hei;
                if ((n6 >= 0 && n6 < lmap15.wid && n7 >= 0 && n7 < lmap15.hei ? lmap15.decoGrid[n6 + n7 * lmap15.wid] : 0) & 128 != 0) {
                    validLeft = false;
                }
                var lmap3: LevelMap = this.lmap;
                var n8: Int = r.x + r.wid - i - 1;
                var n9: Int = r.y - 1;
                if ((n8 >= 0 && n8 < lmap3.wid && n9 >= 0 && n9 < lmap3.hei ? lmap3.decoGrid[n8 + n9 * lmap3.wid] : 0) & 128 != 0) {
                    validRight = false;
                }
                var lmap4: LevelMap = this.lmap;
                var n10: Int = r.x + r.wid - i - 1;
                var n11: Int = r.y + r.hei;
                if ((n10 >= 0 && n10 < lmap4.wid && n11 >= 0 && n11 < lmap4.hei ? lmap4.decoGrid[n10 + n11 * lmap4.wid] : 0) & 128 != 0) {
                    validRight = false;
                }
                if (!validLeft && !validRight) {
                    break;
                }
            }
            if (!validLeft && !validRight) {
                continue;
            }
            if (validLeft && validRight && r.wid < 8) {
                var rng6: Rand = this.rng;
                var seed5: Float = (rng6.seed * 16807.0) % 2147483647.0;
                rng6.seed = seed5;
                if (((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 > 0.5) {
                    validRight = false;
                } else {
                    validLeft = false;
                }
            }
            if (validLeft) {
                this.addColumn(Std.int((r.x + 2) * 24), (r.y + r.hei) * 24, r.hei * 24);
            }
            if (validRight) {
                this.addColumn(Std.int((r.x + r.wid - 2) * 24), (r.y + r.hei) * 24, r.hei * 24);
            }
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var size: Int = 7;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile("alcove", 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        var nframes: Int = (this.level.slib.groups.get("alcove") : LibGroup).anim.length;
        var frameDeck: RandDeck = new RandDeck(this.rng.random);
        for (i in 0...nframes) {
            frameDeck.push(i);
        }
        for (i in 0...nalcoves) {
            var frame: Null<Int>;
            frame = frameDeck.pop();
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            var value: Float;
            value = z.xmin * 24;
            var tileWidth: Int;
            tileWidth = tile.width;
            var value2: Float;
            value2 = value + (margin + tile.width) * (i + 1);
            var tileWidth2: Int;
            tileWidth2 = tile.width;
            var px: Int;
            px = Std.int(value2 - (tile.width >> 1));
            var t: h2d.Tile;
            t = super.addPixelTile(this.groupBackWallProps, tile, px, floorY, null, 262144, null, null, null, null);
            if (frame == 1 && t != null) {
                super.addLantern(px - 16, floorY - 94, true);
            }
            if (t != null) {
                var lightX: Int;
                if (i < nalcoves - 1) {
                    lightX = px + (Std.int(tile.width + margin) >> 1);
                    super.addTorch(lightX, lightY, null);
                }
                if (nalcoves == 1) {
                    var n: Int;
                    n = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                    var rng: Rand;
                    rng = this.rng;
                    var seed: Float;
                    seed = (rng.seed * 16807.0) % 2147483647.0;
                    rng.seed = seed;
                    lightX = px + n * (((Std.int(seed) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                    super.addTorch(lightX, lightY, null);
                }
            }
        }
        var lmap: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var n2: Int = z.xmax - z.xmin;
        var n3: Int = z.ymax - z.ymin;
        for (i2 in 0...n3) {
            for (i3 in 0...n2) {
                var n4: Int;
                n4 = zXmin + i3 + (zYmin + i2) * lmap.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap.decoGrid;
                var n5: Int;
                n5 = 1 << Type.enumIndex(wallUsed);
                var varrmw: Int;
                varrmw = decoGrid[n4];
                decoGrid[n4] = varrmw | n5;
            }
        }
    }

    public function addParallaxAlcove(z: DecoZone): Void {
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        super.addTile(this.groupBackWallProps, "archeParallax", cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, 262144, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var arg0Rng: Rand = this.rng;
        var scrollerBgsLength: Int = this.scrollerBgs.length;
        var seed: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
        arg0Rng.seed = seed;
        var i: Int = ((Std.int(seed) & 1073741823) : Int) % scrollerBgsLength;
        this.addBgScroller(xmin, xmax, ymin, ymax, this.scrollerBgs[i], 0.85, 1.0, true, null, null);
        this.addBgScroller(xmin, xmax, ymin, ymax, this.scrollerFgs[i], 0.95, 1.0, true, null, null);
        var fo: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cavern/fog.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.98, 1.0, true, null, null);
        fo.blendMode = h2d.BlendMode.Add;
        fo.alpha = 0.25;
    }, null, null, null);
    }

    public function addColumn(px: Int, py: Int, height: Int, pivotX: Float = 0.5): Void {
        var t: h2d.Tile = this.level.slib.getTile("columnTileBase", 0, pivotX, 1.0, null);
        var addedTile: h2d.Tile = super.addPixelTile(this.groupBackWallProps, t, px, py, 262144, 262146, null, null, null, null);
        if (addedTile == null) {
            return;
        }
        height -= t.height;
        py -= t.height;
        var currentSize: Int = 3;
        while (height > 0 && currentSize > 0) {
            while (height >= currentSize * 24) {
                var frame: Int = 0;
                var levelSlib: SpriteLib = this.level.slib;
                t = levelSlib.getTileRandom("columnTile" + currentSize, pivotX, 1.0, this.rng.random, null);
                super.addPixelTile(this.groupBackWallProps, t, px, py, 262144, 2, null, null, null, null);
                height -= t.height;
                py -= t.height;
            }
            currentSize--;
        }
    }

    public function addMushroom(px: Int, py: Int, inverted: Bool = false): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        var n: Int = 0;
        if (n < 0 || !levelSlib.groups.exists("glowingMushroom") || (levelSlib.groups.get("glowingMushroom") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "glowingMushroom";
        }
        var f: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("glowingMushroom") : LibGroup).frames.length);
        var t: h2d.Tile = this.level.slib.getTile("glowingMushroom", f, 0.5, 1.0, null);
        if (inverted) {
            t.flipY();
            py -= 24;
        }
        super.addPixelTile(this.groupMainProps, t, px, py, null, null, null, null, null, null);
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps: HSpriteBatch = this.sbAddProps;
        var n2: Null<Int> = f;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 1.0;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        if (sbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var fx: HSpriteBE = new HSpriteBE(sbAddProps, assetsFx, "fxMushroom", n2);
        var fxPivot: SpritePivot = fx.pivot;
        fxPivot.centerFactorX = cast(centerFactorX, Float);
        fxPivot.centerFactorY = cast(centerFactorY, Float);
        fxPivot.usingFactor = true;
        fxPivot.isUndefined = false;
        fx.updateTile();
        if (inverted) {
            fx.t.flipY();
        }
        fx.x = px;
        fx.y = py;
        super.addDecoLight(px, py + (inverted ? 1 : -1), "Mushroom");
        this.lightPoints.push(new tool.CPoint(px, py));
    }

    public function addBarrelLantern(px: Int, py: Int): Void {
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var alt: Bool = ((Std.int(seed) & 1073741823) : Int) % 100 < 50;
        var t: h2d.Tile = this.level.slib.getTile((alt ? "lampB" : "lampA"), 0, 0.5, 1.0, null);
        t = super.addPixelTile(this.groupMainProps, t, px, py, 786432, 2097152, null, null, null, null);
        if (t != null) {
            super.addLantern(px + (alt ? 4 : -11), py + (alt ? -39 : -36), true);
            this.lightPoints.push(new tool.CPoint(px, py));
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0 || z.flags & 16 != 0 || !z.hasGround || z.rooms == null) {
            return;
        }
        var inInsideRoom: Bool = true;
        var zRooms: Array<Room> = cast z.rooms;
        for (r in zRooms) {
            if (r.flags.toInt() & 8 != 0) {
                inInsideRoom = false;
                break;
            }
        }
        if (z.gFlags & 8 != 0 && z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
            var flag: Bool;
            if (inInsideRoom) {
                var rng: Rand;
                rng = this.rng;
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                flag = ((Std.int(seed) & 1073741823) : Int) % 100 < 75;
            } else {
                flag = false;
            }
            if (flag && z.xmax - z.xmin < 10) {
                this.addParallaxAlcove(z);
            } else {
                this.addAlcoves(z);
            }
        }
    }

    public function checkMinLightDist(px: Float, py: Float, d: Float): Bool {
        var dd: Float = d * d;
        for (p in this.lightPoints) {
            var pCx: Float;
            pCx = p.cx;
            var pCy: Float;
            pCy = p.cy;
            if ((pCx - px) * (pCx - px) + (pCy - py) * (pCy - py) < dd) {
                return false;
            }
        }
        return true;
    }

    public override function render(): Void {
        if (this.biome == "Giant") {
            this.renderGiantBackground();
        } else {
            this.renderBackground();
        }
        super.render();
    }

    public override function renderStructures(): Void {
        var t: h2d.Tile;
        for (r in this.level.map.rooms) {
            for (m in r.getMarkersOfType("UnderStructure")) {
                var rng: Rand = this.rng;
                var n: Int = m.width - 4;
                var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                var cx: Int = r.x + m.cx + ((Std.int(seed) & 1073741823) : Int) % ((n + 1) : Int);
                var cy: Int = r.y + m.cy - 1;
                var hei: Int = 1;
                while (true) {
                    if (this.lmap.hasColl(cx, cy + hei) && this.lmap.hasColl(cx + 1, cy + hei) && this.lmap.hasColl(cx + 2, cy + hei) && this.lmap.hasColl(cx + 3, cy + hei) || this.lmap.hasMarker("BgWall", cx, cy + hei) && this.lmap.hasMarker("BgWall", cx + 1, cy + hei) && this.lmap.hasMarker("BgWall", cx + 2, cy + hei) && this.lmap.hasMarker("BgWall", cx + 3, cy + hei)) {
                        break;
                    }
                    hei++;
                }
                var remainingHei: Int = hei;
                var th: Int;
                if (hei > 0) {
                    t = this.level.slib.getTileRandom("woodenBeamBot", 0.0, 1.0, this.rng.random, null);
                    th = Std.int(t.height / 24.0);
                    if (hei < th) {
                        break;
                    }
                    this.groupBackWalls.add(cx * 24, (cy + hei) * 24, t);
                    remainingHei = hei - th;
                }
                var levelSlib: SpriteLib = this.level.slib;
                if (0 >= 0 && levelSlib.groups.exists("woodenBeamTop") && (levelSlib.groups.get("woodenBeamTop") : LibGroup).frames.length > 0) {
                    t = this.level.slib.getTileRandom("woodenBeamTop", 0.0, 0.0, this.rng.random, null);
                    th = Std.int(t.height / 24.0);
                    if (remainingHei >= th) {
                        this.groupBackWalls.add(cx * 24, cy * 24, t);
                        cy += th;
                        remainingHei -= th;
                    }
                }
                while (remainingHei > 0) {
                    t = this.level.slib.getTileRandom("woodenBeam", 0.0, 0.0, this.rng.random, null);
                    th = Std.int(t.height / 24.0);
                    if (remainingHei < th) {
                        break;
                    }
                    this.groupBackWalls.add(cx * 24, cy * 24, t);
                    cy += th;
                    remainingHei -= th;
                }
                while (remainingHei > 0) {
                    t = this.level.slib.getTileRandom("woodenBeamMid", 0.0, 0.0, this.rng.random, null);
                    th = Std.int(t.height / 24.0);
                    if (remainingHei < th) {
                        break;
                    }
                    this.groupBackWalls.add(cx * 24, cy * 24, t);
                    cy += th;
                    remainingHei -= th;
                }
                while (remainingHei > 0) {
                    t = this.level.slib.getTileRandom("woodenBeamSmall", 0.0, 0.0, this.rng.random, null);
                    th = Std.int(t.height / 24.0);
                    if (remainingHei < th) {
                        break;
                    }
                    this.groupBackWalls.add(cx * 24, cy * 24, t);
                    cy += th;
                    remainingHei -= th;
                }
            }
        }
        for (r in this.level.map.rooms) {
            for (m in r.getMarkersOfType("HorizontalStructure")) {
                var remainingWid: Int = m.width * 24;
                var n2: Int = r.x + m.cx;
                n2 *= 24;
                var n3: Int = (r.y + m.cy) * 24;
                var curSize: Int = 3;
                while (this.lmap.wid * 24 > 0) {
                    if (curSize <= 0) {
                        break;
                    }
                    while (remainingWid >= curSize * 24) {
                        t = this.level.slib.getTileRandom("columnHorizTile" + curSize, cast 0, cast 0, this.rng.random, null);
                        super.addPixelTile(this.groupBackWallProps, t, n2, n3, 262144, null, null, null, null, null);
                        remainingWid -= t.width;
                        n2 += t.width;
                    }
                    curSize--;
                }
            }
        }
    }

    public override function getStampWallThreshold(): Float {
        return 0.75;
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.biomeCavern();
    }

    public function renderBackground(): Void {
        var self = this;
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var p: Parallax = this.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        p.x = (lmapBounds.xMax - lmapBounds.xMin) * 0.5;
        p.y = (lmapBounds2.yMax - lmapBounds2.yMin) * 0.5;
        var scat: Scatterer = new Scatterer(p);
        this.applyScatterConf(scat, this.lmap.biome.scatterConf);        var tileName1: String = "bg/" + "sky";
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTileRandom(tileName1, self.rng.random, null), scat);
        var pVwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        var wid: Float = (pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        var hei: Float = (pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei;
        sky.scaleX = wid / sky.tile.width;
        sky.scaleY = hei / sky.tile.height;
        sky.x = -wid * 0.5;
        sky.y = -hei * 0.5;
        sky.blendMode = h2d.BlendMode.None;
        var str: String = "bg/" + "bgC";
        var tilesC: Array<h2d.Tile> = [for (item in ((str == null ? atlas.currentGroup : atlas.groups.get(str))).anim) atlas.getTile(str, item, 0.0, 0.0)];
        var str2: String = "bg/" + "bgB";
        var tilesB: Array<h2d.Tile> = [for (item2 in ((str2 == null ? atlas.currentGroup : atlas.groups.get(str2))).anim) atlas.getTile(str2, item2, 0.0, 0.0)];
        var str3: String = "bg/" + "bgA";
        var tilesA: Array<h2d.Tile> = [for (item3 in ((str3 == null ? atlas.currentGroup : atlas.groups.get(str3))).anim) atlas.getTile(str3, item3, 0.0, 0.0)];
        var p1: ParallaxBatch = this.createParallaxBatch(t, Const.DP_BACKGROUND);
        var l: ParallaxLayer = p1.createLayer(0, 0.0, 0.0);        var tileName2: String = "bg/" + "tower";
        var e: ParallaxElement = l.alloc(atlas.getTileRandom(tileName2, 0.5, 1.0, self.rng.random, null));
        var lmapBounds5: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds6: h2d.col.Bounds = this.lmap.bounds;
        e.setPosition((lmapBounds5.xMax - lmapBounds5.xMin) * 0.5, lmapBounds6.yMax - lmapBounds6.yMin);
        (cast p1.addShader(new LScatContrib(0.0)) : LScatContrib);
        p1 = this.createParallaxBatch(t, Const.DP_BACKGROUND);
        l = p1.createLayer(0, 0.02, 0.02);        var tileName3: String = "bg/" + "towerClouds";
        e = l.alloc(atlas.getTileRandom(tileName3, 0.5, 0.5, self.rng.random, null));
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        e.setPosition((lmapBounds3.xMax - lmapBounds3.xMin) * 0.5, (lmapBounds4.yMax - lmapBounds4.yMin) * 0.66);
        var l0: ParallaxLayer = p1.createLayer(0, 0.4, 0.4);
        l0.hfill(tilesA, this.lmap.bounds.yMin, null, null, null, self.rng.random, (function(parallaxElement: ParallaxElement, __a1: Int): Void {
            l0.vfill(tilesA, parallaxElement.px, parallaxElement.py, null, null, self.rng.random, null);
        }));
        var l1: ParallaxLayer = p1.createLayer(0, 0.7, 0.7);
        l1.hfill(tilesB, this.lmap.bounds.yMin, null, null, null, self.rng.random, (function(parallaxElement: ParallaxElement, __a1: Int): Void {
            l1.vfill(tilesB, parallaxElement.px, parallaxElement.py, null, null, self.rng.random, null);
        }));
        var l2: ParallaxLayer = p1.createLayer(0, 0.9, 0.9);
        l2.hfill(tilesC, this.lmap.bounds.yMin, null, null, null, self.rng.random, (function(parallaxElement: ParallaxElement, __a1: Int): Void {
            l2.vfill(tilesC, parallaxElement.px, parallaxElement.py, null, null, self.rng.random, null);
        }));
        p = this.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);        var tileName4: String = "bg/" + "linearGradientAlpha";
        var e1: h2d.Bitmap = new h2d.Bitmap(atlas.getTileRandom(tileName4, self.rng.random, null), p);
        e1.y = -1.0;
        var pVwid2: Float = p.vwid;
        var pBounds3: h2d.col.Bounds = p.bounds;
        e1.scaleX = ((pBounds3.xMax - pBounds3.xMin - pVwid2) * p.scrollX + pVwid2) / e1.tile.width;
        var pVhei2: Float = p.vhei;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e1.scaleY = ((pBounds4.yMax - pBounds4.yMin - pVhei2) * p.scrollY + pVhei2) / e1.tile.height;
        e1.scaleY *= 0.42;
        var e1Color: h3d.Vector = e1.color;
        e1Color.x = 0.12156862745098039;
        e1Color.y = 0.4588235294117647;
        e1Color.z = 0.49411764705882355;
        e1Color.w = 1.0;
        e1.alpha = 1.0;
        p = this.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds5: h2d.col.Bounds = p.bounds;
        p.x = 0.0;
        p.y = pBounds5.yMax - pBounds5.yMin;        var tileName5: String = "bg/" + "linearGradientAlpha";
        t = atlas.getTileRandom(tileName5, self.rng.random, null);
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e11: h2d.Bitmap = new h2d.Bitmap(t, p);
        var pVwid3: Float = p.vwid;
        var pBounds6: h2d.col.Bounds = p.bounds;
        e11.scaleX = ((pBounds6.xMax - pBounds6.xMin - pVwid3) * p.scrollX + pVwid3) / e11.tile.width;
        var pVhei3: Float = p.vhei;
        var pBounds7: h2d.col.Bounds = p.bounds;
        e11.scaleY = ((pBounds7.yMax - pBounds7.yMin - pVhei3) * p.scrollY + pVhei3) / e11.tile.height;
        e11.scaleY *= 0.45;
        var e11Color: h3d.Vector = e11.color;
        e11Color.x = 0.24705882352941178;
        e11Color.y = 0.047058823529411764;
        e11Color.z = 0.16470588235294117;
        e11Color.w = 1.0;
        e11.alpha = 0.7;
    }

    public function renderGiantBackground(): Void {
        var p: Parallax = super.createParallax(Const.DP_FOREGROUND_BG, 0.0, 0.0);
        var pBounds: h2d.col.Bounds = p.bounds;
        p.x = 0.0;
        p.y = pBounds.yMax - pBounds.yMin;
        var t: h2d.Tile = this.level.slib.getTile("bg/linearGradientAlpha");
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e: h2d.Bitmap = new h2d.Bitmap(t, p);
        var pVwid: Float = p.vwid;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.scaleX = ((pBounds2.xMax - pBounds2.xMin - pVwid) * p.scrollX + pVwid) / e.tile.width;
        var pVhei: Float = p.vhei;
        var pBounds3: h2d.col.Bounds = p.bounds;
        e.scaleY = ((pBounds3.yMax - pBounds3.yMin - pVhei) * p.scrollY + pVhei) / e.tile.height;
        e.scaleY *= 0.5;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.9411764705882353;
        eColor.y = 0.06666666666666667;
        eColor.z = 0.5411764705882353;
        eColor.w = 1.0;
        e.alpha = 0.5;
        e.blendMode = h2d.BlendMode.Add;
    }
}
