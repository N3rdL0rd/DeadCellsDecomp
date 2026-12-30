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

enum __ClosureCtx_18412 {
    Ctx(arg0: Cavern, arg1: Array<Dynamic>, arg2: ParallaxLayer);
}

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
        var shared2: Int = 2;
        var var168: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(shared2);
        var168[0] = toTile2;
        var loadCache2: hxd.res.Image = (cast loader.loadCache("scroller/cavern/archeSmallBg_1.png", hxd.res.Image) : hxd.res.Image);
        var168[1] = loadCache2.toTile();
        this.scrollerBgs = cast hl.types.ArrayObj.alloc(var168);
        var toTile3: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/cavern/archeSmallFg_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        var loader2: hxd.res.Loader = hxd.Res.get_loader();
        var var182: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(shared2);
        var182[0] = toTile3;
        var loadCache3: hxd.res.Image = (cast loader2.loadCache("scroller/cavern/archeSmallFg_1.png", hxd.res.Image) : hxd.res.Image);
        var182[1] = loadCache3.toTile();
        this.scrollerFgs = cast hl.types.ArrayObj.alloc(var182);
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
                var var26 = if ((cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? (lmap5.collisions[cx + cy * lmap5.wid] & 225 == 1) : true)) {var lmap2 = this.lmap; !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);}else false;
                var var28: Bool;
                if (var26) {
                    var lmap6: LevelMap = this.lmap;
                    var var15 = cx + 1;
                    if (var15 >= 0 && var15 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                        var28 = lmap6.collisions[var15 + cy * lmap6.wid] & 225 == 1;
                    } else {
                        var28 = true;
                    }
                } else {
                    var28 = false;
                }
                var var114: Bool;
                if (var28) {
                    var lmap7: LevelMap = this.lmap;
                    var var15 = cx + 1;
                    var var30: Bool;
                    var114 = !(var15 >= 0 && var15 < lmap7.wid && cy >= 0 && cy < lmap7.hei && lmap7.collisions[var15 + cy * lmap7.wid] & 64 != 0);
                } else {
                    var114 = false;
                }
                var var31: Bool;
                if (var114) {
                    var lmap8: LevelMap = this.lmap;
                    var var15 = cy + 1;
                    if (cx >= 0 && cx < lmap8.wid && var15 >= 0 && var15 < lmap8.hei) {
                        var31 = lmap8.collisions[cx + var15 * lmap8.wid] & 225 == 1;
                    } else {
                        var31 = true;
                    }
                } else {
                    var31 = false;
                }
                var var121: Bool;
                if (var31) {
                    var lmap9: LevelMap = this.lmap;
                    var var15 = cy + 1;
                    var var32: Bool;
                    var121 = !(cx >= 0 && cx < lmap9.wid && var15 >= 0 && var15 < lmap9.hei && lmap9.collisions[cx + var15 * lmap9.wid] & 64 != 0);
                } else {
                    var121 = false;
                }
                var var33: Bool;
                if (var121) {
                    var lmap10: LevelMap = this.lmap;
                    var var15 = cx + 1;
                    var var19 = cy + 1;
                    if (var15 >= 0 && var15 < lmap10.wid && var19 >= 0 && var19 < lmap10.hei) {
                        var33 = lmap10.collisions[var15 + var19 * lmap10.wid] & 225 == 1;
                    } else {
                        var33 = true;
                    }
                } else {
                    var33 = false;
                }
                var var128: Bool;
                if (var33) {
                    var lmap11: LevelMap = this.lmap;
                    var var15 = cx + 1;
                    var var19 = cy + 1;
                    var var35: Bool;
                    var128 = !(var15 >= 0 && var15 < lmap11.wid && var19 >= 0 && var19 < lmap11.hei && lmap11.collisions[var15 + var19 * lmap11.wid] & 64 != 0);
                } else {
                    var128 = false;
                }
                if (var128) { var sample = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.4; if (sample > threshold) {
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
            var var16 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var16;
            if (((Std.int(var16) & 1073741823) : Int) % 100 < 75) {
                var tName: String;
                var var9: Int;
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
            var var48:Float = dp.cx+1;
            var var216: Float = dp.cx + dp.wid - 1;
            var var219: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var219;
            var px = Std.int((var48 + ((Std.int(var219) & 1073741823) : Int) % 10007 / 10007.0 * (var216 - var48)) * 24.0);
            var py = Std.int((dp.cy + 1) * 24); var onOneWay = dp.flags & 2048 != 0; var ch = this.lmap.getCeilY(Std.int(px/24), Std.int(py/24.0 - 1.0),null,null);
            if (this.checkMinLightDist(px, py, 144.0)) {
                var var248: Bool;
                if (!onOneWay) {
                    var rng2: Rand = this.rng;
                    var var243: Float = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var243;
                    var248 = ((Std.int(var243) & 1073741823):Int) % 10007 / 10007.0 < 0.25 && ch > 2;
                } else {
                    var248 = true;
                }
                if (var248) {
                    this.addBarrelLantern(px, py);
                } else {
                    this.addMushroom(px, py);
                }
            }
        }
        for (dp in this.lmap.listDecoPlatforms(2, 4194312, 4114)) {
            var rng5: Rand = this.rng;
            var var48:Float = dp.cx+1;
            var var266: Float = dp.cx + dp.wid - 1;
            var var271: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var271;
            var px = Std.int((var48 + ((Std.int(var271) & 1073741823) : Int) % 10007 / 10007.0 * (var266 - var48)) * 24.0);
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
                var var326: Int = r.x - 1;
                if ((var326 >= 0 && var326 < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[var326 + cy * lmap12.wid] : 0) & 64 != 0) {
                    validLeft = false;
                }
                var lmap13: LevelMap = this.lmap;
                var var345: Int = r.x + r.wid;
                if ((var345 >= 0 && var345 < lmap13.wid && cy >= 0 && cy < lmap13.hei ? lmap13.decoGrid[var345 + cy * lmap13.wid] : 0) & 64 != 0) {
                    validRight = false;
                }
                if (!validLeft && !validRight) {
                    break;
                }
            }
            for (i in 0...4) {
                var lmap14: LevelMap = this.lmap;
                var var366: Int = r.x + i;
                var var369: Int = r.y - 1;
                if ((var366 >= 0 && var366 < lmap14.wid && var369 >= 0 && var369 < lmap14.hei ? lmap14.decoGrid[var366 + var369 * lmap14.wid] : 0) & 128 != 0) {
                    validLeft = false;
                }
                var lmap15: LevelMap = this.lmap;
                var var389: Int = r.x + i;
                var var392: Int = r.y + r.hei;
                if ((var389 >= 0 && var389 < lmap15.wid && var392 >= 0 && var392 < lmap15.hei ? lmap15.decoGrid[var389 + var392 * lmap15.wid] : 0) & 128 != 0) {
                    validLeft = false;
                }
                var lmap3: LevelMap = this.lmap;
                var var414: Int = r.x + r.wid - i - 1;
                var var417: Int = r.y - 1;
                if ((var414 >= 0 && var414 < lmap3.wid && var417 >= 0 && var417 < lmap3.hei ? lmap3.decoGrid[var414 + var417 * lmap3.wid] : 0) & 128 != 0) {
                    validRight = false;
                }
                var lmap4: LevelMap = this.lmap;
                var var438: Int = r.x + r.wid - i - 1;
                var var441: Int = r.y + r.hei;
                if ((var438 >= 0 && var438 < lmap4.wid && var441 >= 0 && var441 < lmap4.hei ? lmap4.decoGrid[var438 + var441 * lmap4.wid] : 0) & 128 != 0) {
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
                var var464: Float = (rng6.seed * 16807.0) % 2147483647.0;
                rng6.seed = var464;
                if (((Std.int(var464) & 1073741823) : Int) % 10007 / 10007.0 > 0.5) {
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
            var var38: Float;
            var38 = z.xmin * 24;
            var tileWidth: Int;
            tileWidth = tile.width;
            var var98: Float;
            var98 = var38 + (margin + tile.width) * (i + 1);
            var tileWidth2: Int;
            tileWidth2 = tile.width;
            var px: Int;
            px = Std.int(var98 - (tile.width >> 1));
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
                    var var140: Int;
                    var140 = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var146: Float;
                    var146 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var146;
                    lightX = px + var140 * (((Std.int(var146) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                    super.addTorch(lightX, lightY, null);
                }
            }
        }
        var lmap2: LevelMap = this.lmap;
        var var58: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var var159: Int = z.xmax - z.xmin;
        var var163: Int = z.ymax - z.ymin;
        for (var164 in 0...var163) {
            for (var167 in 0...var159) {
                var var169: Int;
                var169 = zXmin + var167 + (zYmin + var164) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var var173: Int;
                var173 = 1 << Type.enumIndex(var58);
                var varrmw0: Int;
                varrmw0 = decoGrid2[var169];
                decoGrid2[var169] = varrmw0 | var173;
            }
        }
    }

    public function addParallaxAlcove(z: DecoZone): Void {
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        super.addTile(this.groupBackWallProps, "archeParallax", cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, 262144, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var arg0Rng: Rand = this.rng;
        var scrollerBgsLength: Int = this.scrollerBgs.length;
        var var34: Float = (arg0Rng.seed * 16807.0) % 2147483647.0;
        arg0Rng.seed = var34;
        var i: Int = ((Std.int(var34) & 1073741823) : Int) % scrollerBgsLength;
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
        var var10: Int = 0;
        if (var10 < 0 || !levelSlib.groups.exists("glowingMushroom") || (levelSlib.groups.get("glowingMushroom") : LibGroup).frames.length <= 0) {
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
        var sbAddProps2: HSpriteBatch = this.sbAddProps;
        var var67: Null<Int> = f;
        var var42: Null<Float> = 0.5;
        var var43: Null<Float> = 1.0;
        if (var43 == null) {
            var43 = 0.0;
        }
        if (var42 == null) {
            var42 = 0.0;
        }
        if (var67 == null) {
            var67 = 0;
        }
        if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var fx: HSpriteBE = new HSpriteBE(sbAddProps2, assetsFx, "fxMushroom", var67);
        var fxPivot: SpritePivot = fx.pivot;
        fxPivot.centerFactorX = cast(var42, Float);
        fxPivot.centerFactorY = cast(var43, Float);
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
        var rng2: Rand = this.rng;
        var var34: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var34;
        var alt: Bool = ((Std.int(var34) & 1073741823) : Int) % 100 < 50;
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
            if (r.flags.value & 8 != 0) {
                inInsideRoom = false;
                break;
            }
        }
        if (z.gFlags & 8 != 0 && z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
            var var16: Bool;
            if (inInsideRoom) {
                var rng2: Rand;
                rng2 = this.rng;
                var var44: Float;
                var44 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var44;
                var16 = ((Std.int(var44) & 1073741823) : Int) % 100 < 75;
            } else {
                var16 = false;
            }
            if (var16 && z.xmax - z.xmin < 10) {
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
                var rng2: Rand = this.rng;
                var var71: Int = m.width - 4;
                var var18: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var18;
                var cx: Int = r.x + m.cx + ((Std.int(var18) & 1073741823) : Int) % ((var71 + 1) : Int);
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
                var var280: Int = r.x + m.cx;
                var280 *= 24;
                var var286: Int = (r.y + m.cy) * 24;
                var curSize: Int = 3;
                while (this.lmap.wid * 24 > 0) {
                    if (curSize <= 0) {
                        break;
                    }
                    while (remainingWid >= curSize * 24) {
                        t = this.level.slib.getTileRandom("columnHorizTile" + curSize, cast 0, cast 0, this.rng.random, null);
                        super.addPixelTile(this.groupBackWallProps, t, var280, var286, 262144, null, null, null, null, null);
                        remainingWid -= t.width;
                        var280 += t.width;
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
        p.posChanged = true;
        p.x = (lmapBounds.xMax - lmapBounds.xMin) * 0.5;
        p.posChanged = true;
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
        sky.posChanged = true;
        sky.scaleX = wid / sky.tile.width;
        sky.posChanged = true;
        sky.scaleY = hei / sky.tile.height;
        sky.posChanged = true;
        sky.x = -wid * 0.5;
        sky.posChanged = true;
        sky.y = -hei * 0.5;
        sky.blendMode = h2d.BlendMode.None;
        var var102: String = "bg/" + "bgC";
        var tilesC: Array<h2d.Tile> = [for (var108 in ((var102 == null ? atlas.currentGroup : atlas.groups.get(var102))).anim) atlas.getTile(var102, var108, 0.0, 0.0)];
        var var114: String = "bg/" + "bgB";
        var tilesB: Array<h2d.Tile> = [for (var123 in ((var114 == null ? atlas.currentGroup : atlas.groups.get(var114))).anim) atlas.getTile(var114, var123, 0.0, 0.0)];
        var var131: String = "bg/" + "bgA";
        var tilesA: Array<h2d.Tile> = [for (var140 in ((var131 == null ? atlas.currentGroup : atlas.groups.get(var131))).anim) atlas.getTile(var131, var140, 0.0, 0.0)];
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
        l0.hfill(tilesA, this.lmap.bounds.yMin, null, null, null, self.rng.random, (function(__a0: ParallaxElement, __a1: Int): Void {
            l0.vfill(tilesA, __a0.px, __a0.py, null, null, self.rng.random, null);
        }));
        var l1: ParallaxLayer = p1.createLayer(0, 0.7, 0.7);
        l1.hfill(tilesB, this.lmap.bounds.yMin, null, null, null, self.rng.random, (function(__a0: ParallaxElement, __a1: Int): Void {
            l1.vfill(tilesB, __a0.px, __a0.py, null, null, self.rng.random, null);
        }));
        var l2: ParallaxLayer = p1.createLayer(0, 0.9, 0.9);
        l2.hfill(tilesC, this.lmap.bounds.yMin, null, null, null, self.rng.random, (function(__a0: ParallaxElement, __a1: Int): Void {
            l2.vfill(tilesC, __a0.px, __a0.py, null, null, self.rng.random, null);
        }));
        p = this.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);        var tileName4: String = "bg/" + "linearGradientAlpha";
        var e1: h2d.Bitmap = new h2d.Bitmap(atlas.getTileRandom(tileName4, self.rng.random, null), p);
        e1.posChanged = true;
        e1.y = -1.0;
        var pVwid2: Float = p.vwid;
        var pBounds3: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleX = ((pBounds3.xMax - pBounds3.xMin - pVwid2) * p.scrollX + pVwid2) / e1.tile.width;
        var pVhei2: Float = p.vhei;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleY = ((pBounds4.yMax - pBounds4.yMin - pVhei2) * p.scrollY + pVhei2) / e1.tile.height;
        e1.posChanged = true;
        e1.scaleY *= 0.42;
        var e1Color: h3d.Vector = e1.color;
        e1Color.x = 0.12156862745098039;
        e1Color.y = 0.4588235294117647;
        e1Color.z = 0.49411764705882355;
        e1Color.w = 1.0;
        e1.alpha = 1.0;
        p = this.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds5: h2d.col.Bounds = p.bounds;
        p.posChanged = true;
        p.x = 0.0;
        p.posChanged = true;
        p.y = pBounds5.yMax - pBounds5.yMin;        var tileName5: String = "bg/" + "linearGradientAlpha";
        t = atlas.getTileRandom(tileName5, self.rng.random, null);
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e11: h2d.Bitmap = new h2d.Bitmap(t, p);
        var pVwid3: Float = p.vwid;
        var pBounds6: h2d.col.Bounds = p.bounds;
        e11.posChanged = true;
        e11.scaleX = ((pBounds6.xMax - pBounds6.xMin - pVwid3) * p.scrollX + pVwid3) / e11.tile.width;
        var pVhei3: Float = p.vhei;
        var pBounds7: h2d.col.Bounds = p.bounds;
        e11.posChanged = true;
        e11.scaleY = ((pBounds7.yMax - pBounds7.yMin - pVhei3) * p.scrollY + pVhei3) / e11.tile.height;
        e11.posChanged = true;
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
        p.posChanged = true;
        p.x = 0.0;
        p.posChanged = true;
        p.y = pBounds.yMax - pBounds.yMin;
        var t: h2d.Tile = this.level.slib.getTile("bg/linearGradientAlpha");
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e: h2d.Bitmap = new h2d.Bitmap(t, p);
        var pVwid: Float = p.vwid;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleX = ((pBounds2.xMax - pBounds2.xMin - pVwid) * p.scrollX + pVwid) / e.tile.width;
        var pVhei: Float = p.vhei;
        var pBounds3: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleY = ((pBounds3.yMax - pBounds3.yMin - pVhei) * p.scrollY + pVhei) / e.tile.height;
        e.posChanged = true;
        e.scaleY *= 0.5;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.9411764705882353;
        eColor.y = 0.06666666666666667;
        eColor.z = 0.5411764705882353;
        eColor.w = 1.0;
        e.alpha = 0.5;
        e.blendMode = h2d.BlendMode.Add;
    }

    public static function __anon_32779(arg0: Cavern, __cx1: Array<Dynamic>, __cx2: ParallaxLayer, tilesA: ParallaxElement, l: Int): Void {
        __cx2.vfill(cast __cx1, tilesA.px, tilesA.py, null, null, arg0.rng.random, null);
    }

    public static function __anon_32780(arg0: Cavern, __cx1: Array<Dynamic>, __cx2: ParallaxLayer, tilesB: ParallaxElement, l: Int): Void {
        __cx2.vfill(cast __cx1, tilesB.px, tilesB.py, null, null, arg0.rng.random, null);
    }

    public static function __anon_32781(arg0: Cavern, __cx1: Array<Dynamic>, __cx2: ParallaxLayer, tilesC: ParallaxElement, l: Int): Void {
        __cx2.vfill(cast __cx1, tilesC.px, tilesC.py, null, null, arg0.rng.random, null);
    }
}
