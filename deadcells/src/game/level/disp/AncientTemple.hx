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
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.PointLight;
import shader.GlowKey;

class AncientTemple extends BiomeDisp {
    public var biome: String;
    public var glowShader: GlowKey;
    public var bgGlowShader: GlowKey;
    public var sprGc: Array<h2d.Object<Dynamic>>;
    public var groundFoliageDeck: RandDeck;
    public var altColors: Bool;
    public var lightFxs: Array<HSpriteBE>;
    public var torchLights: Array<PointLight>;
    public var fxBgBatch: HSpriteBatch;
    public var godRays: Array<{ var mask: h2d.Mask; var rays: Array<Dynamic>; var room: Room; }>;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        this.godRays = ([] : Array<{ var mask: h2d.Mask; var rays: Array<Dynamic>; var room: Room; }>);
        super(p, m, null);
        this.biome = biome;
        var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        var var58: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var58[0] = cast { inner: 15554833, outer: 15026451, animationTextureMask: glowAnimationMask };
        var colorsData1: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var58);
        this.glowShader = new GlowKey(colorsData1);
        var var64: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var64[0] = cast { inner: 15554833, outer: 15026451, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var64);
        this.bgGlowShader = new GlowKey(colorsData);
        this.groupBackWalls.addShader(this.glowShader);
        this.groupBackWallProps.addShader(this.glowShader);
        this.groupBackProps.addShader(this.glowShader);
        this.groupMainProps.addShader(this.glowShader);
        this.groupGameplayProps.addShader(this.glowShader);
        this.sprGc = ([] : Array<h2d.Object<Dynamic>>);
        this.lightFxs = ([] : Array<HSpriteBE>);
        this.torchLights = ([] : Array<PointLight>);
        this.groundFoliageDeck = new RandDeck(this.rng.random);
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (k.hasNext()) {
            var k1: String;
            k1 = k.next();
            var frames: Array<FrameData> = cast (groups.get(k1) : LibGroup).frames;
            if (k1.indexOf("foliageGround", null) == 0) {
                var framesLength: Int = frames.length;
                for (i in 0...framesLength) {
                    if (frames[i] != null) {
                        this.groundFoliageDeck.push(this.level.slib.getTile(k1, i, 0.0, 1.0, null));
                    }
                }
            }
        }
        this.fxBgBatch = this.level.fx.createExternalBatch();
        this.level.scroller.addChildAt(this.fxBgBatch, Const.DP_ROOM_WALLS_BG);
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        if (r.flags.value & 32 != 0) {
            super.createHoles(r, true);
        }
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
        for (e in (cast pr.Level.inlineL41(this.level.entitiesByClass, 20446) : Array<en.inter.exit.BgDoor>)) {
            if (e.destColor == null) {
                (cast e.spr.addShader(this.glowShader) : GlowKey);
            }
        }
        this.setAltColor(this.altColors);
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.8;
        var threshold: Float = 0.66;
        var flags: Int = 16777216;
        var var7: Int = this.lmap.hei >> 1;
        var cx: Int;
        var cy: Int;
        for (y in 0...var7) {
            var var66: Int;
            var66 = this.lmap.wid >> 1;
            for (x in 0...var66) {
                cx = x << 1;
                cy = y << 1;
                var v: Float;
                v = 1.0 - Math.pow((this.lmap.blurredCols[cx + cy * this.lmap.wid] - 0.5) * 2.0, 1.5);
                if (v <= 0.1) {
                    continue;
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var108: Bool;
                if (cx < 0 || cx >= lmap3.wid || cy < 0 || cy >= lmap3.hei || lmap3.collisions[cx + cy * lmap3.wid] & 225 == 1) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var108 = !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);
                } else {
                    var108 = false;
                }
                var var27: Bool;
                if (var108) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var27 = cx + 1 < 0 || cx + 1 >= lmap4.wid || cy < 0 || cy >= lmap4.hei || lmap4.collisions[cx + 1 + cy * lmap4.wid] & 225 == 1;
                } else {
                    var27 = false;
                }
                var var146: Bool;
                if (var27) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var146 = !(cx + 1 >= 0 && cx + 1 < lmap5.wid && cy >= 0 && cy < lmap5.hei && lmap5.collisions[cx + 1 + cy * lmap5.wid] & 64 != 0);
                } else {
                    var146 = false;
                }
                var var30: Bool;
                if (var146) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var30 = cx < 0 || cx >= lmap6.wid || cy + 1 < 0 || cy + 1 >= lmap6.hei || lmap6.collisions[cx + (cy + 1) * lmap6.wid] & 225 == 1;
                } else {
                    var30 = false;
                }
                var var185: Bool;
                if (var30) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var185 = !(cx >= 0 && cx < lmap7.wid && cy + 1 >= 0 && cy + 1 < lmap7.hei && lmap7.collisions[cx + (cy + 1) * lmap7.wid] & 64 != 0);
                } else {
                    var185 = false;
                }
                var var32: Bool;
                if (var185) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var var188: Int;
                    var188 = cx + 1;
                    var32 = var188 < 0 || var188 >= lmap8.wid || cy + 1 < 0 || cy + 1 >= lmap8.hei || lmap8.collisions[var188 + (cy + 1) * lmap8.wid] & 225 == 1;
                } else {
                    var32 = false;
                }
                var var227: Bool;
                if (var32) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var var208: Int;
                    var208 = cx + 1;
                    var227 = !(var208 >= 0 && var208 < lmap9.wid && cy + 1 >= 0 && cy + 1 < lmap9.hei && lmap9.collisions[var208 + (cy + 1) * lmap9.wid] & 64 != 0);
                } else {
                    var227 = false;
                }
                if (var227 && threshold < (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5) {
                    var t: h2d.Tile;
                    t = this.level.slib.getTileRandom("stampWallFront", cast 0, cast 0, this.rng.random, null);
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var243: Float;
                    var243 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var243;
                    if (((Std.int(var243) & 1073741823) : Int) % 2 == 0) {
                        t.flipX();
                        t.dx = -Std.int(0.0 * t.width);
                        t.dy = -Std.int(0.0 * t.height);
                    }
                    super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                }
            }
        }
        for (dp in this.lmap.listDecoPlatforms(4, 512, 2263042)) {
            super.hfill(this.groupFrontWalls, this.groundFoliageDeck, dp.cx, dp.cy, dp.wid, 0.7);
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.hasGround && z.ymax - z.ymin >= 2 && z.xmax - z.xmin >= 2) {
            var thei: Int = Std.int(Math.min(z.ymax - z.ymin, 3.0));
            var remainingWid: Int = z.xmax - z.xmin;
            var xmin: Int = z.xmin;
            var xmax: Int = z.xmax;
            var rng2: Rand = this.rng;
            var var59: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var59;
            var leftFirst: Bool = ((Std.int(var59) & 1073741823) : Int) % 10007 / 10007.0 > 0.5;
            if (leftFirst) {
                var min2: Int;
                min2 = Std.int(Math.min(remainingWid, 3.0));
                var var18: Bool;
                if (min2 >= 2) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var zXmin: Int;
                    zXmin = z.xmin;
                    var var72: Int;
                    var72 = z.ymax - thei;
                    var var78: Int;
                    if (zXmin >= 0 && zXmin < lmap2.wid && var72 >= 0 && var72 < lmap2.hei) {
                        var78 = lmap2.decoGrid[zXmin + var72 * lmap2.wid];
                    } else {
                        var78 = 0;
                    }
                    var18 = var78 & 65536 != 0;
                } else {
                    var18 = false;
                }
                var var23: Bool;
                if (var18) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var zXmin2: Int;
                    zXmin2 = z.xmin;
                    var var88: Int;
                    var88 = z.ymax - 1;
                    var var98: Int;
                    if (zXmin2 >= 0 && zXmin2 < lmap3.wid && var88 >= 0 && var88 < lmap3.hei) {
                        var98 = lmap3.decoGrid[zXmin2 + var88 * lmap3.wid];
                    } else {
                        var98 = 0;
                    }
                    var23 = var98 & 65536 != 0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    var var112: String;
                    var112 = 'rockLeft${(z.flags & 16 != 0 ? "Hole" : "")}${(min2 > 2 ? "Big" : "Medium")}';
                    super.addTile(this.groupBackProps, var112, z.xmin, z.ymax - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmin + 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    var xmin1: Int;
                    xmin1 = xmin + min2;
                    remainingWid -= min2 + 1;
                }
                var min3: Int;
                min3 = Std.int(Math.min(remainingWid, 3.0));
                var var163: Bool;
                if (min3 >= 2) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var144: Int;
                    var144 = z.xmax - 1;
                    var var146: Int;
                    var146 = z.ymax - thei;
                    var var156: Int;
                    if (var144 >= 0 && var144 < lmap4.wid && var146 >= 0 && var146 < lmap4.hei) {
                        var156 = lmap4.decoGrid[var144 + var146 * lmap4.wid];
                    } else {
                        var156 = 0;
                    }
                    var163 = var156 & 65536 != 0;
                } else {
                    var163 = false;
                }
                var var187: Bool;
                if (var163) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var var167: Int;
                    var167 = z.xmax - 1;
                    var var170: Int;
                    var170 = z.ymax - 1;
                    var var180: Int;
                    if (var167 >= 0 && var167 < lmap5.wid && var170 >= 0 && var170 < lmap5.hei) {
                        var180 = lmap5.decoGrid[var167 + var170 * lmap5.wid];
                    } else {
                        var180 = 0;
                    }
                    var187 = var180 & 65536 != 0;
                } else {
                    var187 = false;
                }
                if (var187) {
                    var var197: String;
                    var197 = 'rockRight${(z.flags & 16 != 0 ? "Hole" : "")}${(min3 > 2 ? "Big" : "Medium")}';
                    super.addTile(this.groupBackProps, var197, z.xmax - 1, z.ymax - 1, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmax - 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    var xmax1: Int;
                    xmax1 = xmax - min3;
                    remainingWid -= min3 + 1;
                }
            } else {
                var min4: Int;
                min4 = Std.int(Math.min(remainingWid, 3.0));
                var var265: Bool;
                if (min4 >= 2) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var var246: Int;
                    var246 = z.xmax - 1;
                    var var248: Int;
                    var248 = z.ymax - thei;
                    var var258: Int;
                    if (var246 >= 0 && var246 < lmap6.wid && var248 >= 0 && var248 < lmap6.hei) {
                        var258 = lmap6.decoGrid[var246 + var248 * lmap6.wid];
                    } else {
                        var258 = 0;
                    }
                    var265 = var258 & 65536 != 0;
                } else {
                    var265 = false;
                }
                var var289: Bool;
                if (var265) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var var269: Int;
                    var269 = z.xmax - 1;
                    var var272: Int;
                    var272 = z.ymax - 1;
                    var var282: Int;
                    if (var269 >= 0 && var269 < lmap7.wid && var272 >= 0 && var272 < lmap7.hei) {
                        var282 = lmap7.decoGrid[var269 + var272 * lmap7.wid];
                    } else {
                        var282 = 0;
                    }
                    var289 = var282 & 65536 != 0;
                } else {
                    var289 = false;
                }
                if (var289) {
                    var var299: String;
                    var299 = 'rockRight${(z.flags & 16 != 0 ? "Hole" : "")}${(min4 > 2 ? "Big" : "Medium")}';
                    super.addTile(this.groupBackProps, var299, z.xmax - 1, z.ymax - 1, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmax - 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmax -= min4;
                    remainingWid -= min4 + 1;
                }
                var min5: Int;
                min5 = Std.int(Math.min(remainingWid, 3.0));
                var var365: Bool;
                if (min5 >= 2) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var zXmin3: Int;
                    zXmin3 = z.xmin;
                    var var348: Int;
                    var348 = z.ymax - thei;
                    var var358: Int;
                    if (zXmin3 >= 0 && zXmin3 < lmap8.wid && var348 >= 0 && var348 < lmap8.hei) {
                        var358 = lmap8.decoGrid[zXmin3 + var348 * lmap8.wid];
                    } else {
                        var358 = 0;
                    }
                    var365 = var358 & 65536 != 0;
                } else {
                    var365 = false;
                }
                var var387: Bool;
                if (var365) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var zXmin4: Int;
                    zXmin4 = z.xmin;
                    var var370: Int;
                    var370 = z.ymax - 1;
                    var var380: Int;
                    if (zXmin4 >= 0 && zXmin4 < lmap9.wid && var370 >= 0 && var370 < lmap9.hei) {
                        var380 = lmap9.decoGrid[zXmin4 + var370 * lmap9.wid];
                    } else {
                        var380 = 0;
                    }
                    var387 = var380 & 65536 != 0;
                } else {
                    var387 = false;
                }
                if (var387) {
                    var var397: String;
                    var397 = 'rockLeft${(z.flags & 16 != 0 ? "Hole" : "")}${(min5 > 2 ? "Big" : "Medium")}';
                    super.addTile(this.groupBackProps, var397, z.xmin, z.ymax - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmin + 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmin += min5;
                    remainingWid -= min5 + 1;
                }
            }
            if (z.flags & 16 == 0 && z.flags & 262144 == 0) {
                if (z.flags & 2048 == 0 && remainingWid >= 10) {
                    this.addAlcoves(z);
                } else {
                    if (remainingWid >= 3 && z.ymax - z.ymin >= 5) {
                        var lightY: Int;
                        lightY = z.ymax * 24 - 72;
                        this.addLightHole((z.xmax + z.xmin) * 0.5 * 24.0, lightY);
                    }
                }
            }
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var size: Int = 8;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        for (i in 0...nalcoves) {
            tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
            var var27: Float;
            var27 = z.xmin * 24;
            var tileWidth: Int;
            tileWidth = tile.width;
            var var76: Float;
            var76 = var27 + (margin + tile.width) * (i + 1);
            var tileWidth2: Int;
            tileWidth2 = tile.width;
            var px: Int;
            px = Std.int(var76 - (tile.width >> 1));
            this.groupBackWallProps.add(px, floorY, tile);
            var lightX: Int;
            if (i < nalcoves - 1) {
                lightX = px + (Std.int(tile.width + margin) >> 1);
                this.addLightHole(lightX, lightY);
            }
            if (nalcoves == 1) {
                var var105: Int;
                var105 = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                var rng2: Rand;
                rng2 = this.rng;
                var var111: Float;
                var111 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var111;
                lightX = px + var105 * (((Std.int(var111) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                this.addLightHole(lightX, lightY);
            }
        }
        var lmap2: LevelMap = this.lmap;
        var var39: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var var122: Int = z.xmax - z.xmin;
        var var126: Int = z.ymax - z.ymin;
        for (var127 in 0...var126) {
            for (var130 in 0...var122) {
                var var132: Int;
                var132 = zXmin + var130 + (zYmin + var127) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var var135: Int;
                var135 = 1 << Type.enumIndex(var39);
                decoGrid2[var132] = decoGrid2[var132] | var135;
            }
        }
    }

    public function addLightHole(px: Float, py: Float): Void {
        var lmap2: LevelMap = this.lmap;
        var var5: Int = Std.int(px / 24.0);
        var var58: Int = Std.int(py / 24.0) - 1;
        var var65: Int;
        if (var5 >= 0 && var5 < lmap2.wid && var58 >= 0 && var58 < lmap2.hei) {
            var65 = lmap2.decoGrid[var5 + var58 * lmap2.wid];
        } else {
            var65 = 0;
        }
        if (var65 & 262144 != 0) {
            return;
        }
        var lmap3: LevelMap = this.lmap;
        var var71: Int = Std.int(px / 24.0);
        var var74: Int = Std.int(py / 24.0) - 1;
        var var82: Int;
        if (var71 >= 0 && var71 < lmap3.wid && var74 >= 0 && var74 < lmap3.hei) {
            var82 = lmap3.decoGrid[var71 + var74 * lmap3.wid];
        } else {
            var82 = 0;
        }
        if (var82 & 64 != 0) {
            return;
        }
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        this.lightPoints.push(new tool.CPoint(px1, py1));
        var t: h2d.Tile = this.level.slib.getTile("torchAT", 0, 0.5, 0.5, null);
        super.addPixelTile(this.groupBackWallProps, t, px1, py1, 262144, null, null, null, null, null);
        var l: PointLight = super.addDecoLight(px1, py1, "Torch");
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps2: HSpriteBatch = this.sbAddProps;
        var var95: Null<Int> = 0;
        var var41: Null<Float> = 0.5;
        var var42: Null<Float> = 0.5;
        if (var42 == null) {
            var42 = 0.0;
        }
        if (var41 == null) {
            var41 = 0.0;
        }
        if (var95 == null) {
            var95 = 0;
        }
        if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbAddProps2, assetsFx, "torchATFxBlue", var95);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var41, Float);
        pivot2.centerFactorY = cast(var42, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        hSpriteBE.x = px1;
        hSpriteBE.y = py1;
        hSpriteBE.a = 0.5;
        this.lightFxs.push(hSpriteBE);
        this.torchLights.push(l);
        this.level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/env/temple_lightloop.wav", hxd.res.Sound) : hxd.res.Sound), px1, py1, 0.1);
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        for (y in 0...r.hei) {
            for (x in 0...r.wid) {
                var lmap2: LevelMap = this.lmap;
                var cx: Int = r.x + x;
                var cy: Int = r.y + y;
                rGrid[x + y * r.wid] = (((cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0) & 32) == 0;
            }
        }
        return rGrid;
    }

    public override function addHoleBackground(r: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.addHoleBackground(r, xmin, xmax, ymin, ymax);
        var tbg: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/ancientTemple/archeBigD_0.png", hxd.res.Image) : hxd.res.Image).toTile();
        tbg.scaleToSize((xmax - xmin) * 24, (ymax - ymin) * 24);
        tbg.dx = -Std.int(1.0 * tbg.width);
        tbg.dy = -Std.int(0.0 * tbg.height);
        var bg: h2d.Bitmap = new h2d.Bitmap(tbg, null);
        bg.blendMode = h2d.BlendMode.None;
        bg.posChanged = true;
        bg.x = xmax * 24;
        bg.posChanged = true;
        bg.y = ymin * 24;
        this.sprGc.push(bg);
        this.level.scroller.addChildAt(bg, Const.DP_BACKGROUND);
        var fo3: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ancientTemple/smokeD.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.55, null, true, -0.25, null);
        var bg1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ancientTemple/archeBigC_0.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.5, null, true, null, null);
        var fo2: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ancientTemple/smokeC.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.55, null, true, -0.35, null);
        var bg0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ancientTemple/archeBigB_0.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.6, null, true, null, null);
        var fo1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ancientTemple/smokeB.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.75, null, true, -0.4, null);
        var fg0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ancientTemple/archeBigA_0.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.7, null, true, null, null);
        var fo0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ancientTemple/smokeA.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.75, null, true, -0.5, null);
        var fo4: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ancientTemple/smokeZ.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.75, null, true, -0.6, null);
        fo0.blendMode = fo1.blendMode = fo2.blendMode = fo3.blendMode = fo4.blendMode = h2d.BlendMode.Add;
        (cast bg1.addShader(this.bgGlowShader) : GlowKey);
        (cast bg0.addShader(this.bgGlowShader) : GlowKey);
        (cast fg0.addShader(this.bgGlowShader) : GlowKey);
        var bgAddMask: h2d.Mask = new h2d.Mask(r.wid * 24, r.hei * 24, null);
        bgAddMask.posChanged = true;
        var var211: Int = r.x * 24;
        bgAddMask.x = var211;
        bgAddMask.posChanged = true;
        var var216: Int = r.y * 24;
        bgAddMask.y = var216;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx.pages[0], bgAddMask);
        hSpriteBatch.hasRotationScale = true;
        hSpriteBatch.blendMode = h2d.BlendMode.Add;
        hSpriteBatch.posChanged = true;
        var var232: Int = -r.x * 24;
        hSpriteBatch.x = var232;
        hSpriteBatch.posChanged = true;
        var var238: Int = -r.y * 24;
        hSpriteBatch.y = var238;
        this.level.scroller.addChildAt(bgAddMask, Const.DP_BACKGROUND);
        var addColor: Int = -15033612;
        var assetsFx2: SpriteLib = Assets.fx;
        var var246: Null<Float> = 0.5;
        var var248: Null<Float> = 0.5;
        if (var248 == null) {
            var248 = 0.0;
        }
        if (var246 == null) {
            var246 = 0.0;
        }
        if (hSpriteBatch.tile.isDisposed() && assetsFx2.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var be: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx2, "fxRadial", 0);
        var bePivot: SpritePivot = be.pivot;
        bePivot.centerFactorX = cast(var246, Float);
        bePivot.centerFactorY = cast(var248, Float);
        bePivot.usingFactor = true;
        bePivot.isUndefined = false;
        be.updateTile();
        be.x = (xmin + xmax) * 24 * 0.5;
        be.y = ymin * 24;
        be.scaleX = (xmax - xmin) * 24 / be.t.width;
        be.scaleY = (ymax - ymin) * 24 / be.t.height * 1.5;
        var var299: Float = 16777215 >>> 16;
        var var304: Float = var299 + ((addColor >>> 16) - var299) * 1.0;
        be.r = Std.int((var304 > 0.0 ? var304 + 0.5 : (var304 < 0.0 ? var304 - 0.5 : 0.0))) / 255.0;
        var var318: Float = 16777215 >>> 8 & 255;
        var var325: Float = var318 + ((addColor >>> 8 & 255) - var318) * 1.0;
        be.g = Std.int((var325 > 0.0 ? var325 + 0.5 : (var325 < 0.0 ? var325 - 0.5 : 0.0))) / 255.0;
        var var337: Float = 16777215 & 255;
        var var342: Float = var337 + ((addColor & 255) - var337) * 1.0;
        be.b = Std.int((var342 > 0.0 ? var342 + 0.5 : (var342 < 0.0 ? var342 - 0.5 : 0.0))) / 255.0;
        var nrays: Int = (xmax - xmin) * 4;
        var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }> = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>);
        var i: Int = 0;
        while (i < nrays) {
            i++;
            var assetsFx3: SpriteLib = Assets.fx;
            var var358: Null<Float> = 0.5;
            var var360: Null<Float> = 0.0;
            if (var360 == null) {
                var360 = 0.0;
            }
            if (var358 == null) {
                var358 = 0.0;
            }
            if (hSpriteBatch.tile.isDisposed() && assetsFx3.pages.length == 1) {
                hSpriteBatch.tile.setTexture(assetsFx3.pages[0].innerTex);
            }
            var be1: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx3, "fxGodray", 0);
            var be1Pivot: SpritePivot = be1.pivot;
            be1Pivot.centerFactorX = cast(var358, Float);
            be1Pivot.centerFactorY = cast(var360, Float);
            be1Pivot.usingFactor = true;
            be1Pivot.isUndefined = false;
            be1.updateTile();
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var var387: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var387;
            var cx: Float = xmin + ((Std.int(var387) & 1073741823) : Int) % 10007 / 10007.0 * (xmax - xmin);
            var rng3: Rand = this.rng;
            var seed3: Float = rng3.seed;
            var var404: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var404;
            var z: Float = 0.65 + ((Std.int(var404) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
            var cy: Float = ymin - (ymax - ymin) * (1.0 - z);
            be1.x = cx * 24.0;
            be1.y = cy * 24.0;
            var rng4: Rand = this.rng;
            var seed4: Float = rng4.seed;
            var var430: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var430;
            be1.scaleX = (z + 0.1) * (0.5 + ((Std.int(var430) & 1073741823) : Int) % 10007 / 10007.0 * 0.5);
            var rng5: Rand = this.rng;
            var seed5: Float = rng5.seed;
            var var449: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var449;
            var var453: Float = (ymax - cy) * 24.0;
            var be1T: h2d.Tile = be1.t;
            be1.scaleY = var453 / be1.t.height * (0.5 + ((Std.int(var449) & 1073741823) : Int) % 10007 / 10007.0 * 0.25);
            var var474: Float = 16777215 >>> 16;
            var var479: Float = ((addColor >>> 16) - var474) * 1.0;
            var var480: Float = var474 + var479;
            be1.r = Std.int((var474 + var479 > 0.0 ? var480 + 0.5 : (var480 < 0.0 ? var480 - 0.5 : 0.0))) / 255.0;
            var var494: Float = 16777215 >>> 8 & 255;
            var var501: Float = var494 + ((addColor >>> 8 & 255) - var494) * 1.0;
            be1.g = Std.int((var501 > 0.0 ? var501 + 0.5 : (var501 < 0.0 ? var501 - 0.5 : 0.0))) / 255.0;
            var var513: Float = 16777215 & 255;
            var var517: Float = ((addColor & 255) - var513) * 1.0;
            var var518: Float = var513 + var517;
            be1.b = Std.int((var513 + var517 > 0.0 ? var518 + 0.5 : (var518 < 0.0 ? var518 - 0.5 : 0.0))) / 255.0;
            var rng6: Rand = this.rng;
            var seed6: Float = rng6.seed;
            var var531: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var531;
            var var539: Float = ((Std.int(var531) & 1073741823) : Int) % 10007 / 10007.0;
            var rng7: Rand = this.rng;
            var seed7: Float = rng7.seed;
            var var546: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = var546;
            var var90: { var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; } = cast {};
            var90.be = be1;
            var90.t = var539 * 6.28;
            var be1X: Float = be1.x;
            var90.x = be1.x;
            var be1Y: Float = be1.y;
            var90.y = be1.y;
            var90.z = z;
            var90.speed = 1.0 + ((Std.int(var546) & 1073741823) : Int) % 10007 / 10007.0;
            rays.push(var90);
        }
        this.godRays.push(cast { room: r, mask: bgAddMask, rays: rays });
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var vp: Viewport = this.level.viewport;
        for (gr in this.godRays) {
            var levelViewport: Viewport;
            levelViewport = this.level.viewport;
            var var14: Float;
            var14 = (gr.room.x : Int) * 24;
            var var15: Float;
            var15 = (gr.room.y : Int) * 24;
            var wid2: Int;
            wid2 = levelViewport.wid;
            gr.mask.set_visible(!(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < var14) && !(var14 + (gr.room.wid : Int) * 24 < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < var15) && !(var15 + (gr.room.hei : Int) * 24 < levelViewport.y - (levelViewport.hei >> 1) - (cast 100)));
            if (gr.mask.visible) {
                var grRoom: Room;
                grRoom = gr.room;
                var xmid: Float;
                xmid = (gr.room.x + grRoom.x + grRoom.wid) * 24 * 0.5;
                var grRoom2: Room;
                grRoom2 = gr.room;
                var ymid: Float;
                ymid = (gr.room.y + grRoom2.y + grRoom2.hei) * 24 * 0.5;
                for (e in (cast gr.rays : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>)) {
                    var var112: Float;
                    var112 = Math.cos(e.t + this.ftime / 60.0 * e.speed);
                    e.be.a = (var112 + 1.0) * 0.5 * 0.1;
                    var dx: Float;
                    dx = (vp.x - xmid) * (1.0 - e.z);
                    var dy: Float;
                    dy = (vp.y - ymid) * (1.0 - e.z);
                    e.be.x = e.x + dx;
                    e.be.y = e.y + dy;
                }
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        if (this.level.atManager != null && this.level.atManager.isOpened) {
            this.level.fx.biomeAncientTemple(this.biomeFxColor);
            var levelFx7: Fx = this.level.fx;
            var viewport2: Viewport = levelFx7.viewport;
            var var55: Float = viewport2.realX - viewport2.wid * 0.5 - 200.0;
            var viewport3: Viewport = levelFx7.viewport;
            var var62: Float = viewport3.realX + viewport3.wid * 0.5 + 200.0;
            var px: Float = var55 + Math.random() * (var62 - var55) + levelFx7.viewport.dx * 65.0;
            var levelFx: Fx = this.level.fx;
            var viewport5: Viewport = levelFx.viewport;
            var var77: Float = viewport5.realY - viewport5.hei * 0.5 - 200.0;
            var viewport4: Viewport = levelFx.viewport;
            var var84: Float = viewport4.realY + viewport4.hei * 0.5 + 200.0;
            var py: Float = var77 + Math.random() * (var84 - var77) + levelFx.viewport.dy * 65.0;
            var p: HParticle = this.level.fx.allocExternal(this.fxBgBatch, this.level.fx.getTile("foliageParallaxC"), px, py, (null : { var __alloc: Int; }));
            var levelFx8: Fx = this.level.fx;
            var var99: Float = (1.0 + Math.random()) * -1.0;
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(var99 * pT.height);
            p.animXr = 0.5;
            p.animYr = var99;
            var var114: Float = 0.7 + Math.random() * 0.20000000000000007;
            var levelFx9: Fx = this.level.fx;
            var var121: Float = 0.2 + Math.random() * 0.09999999999999998;
            var levelFx10: Fx = this.level.fx;
            p.setFadeS(var114, var121, 0.4 + Math.random() * 0.29999999999999993);
            var levelFx2: Fx = this.level.fx;
            p.dx = (1.0 + Math.random()) * -1.0;
            var levelFx3: Fx = this.level.fx;
            p.dy = 1.5 + Math.random() * 1.5;
            var levelFx4: Fx = this.level.fx;
            p.gx = Math.random() * 0.005 * (Std.random(2) * 2 - 1);
            var levelFx5: Fx = this.level.fx;
            p.gy = Math.random() * 0.005 * (Std.random(2) * 2 - 1);
            var levelFx6: Fx = this.level.fx;
            p.set_lifeS(2.0 + Math.random() * 0.5);
            p.data0 = 0.0;
            p.onUpdate = this.level.fx._ash;
            var levelFx11: Fx = this.level.fx;
            var viewport6: Viewport = levelFx11.viewport;
            var var180: Float = viewport6.realX - viewport6.wid * 0.5 - 200.0;
            var viewport7: Viewport = levelFx11.viewport;
            var var189: Float = viewport7.realX + viewport7.wid * 0.5 + 200.0;
            px = var180 + Math.random() * (var189 - var180) + levelFx11.viewport.dx * 65.0;
            var levelFx12: Fx = this.level.fx;
            var viewport8: Viewport = levelFx12.viewport;
            var var208: Float = viewport8.realY - viewport8.hei * 0.5 - 200.0;
            var viewport9: Viewport = levelFx12.viewport;
            var var217: Float = viewport9.realY + viewport9.hei * 0.5 + 200.0;
            py = var208 + Math.random() * (var217 - var208) + levelFx12.viewport.dy * 65.0;
            p = this.level.fx.allocExternal(this.fxBgBatch, this.level.fx.getTile("foliageParallaxC"), px, py, (null : { var __alloc: Int; }));
            var levelFx13: Fx = this.level.fx;
            var var244: Float = (1.0 + Math.random()) * -1.0;
            var pT2: h2d.Tile = p.t;
            pT2.dx = -Std.int(0.5 * pT2.width);
            pT2.dy = -Std.int(var244 * pT2.height);
            p.animXr = 0.5;
            p.animYr = var244;
            var var262: Float = 0.7 + Math.random() * 0.20000000000000007;
            var levelFx14: Fx = this.level.fx;
            var var269: Float = 0.2 + Math.random() * 0.09999999999999998;
            var levelFx15: Fx = this.level.fx;
            p.setFadeS(var262, var269, 0.4 + Math.random() * 0.29999999999999993);
            var levelFx16: Fx = this.level.fx;
            p.dx = (1.0 + Math.random()) * -1.0;
            var levelFx17: Fx = this.level.fx;
            p.dy = 1.5 + Math.random() * 1.5;
            var levelFx18: Fx = this.level.fx;
            p.gx = Math.random() * 0.005 * (Std.random(2) * 2 - 1);
            var levelFx19: Fx = this.level.fx;
            p.gy = Math.random() * 0.005 * (Std.random(2) * 2 - 1);
            var levelFx20: Fx = this.level.fx;
            p.set_lifeS(2.0 + Math.random() * 0.5);
            p.data0 = 0.0;
            p.onUpdate = this.level.fx._ash;
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var fxBgBatch2: HSpriteBatch = this.fxBgBatch;
        if (fxBgBatch2 != null && fxBgBatch2.parent != null) {
            fxBgBatch2.parent.removeChild(fxBgBatch2);
        }
        for (spr in this.sprGc) {
            if (spr != null && spr.parent != null) {
                spr.parent.removeChild(spr);
            }
        }
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode)), p);
        e.posChanged = true;
        e.y = -1.0;
        var pVwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleX = ((pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid) / e.tile.width;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleY = ((pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei) / e.tile.height;
        e.posChanged = true;
        e.scaleY *= 0.4;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.3254901960784314;
        eColor.y = 0.06274509803921569;
        eColor.z = 0.4;
        eColor.w = 1.0;
        e.alpha = 0.55;
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds3: h2d.col.Bounds = p.bounds;
        p.posChanged = true;
        p.x = 0.0;
        p.posChanged = true;
        p.y = pBounds3.yMax - pBounds3.yMin;
        var t: h2d.Tile = atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode));
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e1: h2d.Bitmap = new h2d.Bitmap(t, p);
        var pVwid2: Float = p.vwid;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleX = ((pBounds4.xMax - pBounds4.xMin - pVwid2) * p.scrollX + pVwid2) / e1.tile.width;
        var pVhei2: Float = p.vhei;
        var pBounds5: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleY = ((pBounds5.yMax - pBounds5.yMin - pVhei2) * p.scrollY + pVhei2) / e1.tile.height;
        e1.posChanged = true;
        e1.scaleY *= 0.33;
        var e1Color: h3d.Vector = e1.color;
        e1Color.x = 0.9568627450980393;
        e1Color.y = 0.054901960784313725;
        e1Color.z = 0.30980392156862746;
        e1Color.w = 1.0;
        e1.alpha = 0.0;
    }

    public function switchColors(isAltColors: Bool): Void {
        this.altColors = isAltColors;
        this.setAltColor(this.altColors);
    }

    public function setAltColor(v: Bool): Void {
        var glowColor: Int = 1149674;
        var camFogTop: Int = 1149674;
        var camFogBot: Int = 1149674;
        var groundSmoke: Int = 1149674;
        var lightFxTile: String = "torchATFxBlue";
        var lightColor: Int = 1149674;
        this.biomeFxColor = 1149674;
        var scrollerShadowColor: h3d.Vector = this.level.scroller.shadowColor;
        scrollerShadowColor.x = 0.06666666666666667;
        scrollerShadowColor.y = 0.5411764705882353;
        scrollerShadowColor.z = 0.9176470588235294;
        scrollerShadowColor.w = 1.0;
        if (this.altColors) {
            glowColor = 15352081;
            camFogTop = 15352081;
            camFogBot = 15352081;
            groundSmoke = 15352081;
            lightFxTile = "torchATFxOrange";
            lightColor = 15352081;
            this.biomeFxColor = 15352081;
            var scrollerShadowColor2: h3d.Vector = this.level.scroller.shadowColor;
            scrollerShadowColor2.x = 0.9176470588235294;
            scrollerShadowColor2.y = 0.2549019607843137;
            scrollerShadowColor2.z = 0.06666666666666667;
            scrollerShadowColor2.w = 1.0;
        }
        var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("perlinNoise.png", hxd.res.Image) : hxd.res.Image).toTexture();
        var var22: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var22[0] = cast { inner: glowColor, animationTextureMask: glowAnimationMask };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var22);
        this.glowShader.setGlowDatas(colorsData);
        this.glowShader.setGlowDatas(colorsData);
        var var81: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var81[0] = cast { inner: glowColor, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
        colorsData = cast hl.types.ArrayObj.alloc(var81);
        this.bgGlowShader.setGlowDatas(colorsData);
        this.bgGlowShader.setGlowDatas(colorsData);
        var camFogShaderTopColor__: h3d.Vector = this.camFogShader.topColor__;
        camFogShaderTopColor__.x = (camFogTop >> 16 & 255) / 255.0;
        camFogShaderTopColor__.y = (camFogTop >> 8 & 255) / 255.0;
        camFogShaderTopColor__.z = (camFogTop & 255) / 255.0;
        camFogShaderTopColor__.w = (camFogTop >>> 24) / 255.0;
        var camFogShaderBotColor__: h3d.Vector = this.camFogShader.botColor__;
        camFogShaderBotColor__.x = (camFogBot >> 16 & 255) / 255.0;
        camFogShaderBotColor__.y = (camFogBot >> 8 & 255) / 255.0;
        camFogShaderBotColor__.z = (camFogBot & 255) / 255.0;
        camFogShaderBotColor__.w = (camFogBot >>> 24) / 255.0;
        var dat: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<Dynamic>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = this.lmap.biome;
        var topAlpha: Float = 0.0;
        var botAlpha: Float = 0.0;
        if (dat.camEffects != null) {
            if (dat.camEffects.camFogTopAlpha != null) {
                topAlpha = cast(dat.camEffects.camFogTopAlpha, Float);
            }
            if (dat.camEffects.camFogBotAlpha != null) {
                botAlpha = cast(dat.camEffects.camFogBotAlpha, Float);
            }
        }
        this.camFogShader.topColor__.w = topAlpha;
        this.camFogShader.botColor__.w = botAlpha;
        var tgSmokeColor: h3d.Vector = this.tgSmoke.color;
        var var153: Int = -16777216 | groundSmoke;
        tgSmokeColor.x = ((-16777216 | groundSmoke) >> 16 & 255) / 255.0;
        tgSmokeColor.y = (var153 >> 8 & 255) / 255.0;
        tgSmokeColor.z = (var153 & 255) / 255.0;
        tgSmokeColor.w = (var153 >>> 24) / 255.0;
        for (fx in this.lightFxs) {
            var assetsFx: SpriteLib;
            assetsFx = Assets.fx;
            var var182: Bool;
            var182 = false;
            if (assetsFx != null && fx.lib != assetsFx) {
                var182 = true;
                if (lightFxTile == null) {
                    fx.groupName = null;
                    fx.group = null;
                    fx.frameData = null;
                }
                if (fx.allocated && fx.lib != null) {
                    fx.lib.removeChild(fx);
                }
                fx.lib = assetsFx;
                if (fx.allocated) {
                    fx.lib.addChild(fx);
                }
                if (fx.pivot.isUndefined) {
                    var fxPivot: SpritePivot;
                    fxPivot = fx.pivot;
                    fxPivot.centerFactorX = fx.lib.defaultCenterX;
                    fxPivot.centerFactorY = fx.lib.defaultCenterY;
                    fxPivot.usingFactor = true;
                    fxPivot.isUndefined = false;
                    fx.updateTile();
                }
            }
            if (lightFxTile != null && lightFxTile != fx.groupName) {
                var182 = true;
                fx.groupName = lightFxTile;
            }
            if (fx.frame != 0) {
                var182 = true;
                fx.frame = 0;
            }
            if (!fx.destroyed && fx.groupName != null && var182) {
                var fxLib2: SpriteLib;
                fxLib2 = fx.lib;
                var fxGroupName: String;
                fxGroupName = fx.groupName;
                var var204: LibGroup;
                if (fxGroupName == null) {
                    var204 = fxLib2.currentGroup;
                } else {
                    var204 = fxLib2.groups.get(fxGroupName);
                }
                fx.group = var204;
                var fxLib: SpriteLib;
                fxLib = fx.lib;
                var fxGroupName2: String;
                fxGroupName2 = fx.groupName;
                var var207: LibGroup;
                if (fxGroupName2 == null) {
                    var207 = fxLib.currentGroup;
                } else {
                    var207 = fxLib.groups.get(fxGroupName2);
                }
                var var210: FrameData;
                if (var207 == null) {
                    var210 = null;
                } else {
                    var210 = var207.frames[0];
                }
                fx.frameData = var210;
                if (fx.frameData == null) {
                    throw 'Unknown frame: ${fx.groupName}(${0})';
                }
                fx.updateTile();
                if (fx.onFrameChange != null) {
                    fx.onFrameChange();
                }
            }
        }
        for (l in this.torchLights) {
            l.setColor(lightColor);
        }
    }
}
