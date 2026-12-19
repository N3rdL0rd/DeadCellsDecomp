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
        var var12: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var12[0] = cast { inner: 65526, outer: 1490149, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var12);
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
            var frames: Array<Dynamic> = (groups.get(k1) : LibGroup).frames;
            if (k1.indexOf("foliageGround", null) == 0) {
                var framesLength: Int = frames.length;
                for (i in 0...framesLength) {
                    if (frames[i] != null) {
                        this.groundFoliageDeck.push(this.level.slib.getTile(k1, i, 0.0, 1.0, null));
                    }
                }
            } else {
                if (k1 == "rockCeiling") {
                    var framesLength2: Int;
                    framesLength2 = frames.length;
                    for (i in 0...framesLength2) {
                        if (frames[i] != null) {
                            this.rockCeilingDeck.push(this.level.slib.getTile(k1, i, (null : libs.heaps.slib.TileFlipMode)));
                        }
                    }
                } else {
                    if (k1 == "rockRuby") {
                        var framesLength3: Int;
                        framesLength3 = frames.length;
                        for (i in 0...framesLength3) {
                            if (frames[i] != null) {
                                rubyRocks.push(this.level.slib.getTile(k1, i, 0.0, 1.0, null));
                            }
                        }
                    } else {
                        if (k1 == "rock") {
                            var framesLength4: Int;
                            framesLength4 = frames.length;
                            for (i in 0...framesLength4) {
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
        var toTile2: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cavern/archeSmallBg_0.png", hxd.res.Image) : hxd.res.Image).toTile();
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var var168: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(2);
        var168[0] = toTile2;
        var loadCache2: hxd.res.Image = (cast loader.loadCache("scroller/cavern/archeSmallBg_1.png", hxd.res.Image) : hxd.res.Image);
        var168[1] = loadCache2.toTile();
        this.scrollerBgs = cast hl.types.ArrayObj.alloc(var168);
        var toTile3: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cavern/archeSmallFg_0.png", hxd.res.Image) : hxd.res.Image).toTile();
        var loader2: hxd.res.Loader = hxd.Res.get_loader();
        var var182: hl.NativeArray<h2d.Tile> = new hl.NativeArray<h2d.Tile>(2);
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
        var var100: Int = this.lmap.hei >> 1;
        var cx: Int;
        var cy: Int;
        var var19: Int;
        var var20: Int;
        var var29: Int;
        for (y in 0...var100) {
            var var11: Int;
            var11 = this.lmap.wid;
            var11 = this.lmap.wid >> 1;
            for (x in 0...var11) {
                cx = x << 1;
                cy = y << 1;
                var lmapBlurredCols: Array<Float>;
                lmapBlurredCols = this.lmap.blurredCols;
                var var15: Int;
                var15 = cx + cy * this.lmap.wid;
                var19 = lmapBlurredCols.length;
                var var17: Float;
                if ((var15 : UInt) >= (var19 : UInt)) {
                    var17 = 0.0;
                } else {
                    var17 = lmapBlurredCols[var15];
                }
                var17 -= 0.5;
                var17 *= 2.0;
                var17 = Math.pow(var17, 1.5);
                var v: Float;
                v = 1.0 - var17;
                if (v <= 0.1) {
                    continue;
                }
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var var23: Bool;
                if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                    var collisions2: Array<Int>;
                    collisions2 = lmap5.collisions;
                    var20 = lmap5.wid;
                    var15 = cx + cy * var20;
                    var19 = collisions2.length;
                    if ((cx + cy * var20 : UInt) >= (var19 : UInt)) {
                        var15 = 0;
                    } else {
                        var15 = collisions2[var15];
                    }
                    var15 = var15 & 225;
                    var23 = var15 == 1;
                } else {
                    var23 = true;
                }
                var var26: Bool;
                if (var23) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                        var collisions3: Array<Int>;
                        collisions3 = lmap2.collisions;
                        var20 = lmap2.wid;
                        var15 = cx + cy * var20;
                        var19 = collisions3.length;
                        if ((cx + cy * var20 : UInt) >= (var19 : UInt)) {
                            var15 = 0;
                        } else {
                            var15 = collisions3[var15];
                        }
                        var15 = var15 & 64;
                        var26 = var15 != 0;
                    } else {
                        var26 = false;
                    }
                    var26 = !var26;
                } else {
                    var26 = false;
                }
                var var28: Bool;
                if (var26) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var15 = cx + 1;
                    if (var15 >= 0 && var15 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                        var collisions4: Array<Int>;
                        collisions4 = lmap6.collisions;
                        var29 = lmap6.wid;
                        var19 = var15 + cy * var29;
                        var20 = collisions4.length;
                        if ((var15 + cy * var29 : UInt) >= (var20 : UInt)) {
                            var19 = 0;
                        } else {
                            var19 = collisions4[var19];
                        }
                        var19 = var19 & 225;
                        var28 = var19 == 1;
                    } else {
                        var28 = true;
                    }
                } else {
                    var28 = false;
                }
                var var114: Bool;
                if (var28) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var15 = cx + 1;
                    var var30: Bool;
                    if (var15 >= 0 && var15 < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                        var collisions5: Array<Int>;
                        collisions5 = lmap7.collisions;
                        var29 = lmap7.wid;
                        var19 = var15 + cy * var29;
                        var20 = collisions5.length;
                        if ((var15 + cy * var29 : UInt) >= (var20 : UInt)) {
                            var19 = 0;
                        } else {
                            var19 = collisions5[var19];
                        }
                        var19 = var19 & 64;
                        var30 = var19 != 0;
                    } else {
                        var30 = false;
                    }
                    var114 = !var30;
                } else {
                    var114 = false;
                }
                var var31: Bool;
                if (var114) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var15 = cy + 1;
                    if (cx >= 0 && cx < lmap8.wid && var15 >= 0 && var15 < lmap8.hei) {
                        var collisions6: Array<Int>;
                        collisions6 = lmap8.collisions;
                        var29 = lmap8.wid;
                        var19 = cx + var15 * var29;
                        var20 = collisions6.length;
                        if ((cx + var15 * var29 : UInt) >= (var20 : UInt)) {
                            var19 = 0;
                        } else {
                            var19 = collisions6[var19];
                        }
                        var19 = var19 & 225;
                        var31 = var19 == 1;
                    } else {
                        var31 = true;
                    }
                } else {
                    var31 = false;
                }
                var var121: Bool;
                if (var31) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var15 = cy + 1;
                    var var32: Bool;
                    if (cx >= 0 && cx < lmap9.wid && var15 >= 0 && var15 < lmap9.hei) {
                        var collisions7: Array<Int>;
                        collisions7 = lmap9.collisions;
                        var29 = lmap9.wid;
                        var19 = cx + var15 * var29;
                        var20 = collisions7.length;
                        if ((cx + var15 * var29 : UInt) >= (var20 : UInt)) {
                            var19 = 0;
                        } else {
                            var19 = collisions7[var19];
                        }
                        var19 = var19 & 64;
                        var32 = var19 != 0;
                    } else {
                        var32 = false;
                    }
                    var121 = !var32;
                } else {
                    var121 = false;
                }
                var var34: Int;
                var var33: Bool;
                if (var121) {
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    var15 = cx + 1;
                    var19 = cy + 1;
                    if (var15 >= 0 && var15 < lmap10.wid && var19 >= 0 && var19 < lmap10.hei) {
                        var collisions8: Array<Int>;
                        collisions8 = lmap10.collisions;
                        var34 = lmap10.wid;
                        var20 = var15 + var19 * var34;
                        var29 = collisions8.length;
                        if ((var15 + var19 * var34 : UInt) >= (var29 : UInt)) {
                            var20 = 0;
                        } else {
                            var20 = collisions8[var20];
                        }
                        var20 = var20 & 225;
                        var33 = var20 == 1;
                    } else {
                        var33 = true;
                    }
                } else {
                    var33 = false;
                }
                var var128: Bool;
                if (var33) {
                    var lmap11: LevelMap;
                    lmap11 = this.lmap;
                    var15 = cx + 1;
                    var19 = cy + 1;
                    var var35: Bool;
                    if (var15 >= 0 && var15 < lmap11.wid && var19 >= 0 && var19 < lmap11.hei) {
                        var collisions9: Array<Int>;
                        collisions9 = lmap11.collisions;
                        var34 = lmap11.wid;
                        var20 = var15 + var19 * var34;
                        var29 = collisions9.length;
                        if ((var15 + var19 * var34 : UInt) >= (var29 : UInt)) {
                            var20 = 0;
                        } else {
                            var20 = collisions9[var20];
                        }
                        var20 = var20 & 64;
                        var35 = var20 != 0;
                    } else {
                        var35 = false;
                    }
                    var128 = !var35;
                } else {
                    var128 = false;
                }
                if (var128 && threshold < (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.4) {
                    var t: h2d.Tile;
                    t = this.level.slib.getTileRandom("stoneStamp", cast 0, cast 0, this.rng.random, null);
                    super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                }
            }
        }
        var innerSel: Selector = new Selector(0, 262210, Compare.Equal, 64, null);
        var outerSel: Selector = new Selector(64, 262216, Compare.Equal, 0, null);
        var corners: Array<Corner> = this.lmap.parser.getCorners(innerSel, outerSel, true);
        for (c in corners) {
            var rng3: Rand;
            rng3 = this.rng;
            var var16: Float;
            var16 = rng3.seed;
            var16 = rng3.seed * 16807.0;
            var16 %= 2147483647.0;
            rng3.seed = var16;
            if (((Std.int(var16) & 1073741823) : Int) % 100 < 75) {
                var var148: Int;
                var148 = Type.enumIndex(c.type);
                var tName: String;
                var var9: Int;
                switch (var148) {
                    case 2:
                        tName = (c.wid > 2 && c.hei > 2 ? "rockRightBig" : (c.wid > 1 && c.hei > 1 ? "rockRightMedium" : "rockRightSmall"));
                        var9 = c.y;
                        super.addTile(this.groupBackWallProps2, tName, c.x - 1, c.y - 1, 1.0, 1.0, 1.0, 1.0, 524288, 524290, null, null, null, null);
                    case 3:
                        tName = (c.wid > 2 && c.hei > 2 ? "rockLeftBig" : (c.wid > 1 && c.hei > 1 ? "rockLeftMedium" : "rockLeftSmall"));
                        var9 = c.y;
                        super.addTile(this.groupBackWallProps2, tName, c.x, c.y - 1, 0.0, 1.0, 0.0, 1.0, 524288, 524290, null, null, null, null);
                }
            }
        }
        var dp: DecoPlatform = null;
        for (dp_it in this.lmap.listDecoPlatforms(4, 512, 2785282)) {
            dp = dp_it;
            super.hfill(this.groupBackWallProps2, this.rockDeck, dp.cx, dp.cy, dp.wid, 0.4);
        }
        var dp: DecoPlatform = null;
        for (dp_it in this.lmap.listDecoPlatforms(4, 4194304, 4098)) {
            dp = dp_it;
            var dpCy: Int;
            dpCy = dp.cy;
            super.hfill(this.groupBackWallProps2, this.rockCeilingDeck, dp.cx, dp.cy - 1, dp.wid, 0.6);
        }
        var dp: DecoPlatform = null;
        var var48: Float;
        var px: Int;
        var py: Int;
        for (dp_it in this.lmap.listDecoPlatforms(2, 520, 2785298, 2048)) {
            dp = dp_it;
            var rng4: Rand;
            rng4 = this.rng;
            var48 = dp.cx + 1;
            var var216: Float;
            var216 = dp.cx + dp.wid - 1;
            var seed2: Float;
            seed2 = rng4.seed;
            var var219: Float;
            var219 = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var219;
            px = Std.int((var48 + ((Std.int(var219) & 1073741823) : Int) % 10007 / 10007.0 * (var216 - var48)) * 24.0);
            var19 = dp.cy;
            var19 = dp.cy + 1;
            var19 *= 24;
            var var229: Float;
            var229 = var19;
            py = Std.int(var229);
            var20 = dp.flags;
            var20 = dp.flags & 2048;
            var onOneWay: Bool;
            onOneWay = var20 != 0;
            var20 = Std.int(px / 24);
            var29 = Std.int(py / 24.0 - 1.0);
            var ch: Int;
            ch = this.lmap.getCeilY(var20, var29, null, null);
            if (this.checkMinLightDist(px, py, 144.0)) {
                var var248: Bool;
                if (!onOneWay) {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var seed3: Float;
                    seed3 = rng2.seed;
                    var var243: Float;
                    var243 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var243;
                    var29 = Std.int(var243);
                    var29 = var29 & 1073741823;
                    var29 = var29 % 10007;
                    var248 = var29 / 10007.0 < 0.25 && ch > 2;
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
        var dp: DecoPlatform = null;
        for (dp_it in this.lmap.listDecoPlatforms(2, 4194312, 4114)) {
            dp = dp_it;
            var rng5: Rand;
            rng5 = this.rng;
            var48 = dp.cx + 1;
            var var266: Float;
            var266 = dp.cx + dp.wid - 1;
            var seed4: Float;
            seed4 = rng5.seed;
            var var271: Float;
            var271 = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var271;
            px = Std.int((var48 + ((Std.int(var271) & 1073741823) : Int) % 10007 / 10007.0 * (var266 - var48)) * 24.0);
            var29 = dp.cy;
            var29 = dp.cy + 1;
            var29 *= 24;
            var var283: Float;
            var283 = var29;
            py = Std.int(var283);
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
            if (r.wid >= 4 && r.hei >= 3) {
                var validLeft: Bool;
                validLeft = true;
                var validRight: Bool;
                validRight = true;
                var var324: Int;
                var324 = r.y + r.hei;
                for (cy in r.y...var324) {
                    var lmap12: LevelMap;
                    lmap12 = this.lmap;
                    var var326: Int;
                    var326 = r.x - 1;
                    var var334: Int;
                    if (var326 >= 0 && var326 < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                        var334 = lmap12.decoGrid[var326 + cy * lmap12.wid];
                    } else {
                        var334 = 0;
                    }
                    if (var334 & 64 != 0) {
                        validLeft = false;
                    }
                    var lmap13: LevelMap;
                    lmap13 = this.lmap;
                    var var345: Int;
                    var345 = r.x + r.wid;
                    var var354: Int;
                    if (var345 >= 0 && var345 < lmap13.wid && cy >= 0 && cy < lmap13.hei) {
                        var354 = lmap13.decoGrid[var345 + cy * lmap13.wid];
                    } else {
                        var354 = 0;
                    }
                    if (var354 & 64 != 0) {
                        validRight = false;
                    }
                    if (!validLeft && !validRight) {
                        break;
                    }
                }
                for (i in 0...4) {
                    var lmap14: LevelMap;
                    lmap14 = this.lmap;
                    var var366: Int;
                    var366 = r.x + i;
                    var var369: Int;
                    var369 = r.y - 1;
                    var var379: Int;
                    if (var366 >= 0 && var366 < lmap14.wid && var369 >= 0 && var369 < lmap14.hei) {
                        var379 = lmap14.decoGrid[var366 + var369 * lmap14.wid];
                    } else {
                        var379 = 0;
                    }
                    if (var379 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap15: LevelMap;
                    lmap15 = this.lmap;
                    var var389: Int;
                    var389 = r.x + i;
                    var var392: Int;
                    var392 = r.y + r.hei;
                    var var401: Int;
                    if (var389 >= 0 && var389 < lmap15.wid && var392 >= 0 && var392 < lmap15.hei) {
                        var401 = lmap15.decoGrid[var389 + var392 * lmap15.wid];
                    } else {
                        var401 = 0;
                    }
                    if (var401 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var414: Int;
                    var414 = r.x + r.wid - i - 1;
                    var var417: Int;
                    var417 = r.y - 1;
                    var var425: Int;
                    if (var414 >= 0 && var414 < lmap3.wid && var417 >= 0 && var417 < lmap3.hei) {
                        var425 = lmap3.decoGrid[var414 + var417 * lmap3.wid];
                    } else {
                        var425 = 0;
                    }
                    if (var425 & 128 != 0) {
                        validRight = false;
                    }
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var438: Int;
                    var438 = r.x + r.wid - i - 1;
                    var var441: Int;
                    var441 = r.y + r.hei;
                    var var449: Int;
                    if (var438 >= 0 && var438 < lmap4.wid && var441 >= 0 && var441 < lmap4.hei) {
                        var449 = lmap4.decoGrid[var438 + var441 * lmap4.wid];
                    } else {
                        var449 = 0;
                    }
                    if (var449 & 128 != 0) {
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
                    var rng6: Rand;
                    rng6 = this.rng;
                    var var464: Float;
                    var464 = (rng6.seed * 16807.0) % 2147483647.0;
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
                decoGrid2[var169] = decoGrid2[var169] | var173;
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
        var fo: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/cavern/fog.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.98, 1.0, true, null, null);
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
        while (true) {
            var var29: Int = 0;
            if (var29 >= height) {
                break;
            }
            var29 = 0;
            if (var29 >= currentSize) {
                break;
            }
            while (true) {
                var29 = 24;
                var var42: Int = currentSize * var29;
                if (height < var42) {
                    break;
                }
                var frame: Int = 0;
                var levelSlib: SpriteLib = this.level.slib;
                var29 = currentSize;
                var var46: hl.Ref<Int> = new hl.Ref(var29);
                var var30: hl.Bytes = Native.n6267_itos(var29, var46);
                var var47: String = "columnTile" + (@:privateAccess String.__alloc__(var30, var29));
                t = levelSlib.getTileRandom(var47, pivotX, 1.0, this.rng.random, null);
                var groupBackWallProps2: StaticGeometryGroup = this.groupBackWallProps;
                var var34: Float = px;
                var var35: Float = py;
                var29 = 262144;
                var var51: Null<Int> = var29;
                var29 = 2;
                var var52: Null<Int> = var29;
                super.addPixelTile(groupBackWallProps2, t, var34, var35, var51, var52, null, null, null, null);
                var29 = height - t.height;
                height = var29;
                var29 = py - t.height;
                py = var29;
            }
            currentSize--;
        }
    }

    public function addMushroom(px: Int, py: Int, inverted: Bool = false): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        if (0 < 0 || !levelSlib.groups.exists("glowingMushroom") || (levelSlib.groups.get("glowingMushroom") : LibGroup).frames.length <= 0) {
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
        var r: Room = null;
        var cx: Int;
        var cy: Int;
        var t: h2d.Tile;
        for (r_it in this.level.map.rooms) {
            r = r_it;
            for (m in r.getMarkersOfType("UnderStructure")) {
                var rng2: Rand;
                rng2 = this.rng;
                var var71: Int;
                var71 = m.width - 4;
                var var18: Float;
                var18 = rng2.seed;
                var18 = rng2.seed * 16807.0;
                var18 %= 2147483647.0;
                rng2.seed = var18;
                cx = r.x + m.cx + ((Std.int(var18) & 1073741823) : Int) % ((var71 + 1) : Int);
                cy = r.y + m.cy - 1;
                var hei: Int;
                hei = 1;
                while (true) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var95: Bool;
                    if (cx >= 0 && cx < lmap3.wid && cy + hei >= 0 && cy + hei < lmap3.hei) {
                        var95 = lmap3.collisions[cx + (cy + hei) * lmap3.wid] & 1 != 0;
                    } else {
                        var95 = true;
                    }
                    var var30: Bool;
                    if (var95) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var var97: Int;
                        var97 = cx + 1;
                        var30 = var97 < 0 || var97 >= lmap2.wid || cy + hei < 0 || cy + hei >= lmap2.hei || lmap2.collisions[var97 + (cy + hei) * lmap2.wid] & 1 != 0;
                    } else {
                        var30 = false;
                    }
                    var var33: Bool;
                    if (var30) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var var115: Int;
                        var115 = cx + 2;
                        var33 = var115 < 0 || var115 >= lmap4.wid || cy + hei < 0 || cy + hei >= lmap4.hei || lmap4.collisions[var115 + (cy + hei) * lmap4.wid] & 1 != 0;
                    } else {
                        var33 = false;
                    }
                    var var34: Bool;
                    if (var33) {
                        var lmap5: LevelMap;
                        lmap5 = this.lmap;
                        var var135: Int;
                        var135 = cx + 3;
                        var34 = var135 < 0 || var135 >= lmap5.wid || cy + hei < 0 || cy + hei >= lmap5.hei || lmap5.collisions[var135 + (cy + hei) * lmap5.wid] & 1 != 0;
                    } else {
                        var34 = false;
                    }
                    if (var34 || this.lmap.hasMarker("BgWall", cx, cy + hei) && this.lmap.hasMarker("BgWall", cx + 1, cy + hei) && this.lmap.hasMarker("BgWall", cx + 2, cy + hei) && this.lmap.hasMarker("BgWall", cx + 3, cy + hei)) {
                        break;
                    }
                    hei++;
                }
                var remainingHei: Int;
                remainingHei = hei;
                var th: Int;
                if (hei > 0) {
                    t = this.level.slib.getTileRandom("woodenBeamBot", 0.0, 1.0, this.rng.random, null);
                    var tHeight: Int;
                    tHeight = t.height;
                    var var42: Float;
                    var42 = t.height;
                    var42 /= 24.0;
                    th = Std.int(var42);
                    if (hei < th) {
                        break;
                    }
                    this.groupBackWalls.add(cx * 24, (cy + hei) * 24, t);
                    remainingHei = hei - th;
                }
                var levelSlib: SpriteLib;
                levelSlib = this.level.slib;
                if (0 >= 0 && levelSlib.groups.exists("woodenBeamTop") && (levelSlib.groups.get("woodenBeamTop") : LibGroup).frames.length > 0) {
                    t = this.level.slib.getTileRandom("woodenBeamTop", 0.0, 0.0, this.rng.random, null);
                    var tHeight2: Int;
                    tHeight2 = t.height;
                    var var49: Float;
                    var49 = t.height;
                    var49 /= 24.0;
                    th = Std.int(var49);
                    if (remainingHei >= th) {
                        this.groupBackWalls.add(cx * 24, cy * 24, t);
                        cy += th;
                        remainingHei -= th;
                    }
                }
                while (remainingHei > 0) {
                    t = this.level.slib.getTileRandom("woodenBeam", 0.0, 0.0, this.rng.random, null);
                    var tHeight3: Int;
                    tHeight3 = t.height;
                    var var51: Float;
                    var51 = t.height;
                    var51 /= 24.0;
                    th = Std.int(var51);
                    if (remainingHei < th) {
                        break;
                    }
                    this.groupBackWalls.add(cx * 24, cy * 24, t);
                    cy += th;
                    remainingHei -= th;
                }
                while (remainingHei > 0) {
                    t = this.level.slib.getTileRandom("woodenBeamMid", 0.0, 0.0, this.rng.random, null);
                    var tHeight4: Int;
                    tHeight4 = t.height;
                    var var53: Float;
                    var53 = t.height;
                    var53 /= 24.0;
                    th = Std.int(var53);
                    if (remainingHei < th) {
                        break;
                    }
                    this.groupBackWalls.add(cx * 24, cy * 24, t);
                    cy += th;
                    remainingHei -= th;
                }
                while (remainingHei > 0) {
                    t = this.level.slib.getTileRandom("woodenBeamSmall", 0.0, 0.0, this.rng.random, null);
                    var tHeight5: Int;
                    tHeight5 = t.height;
                    var var55: Float;
                    var55 = t.height;
                    var55 /= 24.0;
                    th = Std.int(var55);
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
                var remainingWid: Int;
                remainingWid = m.width * 24;
                var var280: Int;
                var280 = r.x + m.cx;
                var280 *= 24;
                var var286: Int;
                var286 = (r.y + m.cy) * 24;
                var curSize: Int;
                curSize = 3;
                while (this.lmap.wid * 24 > 0) {
                    if (curSize <= 0) {
                        break;
                    }
                    while (remainingWid >= curSize * 24) {
                        t = this.level.slib.getTileRandom("columnHorizTile" + curSize, cast 0, cast 0, this.rng.random, null);
                        super.addPixelTile(this.groupBackWallProps, t, var280, var286, 262144, null, null, null, null, null);
                        remainingWid -= t.width;
                        var px: Int;
                        px = var280 + t.width;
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
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds.xMax - lmapBounds.xMin) * 0.5;
        p.posChanged = true;
        p.y = (lmapBounds2.yMax - lmapBounds2.yMin) * 0.5;
        var scat: Scatterer = new Scatterer(p);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTileRandom("bg/" + "sky", 0.0, 0.0, this.rng.random, null), scat);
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
        var var105: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var40: LibGroup;
        if (var102 == null) {
            var40 = atlas.currentGroup;
        } else {
            var40 = atlas.groups.get(var102);
        }
        for (var108 in var40.anim) {
            var105.push(atlas.getTile(var102, var108, (null : libs.heaps.slib.TileFlipMode)));
        }
        var tilesC: Array<h2d.Tile> = var105;
        var var114: String = "bg/" + "bgB";
        var var47: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var119: LibGroup;
        if (var114 == null) {
            var119 = atlas.currentGroup;
        } else {
            var119 = atlas.groups.get(var114);
        }
        for (var123 in var119.anim) {
            var47.push(atlas.getTile(var114, var123, (null : libs.heaps.slib.TileFlipMode)));
        }
        var tilesB: Array<h2d.Tile> = var47;
        var var131: String = "bg/" + "bgA";
        var tilesA: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var136: LibGroup;
        if (var131 == null) {
            var136 = atlas.currentGroup;
        } else {
            var136 = atlas.groups.get(var131);
        }
        for (var140 in var136.anim) {
            tilesA.push(atlas.getTile(var131, var140, (null : libs.heaps.slib.TileFlipMode)));
        }
        var p1: ParallaxBatch = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        var l: ParallaxLayer = p1.createLayer(0, 0.0, 0.0);
        var e: ParallaxElement = l.alloc(atlas.getTileRandom("bg/" + "tower", 0.5, 1.0, this.rng.random, null));
        var lmapBounds5: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds6: h2d.col.Bounds = this.lmap.bounds;
        e.setPosition((lmapBounds5.xMax - lmapBounds5.xMin) * 0.5, lmapBounds6.yMax - lmapBounds6.yMin);
        (cast p1.addShader(new LScatContrib(0.0)) : LScatContrib);
        p1 = super.createParallaxBatch(t, Const.DP_BACKGROUND);
        l = p1.createLayer(0, 0.02, 0.02);
        e = l.alloc(atlas.getTileRandom("bg/" + "towerClouds", 0.5, 0.5, this.rng.random, null));
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        e.setPosition((lmapBounds3.xMax - lmapBounds3.xMin) * 0.5, (lmapBounds4.yMax - lmapBounds4.yMin) * 0.66);
        l = p1.createLayer(0, 0.4, 0.4);
        l.hfill(tilesA, this.lmap.bounds.yMin, null, null, null, this.rng.random, (function(__a0: ParallaxElement, __a1: Int): Void { __anon_32779(this, tilesA, l, __a0, __a1); }));
        var l1: ParallaxLayer = p1.createLayer(0, 0.7, 0.7);
        l1.hfill(tilesB, this.lmap.bounds.yMin, null, null, null, this.rng.random, (function(__a0: ParallaxElement, __a1: Int): Void { __anon_32780(this, tilesB, l1, __a0, __a1); }));
        var l2: ParallaxLayer = p1.createLayer(0, 0.9, 0.9);
        l2.hfill(tilesC, this.lmap.bounds.yMin, null, null, null, this.rng.random, (function(__a0: ParallaxElement, __a1: Int): Void { __anon_32781(this, tilesC, l2, __a0, __a1); }));
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e1: h2d.Bitmap = new h2d.Bitmap(atlas.getTileRandom("bg/" + "linearGradientAlpha", 0.0, 0.0, this.rng.random, null), p);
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
        var t: h2d.Tile = this.level.slib.getTile("bg/linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode));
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
