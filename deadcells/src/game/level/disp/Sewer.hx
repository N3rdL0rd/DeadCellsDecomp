// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoPlatform;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import level.BiomeDisp;
import level.disp.WaterFall;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import libs.tilemap.CornerType;
import shader.GlowKey;

class Sewer extends BiomeDisp {
    public var PROBA_ALCO_PARAL: Int;
    public var old: Bool;
    public var arPipes: Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>;
    public var arDPforParalax: Array<{ var cx: Int; var cy: Int; var dp: DecoPlatform; var hei: Int; var wid: Int; }>;
    public var arTunnel: Array<{ var end: Int; var start: Int; var wid: Int; var y: Int; }>;
    public var cacheArTunnel: Array<Dynamic>;

    public function new(p: pr.Level, map: LevelMap, old: Bool = false) {
        var lmapHei: Int;
        var cacheArTunnel2: Array<Dynamic>;
        var var17: Int;
        this.PROBA_ALCO_PARAL = 60;
        super(p, map, null);
        this.old = old;
        this.arTunnel = ([] : Array<{ var end: Int; var start: Int; var wid: Int; var y: Int; }>);
        this.cacheArTunnel = [];
        var lmapWid: Int = this.lmap.wid;
        for (x in 0...lmapWid) {
            lmapHei = this.lmap.hei;
            for (y in 0...lmapHei) {
                cacheArTunnel2 = this.cacheArTunnel;
                var17 = x + y * this.lmap.wid;
                cacheArTunnel2[var17] = false;
            }
        }
        if (old) {
            this.fxTorch = "fxTorchGreen";
            this.fxCauldron = "fxTorchYellow";
            this.fxBrasero = "fxTorchYellow";
        } else {
            this.fxTorch = "fxTorchRed";
            this.fxCauldron = "fxTorchYellow";
            this.fxBrasero = "fxTorchYellow";
        }
        if (old) {
            var var51: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var51[0] = cast { inner: 13466880, outer: 5515264, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var51);
            this.groupMainProps.addShader(new GlowKey(colorsData));
        }
    }

    public override function decorateRoom(r: Room): Void {
        var var79: Int;
        var var82: Int;
        var var22: Bool;
        var lmap2: LevelMap;
        var var86: Int;
        var var88: Int;
        var var94: Int;
        var var115: Float;
        super.decorateRoom(r);
        this.arDPforParalax = ([] : Array<{ var cx: Int; var cy: Int; var dp: DecoPlatform; var hei: Int; var wid: Int; }>);
        for (var18 in this.lmap.listDecoPlatforms(5, 512, 2279426)) {
            if (this.lmap.getRoomAt(var18.cx, var18.cy) == r && this.lmap.getRoomAt(var18.cx, var18.cy) == this.lmap.getRoomAt(var18.cx + var18.wid - 1, var18.cy) && this.lmap.getRoomAt(var18.cx, var18.cy) == this.lmap.getRoomAt(var18.cx, var18.cy - 5)) {
                var79 = var18.cx - r.x + (var18.wid >> 1) - 2;
                var82 = var18.cy - r.y;
                var22 = true;
                for (var24 in 0...5) {
                    for (var27 in 0...5) {
                        lmap2 = this.lmap;
                        var86 = r.x + var79 + var24;
                        var88 = r.y + var82 - var27;
                        if (var86 >= 0 && var86 < lmap2.wid && var88 >= 0 && var88 < lmap2.hei) {
                            var94 = lmap2.decoGrid[var86 + var88 * lmap2.wid];
                        } else {
                            var94 = 0;
                        }
                        if (var94 & 2 == 0 && this.lmap.toCeilY(var79 + r.x + var24, var18.cy, null) + 1 >= 5) {
                            continue;
                        }
                        var22 = false;
                    }
                }
                if (var22) {
                    this.arDPforParalax.push(cast { cx: var79, cy: var82, wid: 5, hei: 5, dp: var18 });
                }
            }
        }
        var i: Int = 0;
        var arDPforParalaxLength: Int = this.arDPforParalax.length;
        while (i < arDPforParalaxLength) {
            i++;
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var115 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var115;
            if (((Std.int(var115) & 1073741823) : Int) % 100 < this.PROBA_ALCO_PARAL) {
                super.createHoles(r, false);
            } else {
                this.addAlcove(r);
            }
        }
    }

    public function addAlcove(r: Room): Void {
        var lmap2: LevelMap;
        var var59: Int;
        var var62: Int;
        var var69: Int;
        var var19: Bool;
        var lmap4: LevelMap;
        var var86: Int;
        var var90: Int;
        var var100: Int;
        var var28: Bool;
        var lmap5: LevelMap;
        var var122: Int;
        var var126: Int;
        var var136: Int;
        var lmap3: LevelMap;
        var var152: Int;
        var var156: Int;
        var var165: Int;
        var var195: Int;
        var decoGrid2: Array<Int>;
        var var199: Int;
        var p: { var cx: Int; var cy: Int; var dp: DecoPlatform; var hei: Int; var wid: Int; } = this.arDPforParalax.shift();
        var wid: Int = p.wid;
        var hei: Int = p.hei;
        var cx: Int = r.x + p.cx;
        var cy: Int = r.y + p.cy + 1;
        var dp: DecoPlatform = p.dp;
        if (dp.wid == 6) {
            var rng2: Rand = this.rng;
            var var14: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var14;
            var sign: Int = ((Std.int(var14) & 1073741823) : Int) % 2 * 2 - 1;
            if (sign == -1) {
                lmap2 = this.lmap;
                var59 = r.x + cx - 1;
                var62 = r.y + cy - 3;
                if (var59 >= 0 && var59 < lmap2.wid && var62 >= 0 && var62 < lmap2.hei) {
                    var69 = lmap2.decoGrid[var59 + var62 * lmap2.wid];
                } else {
                    var69 = 0;
                }
                var19 = var69 & 262144 == 0;
            } else {
                var19 = false;
            }
            if (var19) {
                super.addTorch((cx - 0.5) * 24.0, (cy - 3) * 24, null);
            } else {
                if (sign == 1) {
                    lmap4 = this.lmap;
                    var86 = r.x + cx + 5;
                    var90 = r.y + cy - 3;
                    if (var86 >= 0 && var86 < lmap4.wid && var90 >= 0 && var90 < lmap4.hei) {
                        var100 = lmap4.decoGrid[var86 + var90 * lmap4.wid];
                    } else {
                        var100 = 0;
                    }
                    var28 = var100 & 262144 == 0;
                } else {
                    var28 = false;
                }
                if (var28) {
                    super.addTorch((cx + 5.5) * 24.0, (cy - 3) * 24, null);
                }
            }
        } else {
            if (dp.wid >= 7) {
                lmap5 = this.lmap;
                var122 = r.x + cx - 1;
                var126 = r.y + cy - 3;
                if (var122 >= 0 && var122 < lmap5.wid && var126 >= 0 && var126 < lmap5.hei) {
                    var136 = lmap5.decoGrid[var122 + var126 * lmap5.wid];
                } else {
                    var136 = 0;
                }
                if (var136 & 262144 == 0) {
                    super.addTorch((cx - 0.5) * 24.0, (cy - 3) * 24, null);
                }
                lmap3 = this.lmap;
                var152 = r.x + cx + 5;
                var156 = r.y + cy - 3;
                if (var152 >= 0 && var152 < lmap3.wid && var156 >= 0 && var156 < lmap3.hei) {
                    var165 = lmap3.decoGrid[var152 + var156 * lmap3.wid];
                } else {
                    var165 = 0;
                }
                if (var165 & 262144 == 0) {
                    super.addTorch((cx + 5.5) * 24.0, (cy - 3) * 24, null);
                }
            }
        }
        this.groupBackWallProps.add(cx * 24, cy * 24, this.level.slib.getTileRandom("alcove", cast 0, cast 1, this.rng.random, null));
        var lmap6: LevelMap = this.lmap;
        var var38: DecoFlag = DecoFlag.WallUsed;
        for (var190 in 0...hei) {
            for (var193 in 0...wid) {
                var195 = cx + var193 + (cy - hei + var190) * lmap6.wid;
                decoGrid2 = lmap6.decoGrid;
                var199 = 1 << Type.enumIndex(var38);
                decoGrid2[var195] = decoGrid2[var195] | var199;
            }
        }
    }

    public override function createHoleGrid(r: Room, rgrid: Array<Dynamic>): Array<Dynamic> {
        var rWid: Int;
        var var10: Int;
        var rHei: Int = r.hei;
        for (y in 0...rHei) {
            rWid = r.wid;
            for (x in 0...rWid) {
                var10 = x + y * r.wid;
                rgrid[var10] = false;
            }
        }
        var dp: { var cx: Int; var cy: Int; var dp: DecoPlatform; var hei: Int; var wid: Int; } = this.arDPforParalax.shift();
        this.createAlcoveHole(r, dp.dp, dp.wid, dp.hei, dp.cx, dp.cy, cast rgrid);
        return rgrid;
    }

    public function createAlcoveHole(r: Room, dp: DecoPlatform, wid: Int, hei: Int, cx: Int, cy: Int, rgrid: Array<Dynamic>): Void {
        var var51: Int;
        var var65: Int;
        var decoGrid2: Array<Int>;
        var var68: Int;
        var lmap4: LevelMap;
        var var94: Int;
        var var98: Int;
        var var108: Int;
        var var33: Bool;
        var lmap5: LevelMap;
        var var133: Int;
        var var137: Int;
        var var147: Int;
        var var37: Bool;
        var lmap6: LevelMap;
        var var176: Int;
        var var180: Int;
        var var190: Int;
        var lmap3: LevelMap;
        var var216: Int;
        var var220: Int;
        var var230: Int;
        for (i in 0...wid) {
            for (j in 0...hei) {
                var51 = cx + i + (cy - j) * r.wid;
                rgrid[var51] = true;
            }
        }
        var lmap2: LevelMap = this.lmap;
        var var22: DecoFlag = DecoFlag.NoDeco;
        var var54: Int = cx + r.x;
        var var57: Int = dp.cy - hei + 1;
        for (var60 in 0...hei) {
            for (var62 in 0...wid) {
                var65 = var54 + var62 + (var57 + var60) * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                var68 = 1 << Type.enumIndex(var22);
                decoGrid2[var65] = decoGrid2[var65] | var68;
            }
        }
        if (dp.wid == 6) {
            var rng2: Rand = this.rng;
            var var80: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var80;
            var sign: Int = ((Std.int(var80) & 1073741823) : Int) % 2 * 2 - 1;
            if (sign == -1) {
                lmap4 = this.lmap;
                var94 = r.x + cx - 1;
                var98 = r.y + cy - 3;
                if (var94 >= 0 && var94 < lmap4.wid && var98 >= 0 && var98 < lmap4.hei) {
                    var108 = lmap4.decoGrid[var94 + var98 * lmap4.wid];
                } else {
                    var108 = 0;
                }
                var33 = var108 & 262144 == 0;
            } else {
                var33 = false;
            }
            if (var33) {
                super.addTorch((cx + r.x - 0.5) * 24.0, (cy + r.y - 2) * 24, null);
            } else {
                if (sign == 1) {
                    lmap5 = this.lmap;
                    var133 = r.x + cx + 5;
                    var137 = r.y + cy - 3;
                    if (var133 >= 0 && var133 < lmap5.wid && var137 >= 0 && var137 < lmap5.hei) {
                        var147 = lmap5.decoGrid[var133 + var137 * lmap5.wid];
                    } else {
                        var147 = 0;
                    }
                    var37 = var147 & 262144 == 0;
                } else {
                    var37 = false;
                }
                if (var37) {
                    super.addTorch((cx + r.x + 5.5) * 24.0, (cy + r.y - 2) * 24, null);
                }
            }
        } else {
            if (dp.wid >= 7) {
                lmap6 = this.lmap;
                var176 = r.x + cx - 1;
                var180 = r.y + cy - 3;
                if (var176 >= 0 && var176 < lmap6.wid && var180 >= 0 && var180 < lmap6.hei) {
                    var190 = lmap6.decoGrid[var176 + var180 * lmap6.wid];
                } else {
                    var190 = 0;
                }
                if (var190 & 262144 == 0) {
                    super.addTorch((cx + r.x - 0.5) * 24.0, (cy + r.y - 2) * 24, null);
                }
                lmap3 = this.lmap;
                var216 = r.x + cx + 5;
                var220 = r.y + cy - 3;
                if (var216 >= 0 && var216 < lmap3.wid && var220 >= 0 && var220 < lmap3.hei) {
                    var230 = lmap3.decoGrid[var216 + var220 * lmap3.wid];
                } else {
                    var230 = 0;
                }
                if (var230 & 262144 == 0) {
                    super.addTorch((cx + r.x + 5.5) * 24.0, (cy + r.y - 2) * 24, null);
                }
            }
        }
        super.addTile(this.groupBackWallProps, "archeSmall", cx + r.x, dp.cy - hei + 1, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
    }

    public override function addHoleBackground(r: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        var ar: Array<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }>;
        var assetsFx: SpriteLib;
        var sbAddProps2: HSpriteBatch;
        var var46: Null<Int>;
        var var164: Null<Float>;
        var var166: Null<Float>;
        var gg: HSpriteBE;
        var ggPivot: SpritePivot;
        var assetsFx2: SpriteLib;
        var sbAddProps3: HSpriteBatch;
        var var215: Null<Int>;
        var var217: Null<Float>;
        var var219: Null<Float>;
        var hSpriteBE: HSpriteBE;
        var pivot2: SpritePivot;
        super.addHoleBackground(r, xmin, xmax, ymin, ymax);
        if (this.old) {
            var toTile2: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/sewersOld/archeSmallBg_0.png", hxd.res.Image) : hxd.res.Image).toTile();
            var var19: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile2, fg: (cast hxd.Res.get_loader().loadCache("scroller/sewersOld/archeSmallFg_0.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: true };
            var toTile3: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/sewersOld/archeSmallBg_1.png", hxd.res.Image) : hxd.res.Image).toTile();
            var var23: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile3, fg: (cast hxd.Res.get_loader().loadCache("scroller/sewersOld/archeSmallFg_1.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: false };
            var toTile4: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/sewersOld/archeSmallBg_2.png", hxd.res.Image) : hxd.res.Image).toTile();
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var var28: hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }> = new hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }>(3);
            var28[0] = var19;
            var28[1] = var23;
            var28[2] = cast { bg: toTile4, fg: (cast loader.loadCache("scroller/sewersOld/archeSmallFg_2.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: false };
            ar = cast hl.types.ArrayObj.alloc(var28);
        } else {
            var toTile5: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/sewers/archeSmallBg_0.png", hxd.res.Image) : hxd.res.Image).toTile();
            var var91: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile5, fg: (cast hxd.Res.get_loader().loadCache("scroller/sewers/archeSmallFg_0.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: true };
            var toTile6: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/sewers/archeSmallBg_1.png", hxd.res.Image) : hxd.res.Image).toTile();
            var var105: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile6, fg: (cast hxd.Res.get_loader().loadCache("scroller/sewers/archeSmallFg_1.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: false };
            var toTile7: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/sewers/archeSmallBg_2.png", hxd.res.Image) : hxd.res.Image).toTile();
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            var var121: hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }> = new hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }>(3);
            var121[0] = var91;
            var121[1] = var105;
            var121[2] = cast { bg: toTile7, fg: (cast loader2.loadCache("scroller/sewers/archeSmallFg_2.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: false };
            ar = cast hl.types.ArrayObj.alloc(var121);
        }
        var bg: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = this.rng.arrayPick((cast ar : Array<Dynamic>));
        super.addBgScroller(xmin, xmax, ymin, ymax + 1, bg.bg, 0.9, cast 1, true, null, null);
        super.addBgScroller(xmin, xmax, ymin, ymax + 1, bg.fg, 0.95, cast 1, true, null, null);
        var fo0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/sewers/fog.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.98, cast 1, true, null, null);
        fo0.blendMode = h2d.BlendMode.Add;
        fo0.alpha = 0.25;
        if (!this.old) {
            if (bg.greenGlow) {
                assetsFx = Assets.fx;
                sbAddProps2 = this.sbAddProps;
                var46 = 0;
                var164 = 0.5;
                var166 = 0.5;
                if (var166 == null) {
                    var166 = 0.0;
                }
                if (var164 == null) {
                    var164 = 0.0;
                }
                if (var46 == null) {
                    var46 = 0;
                }
                if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
                    sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
                }
                gg = new HSpriteBE(sbAddProps2, assetsFx, "fxGlowGreen", var46);
                ggPivot = gg.pivot;
                ggPivot.centerFactorX = cast(var164, Float);
                ggPivot.centerFactorY = cast(var166, Float);
                ggPivot.usingFactor = true;
                ggPivot.isUndefined = false;
                gg.updateTile();
                gg.scaleX = 2.0;
                gg.scaleY = 2.0;
                gg.a = 0.1;
                gg.x = (xmin + (xmax - xmin + 1) * 0.5) * 24.0;
                gg.y = (ymin + (ymax - ymin + 1) * 0.5) * 24.0;
                super.addDecoLight(gg.x, gg.y, "SewersAlcove_Green");
            } else {
                assetsFx2 = Assets.fx;
                sbAddProps3 = this.sbAddProps;
                var215 = 0;
                var217 = 0.5;
                var219 = 0.5;
                if (var219 == null) {
                    var219 = 0.0;
                }
                if (var217 == null) {
                    var217 = 0.0;
                }
                if (var215 == null) {
                    var215 = 0;
                }
                if (sbAddProps3.tile.isDisposed() && assetsFx2.pages.length == 1) {
                    sbAddProps3.tile.setTexture(assetsFx2.pages[0].innerTex);
                }
                hSpriteBE = new HSpriteBE(sbAddProps3, assetsFx2, "fxGlowRed", var215);
                pivot2 = hSpriteBE.pivot;
                pivot2.centerFactorX = cast(var217, Float);
                pivot2.centerFactorY = cast(var219, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                hSpriteBE.updateTile();
                hSpriteBE.scaleX = 1.5;
                hSpriteBE.scaleY = 1.5;
                hSpriteBE.a = 0.1;
                hSpriteBE.x = (xmin + (xmax - xmin + 1) * 0.5) * 24.0;
                hSpriteBE.y = (ymin + (ymax - ymin + 1) * 0.5) * 24.0;
                super.addDecoLight(hSpriteBE.x, hSpriteBE.y, "SewersAlcove_Red");
            }
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var i: Int = 0;
        while (i < this.lmap.wid - 5) {
            new WaterFall(this, i, 0, this.lmap.hei, Const.DP_FOREGROUND_FX, null, null);
            var rng2: Rand = this.rng;
            var var25: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var25;
            var dx: Int = 20 + ((Std.int(var25) & 1073741823) : Int) % 31;
            if (this.old) {
                dx = dx >> 1;
            }
            i += dx;
        }
    }

    public override function renderFloorStamps(): Void {
        var xStart: Int;
        var xEnd: Int;
        var lWid: Int;
        var lmap4: LevelMap;
        var var45: Int;
        var var48: Int;
        var var55: Int;
        var var25: Bool;
        var wid: Int;
        var t: { var end: Int; var start: Int; var wid: Int; var y: Int; };
        var var79: Int;
        var var83: Int;
        var cacheArTunnel2: Array<Dynamic>;
        var var86: Int;
        var lmapHei: Int;
        var lmap5: LevelMap;
        var var107: Int;
        var lmap2: LevelMap;
        var var118: Int;
        var decoGrid2: Array<Int>;
        var lmap6: LevelMap;
        var var141: Int;
        var lmap3: LevelMap;
        var var152: Int;
        var decoGrid3: Array<Int>;
        var lmapHei2: Int;
        var lmap7: LevelMap;
        var var182: Int;
        var lmap8: LevelMap;
        var var194: Int;
        var decoGrid4: Array<Int>;
        var lmap9: LevelMap;
        var var217: Int;
        var lmap10: LevelMap;
        var var229: Int;
        var decoGrid5: Array<Int>;
        for (l in this.lmap.listDecoPlatforms(0, 512, 182274)) {
            xStart = -1;
            xEnd = -1;
            if (l.wid < 6) {
                continue;
            }
            lWid = l.wid;
            for (i in 0...lWid) {
                if (this.lmap.toCeilY(l.cx + i, l.cy + 1, null) == 3) {
                    lmap4 = this.lmap;
                    var45 = l.cx + i;
                    var48 = l.cy - 3;
                    if (var45 >= 0 && var45 < lmap4.wid && var48 >= 0 && var48 < lmap4.hei) {
                        var55 = lmap4.decoGrid[var45 + var48 * lmap4.wid];
                    } else {
                        var55 = 0;
                    }
                    var25 = var55 & 128 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    if (xStart == -1) {
                        xStart = l.cx + i;
                    } else {
                        xEnd = l.cx + i;
                    }
                } else {
                    if (xStart != -1) {
                        break;
                    }
                }
            }
            if (xStart != -1 && xEnd != -1 && xStart < xEnd) {
                wid = xEnd - 2 - (xStart + 3);
                if (wid > 0) {
                    t = { start: xStart, end: xEnd, y: l.cy - 2, wid: wid };
                    this.arTunnel.push(t);
                    var79 = xEnd + 1;
                    for (x in xStart...var79) {
                        var83 = t.y + 3;
                        for (y in t.y...var83) {
                            cacheArTunnel2 = this.cacheArTunnel;
                            var86 = x + y * this.lmap.wid;
                            cacheArTunnel2[var86] = true;
                        }
                    }
                }
            }
        }
        var lmapWid: Int = this.lmap.wid;
        for (i in 0...lmapWid) {
            lmapHei = this.lmap.hei;
            for (j in 0...lmapHei) {
                if (this.hasTunnelAt(i, j)) {
                    lmap5 = this.lmap;
                    if (i >= 0 && i < lmap5.wid && j >= 0 && j < lmap5.hei) {
                        var107 = lmap5.decoGrid[i + j * lmap5.wid];
                    } else {
                        var107 = 0;
                    }
                    if (var107 & 4194304 != 0) {
                        lmap2 = this.lmap;
                        var118 = i + (j - 1) * lmap2.wid;
                        decoGrid2 = lmap2.decoGrid;
                        decoGrid2[var118] = decoGrid2[var118] | 33554432;
                    }
                    lmap6 = this.lmap;
                    if (i >= 0 && i < lmap6.wid && j >= 0 && j < lmap6.hei) {
                        var141 = lmap6.decoGrid[i + j * lmap6.wid];
                    } else {
                        var141 = 0;
                    }
                    if (var141 & 512 != 0) {
                        lmap3 = this.lmap;
                        var152 = i + (j + 1) * lmap3.wid;
                        decoGrid3 = lmap3.decoGrid;
                        decoGrid3[var152] = decoGrid3[var152] | 16777216;
                    }
                }
            }
        }
        super.renderFloorStamps();
        var lmapWid2: Int = this.lmap.wid;
        for (i in 0...lmapWid2) {
            lmapHei2 = this.lmap.hei;
            for (j in 0...lmapHei2) {
                if (this.hasTunnelAt(i, j)) {
                    lmap7 = this.lmap;
                    if (i >= 0 && i < lmap7.wid && j >= 0 && j < lmap7.hei) {
                        var182 = lmap7.decoGrid[i + j * lmap7.wid];
                    } else {
                        var182 = 0;
                    }
                    if (var182 & 4194304 != 0) {
                        lmap8 = this.lmap;
                        var194 = i + (j - 1) * lmap8.wid;
                        decoGrid4 = lmap8.decoGrid;
                        decoGrid4[var194] = decoGrid4[var194] & -33554433;
                    }
                    lmap9 = this.lmap;
                    if (i >= 0 && i < lmap9.wid && j >= 0 && j < lmap9.hei) {
                        var217 = lmap9.decoGrid[i + j * lmap9.wid];
                    } else {
                        var217 = 0;
                    }
                    if (var217 & 512 != 0) {
                        lmap10 = this.lmap;
                        var229 = i + (j + 1) * lmap10.wid;
                        decoGrid5 = lmap10.decoGrid;
                        decoGrid5[var229] = decoGrid5[var229] & -16777217;
                    }
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.hasGround && z.flags & 2048 == 0 && z.flags & 2097152 != 0 && z.xmax - z.xmin >= 4 && z.ymax - z.ymin >= 3) {
            this.addPipeFall(z);
        } else {
            if (z.hasGround && z.flags & 2048 == 0 && z.flags & 16 == 0 && z.flags & 262144 == 0 && z.xmax - z.xmin >= 4 && z.ymax - z.ymin >= 3) {
                this.addGridFloor(z);
            }
        }
    }

    public function addGridFloor(z: DecoZone): Void {
        var var71: Int;
        var decoGrid2: Array<Int>;
        var var74: Int;
        var wid: Int = z.xmax - z.xmin;
        var widGF: Int = (wid % 2 == 0 ? 4 : 3);
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5 - Std.int(widGF / 2));
        var cy: Int = z.ymax;
        for (i in 0...widGF) {
            if (this.hasTunnelAt(cx + i, cy)) {
                return;
            }
            if (this.hasTunnelAt(cx + i, cy - 1)) {
                return;
            }
        }
        this.groupBackWallProps.add(Std.int((z.xmax + z.xmin) * 0.5 * 24.0), Std.int(z.ymax * 24), this.level.slib.getTileRandom("gridFloor", 0.5, cast 1, this.rng.random, null));
        var lmap2: LevelMap = this.lmap;
        var var30: DecoFlag = DecoFlag.WallUsed;
        for (var68 in 0...2) {
            for (var32 in 0...widGF) {
                var71 = cx + var32 + (cy - 2 + var68) * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                var74 = 1 << Type.enumIndex(var30);
                decoGrid2[var71] = decoGrid2[var71] | var74;
            }
        }
    }

    public function addPipeFall(z: DecoZone): Void {
        var lmap2: LevelMap;
        var wid2: Int;
        var var15: Int;
        var var20: Bool;
        var var21: SpotFlags;
        var var43: Int;
        var rng2: Rand = this.rng;
        var var27: Int = z.xmin + 2;
        var var29: Int = z.xmax - 2;
        var var32: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var32;
        var cx: Int = var27 + ((Std.int(var32) & 1073741823) : Int) % ((var29 - var27 + 1) : Int);
        var heiAvailable: Int = 0;
        var zYmax: Int = z.ymax;
        for (y in z.ymin...zYmax) {
            lmap2 = this.lmap;
            wid2 = lmap2.wid;
            var15 = cx + y * lmap2.wid;
            if (var15 >= lmap2.fastSpots.length) {
                var20 = false;
            } else {
                var21 = lmap2.fastSpots[var15];
                if (var21 != null) {
                    if (31 < 5) {
                        var43 = var21.high;
                    } else {
                        var43 = var21.low;
                    }
                    var20 = var43 & 1 << 5 != 0;
                } else {
                    var20 = false;
                }
            }
            if (var20) {
                break;
            }
            heiAvailable++;
        }
        if (heiAvailable < 4) {
            return;
        }
        (new en.deco.PipeFall(this.level, cx, z.ymax - 1, heiAvailable, false)).init();
    }

    public override function renderFrontWalls(): Void {
        var numPipes: Int;
        var rWid: Int;
        var var89: Int;
        var rHei: Int;
        var var90: Int;
        var lmap7: LevelMap;
        var wid2: Int;
        var var17: Bool;
        var var104: Int;
        var i: Int;
        var rng2: Rand;
        var rX: Int;
        var rWid2: Int;
        var var109: Int;
        var seed2: Float;
        var var112: Float;
        var cx: Int;
        var rng3: Rand;
        var rY: Int;
        var rHei2: Int;
        var var123: Int;
        var seed3: Float;
        var var127: Float;
        var cy: Int;
        var nTry: Int;
        var lmap8: LevelMap;
        var wid3: Int;
        var var149: Bool;
        var lmap2: LevelMap;
        var wid6: Int;
        var var159: Int;
        var var34: Bool;
        var lmap9: LevelMap;
        var wid7: Int;
        var var176: Int;
        var var36: Bool;
        var lmap10: LevelMap;
        var wid4: Int;
        var var200: Int;
        var var37: Bool;
        var lmap11: LevelMap;
        var wid8: Int;
        var var219: Int;
        var var39: Bool;
        var lmap12: LevelMap;
        var wid9: Int;
        var var238: Int;
        var var40: Bool;
        var lmap13: LevelMap;
        var var247: Int;
        var var258: Int;
        var var41: Bool;
        var rng4: Rand;
        var rX2: Int;
        var rWid3: Int;
        var var269: Int;
        var seed4: Float;
        var var273: Float;
        var rng5: Rand;
        var rY2: Int;
        var rY3: Int;
        var var42: Int;
        var seed5: Float;
        var var284: Float;
        var var44: Int;
        var lmap14: LevelMap;
        var wid10: Int;
        var var304: Bool;
        var lmap15: LevelMap;
        var wid11: Int;
        var var315: Int;
        var var322: Bool;
        var lmap16: LevelMap;
        var wid12: Int;
        var var333: Int;
        var var340: Bool;
        var lmap17: LevelMap;
        var wid13: Int;
        var var359: Int;
        var var366: Bool;
        var lmap18: LevelMap;
        var wid14: Int;
        var var379: Int;
        var var386: Bool;
        var lmap19: LevelMap;
        var wid15: Int;
        var var399: Int;
        var var406: Bool;
        var lmap20: LevelMap;
        var var409: Int;
        var var420: Int;
        var var427: Bool;
        var origin: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; };
        var off: Array<{ var x: Int; var y: Int; }>;
        var var438: Int;
        var lmap21: LevelMap;
        var wid16: Int;
        var var456: Bool;
        var lmap3: LevelMap;
        var wid17: Int;
        var var466: Int;
        var var50: Bool;
        var lmap22: LevelMap;
        var wid18: Int;
        var var483: Int;
        var var52: Bool;
        var lmap23: LevelMap;
        var var507: Int;
        var var53: Bool;
        var lmap24: LevelMap;
        var var525: Int;
        var var54: Bool;
        var lmap25: LevelMap;
        var var543: Int;
        var var55: Bool;
        var lmap26: LevelMap;
        var var552: Int;
        var var554: Int;
        var var557: Int;
        var var56: Bool;
        var var564: Int;
        var lmap27: LevelMap;
        var lmap4: LevelMap;
        var var590: Int;
        var var59: Bool;
        var lmap28: LevelMap;
        var var606: Int;
        var var61: Bool;
        var lmap29: LevelMap;
        var var621: Int;
        var var624: Int;
        var var62: Bool;
        var lmap30: LevelMap;
        var var629: Int;
        var var632: Int;
        var var63: Bool;
        var lmap31: LevelMap;
        var var637: Int;
        var var640: Int;
        var var64: Bool;
        var lmap32: LevelMap;
        var var645: Int;
        var var646: Int;
        var var65: Bool;
        var var655: Int;
        var lmap33: LevelMap;
        var var659: Int;
        var var662: Bool;
        var lmap5: LevelMap;
        var var665: Int;
        var var66: Bool;
        var lmap34: LevelMap;
        var var671: Int;
        var var68: Bool;
        var lmap35: LevelMap;
        var var677: Int;
        var var69: Bool;
        var lmap36: LevelMap;
        var var682: Int;
        var var70: Bool;
        var lmap37: LevelMap;
        var var687: Int;
        var var71: Bool;
        var lmap38: LevelMap;
        var var692: Int;
        var wid19: Int;
        var var72: Bool;
        var var710: Int;
        var lmap39: LevelMap;
        var var715: Bool;
        var lmap6: LevelMap;
        var var73: Bool;
        var lmap40: LevelMap;
        var var74: Bool;
        var lmap41: LevelMap;
        var wid20: Int;
        var var75: Bool;
        var lmap42: LevelMap;
        var wid21: Int;
        var var76: Bool;
        var lmap43: LevelMap;
        var wid22: Int;
        var var77: Bool;
        var lmap44: LevelMap;
        var wid5: Int;
        var var777: Int;
        var var78: Bool;
        var var784: { var x: Int; var y: Int; };
        var offset: { var x: Int; var y: Int; };
        var originChilds: Array<Dynamic>;
        super.renderFrontWalls();
        for (r in this.lmap.rooms) {
            numPipes = 0;
            rWid = r.wid;
            var89 = r.x + r.wid;
            for (x in r.x...var89) {
                rHei = r.hei;
                var90 = r.y + r.hei;
                for (y in r.y...var90) {
                    lmap7 = this.lmap;
                    if (x >= 0 && x < lmap7.wid && y >= 0 && y < lmap7.hei) {
                        wid2 = lmap7.wid;
                        var17 = lmap7.collisions[x + y * lmap7.wid] & 225 == 1;
                    } else {
                        var17 = true;
                    }
                    if (var17) {
                        numPipes++;
                    }
                }
            }
            var104 = Std.int(numPipes / 100);
            numPipes = var104;
            i = 0;
            while (i < numPipes) {
                i++;
                rng2 = this.rng;
                rX = r.x;
                rWid2 = r.wid;
                var109 = r.x + r.wid;
                seed2 = rng2.seed;
                var112 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var112;
                cx = rX + ((Std.int(var112) & 1073741823) : Int) % ((var109 - rX + 1) : Int);
                rng3 = this.rng;
                rY = r.y;
                rHei2 = r.hei;
                var123 = r.y + r.hei;
                seed3 = rng3.seed;
                var127 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var127;
                cy = rY + ((Std.int(var127) & 1073741823) : Int) % ((var123 - rY + 1) : Int);
                nTry = 0;
                while (true) {
                    lmap8 = this.lmap;
                    if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                        wid3 = lmap8.wid;
                        var149 = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                    } else {
                        var149 = true;
                    }
                    if (var149) {
                        lmap2 = this.lmap;
                        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                            wid6 = lmap2.wid;
                            var159 = lmap2.decoGrid[cx + cy * lmap2.wid];
                        } else {
                            var159 = 0;
                        }
                        var34 = var159 & 262144 == 0;
                    } else {
                        var34 = false;
                    }
                    if (var34) {
                        lmap9 = this.lmap;
                        if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                            wid7 = lmap9.wid;
                            var176 = lmap9.decoGrid[cx + cy * lmap9.wid];
                        } else {
                            var176 = 0;
                        }
                        var36 = var176 & 2 == 0;
                    } else {
                        var36 = false;
                    }
                    if (var36 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                        lmap10 = this.lmap;
                        if (cx - 1 >= 0 && cx - 1 < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                            wid4 = lmap10.wid;
                            var200 = lmap10.decoGrid[cx - 1 + cy * lmap10.wid];
                        } else {
                            var200 = 0;
                        }
                        var37 = var200 & 65536 == 0;
                    } else {
                        var37 = false;
                    }
                    if (var37) {
                        lmap11 = this.lmap;
                        if (cx + 1 >= 0 && cx + 1 < lmap11.wid && cy >= 0 && cy < lmap11.hei) {
                            wid8 = lmap11.wid;
                            var219 = lmap11.decoGrid[cx + 1 + cy * lmap11.wid];
                        } else {
                            var219 = 0;
                        }
                        var39 = var219 & 65536 == 0;
                    } else {
                        var39 = false;
                    }
                    if (var39) {
                        lmap12 = this.lmap;
                        if (cx >= 0 && cx < lmap12.wid && cy + 1 >= 0 && cy + 1 < lmap12.hei) {
                            wid9 = lmap12.wid;
                            var238 = lmap12.decoGrid[cx + (cy + 1) * lmap12.wid];
                        } else {
                            var238 = 0;
                        }
                        var40 = var238 & 4194304 == 0;
                    } else {
                        var40 = false;
                    }
                    if (var40) {
                        lmap13 = this.lmap;
                        var247 = cx + 1;
                        if (var247 >= 0 && var247 < lmap13.wid && cy - 1 >= 0 && cy - 1 < lmap13.hei) {
                            var258 = lmap13.decoGrid[var247 + (cy - 1) * lmap13.wid];
                        } else {
                            var258 = 0;
                        }
                        var41 = var258 & 512 == 0;
                    } else {
                        var41 = false;
                    }
                    if (var41 || nTry >= 5) {
                        break;
                    }
                    rng4 = this.rng;
                    rX2 = r.x;
                    rWid3 = r.wid;
                    var269 = r.x + r.wid;
                    seed4 = rng4.seed;
                    var273 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var273;
                    cx = rX2 + ((Std.int(var273) & 1073741823) : Int) % ((var269 - rX2 + 1) : Int);
                    rng5 = this.rng;
                    rY2 = r.y;
                    rY3 = r.y;
                    var42 = r.hei;
                    seed5 = rng5.seed;
                    var284 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var284;
                    var44 = Std.int(var284);
                    var44 = var44 & 1073741823;
                    var44 = var44 % ((rY3 + var42 - rY2 + 1) : Int);
                    var42 = rY2 + var44;
                    cy = var42;
                    nTry++;
                }
                lmap14 = this.lmap;
                if (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                    wid10 = lmap14.wid;
                    var304 = lmap14.collisions[cx + cy * lmap14.wid] & 225 == 1;
                } else {
                    var304 = true;
                }
                if (var304) {
                    lmap15 = this.lmap;
                    if (cx >= 0 && cx < lmap15.wid && cy >= 0 && cy < lmap15.hei) {
                        wid11 = lmap15.wid;
                        var315 = lmap15.decoGrid[cx + cy * lmap15.wid];
                    } else {
                        var315 = 0;
                    }
                    var322 = var315 & 262144 == 0;
                } else {
                    var322 = false;
                }
                if (var322) {
                    lmap16 = this.lmap;
                    if (cx >= 0 && cx < lmap16.wid && cy >= 0 && cy < lmap16.hei) {
                        wid12 = lmap16.wid;
                        var333 = lmap16.decoGrid[cx + cy * lmap16.wid];
                    } else {
                        var333 = 0;
                    }
                    var340 = var333 & 2 == 0;
                } else {
                    var340 = false;
                }
                if (var340 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    lmap17 = this.lmap;
                    if (cx - 1 >= 0 && cx - 1 < lmap17.wid && cy >= 0 && cy < lmap17.hei) {
                        wid13 = lmap17.wid;
                        var359 = lmap17.decoGrid[cx - 1 + cy * lmap17.wid];
                    } else {
                        var359 = 0;
                    }
                    var366 = var359 & 65536 == 0;
                } else {
                    var366 = false;
                }
                if (var366) {
                    lmap18 = this.lmap;
                    if (cx + 1 >= 0 && cx + 1 < lmap18.wid && cy >= 0 && cy < lmap18.hei) {
                        wid14 = lmap18.wid;
                        var379 = lmap18.decoGrid[cx + 1 + cy * lmap18.wid];
                    } else {
                        var379 = 0;
                    }
                    var386 = var379 & 65536 == 0;
                } else {
                    var386 = false;
                }
                if (var386) {
                    lmap19 = this.lmap;
                    if (cx >= 0 && cx < lmap19.wid && cy + 1 >= 0 && cy + 1 < lmap19.hei) {
                        wid15 = lmap19.wid;
                        var399 = lmap19.decoGrid[cx + (cy + 1) * lmap19.wid];
                    } else {
                        var399 = 0;
                    }
                    var406 = var399 & 4194304 == 0;
                } else {
                    var406 = false;
                }
                if (var406) {
                    lmap20 = this.lmap;
                    var409 = cx + 1;
                    if (var409 >= 0 && var409 < lmap20.wid && cy - 1 >= 0 && cy - 1 < lmap20.hei) {
                        var420 = lmap20.decoGrid[var409 + (cy - 1) * lmap20.wid];
                    } else {
                        var420 = 0;
                    }
                    var427 = var420 & 512 == 0;
                } else {
                    var427 = false;
                }
                if (!var427) {
                    continue;
                }
                this.arPipes = ([] : Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>);
                origin = this.drawPipe(cx, cy, ([] : Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>));
                off = ([] : Array<{ var x: Int; var y: Int; }>);
                var438 = cy + 1;
                lmap21 = this.lmap;
                if (cx >= 0 && cx < lmap21.wid && var438 >= 0 && var438 < lmap21.hei) {
                    wid16 = lmap21.wid;
                    var456 = lmap21.collisions[cx + var438 * lmap21.wid] & 225 == 1;
                } else {
                    var456 = true;
                }
                if (var456) {
                    lmap3 = this.lmap;
                    if (cx >= 0 && cx < lmap3.wid && var438 >= 0 && var438 < lmap3.hei) {
                        wid17 = lmap3.wid;
                        var466 = lmap3.decoGrid[cx + var438 * lmap3.wid];
                    } else {
                        var466 = 0;
                    }
                    var50 = var466 & 262144 == 0;
                } else {
                    var50 = false;
                }
                if (var50) {
                    lmap22 = this.lmap;
                    if (cx >= 0 && cx < lmap22.wid && var438 >= 0 && var438 < lmap22.hei) {
                        wid18 = lmap22.wid;
                        var483 = lmap22.decoGrid[cx + var438 * lmap22.wid];
                    } else {
                        var483 = 0;
                    }
                    var52 = var483 & 2 == 0;
                } else {
                    var52 = false;
                }
                if (var52 && cx >= 0 && cx < this.lmap.wid && var438 >= 0 && var438 < this.lmap.hei) {
                    lmap23 = this.lmap;
                    if (cx - 1 >= 0 && cx - 1 < lmap23.wid && var438 >= 0 && var438 < lmap23.hei) {
                        var507 = lmap23.decoGrid[cx - 1 + var438 * lmap23.wid];
                    } else {
                        var507 = 0;
                    }
                    var53 = var507 & 65536 == 0;
                } else {
                    var53 = false;
                }
                if (var53) {
                    lmap24 = this.lmap;
                    if (cx + 1 >= 0 && cx + 1 < lmap24.wid && var438 >= 0 && var438 < lmap24.hei) {
                        var525 = lmap24.decoGrid[cx + 1 + var438 * lmap24.wid];
                    } else {
                        var525 = 0;
                    }
                    var54 = var525 & 65536 == 0;
                } else {
                    var54 = false;
                }
                if (var54) {
                    lmap25 = this.lmap;
                    if (cx >= 0 && cx < lmap25.wid && var438 + 1 >= 0 && var438 + 1 < lmap25.hei) {
                        var543 = lmap25.decoGrid[cx + (var438 + 1) * lmap25.wid];
                    } else {
                        var543 = 0;
                    }
                    var55 = var543 & 4194304 == 0;
                } else {
                    var55 = false;
                }
                if (var55) {
                    lmap26 = this.lmap;
                    var552 = cx + 1;
                    var554 = var438 - 1;
                    if (var552 >= 0 && var552 < lmap26.wid && var554 >= 0 && var554 < lmap26.hei) {
                        var44 = lmap26.wid;
                        var557 = lmap26.decoGrid[var552 + var554 * var44];
                    } else {
                        var557 = 0;
                    }
                    var42 = 512;
                    var56 = var557 & 512 == 0;
                } else {
                    var56 = false;
                }
                if (var56) {
                    off.push({ x: 0, y: 1 });
                }
                var564 = cy - 1;
                lmap27 = this.lmap;
                if (cx < 0 || cx >= lmap27.wid || var564 < 0 || var564 >= lmap27.hei || lmap27.collisions[cx + var564 * lmap27.wid] & 225 == 1) {
                    lmap4 = this.lmap;
                    if (cx >= 0 && cx < lmap4.wid && var564 >= 0 && var564 < lmap4.hei) {
                        var590 = lmap4.decoGrid[cx + var564 * lmap4.wid];
                    } else {
                        var590 = 0;
                    }
                    var59 = var590 & 262144 == 0;
                } else {
                    var59 = false;
                }
                if (var59) {
                    lmap28 = this.lmap;
                    if (cx >= 0 && cx < lmap28.wid && var564 >= 0 && var564 < lmap28.hei) {
                        var606 = lmap28.decoGrid[cx + var564 * lmap28.wid];
                    } else {
                        var606 = 0;
                    }
                    var61 = var606 & 2 == 0;
                } else {
                    var61 = false;
                }
                if (var61 && cx >= 0 && cx < this.lmap.wid && var564 >= 0 && var564 < this.lmap.hei) {
                    lmap29 = this.lmap;
                    var621 = cx - 1;
                    if (var621 >= 0 && var621 < lmap29.wid && var564 >= 0 && var564 < lmap29.hei) {
                        var44 = lmap29.wid;
                        var624 = lmap29.decoGrid[var621 + var564 * var44];
                    } else {
                        var624 = 0;
                    }
                    var42 = 65536;
                    var62 = var624 & 65536 == 0;
                } else {
                    var62 = false;
                }
                if (var62) {
                    lmap30 = this.lmap;
                    var629 = cx + 1;
                    if (var629 >= 0 && var629 < lmap30.wid && var564 >= 0 && var564 < lmap30.hei) {
                        var44 = lmap30.wid;
                        var632 = lmap30.decoGrid[var629 + var564 * var44];
                    } else {
                        var632 = 0;
                    }
                    var42 = 65536;
                    var63 = var632 & 65536 == 0;
                } else {
                    var63 = false;
                }
                if (var63) {
                    lmap31 = this.lmap;
                    var637 = var564 + 1;
                    if (cx >= 0 && cx < lmap31.wid && var637 >= 0 && var637 < lmap31.hei) {
                        var44 = lmap31.wid;
                        var640 = lmap31.decoGrid[cx + var637 * var44];
                    } else {
                        var640 = 0;
                    }
                    var42 = 4194304;
                    var64 = var640 & 4194304 == 0;
                } else {
                    var64 = false;
                }
                if (var64) {
                    lmap32 = this.lmap;
                    var645 = cx + 1;
                    var646 = var564 - 1;
                    if (var645 >= 0 && var645 < lmap32.wid && var646 >= 0 && var646 < lmap32.hei) {
                        var42 = var645 + var646 * lmap32.wid;
                        var42 = lmap32.decoGrid[var42];
                    } else {
                        var42 = 0;
                    }
                    var44 = 512;
                    var42 = var42 & 512;
                    var65 = var42 == 0;
                } else {
                    var65 = false;
                }
                if (var65) {
                    off.push({ x: 0, y: -1 });
                }
                var655 = cx + 1;
                lmap33 = this.lmap;
                if (var655 >= 0 && var655 < lmap33.wid && cy >= 0 && cy < lmap33.hei) {
                    var44 = lmap33.wid;
                    var659 = lmap33.collisions[var655 + cy * var44];
                    var42 = 225;
                    var662 = var659 & 225 == 1;
                } else {
                    var662 = true;
                }
                if (var662) {
                    lmap5 = this.lmap;
                    if (var655 >= 0 && var655 < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                        var44 = lmap5.wid;
                        var665 = lmap5.decoGrid[var655 + cy * var44];
                    } else {
                        var665 = 0;
                    }
                    var42 = 262144;
                    var66 = var665 & 262144 == 0;
                } else {
                    var66 = false;
                }
                if (var66) {
                    lmap34 = this.lmap;
                    if (var655 >= 0 && var655 < lmap34.wid && cy >= 0 && cy < lmap34.hei) {
                        var44 = lmap34.wid;
                        var671 = lmap34.decoGrid[var655 + cy * var44];
                    } else {
                        var671 = 0;
                    }
                    var42 = 2;
                    var68 = var671 & 2 == 0;
                } else {
                    var68 = false;
                }
                if (var68 && var655 >= 0 && var655 < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    lmap35 = this.lmap;
                    var677 = var655 - 1;
                    if (var677 >= 0 && var677 < lmap35.wid && cy >= 0 && cy < lmap35.hei) {
                        var42 = var677 + cy * lmap35.wid;
                        var42 = lmap35.decoGrid[var42];
                    } else {
                        var42 = 0;
                    }
                    var44 = 65536;
                    var42 = var42 & 65536;
                    var69 = var42 == 0;
                } else {
                    var69 = false;
                }
                if (var69) {
                    lmap36 = this.lmap;
                    var682 = var655 + 1;
                    if (var682 >= 0 && var682 < lmap36.wid && cy >= 0 && cy < lmap36.hei) {
                        var42 = var682 + cy * lmap36.wid;
                        var42 = lmap36.decoGrid[var42];
                    } else {
                        var42 = 0;
                    }
                    var44 = 65536;
                    var42 = var42 & 65536;
                    var70 = var42 == 0;
                } else {
                    var70 = false;
                }
                if (var70) {
                    lmap37 = this.lmap;
                    var687 = cy + 1;
                    if (var655 >= 0 && var655 < lmap37.wid && var687 >= 0 && var687 < lmap37.hei) {
                        var42 = var655 + var687 * lmap37.wid;
                        var42 = lmap37.decoGrid[var42];
                    } else {
                        var42 = 0;
                    }
                    var44 = 4194304;
                    var42 = var42 & 4194304;
                    var71 = var42 == 0;
                } else {
                    var71 = false;
                }
                if (var71) {
                    lmap38 = this.lmap;
                    var42 = 1;
                    var692 = var655 + 1;
                    if (var692 >= 0 && var692 < lmap38.wid && cy - 1 >= 0 && cy - 1 < lmap38.hei) {
                        wid19 = lmap38.wid;
                        var44 = var692 + (cy - 1) * lmap38.wid;
                        var44 = lmap38.decoGrid[var44];
                    } else {
                        var44 = 0;
                    }
                    var44 = var44 & 512;
                    var72 = var44 == 0;
                } else {
                    var72 = false;
                }
                if (var72) {
                    off.push({ x: 1, y: 0 });
                }
                var710 = cx - 1;
                lmap39 = this.lmap;
                if (var710 >= 0 && var710 < lmap39.wid && cy >= 0 && cy < lmap39.hei) {
                    var42 = var710 + cy * lmap39.wid;
                    var42 = lmap39.collisions[var42];
                    var44 = 225;
                    var42 = var42 & 225;
                    var715 = var42 == 1;
                } else {
                    var715 = true;
                }
                if (var715) {
                    lmap6 = this.lmap;
                    if (var710 >= 0 && var710 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                        var42 = var710 + cy * lmap6.wid;
                        var42 = lmap6.decoGrid[var42];
                    } else {
                        var42 = 0;
                    }
                    var44 = 262144;
                    var42 = var42 & 262144;
                    var73 = var42 == 0;
                } else {
                    var73 = false;
                }
                if (var73) {
                    lmap40 = this.lmap;
                    if (var710 >= 0 && var710 < lmap40.wid && cy >= 0 && cy < lmap40.hei) {
                        var42 = var710 + cy * lmap40.wid;
                        var42 = lmap40.decoGrid[var42];
                    } else {
                        var42 = 0;
                    }
                    var44 = 2;
                    var42 = var42 & 2;
                    var74 = var42 == 0;
                } else {
                    var74 = false;
                }
                if (var74 && var710 >= 0 && var710 < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    lmap41 = this.lmap;
                    if (var710 - 1 >= 0 && var710 - 1 < lmap41.wid && cy >= 0 && cy < lmap41.hei) {
                        wid20 = lmap41.wid;
                        var44 = var710 - 1 + cy * lmap41.wid;
                        var44 = lmap41.decoGrid[var44];
                    } else {
                        var44 = 0;
                    }
                    var44 = var44 & 65536;
                    var75 = var44 == 0;
                } else {
                    var75 = false;
                }
                if (var75) {
                    lmap42 = this.lmap;
                    if (var710 + 1 >= 0 && var710 + 1 < lmap42.wid && cy >= 0 && cy < lmap42.hei) {
                        wid21 = lmap42.wid;
                        var44 = var710 + 1 + cy * lmap42.wid;
                        var44 = lmap42.decoGrid[var44];
                    } else {
                        var44 = 0;
                    }
                    var44 = var44 & 65536;
                    var76 = var44 == 0;
                } else {
                    var76 = false;
                }
                if (var76) {
                    lmap43 = this.lmap;
                    if (var710 >= 0 && var710 < lmap43.wid && cy + 1 >= 0 && cy + 1 < lmap43.hei) {
                        wid22 = lmap43.wid;
                        var44 = var710 + (cy + 1) * lmap43.wid;
                        var44 = lmap43.decoGrid[var44];
                    } else {
                        var44 = 0;
                    }
                    var44 = var44 & 4194304;
                    var77 = var44 == 0;
                } else {
                    var77 = false;
                }
                if (var77) {
                    lmap44 = this.lmap;
                    var42 = var710 + 1;
                    if (var42 >= 0 && var42 < lmap44.wid && cy - 1 >= 0 && cy - 1 < lmap44.hei) {
                        wid5 = lmap44.wid;
                        var777 = lmap44.decoGrid[var42 + (cy - 1) * lmap44.wid];
                    } else {
                        var777 = 0;
                    }
                    var78 = var777 & 512 == 0;
                } else {
                    var78 = false;
                }
                if (var78) {
                    var784 = cast {};
                    var784.x = -1;
                    var784.y = 0;
                    off.push(var784);
                }
                var42 = off.length;
                var44 = 0;
                if (var42 > 0) {
                    offset = this.rng.arrayPick((cast off : Array<Dynamic>));
                    this.setPipes(origin, offset.x, offset.y, false);
                }
                originChilds = origin.childs;
                if (origin.childs.length > 0) {
                    this.drawPipes(origin, null, false);
                }
            }
        }
    }

    public override function renderBackWalls(): Void {
        var tY: Int;
        var tEnd: Int;
        var var87: Int;
        var tY2: Int;
        var tStart: Int;
        var tx: Int;
        var tWid: Int;
        var tWid2: Int;
        var numPipes: Int;
        var rWid: Int;
        var var174: Int;
        var rHei: Int;
        var var175: Int;
        var lmap3: LevelMap;
        var wid2: Int;
        var var32: Bool;
        var var189: Int;
        var i: Int;
        var rng2: Rand;
        var rX: Int;
        var rWid2: Int;
        var var194: Int;
        var seed2: Float;
        var var198: Float;
        var cx: Int;
        var rng3: Rand;
        var rY: Int;
        var rHei2: Int;
        var var209: Int;
        var seed3: Float;
        var var213: Float;
        var cy: Int;
        var nTry: Int;
        var lmap4: LevelMap;
        var wid3: Int;
        var var235: Bool;
        var lmap2: LevelMap;
        var wid4: Int;
        var var245: Int;
        var var48: Bool;
        var lmap5: LevelMap;
        var wid5: Int;
        var var262: Int;
        var var49: Bool;
        var lmap6: LevelMap;
        var wid6: Int;
        var var279: Int;
        var var50: Bool;
        var lmap7: LevelMap;
        var wid7: Int;
        var var296: Int;
        var var51: Bool;
        var lmap8: LevelMap;
        var wid8: Int;
        var var313: Int;
        var var52: Bool;
        var var320: Bool;
        var rng4: Rand;
        var rX2: Int;
        var rWid3: Int;
        var var325: Int;
        var seed4: Float;
        var var329: Float;
        var rng5: Rand;
        var rY2: Int;
        var rY3: Int;
        var var56: Int;
        var seed5: Float;
        var var339: Float;
        var var57: Int;
        var lmap9: LevelMap;
        var wid9: Int;
        var var359: Bool;
        var lmap10: LevelMap;
        var wid10: Int;
        var var370: Int;
        var var377: Bool;
        var lmap11: LevelMap;
        var wid11: Int;
        var var388: Int;
        var var395: Bool;
        var lmap12: LevelMap;
        var wid12: Int;
        var var406: Int;
        var var413: Bool;
        var lmap13: LevelMap;
        var wid13: Int;
        var var424: Int;
        var var431: Bool;
        var lmap14: LevelMap;
        var wid14: Int;
        var var442: Int;
        var var449: Bool;
        var var451: Bool;
        var origin: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; };
        var off: Array<{ var x: Int; var y: Int; }>;
        var var462: Int;
        var lmap15: LevelMap;
        var wid15: Int;
        var var480: Bool;
        var lmap16: LevelMap;
        var wid16: Int;
        var var491: Int;
        var var498: Bool;
        var lmap17: LevelMap;
        var wid17: Int;
        var var509: Int;
        var var516: Bool;
        var lmap18: LevelMap;
        var wid18: Int;
        var var527: Int;
        var var534: Bool;
        var lmap19: LevelMap;
        var wid19: Int;
        var var545: Int;
        var var552: Bool;
        var lmap20: LevelMap;
        var wid20: Int;
        var var563: Int;
        var var570: Bool;
        var var571: Bool;
        var var576: Int;
        var lmap21: LevelMap;
        var lmap22: LevelMap;
        var var603: Int;
        var var610: Bool;
        var lmap23: LevelMap;
        var var620: Int;
        var var627: Bool;
        var lmap24: LevelMap;
        var var637: Int;
        var var644: Bool;
        var lmap25: LevelMap;
        var var654: Int;
        var var661: Bool;
        var lmap26: LevelMap;
        var var671: Int;
        var var678: Bool;
        var var679: Bool;
        var var685: Int;
        var lmap27: LevelMap;
        var var689: Int;
        var var692: Bool;
        var lmap28: LevelMap;
        var var696: Int;
        var var699: Bool;
        var lmap29: LevelMap;
        var var703: Int;
        var var706: Bool;
        var lmap30: LevelMap;
        var var710: Int;
        var var713: Bool;
        var lmap31: LevelMap;
        var var717: Int;
        var var720: Bool;
        var lmap32: LevelMap;
        var var724: Int;
        var var727: Bool;
        var var728: Bool;
        var var733: Int;
        var lmap33: LevelMap;
        var var738: Bool;
        var lmap34: LevelMap;
        var var743: Bool;
        var lmap35: LevelMap;
        var var748: Bool;
        var lmap36: LevelMap;
        var var753: Bool;
        var lmap37: LevelMap;
        var var758: Bool;
        var lmap38: LevelMap;
        var var763: Bool;
        var var764: Bool;
        var var765: { var x: Int; var y: Int; };
        var offset: { var x: Int; var y: Int; };
        var originChilds: Array<Dynamic>;
        super.renderBackWalls();
        for (t in this.arTunnel) {
            tY = t.y;
            super.addTile(this.groupBackWallProps, "tunnelLeft", t.start, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
            tEnd = t.end;
            var87 = (t.end : Int) - 2;
            tY2 = t.y;
            super.addTile(this.groupBackWallProps, "tunnelRight", var87, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
            tStart = t.start;
            tx = t.start + 3;
            while (t.wid > 0) {
                if (t.wid >= 3) {
                    super.addTile(this.groupBackWallProps, "tunnel", tx, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
                    tx += 3;
                    tWid = t.wid;
                    t.wid -= 3;
                } else {
                    super.addTile(this.groupBackWallProps, "tunnelSmall", tx, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
                    tx++;
                    tWid2 = t.wid;
                    t.wid -= 1;
                }
            }
        }
        for (r in this.lmap.rooms) {
            numPipes = 0;
            rWid = r.wid;
            var174 = r.x + r.wid;
            for (x in r.x...var174) {
                rHei = r.hei;
                var175 = r.y + r.hei;
                for (y in r.y...var175) {
                    lmap3 = this.lmap;
                    if (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei) {
                        wid2 = lmap3.wid;
                        var32 = lmap3.collisions[x + y * lmap3.wid] & 225 == 1;
                    } else {
                        var32 = true;
                    }
                    if (!var32) {
                        numPipes++;
                    }
                }
            }
            var189 = Std.int(numPipes / 100);
            numPipes = var189;
            i = 0;
            while (i < numPipes) {
                i++;
                rng2 = this.rng;
                rX = r.x;
                rWid2 = r.wid;
                var194 = r.x + r.wid;
                seed2 = rng2.seed;
                var198 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var198;
                cx = rX + ((Std.int(var198) & 1073741823) : Int) % ((var194 - rX + 1) : Int);
                rng3 = this.rng;
                rY = r.y;
                rHei2 = r.hei;
                var209 = r.y + r.hei;
                seed3 = rng3.seed;
                var213 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var213;
                cy = rY + ((Std.int(var213) & 1073741823) : Int) % ((var209 - rY + 1) : Int);
                nTry = 0;
                while (true) {
                    lmap4 = this.lmap;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        wid3 = lmap4.wid;
                        var235 = lmap4.collisions[cx + cy * lmap4.wid] & 225 == 1;
                    } else {
                        var235 = true;
                    }
                    if (!var235) {
                        lmap2 = this.lmap;
                        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                            wid4 = lmap2.wid;
                            var245 = lmap2.decoGrid[cx + cy * lmap2.wid];
                        } else {
                            var245 = 0;
                        }
                        var48 = var245 & 262144 == 0;
                    } else {
                        var48 = false;
                    }
                    if (var48) {
                        lmap5 = this.lmap;
                        if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                            wid5 = lmap5.wid;
                            var262 = lmap5.decoGrid[cx + cy * lmap5.wid];
                        } else {
                            var262 = 0;
                        }
                        var49 = var262 & 16384 == 0;
                    } else {
                        var49 = false;
                    }
                    if (var49) {
                        lmap6 = this.lmap;
                        if (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                            wid6 = lmap6.wid;
                            var279 = lmap6.decoGrid[cx + cy * lmap6.wid];
                        } else {
                            var279 = 0;
                        }
                        var50 = var279 & 32768 == 0;
                    } else {
                        var50 = false;
                    }
                    if (var50) {
                        lmap7 = this.lmap;
                        if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                            wid7 = lmap7.wid;
                            var296 = lmap7.decoGrid[cx + cy * lmap7.wid];
                        } else {
                            var296 = 0;
                        }
                        var51 = var296 & 2 == 0;
                    } else {
                        var51 = false;
                    }
                    if (var51) {
                        lmap8 = this.lmap;
                        if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                            wid8 = lmap8.wid;
                            var313 = lmap8.decoGrid[cx + cy * lmap8.wid];
                        } else {
                            var313 = 0;
                        }
                        var52 = var313 & 16 == 0;
                    } else {
                        var52 = false;
                    }
                    var320 = var52 && !this.hasTunnelAt(cx, cy);
                    if (var320 || nTry >= 5) {
                        break;
                    }
                    rng4 = this.rng;
                    rX2 = r.x;
                    rWid3 = r.wid;
                    var325 = r.x + r.wid;
                    seed4 = rng4.seed;
                    var329 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var329;
                    cx = rX2 + ((Std.int(var329) & 1073741823) : Int) % ((var325 - rX2 + 1) : Int);
                    rng5 = this.rng;
                    rY2 = r.y;
                    rY3 = r.y;
                    var56 = r.hei;
                    seed5 = rng5.seed;
                    var339 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var339;
                    var57 = Std.int(var339);
                    var57 = var57 & 1073741823;
                    var57 = var57 % ((rY3 + var56 - rY2 + 1) : Int);
                    var56 = rY2 + var57;
                    cy = var56;
                    nTry++;
                }
                lmap9 = this.lmap;
                if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                    wid9 = lmap9.wid;
                    var359 = lmap9.collisions[cx + cy * lmap9.wid] & 225 == 1;
                } else {
                    var359 = true;
                }
                if (!var359) {
                    lmap10 = this.lmap;
                    if (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                        wid10 = lmap10.wid;
                        var370 = lmap10.decoGrid[cx + cy * lmap10.wid];
                    } else {
                        var370 = 0;
                    }
                    var377 = var370 & 262144 == 0;
                } else {
                    var377 = false;
                }
                if (var377) {
                    lmap11 = this.lmap;
                    if (cx >= 0 && cx < lmap11.wid && cy >= 0 && cy < lmap11.hei) {
                        wid11 = lmap11.wid;
                        var388 = lmap11.decoGrid[cx + cy * lmap11.wid];
                    } else {
                        var388 = 0;
                    }
                    var395 = var388 & 16384 == 0;
                } else {
                    var395 = false;
                }
                if (var395) {
                    lmap12 = this.lmap;
                    if (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                        wid12 = lmap12.wid;
                        var406 = lmap12.decoGrid[cx + cy * lmap12.wid];
                    } else {
                        var406 = 0;
                    }
                    var413 = var406 & 32768 == 0;
                } else {
                    var413 = false;
                }
                if (var413) {
                    lmap13 = this.lmap;
                    if (cx >= 0 && cx < lmap13.wid && cy >= 0 && cy < lmap13.hei) {
                        wid13 = lmap13.wid;
                        var424 = lmap13.decoGrid[cx + cy * lmap13.wid];
                    } else {
                        var424 = 0;
                    }
                    var431 = var424 & 2 == 0;
                } else {
                    var431 = false;
                }
                if (var431) {
                    lmap14 = this.lmap;
                    if (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                        wid14 = lmap14.wid;
                        var442 = lmap14.decoGrid[cx + cy * lmap14.wid];
                    } else {
                        var442 = 0;
                    }
                    var449 = var442 & 16 == 0;
                } else {
                    var449 = false;
                }
                var451 = var449 && !this.hasTunnelAt(cx, cy);
                if (!var451) {
                    continue;
                }
                this.arPipes = ([] : Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>);
                origin = this.drawPipe(cx, cy, ([] : Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>));
                off = ([] : Array<{ var x: Int; var y: Int; }>);
                var462 = cy + 1;
                lmap15 = this.lmap;
                if (cx >= 0 && cx < lmap15.wid && var462 >= 0 && var462 < lmap15.hei) {
                    wid15 = lmap15.wid;
                    var480 = lmap15.collisions[cx + var462 * lmap15.wid] & 225 == 1;
                } else {
                    var480 = true;
                }
                if (!var480) {
                    lmap16 = this.lmap;
                    if (cx >= 0 && cx < lmap16.wid && var462 >= 0 && var462 < lmap16.hei) {
                        wid16 = lmap16.wid;
                        var491 = lmap16.decoGrid[cx + var462 * lmap16.wid];
                    } else {
                        var491 = 0;
                    }
                    var498 = var491 & 262144 == 0;
                } else {
                    var498 = false;
                }
                if (var498) {
                    lmap17 = this.lmap;
                    if (cx >= 0 && cx < lmap17.wid && var462 >= 0 && var462 < lmap17.hei) {
                        wid17 = lmap17.wid;
                        var509 = lmap17.decoGrid[cx + var462 * lmap17.wid];
                    } else {
                        var509 = 0;
                    }
                    var516 = var509 & 16384 == 0;
                } else {
                    var516 = false;
                }
                if (var516) {
                    lmap18 = this.lmap;
                    if (cx >= 0 && cx < lmap18.wid && var462 >= 0 && var462 < lmap18.hei) {
                        wid18 = lmap18.wid;
                        var527 = lmap18.decoGrid[cx + var462 * lmap18.wid];
                    } else {
                        var527 = 0;
                    }
                    var534 = var527 & 32768 == 0;
                } else {
                    var534 = false;
                }
                if (var534) {
                    lmap19 = this.lmap;
                    if (cx >= 0 && cx < lmap19.wid && var462 >= 0 && var462 < lmap19.hei) {
                        wid19 = lmap19.wid;
                        var545 = lmap19.decoGrid[cx + var462 * lmap19.wid];
                    } else {
                        var545 = 0;
                    }
                    var552 = var545 & 2 == 0;
                } else {
                    var552 = false;
                }
                if (var552) {
                    lmap20 = this.lmap;
                    if (cx >= 0 && cx < lmap20.wid && var462 >= 0 && var462 < lmap20.hei) {
                        wid20 = lmap20.wid;
                        var563 = lmap20.decoGrid[cx + var462 * lmap20.wid];
                    } else {
                        var563 = 0;
                    }
                    var570 = var563 & 16 == 0;
                } else {
                    var570 = false;
                }
                var571 = var570 && !this.hasTunnelAt(cx, var462);
                if (var571) {
                    off.push({ x: 0, y: 1 });
                }
                var576 = cy - 1;
                lmap21 = this.lmap;
                if (!(cx < 0 || cx >= lmap21.wid || var576 < 0 || var576 >= lmap21.hei || lmap21.collisions[cx + var576 * lmap21.wid] & 225 == 1)) {
                    lmap22 = this.lmap;
                    if (cx >= 0 && cx < lmap22.wid && var576 >= 0 && var576 < lmap22.hei) {
                        var603 = lmap22.decoGrid[cx + var576 * lmap22.wid];
                    } else {
                        var603 = 0;
                    }
                    var610 = var603 & 262144 == 0;
                } else {
                    var610 = false;
                }
                if (var610) {
                    lmap23 = this.lmap;
                    if (cx >= 0 && cx < lmap23.wid && var576 >= 0 && var576 < lmap23.hei) {
                        var620 = lmap23.decoGrid[cx + var576 * lmap23.wid];
                    } else {
                        var620 = 0;
                    }
                    var627 = var620 & 16384 == 0;
                } else {
                    var627 = false;
                }
                if (var627) {
                    lmap24 = this.lmap;
                    if (cx >= 0 && cx < lmap24.wid && var576 >= 0 && var576 < lmap24.hei) {
                        var637 = lmap24.decoGrid[cx + var576 * lmap24.wid];
                    } else {
                        var637 = 0;
                    }
                    var644 = var637 & 32768 == 0;
                } else {
                    var644 = false;
                }
                if (var644) {
                    lmap25 = this.lmap;
                    if (cx >= 0 && cx < lmap25.wid && var576 >= 0 && var576 < lmap25.hei) {
                        var654 = lmap25.decoGrid[cx + var576 * lmap25.wid];
                    } else {
                        var654 = 0;
                    }
                    var661 = var654 & 2 == 0;
                } else {
                    var661 = false;
                }
                if (var661) {
                    lmap26 = this.lmap;
                    if (cx >= 0 && cx < lmap26.wid && var576 >= 0 && var576 < lmap26.hei) {
                        var671 = lmap26.decoGrid[cx + var576 * lmap26.wid];
                    } else {
                        var671 = 0;
                    }
                    var678 = var671 & 16 == 0;
                } else {
                    var678 = false;
                }
                var679 = var678 && !this.hasTunnelAt(cx, var576);
                if (var679) {
                    off.push({ x: 0, y: -1 });
                }
                var685 = cx + 1;
                lmap27 = this.lmap;
                if (var685 >= 0 && var685 < lmap27.wid && cy >= 0 && cy < lmap27.hei) {
                    var689 = lmap27.collisions[var685 + cy * lmap27.wid];
                    var56 = 225;
                    var692 = var689 & 225 == 1;
                } else {
                    var692 = true;
                }
                if (!var692) {
                    lmap28 = this.lmap;
                    if (var685 >= 0 && var685 < lmap28.wid && cy >= 0 && cy < lmap28.hei) {
                        var696 = lmap28.decoGrid[var685 + cy * lmap28.wid];
                    } else {
                        var696 = 0;
                    }
                    var56 = 262144;
                    var699 = var696 & 262144 == 0;
                } else {
                    var699 = false;
                }
                if (var699) {
                    lmap29 = this.lmap;
                    if (var685 >= 0 && var685 < lmap29.wid && cy >= 0 && cy < lmap29.hei) {
                        var703 = lmap29.decoGrid[var685 + cy * lmap29.wid];
                    } else {
                        var703 = 0;
                    }
                    var56 = 16384;
                    var706 = var703 & 16384 == 0;
                } else {
                    var706 = false;
                }
                if (var706) {
                    lmap30 = this.lmap;
                    if (var685 >= 0 && var685 < lmap30.wid && cy >= 0 && cy < lmap30.hei) {
                        var710 = lmap30.decoGrid[var685 + cy * lmap30.wid];
                    } else {
                        var710 = 0;
                    }
                    var56 = 32768;
                    var713 = var710 & 32768 == 0;
                } else {
                    var713 = false;
                }
                if (var713) {
                    lmap31 = this.lmap;
                    if (var685 >= 0 && var685 < lmap31.wid && cy >= 0 && cy < lmap31.hei) {
                        var717 = lmap31.decoGrid[var685 + cy * lmap31.wid];
                    } else {
                        var717 = 0;
                    }
                    var56 = 2;
                    var720 = var717 & 2 == 0;
                } else {
                    var720 = false;
                }
                if (var720) {
                    lmap32 = this.lmap;
                    if (var685 >= 0 && var685 < lmap32.wid && cy >= 0 && cy < lmap32.hei) {
                        var724 = lmap32.decoGrid[var685 + cy * lmap32.wid];
                    } else {
                        var724 = 0;
                    }
                    var56 = 16;
                    var727 = var724 & 16 == 0;
                } else {
                    var727 = false;
                }
                var728 = var727 && !this.hasTunnelAt(var685, cy);
                if (var728) {
                    off.push({ x: 1, y: 0 });
                }
                var733 = cx - 1;
                lmap33 = this.lmap;
                if (var733 >= 0 && var733 < lmap33.wid && cy >= 0 && cy < lmap33.hei) {
                    var56 = var733 + cy * lmap33.wid;
                    var56 = lmap33.collisions[var56];
                    var56 = var56 & 225;
                    var738 = var56 == 1;
                } else {
                    var738 = true;
                }
                if (!var738) {
                    lmap34 = this.lmap;
                    if (var733 >= 0 && var733 < lmap34.wid && cy >= 0 && cy < lmap34.hei) {
                        var56 = var733 + cy * lmap34.wid;
                        var56 = lmap34.decoGrid[var56];
                    } else {
                        var56 = 0;
                    }
                    var56 = var56 & 262144;
                    var743 = var56 == 0;
                } else {
                    var743 = false;
                }
                if (var743) {
                    lmap35 = this.lmap;
                    if (var733 >= 0 && var733 < lmap35.wid && cy >= 0 && cy < lmap35.hei) {
                        var56 = var733 + cy * lmap35.wid;
                        var56 = lmap35.decoGrid[var56];
                    } else {
                        var56 = 0;
                    }
                    var56 = var56 & 16384;
                    var748 = var56 == 0;
                } else {
                    var748 = false;
                }
                if (var748) {
                    lmap36 = this.lmap;
                    if (var733 >= 0 && var733 < lmap36.wid && cy >= 0 && cy < lmap36.hei) {
                        var56 = var733 + cy * lmap36.wid;
                        var56 = lmap36.decoGrid[var56];
                    } else {
                        var56 = 0;
                    }
                    var56 = var56 & 32768;
                    var753 = var56 == 0;
                } else {
                    var753 = false;
                }
                if (var753) {
                    lmap37 = this.lmap;
                    if (var733 >= 0 && var733 < lmap37.wid && cy >= 0 && cy < lmap37.hei) {
                        var56 = var733 + cy * lmap37.wid;
                        var56 = lmap37.decoGrid[var56];
                    } else {
                        var56 = 0;
                    }
                    var56 = var56 & 2;
                    var758 = var56 == 0;
                } else {
                    var758 = false;
                }
                if (var758) {
                    lmap38 = this.lmap;
                    if (var733 >= 0 && var733 < lmap38.wid && cy >= 0 && cy < lmap38.hei) {
                        var56 = var733 + cy * lmap38.wid;
                        var56 = lmap38.decoGrid[var56];
                    } else {
                        var56 = 0;
                    }
                    var56 = var56 & 16;
                    var763 = var56 == 0;
                } else {
                    var763 = false;
                }
                var764 = var763 && !this.hasTunnelAt(var733, cy);
                if (var764) {
                    var765 = cast {};
                    var765.x = -1;
                    var765.y = 0;
                    off.push(var765);
                }
                var56 = off.length;
                if (var56 > 0) {
                    offset = this.rng.arrayPick((cast off : Array<Dynamic>));
                    this.setPipes(origin, offset.x, offset.y);
                }
                originChilds = origin.childs;
                if (origin.childs.length > 0) {
                    this.drawPipes(origin, null);
                }
            }
        }
    }

    public function hasTunnelAt(cx: Int, cy: Int): Bool {
        return this.cacheArTunnel[cx + cy * this.lmap.wid];
    }

    public function setPipes(lastP: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; }, offX: Int = 0, offY: Int = 0, onBW: Bool = true): Void {
        var wid2: Int;
        var var68: Bool;
        var lmap3: LevelMap;
        var wid5: Int;
        var var78: Int;
        var var22: Bool;
        var lmap4: LevelMap;
        var wid6: Int;
        var var95: Int;
        var var23: Bool;
        var lmap5: LevelMap;
        var wid7: Int;
        var var112: Int;
        var var24: Bool;
        var lmap6: LevelMap;
        var wid8: Int;
        var var129: Int;
        var var25: Bool;
        var lmap7: LevelMap;
        var wid9: Int;
        var var146: Int;
        var var26: Bool;
        var var27: Bool;
        var wid10: Int;
        var var170: Bool;
        var lmap9: LevelMap;
        var wid11: Int;
        var var181: Int;
        var lmap10: LevelMap;
        var wid12: Int;
        var var198: Int;
        var lmap11: LevelMap;
        var var213: Int;
        var wid3: Int;
        var var222: Int;
        var lmap12: LevelMap;
        var var231: Int;
        var wid13: Int;
        var var241: Int;
        var lmap13: LevelMap;
        var var250: Int;
        var wid14: Int;
        var var260: Int;
        var lmap14: LevelMap;
        var var269: Int;
        var var271: Int;
        var wid4: Int;
        var var280: Int;
        var rng2: Rand;
        var seed2: Float;
        var var290: Float;
        var var310: Int;
        var lmap15: LevelMap;
        var var38: Int;
        var lmap16: LevelMap;
        var var320: Int;
        var lmap17: LevelMap;
        var var326: Int;
        var lmap18: LevelMap;
        var var332: Int;
        var lmap19: LevelMap;
        var var338: Int;
        var lmap20: LevelMap;
        var var344: Int;
        var lmap21: LevelMap;
        var lmap22: LevelMap;
        var var357: Int;
        var lmap23: LevelMap;
        var var363: Int;
        var lmap24: LevelMap;
        var var369: Int;
        var var40: Int;
        var lmap25: LevelMap;
        var var373: Int;
        var lmap26: LevelMap;
        var var377: Int;
        var lmap27: LevelMap;
        var var381: Int;
        var var41: Int;
        var var386: Int;
        var lmap28: LevelMap;
        var var390: Bool;
        var lmap29: LevelMap;
        var lmap30: LevelMap;
        var lmap31: LevelMap;
        var lmap32: LevelMap;
        var lmap33: LevelMap;
        var var406: Bool;
        var lmap34: LevelMap;
        var var410: Bool;
        var lmap35: LevelMap;
        var lmap36: LevelMap;
        var lmap37: LevelMap;
        var lmap38: LevelMap;
        var lmap39: LevelMap;
        var var428: Bool;
        var lmap40: LevelMap;
        var rng3: Rand;
        var var437: Float;
        var offLength: Int;
        var var45: Int;
        var dir: Null<Int>;
        var var441: Int;
        var lmap41: LevelMap;
        var var48: Int;
        var lmap42: LevelMap;
        var var452: Int;
        var lmap43: LevelMap;
        var var458: Int;
        var lmap44: LevelMap;
        var var464: Int;
        var lmap45: LevelMap;
        var var470: Int;
        var var473: Bool;
        var lmap46: LevelMap;
        var var477: Int;
        var var50: Bool;
        var var480: Bool;
        var lmap47: LevelMap;
        var lmap48: LevelMap;
        var var491: Int;
        var lmap49: LevelMap;
        var var497: Int;
        var lmap50: LevelMap;
        var var503: Int;
        var var49: Int;
        var lmap51: LevelMap;
        var var507: Int;
        var var510: Bool;
        var lmap52: LevelMap;
        var var512: Int;
        var var515: Bool;
        var lmap53: LevelMap;
        var var517: Int;
        var var52: Int;
        var var522: Int;
        var lmap54: LevelMap;
        var var526: Bool;
        var lmap55: LevelMap;
        var lmap56: LevelMap;
        var lmap57: LevelMap;
        var lmap58: LevelMap;
        var var539: Bool;
        var lmap59: LevelMap;
        var var543: Bool;
        var var544: Bool;
        var lmap60: LevelMap;
        var var548: Bool;
        var lmap61: LevelMap;
        var lmap62: LevelMap;
        var lmap63: LevelMap;
        var lmap64: LevelMap;
        var var563: Bool;
        var lmap65: LevelMap;
        var var567: Bool;
        var lmap66: LevelMap;
        var decoGrid2: Array<Int>;
        var var55: Int;
        var var53: Int;
        var rng4: Rand;
        var var576: Float;
        var cx: Int = lastP.cx + offX;
        var cy: Int = lastP.cy + offY;
        var last: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; } = lastP;
        var proba: Int = 100;
        var i: Int = 0;
        while (true) {
            if (onBW) {
                var lmap2: LevelMap = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    wid2 = lmap2.wid;
                    var68 = lmap2.collisions[cx + cy * lmap2.wid] & 225 == 1;
                } else {
                    var68 = true;
                }
                if (!var68) {
                    lmap3 = this.lmap;
                    if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                        wid5 = lmap3.wid;
                        var78 = lmap3.decoGrid[cx + cy * lmap3.wid];
                    } else {
                        var78 = 0;
                    }
                    var22 = var78 & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    lmap4 = this.lmap;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        wid6 = lmap4.wid;
                        var95 = lmap4.decoGrid[cx + cy * lmap4.wid];
                    } else {
                        var95 = 0;
                    }
                    var23 = var95 & 16384 == 0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    lmap5 = this.lmap;
                    if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                        wid7 = lmap5.wid;
                        var112 = lmap5.decoGrid[cx + cy * lmap5.wid];
                    } else {
                        var112 = 0;
                    }
                    var24 = var112 & 32768 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    lmap6 = this.lmap;
                    if (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                        wid8 = lmap6.wid;
                        var129 = lmap6.decoGrid[cx + cy * lmap6.wid];
                    } else {
                        var129 = 0;
                    }
                    var25 = var129 & 2 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    lmap7 = this.lmap;
                    if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                        wid9 = lmap7.wid;
                        var146 = lmap7.decoGrid[cx + cy * lmap7.wid];
                    } else {
                        var146 = 0;
                    }
                    var26 = var146 & 16 == 0;
                } else {
                    var26 = false;
                }
                var27 = var26 && !this.hasTunnelAt(cx, cy);
            } else {
                var lmap8: LevelMap = this.lmap;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    wid10 = lmap8.wid;
                    var170 = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                } else {
                    var170 = true;
                }
                if (var170) {
                    lmap9 = this.lmap;
                    if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                        wid11 = lmap9.wid;
                        var181 = lmap9.decoGrid[cx + cy * lmap9.wid];
                    } else {
                        var181 = 0;
                    }
                    var22 = var181 & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    lmap10 = this.lmap;
                    if (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                        wid12 = lmap10.wid;
                        var198 = lmap10.decoGrid[cx + cy * lmap10.wid];
                    } else {
                        var198 = 0;
                    }
                    var23 = var198 & 2 == 0;
                } else {
                    var23 = false;
                }
                if (var23 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    lmap11 = this.lmap;
                    var213 = cx - 1;
                    if (cx - 1 >= 0 && cx - 1 < lmap11.wid && cy >= 0 && cy < lmap11.hei) {
                        wid3 = lmap11.wid;
                        var222 = lmap11.decoGrid[var213 + cy * lmap11.wid];
                    } else {
                        var222 = 0;
                    }
                    var24 = var222 & 65536 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    lmap12 = this.lmap;
                    var231 = cx + 1;
                    if (cx + 1 >= 0 && cx + 1 < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                        wid13 = lmap12.wid;
                        var241 = lmap12.decoGrid[var231 + cy * lmap12.wid];
                    } else {
                        var241 = 0;
                    }
                    var25 = var241 & 65536 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    lmap13 = this.lmap;
                    var250 = cy + 1;
                    if (cx >= 0 && cx < lmap13.wid && cy + 1 >= 0 && cy + 1 < lmap13.hei) {
                        wid14 = lmap13.wid;
                        var260 = lmap13.decoGrid[cx + var250 * lmap13.wid];
                    } else {
                        var260 = 0;
                    }
                    var27 = var260 & 4194304 == 0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    lmap14 = this.lmap;
                    var269 = cx + 1;
                    var271 = cy - 1;
                    if (var269 >= 0 && var269 < lmap14.wid && cy - 1 >= 0 && cy - 1 < lmap14.hei) {
                        wid4 = lmap14.wid;
                        var280 = lmap14.decoGrid[var269 + var271 * lmap14.wid];
                    } else {
                        var280 = 0;
                    }
                    var27 = var280 & 512 == 0;
                } else {
                    var27 = false;
                }
            }
            if (var27) {
                if (i >= 5) {
                    rng2 = this.rng;
                    seed2 = rng2.seed;
                    var290 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var290;
                    var22 = ((Std.int(var290) & 1073741823) : Int) % 100 < proba;
                } else {
                    var22 = true;
                }
            } else {
                var22 = false;
            }
            if (!var22) {
                break;
            }
            var var34: Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }> = ([] : Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>);
            var p: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; } = this.drawPipe(cx, cy, var34);
            var lastChilds: Array<Dynamic> = last.childs;
            last.childs.push(p);
            last = p;
            proba -= 10;
            cx += offX;
            cy += offY;
            i++;
        }
        if (last == null) {
            return;
        }
        if (i > 3) {
            var probaDivergence: Int = (onBW ? 50 : 25);
            var nx: Int = last.cx;
            var ny: Int = last.cy;
            var off: Array<Int> = ([] : Array<Int>);
            if (offX != 0) {
                var310 = ny + 1;
                if (onBW) {
                    lmap15 = this.lmap;
                    var38 = 0;
                    if (!(nx < 0 || nx >= lmap15.wid || var310 < 0 || var310 >= lmap15.hei || lmap15.collisions[nx + var310 * lmap15.wid] & 225 == 1)) {
                        lmap16 = this.lmap;
                        var38 = 0;
                        if (nx >= 0 && nx < lmap16.wid && var310 >= 0 && var310 < lmap16.hei) {
                            var320 = lmap16.decoGrid[nx + var310 * lmap16.wid];
                        } else {
                            var320 = 0;
                        }
                        var22 = var320 & 262144 == 0;
                    } else {
                        var22 = false;
                    }
                    if (var22) {
                        lmap17 = this.lmap;
                        var38 = 0;
                        if (nx >= 0 && nx < lmap17.wid && var310 >= 0 && var310 < lmap17.hei) {
                            var326 = lmap17.decoGrid[nx + var310 * lmap17.wid];
                        } else {
                            var326 = 0;
                        }
                        var23 = var326 & 16384 == 0;
                    } else {
                        var23 = false;
                    }
                    if (var23) {
                        lmap18 = this.lmap;
                        var38 = 0;
                        if (nx >= 0 && nx < lmap18.wid && var310 >= 0 && var310 < lmap18.hei) {
                            var332 = lmap18.decoGrid[nx + var310 * lmap18.wid];
                        } else {
                            var332 = 0;
                        }
                        var24 = var332 & 32768 == 0;
                    } else {
                        var24 = false;
                    }
                    if (var24) {
                        lmap19 = this.lmap;
                        var38 = 0;
                        if (nx >= 0 && nx < lmap19.wid && var310 >= 0 && var310 < lmap19.hei) {
                            var338 = lmap19.decoGrid[nx + var310 * lmap19.wid];
                        } else {
                            var338 = 0;
                        }
                        var25 = var338 & 2 == 0;
                    } else {
                        var25 = false;
                    }
                    if (var25) {
                        lmap20 = this.lmap;
                        var38 = 0;
                        if (nx >= 0 && nx < lmap20.wid && var310 >= 0 && var310 < lmap20.hei) {
                            var344 = lmap20.decoGrid[nx + var310 * lmap20.wid];
                        } else {
                            var344 = 0;
                        }
                        var26 = var344 & 16 == 0;
                    } else {
                        var26 = false;
                    }
                    var27 = var26 && !this.hasTunnelAt(nx, var310);
                } else {
                    lmap21 = this.lmap;
                    var38 = 0;
                    if (nx < 0 || nx >= lmap21.wid || var310 < 0 || var310 >= lmap21.hei || lmap21.collisions[nx + var310 * lmap21.wid] & 225 == 1) {
                        lmap22 = this.lmap;
                        var38 = 0;
                        if (nx >= 0 && nx < lmap22.wid && var310 >= 0 && var310 < lmap22.hei) {
                            var357 = lmap22.decoGrid[nx + var310 * lmap22.wid];
                        } else {
                            var357 = 0;
                        }
                        var22 = var357 & 262144 == 0;
                    } else {
                        var22 = false;
                    }
                    if (var22) {
                        lmap23 = this.lmap;
                        var38 = 0;
                        if (nx >= 0 && nx < lmap23.wid && var310 >= 0 && var310 < lmap23.hei) {
                            var363 = lmap23.decoGrid[nx + var310 * lmap23.wid];
                        } else {
                            var363 = 0;
                        }
                        var23 = var363 & 2 == 0;
                    } else {
                        var23 = false;
                    }
                    if (var23 && nx >= 0 && nx < this.lmap.wid && var310 >= 0 && var310 < this.lmap.hei) {
                        lmap24 = this.lmap;
                        var369 = nx - 1;
                        var40 = 0;
                        if (var369 >= 0 && var369 < lmap24.wid && var310 >= 0 && var310 < lmap24.hei) {
                            var38 = lmap24.decoGrid[var369 + var310 * lmap24.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 65536;
                        var24 = var38 == 0;
                    } else {
                        var24 = false;
                    }
                    if (var24) {
                        lmap25 = this.lmap;
                        var373 = nx + 1;
                        var40 = 0;
                        if (var373 >= 0 && var373 < lmap25.wid && var310 >= 0 && var310 < lmap25.hei) {
                            var38 = lmap25.decoGrid[var373 + var310 * lmap25.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 65536;
                        var25 = var38 == 0;
                    } else {
                        var25 = false;
                    }
                    if (var25) {
                        lmap26 = this.lmap;
                        var377 = var310 + 1;
                        var40 = 0;
                        if (nx >= 0 && nx < lmap26.wid && var377 >= 0 && var377 < lmap26.hei) {
                            var38 = lmap26.decoGrid[nx + var377 * lmap26.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 4194304;
                        var27 = var38 == 0;
                    } else {
                        var27 = false;
                    }
                    if (var27) {
                        lmap27 = this.lmap;
                        var381 = nx + 1;
                        var38 = var310 - 1;
                        var41 = 0;
                        if (var381 >= 0 && var381 < lmap27.wid && var38 >= 0 && var38 < lmap27.hei) {
                            var40 = lmap27.decoGrid[var381 + var38 * lmap27.wid];
                        } else {
                            var40 = 0;
                        }
                        var40 = var40 & 512;
                        var27 = var40 == 0;
                    } else {
                        var27 = false;
                    }
                }
                if (var27) {
                    off.push(1);
                }
                var386 = ny - 1;
                if (onBW) {
                    lmap28 = this.lmap;
                    if (nx >= 0 && nx < lmap28.wid && var386 >= 0 && var386 < lmap28.hei) {
                        var38 = lmap28.collisions[nx + var386 * lmap28.wid] & 225;
                        var390 = var38 == 1;
                    } else {
                        var390 = true;
                    }
                    if (!var390) {
                        lmap29 = this.lmap;
                        if (nx >= 0 && nx < lmap29.wid && var386 >= 0 && var386 < lmap29.hei) {
                            var38 = lmap29.decoGrid[nx + var386 * lmap29.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 262144;
                        var22 = var38 == 0;
                    } else {
                        var22 = false;
                    }
                    if (var22) {
                        lmap30 = this.lmap;
                        if (nx >= 0 && nx < lmap30.wid && var386 >= 0 && var386 < lmap30.hei) {
                            var38 = lmap30.decoGrid[nx + var386 * lmap30.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 16384;
                        var23 = var38 == 0;
                    } else {
                        var23 = false;
                    }
                    if (var23) {
                        lmap31 = this.lmap;
                        if (nx >= 0 && nx < lmap31.wid && var386 >= 0 && var386 < lmap31.hei) {
                            var38 = lmap31.decoGrid[nx + var386 * lmap31.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 32768;
                        var24 = var38 == 0;
                    } else {
                        var24 = false;
                    }
                    if (var24) {
                        lmap32 = this.lmap;
                        if (nx >= 0 && nx < lmap32.wid && var386 >= 0 && var386 < lmap32.hei) {
                            var38 = lmap32.decoGrid[nx + var386 * lmap32.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 2;
                        var25 = var38 == 0;
                    } else {
                        var25 = false;
                    }
                    if (var25) {
                        lmap33 = this.lmap;
                        if (nx >= 0 && nx < lmap33.wid && var386 >= 0 && var386 < lmap33.hei) {
                            var38 = lmap33.decoGrid[nx + var386 * lmap33.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 16;
                        var27 = var38 == 0;
                    } else {
                        var27 = false;
                    }
                    var406 = var27 && !this.hasTunnelAt(nx, var386);
                } else {
                    lmap34 = this.lmap;
                    var40 = 0;
                    if (nx >= 0 && nx < lmap34.wid && var386 >= 0 && var386 < lmap34.hei) {
                        var38 = lmap34.collisions[nx + var386 * lmap34.wid] & 225;
                        var410 = var38 == 1;
                    } else {
                        var410 = true;
                    }
                    if (var410) {
                        lmap35 = this.lmap;
                        var40 = 0;
                        if (nx >= 0 && nx < lmap35.wid && var386 >= 0 && var386 < lmap35.hei) {
                            var38 = lmap35.decoGrid[nx + var386 * lmap35.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 262144;
                        var22 = var38 == 0;
                    } else {
                        var22 = false;
                    }
                    if (var22) {
                        lmap36 = this.lmap;
                        var40 = 0;
                        if (nx >= 0 && nx < lmap36.wid && var386 >= 0 && var386 < lmap36.hei) {
                            var38 = lmap36.decoGrid[nx + var386 * lmap36.wid];
                        } else {
                            var38 = 0;
                        }
                        var38 = var38 & 2;
                        var23 = var38 == 0;
                    } else {
                        var23 = false;
                    }
                    if (var23 && nx >= 0 && nx < this.lmap.wid && var386 >= 0 && var386 < this.lmap.hei) {
                        lmap37 = this.lmap;
                        var38 = nx - 1;
                        var41 = 0;
                        if (var38 >= 0 && var38 < lmap37.wid && var386 >= 0 && var386 < lmap37.hei) {
                            var40 = lmap37.decoGrid[var38 + var386 * lmap37.wid];
                        } else {
                            var40 = 0;
                        }
                        var40 = var40 & 65536;
                        var24 = var40 == 0;
                    } else {
                        var24 = false;
                    }
                    if (var24) {
                        lmap38 = this.lmap;
                        var38 = nx + 1;
                        var41 = 0;
                        if (var38 >= 0 && var38 < lmap38.wid && var386 >= 0 && var386 < lmap38.hei) {
                            var40 = lmap38.decoGrid[var38 + var386 * lmap38.wid];
                        } else {
                            var40 = 0;
                        }
                        var40 = var40 & 65536;
                        var25 = var40 == 0;
                    } else {
                        var25 = false;
                    }
                    if (var25) {
                        lmap39 = this.lmap;
                        var38 = var386 + 1;
                        var41 = 0;
                        if (nx >= 0 && nx < lmap39.wid && var38 >= 0 && var38 < lmap39.hei) {
                            var40 = lmap39.decoGrid[nx + var38 * lmap39.wid];
                        } else {
                            var40 = 0;
                        }
                        var40 = var40 & 4194304;
                        var428 = var40 == 0;
                    } else {
                        var428 = false;
                    }
                    if (var428) {
                        lmap40 = this.lmap;
                        var38 = nx + 1;
                        var40 = var386 - 1;
                        if (var38 >= 0 && var38 < lmap40.wid && var40 >= 0 && var40 < lmap40.hei) {
                            var41 = lmap40.decoGrid[var38 + var40 * lmap40.wid];
                        } else {
                            var41 = 0;
                        }
                        var41 = var41 & 512;
                        var406 = var41 == 0;
                    } else {
                        var406 = false;
                    }
                }
                if (var406) {
                    off.push(-1);
                }
                var38 = off.length;
                if (var38 == 2) {
                    rng3 = this.rng;
                    var437 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var437;
                    var22 = ((Std.int(var437) & 1073741823) : Int) % 100 < probaDivergence;
                } else {
                    var22 = false;
                }
                if (var22) {
                    this.setPipes(last, 0, 1, onBW);
                    this.setPipes(last, 0, -1, onBW);
                } else {
                    offLength = off.length;
                    var45 = 0;
                    if (var45 < offLength) {
                        dir = this.rng.arraySplice((cast off : Array<Dynamic>));
                        if (dir != null) {
                            var45 = cast(dir, Int);
                            new hl.Ref(var45);
                        }
                        this.setPipes(last, 0, onBW);
                    }
                }
            } else {
                if (offY != 0) {
                    var441 = nx + 1;
                    if (onBW) {
                        lmap41 = this.lmap;
                        var48 = 0;
                        if (!(var441 < 0 || var441 >= lmap41.wid || ny < 0 || ny >= lmap41.hei || lmap41.collisions[var441 + ny * lmap41.wid] & 225 == 1)) {
                            lmap42 = this.lmap;
                            var48 = 0;
                            if (var441 >= 0 && var441 < lmap42.wid && ny >= 0 && ny < lmap42.hei) {
                                var452 = lmap42.decoGrid[var441 + ny * lmap42.wid];
                            } else {
                                var452 = 0;
                            }
                            var25 = var452 & 262144 == 0;
                        } else {
                            var25 = false;
                        }
                        if (var25) {
                            lmap43 = this.lmap;
                            var48 = 0;
                            if (var441 >= 0 && var441 < lmap43.wid && ny >= 0 && ny < lmap43.hei) {
                                var458 = lmap43.decoGrid[var441 + ny * lmap43.wid];
                            } else {
                                var458 = 0;
                            }
                            var26 = var458 & 16384 == 0;
                        } else {
                            var26 = false;
                        }
                        if (var26) {
                            lmap44 = this.lmap;
                            var48 = 0;
                            if (var441 >= 0 && var441 < lmap44.wid && ny >= 0 && ny < lmap44.hei) {
                                var464 = lmap44.decoGrid[var441 + ny * lmap44.wid];
                            } else {
                                var464 = 0;
                            }
                            var27 = var464 & 32768 == 0;
                        } else {
                            var27 = false;
                        }
                        if (var27) {
                            lmap45 = this.lmap;
                            var48 = 0;
                            if (var441 >= 0 && var441 < lmap45.wid && ny >= 0 && ny < lmap45.hei) {
                                var470 = lmap45.decoGrid[var441 + ny * lmap45.wid];
                            } else {
                                var470 = 0;
                            }
                            var473 = var470 & 2 == 0;
                        } else {
                            var473 = false;
                        }
                        if (var473) {
                            lmap46 = this.lmap;
                            var48 = 0;
                            if (var441 >= 0 && var441 < lmap46.wid && ny >= 0 && ny < lmap46.hei) {
                                var477 = lmap46.decoGrid[var441 + ny * lmap46.wid];
                            } else {
                                var477 = 0;
                            }
                            var50 = var477 & 16 == 0;
                        } else {
                            var50 = false;
                        }
                        var480 = var50 && !this.hasTunnelAt(var441, ny);
                    } else {
                        lmap47 = this.lmap;
                        var48 = 0;
                        if (var441 < 0 || var441 >= lmap47.wid || ny < 0 || ny >= lmap47.hei || lmap47.collisions[var441 + ny * lmap47.wid] & 225 == 1) {
                            lmap48 = this.lmap;
                            var48 = 0;
                            if (var441 >= 0 && var441 < lmap48.wid && ny >= 0 && ny < lmap48.hei) {
                                var491 = lmap48.decoGrid[var441 + ny * lmap48.wid];
                            } else {
                                var491 = 0;
                            }
                            var25 = var491 & 262144 == 0;
                        } else {
                            var25 = false;
                        }
                        if (var25) {
                            lmap49 = this.lmap;
                            var48 = 0;
                            if (var441 >= 0 && var441 < lmap49.wid && ny >= 0 && ny < lmap49.hei) {
                                var497 = lmap49.decoGrid[var441 + ny * lmap49.wid];
                            } else {
                                var497 = 0;
                            }
                            var26 = var497 & 2 == 0;
                        } else {
                            var26 = false;
                        }
                        if (var26 && var441 >= 0 && var441 < this.lmap.wid && ny >= 0 && ny < this.lmap.hei) {
                            lmap50 = this.lmap;
                            var503 = var441 - 1;
                            var49 = 0;
                            if (var503 >= 0 && var503 < lmap50.wid && ny >= 0 && ny < lmap50.hei) {
                                var48 = lmap50.decoGrid[var503 + ny * lmap50.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 65536;
                            var27 = var48 == 0;
                        } else {
                            var27 = false;
                        }
                        if (var27) {
                            lmap51 = this.lmap;
                            var507 = var441 + 1;
                            var49 = 0;
                            if (var507 >= 0 && var507 < lmap51.wid && ny >= 0 && ny < lmap51.hei) {
                                var48 = lmap51.decoGrid[var507 + ny * lmap51.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 65536;
                            var510 = var48 == 0;
                        } else {
                            var510 = false;
                        }
                        if (var510) {
                            lmap52 = this.lmap;
                            var512 = ny + 1;
                            var49 = 0;
                            if (var441 >= 0 && var441 < lmap52.wid && var512 >= 0 && var512 < lmap52.hei) {
                                var48 = lmap52.decoGrid[var441 + var512 * lmap52.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 4194304;
                            var515 = var48 == 0;
                        } else {
                            var515 = false;
                        }
                        if (var515) {
                            lmap53 = this.lmap;
                            var517 = var441 + 1;
                            var48 = ny - 1;
                            var52 = 0;
                            if (var517 >= 0 && var517 < lmap53.wid && var48 >= 0 && var48 < lmap53.hei) {
                                var49 = lmap53.decoGrid[var517 + var48 * lmap53.wid];
                            } else {
                                var49 = 0;
                            }
                            var49 = var49 & 512;
                            var480 = var49 == 0;
                        } else {
                            var480 = false;
                        }
                    }
                    if (var480) {
                        off.push(1);
                    }
                    var522 = nx - 1;
                    if (onBW) {
                        lmap54 = this.lmap;
                        if (var522 >= 0 && var522 < lmap54.wid && ny >= 0 && ny < lmap54.hei) {
                            var48 = lmap54.collisions[var522 + ny * lmap54.wid] & 225;
                            var526 = var48 == 1;
                        } else {
                            var526 = true;
                        }
                        if (!var526) {
                            lmap55 = this.lmap;
                            if (var522 >= 0 && var522 < lmap55.wid && ny >= 0 && ny < lmap55.hei) {
                                var48 = lmap55.decoGrid[var522 + ny * lmap55.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 262144;
                            var25 = var48 == 0;
                        } else {
                            var25 = false;
                        }
                        if (var25) {
                            lmap56 = this.lmap;
                            if (var522 >= 0 && var522 < lmap56.wid && ny >= 0 && ny < lmap56.hei) {
                                var48 = lmap56.decoGrid[var522 + ny * lmap56.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 16384;
                            var26 = var48 == 0;
                        } else {
                            var26 = false;
                        }
                        if (var26) {
                            lmap57 = this.lmap;
                            if (var522 >= 0 && var522 < lmap57.wid && ny >= 0 && ny < lmap57.hei) {
                                var48 = lmap57.decoGrid[var522 + ny * lmap57.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 32768;
                            var27 = var48 == 0;
                        } else {
                            var27 = false;
                        }
                        if (var27) {
                            lmap58 = this.lmap;
                            if (var522 >= 0 && var522 < lmap58.wid && ny >= 0 && ny < lmap58.hei) {
                                var48 = lmap58.decoGrid[var522 + ny * lmap58.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 2;
                            var539 = var48 == 0;
                        } else {
                            var539 = false;
                        }
                        if (var539) {
                            lmap59 = this.lmap;
                            if (var522 >= 0 && var522 < lmap59.wid && ny >= 0 && ny < lmap59.hei) {
                                var48 = lmap59.decoGrid[var522 + ny * lmap59.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 16;
                            var543 = var48 == 0;
                        } else {
                            var543 = false;
                        }
                        var544 = var543 && !this.hasTunnelAt(var522, ny);
                    } else {
                        lmap60 = this.lmap;
                        var49 = 0;
                        if (var522 >= 0 && var522 < lmap60.wid && ny >= 0 && ny < lmap60.hei) {
                            var48 = lmap60.collisions[var522 + ny * lmap60.wid] & 225;
                            var548 = var48 == 1;
                        } else {
                            var548 = true;
                        }
                        if (var548) {
                            lmap61 = this.lmap;
                            var49 = 0;
                            if (var522 >= 0 && var522 < lmap61.wid && ny >= 0 && ny < lmap61.hei) {
                                var48 = lmap61.decoGrid[var522 + ny * lmap61.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 262144;
                            var25 = var48 == 0;
                        } else {
                            var25 = false;
                        }
                        if (var25) {
                            lmap62 = this.lmap;
                            var49 = 0;
                            if (var522 >= 0 && var522 < lmap62.wid && ny >= 0 && ny < lmap62.hei) {
                                var48 = lmap62.decoGrid[var522 + ny * lmap62.wid];
                            } else {
                                var48 = 0;
                            }
                            var48 = var48 & 2;
                            var26 = var48 == 0;
                        } else {
                            var26 = false;
                        }
                        if (var26 && var522 >= 0 && var522 < this.lmap.wid && ny >= 0 && ny < this.lmap.hei) {
                            lmap63 = this.lmap;
                            var48 = var522 - 1;
                            var52 = 0;
                            if (var48 >= 0 && var48 < lmap63.wid && ny >= 0 && ny < lmap63.hei) {
                                var49 = lmap63.decoGrid[var48 + ny * lmap63.wid];
                            } else {
                                var49 = 0;
                            }
                            var49 = var49 & 65536;
                            var27 = var49 == 0;
                        } else {
                            var27 = false;
                        }
                        if (var27) {
                            lmap64 = this.lmap;
                            var48 = var522 + 1;
                            var52 = 0;
                            if (var48 >= 0 && var48 < lmap64.wid && ny >= 0 && ny < lmap64.hei) {
                                var49 = lmap64.decoGrid[var48 + ny * lmap64.wid];
                            } else {
                                var49 = 0;
                            }
                            var49 = var49 & 65536;
                            var563 = var49 == 0;
                        } else {
                            var563 = false;
                        }
                        if (var563) {
                            lmap65 = this.lmap;
                            var48 = ny + 1;
                            var52 = 0;
                            if (var522 >= 0 && var522 < lmap65.wid && var48 >= 0 && var48 < lmap65.hei) {
                                var49 = lmap65.decoGrid[var522 + var48 * lmap65.wid];
                            } else {
                                var49 = 0;
                            }
                            var49 = var49 & 4194304;
                            var567 = var49 == 0;
                        } else {
                            var567 = false;
                        }
                        if (var567) {
                            lmap66 = this.lmap;
                            var48 = var522 + 1;
                            var49 = ny - 1;
                            if (var48 >= 0 && var48 < lmap66.wid && var49 >= 0 && var49 < lmap66.hei) {
                                decoGrid2 = lmap66.decoGrid;
                                var55 = lmap66.wid;
                                var53 = var49 * var55;
                                var52 = decoGrid2[var48 + var53];
                            } else {
                                var52 = 0;
                            }
                            var52 = var52 & 512;
                            var544 = var52 == 0;
                        } else {
                            var544 = false;
                        }
                    }
                    if (var544) {
                        off.push(-1);
                    }
                    var48 = off.length;
                    if (var48 == 2) {
                        rng4 = this.rng;
                        var576 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = var576;
                        var25 = ((Std.int(var576) & 1073741823) : Int) % 100 < probaDivergence;
                    } else {
                        var25 = false;
                    }
                    if (var25) {
                        this.setPipes(last, 1, 0, onBW);
                        this.setPipes(last, -1, 0, onBW);
                    } else {
                        var55 = off.length;
                        if (var55 > 0) {
                            dir = this.rng.arraySplice((cast off : Array<Dynamic>));
                            if (dir != null) {
                                var55 = cast(dir, Int);
                                new hl.Ref(var55);
                            }
                            this.setPipes(last, 0, 0, onBW);
                        }
                    }
                }
            }
        }
    }

    public function drawPipe(cx: Int, cy: Int, childs: Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>): { var childs: Array<Dynamic>; var cx: Int; var cy: Int; } {
        var pipe: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; } = { cx: cx, cy: cy, childs: childs };
        var lmap2: LevelMap = this.lmap;
        var var5: Int = cx + cy * lmap2.wid;
        var decoGrid2: Array<Int> = lmap2.decoGrid;
        decoGrid2[var5] = decoGrid2[var5] | 262144;
        return pipe;
    }

    public override function updateBiomeFx(): Void {
        var var8: Float;
        var var14: Float;
        var var20: Float;
        var var25: Float;
        var var63: Null<Int>;
        super.updateBiomeFx();
        var levelFx: Fx = this.level.fx;
        var smokeColor2: h3d.Vector = this.smokeColor;
        var w2: Float = smokeColor2.w;
        if (w2 < 0.0) {
            var8 = 0.0;
        } else {
            if (w2 > 1.0) {
                var8 = 1.0;
            } else {
                var8 = w2;
            }
        }
        var var35: Int = Std.int(var8 * 255.0 + 0.499) << 24;
        var x2: Float = smokeColor2.x;
        if (x2 < 0.0) {
            var14 = 0.0;
        } else {
            if (x2 > 1.0) {
                var14 = 1.0;
            } else {
                var14 = x2;
            }
        }
        var var41: Int = var35 | Std.int(var14 * 255.0 + 0.499) << 16;
        var y2: Float = smokeColor2.y;
        if (y2 < 0.0) {
            var20 = 0.0;
        } else {
            if (y2 > 1.0) {
                var20 = 1.0;
            } else {
                var20 = y2;
            }
        }
        var var48: Int = var41 | Std.int(var20 * 255.0 + 0.499) << 8;
        var z2: Float = smokeColor2.z;
        if (z2 < 0.0) {
            var25 = 0.0;
        } else {
            if (z2 > 1.0) {
                var25 = 1.0;
            } else {
                var25 = z2;
            }
        }
        var var56: Int = var48 | Std.int(var25 * 255.0 + 0.499) & 16777215;
        if (this.lmap.biome.waterLight == null) {
            var63 = Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25);
        } else {
            var63 = this.lmap.biome.waterLight;
        }
        levelFx.waterDropOnViewport(var56, cast(var63, Int), this.old);
    }

    public function drawPipes(p: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; }, parent: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; }, onBW: Bool = true, breakRecursion: Bool = false): Void {
        var var32: StaticGeometryGroup;
        var dyn: Dynamic;
        var child2: Dynamic;
        var pipe: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; };
        var j: Int;
        var infoChild2: Dynamic;
        var infoChild: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; };
        var infoParent: Dynamic;
        var type: String = "";
        if (parent != null) {
            if (parent.cx == p.cx && parent.cy == p.cy - 1) {
                type = type + "T";
            } else {
                if (parent.cx == p.cx && parent.cy == p.cy + 1) {
                    type = type + "D";
                } else {
                    if (parent.cx == p.cx - 1 && parent.cy == p.cy) {
                        type = type + "L";
                    } else {
                        if (parent.cx == p.cx + 1 && parent.cy == p.cy) {
                            type = type + "R";
                        }
                    }
                }
            }
        }
        for (c in p.childs) {
            if (c.cx == p.cx && c.cy == p.cy - 1) {
                type = type + "T";
            } else {
                if (c.cx == p.cx && c.cy == p.cy + 1) {
                    type = type + "D";
                } else {
                    if (c.cx == p.cx - 1 && c.cy == p.cy) {
                        type = type + "L";
                    } else {
                        if (c.cx == p.cx + 1 && c.cy == p.cy) {
                            type = type + "R";
                        }
                    }
                }
            }
        }
        var pref: String = (onBW ? "pipe" : "pipeFt");
        var id: String = "";
        var err: Bool = false;
        if (type.indexOf("L", null) != -1 && type.indexOf("R", null) != -1 && type.indexOf("T", null) != -1) {
            id = pref + "InterTop";
        } else {
            if (type.indexOf("L", null) != -1 && type.indexOf("R", null) != -1 && type.indexOf("D", null) != -1) {
                id = pref + "InterBot";
            } else {
                if (type.indexOf("L", null) != -1 && type.indexOf("T", null) != -1 && type.indexOf("D", null) != -1) {
                    id = pref + "InterRight";
                } else {
                    if (type.indexOf("R", null) != -1 && type.indexOf("T", null) != -1 && type.indexOf("D", null) != -1) {
                        id = pref + "InterLeft";
                    } else {
                        if (type.indexOf("L", null) != -1 && type.indexOf("R", null) != -1) {
                            id = pref + "H";
                        } else {
                            if (type.indexOf("T", null) != -1 && type.indexOf("D", null) != -1) {
                                id = pref + "V";
                            } else {
                                if (type.indexOf("L", null) != -1 && type.indexOf("T", null) != -1) {
                                    id = pref + "CornerBotLeft";
                                } else {
                                    if (type.indexOf("R", null) != -1 && type.indexOf("T", null) != -1) {
                                        id = pref + "CornerBotRight";
                                    } else {
                                        if (type.indexOf("L", null) != -1 && type.indexOf("D", null) != -1) {
                                            id = pref + "CornerTopLeft";
                                        } else {
                                            if (type.indexOf("R", null) != -1 && type.indexOf("D", null) != -1) {
                                                id = pref + "CornerTopRight";
                                            } else {
                                                if (type.indexOf("L", null) != -1) {
                                                    id = pref + "LeftEnd";
                                                } else {
                                                    if (type.indexOf("R", null) != -1) {
                                                        id = pref + "RightEnd";
                                                    } else {
                                                        if (type.indexOf("T", null) != -1) {
                                                            id = pref + "BotEnd";
                                                        } else {
                                                            if (type.indexOf("D", null) != -1) {
                                                                id = pref + "TopEnd";
                                                            } else {
                                                                err = true;
                                                                tool.log.LogUtils.logWarning('$type : this pattern for pipe is not handled (BackWalls: ${Std.string(onBW)}, seed=${this.level.map.seed}, childs: ${p.childs.length})', cast { fileName: "src/level/disp/Sewer.hx", lineNumber: 578, className: "level.disp.Sewer", methodName: "drawPipes" });
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        if (!err) {
            if (onBW) {
                var32 = this.groupBackWallProps;
            } else {
                var32 = this.groupFrontWallProps;
            }
            super.addTile(var32, id, p.cx, p.cy, 0.5, 0.5, 0.5, 0.5, null, null, null, null, null, null);
        }
        if (!breakRecursion) {
            var var280: hl.NativeArray<Dynamic> = new hl.NativeArray<Dynamic>(1);
            var280[0] = { parent: null, child: p };
            var pipes: Array<Dynamic> = cast hl.types.ArrayDyn.alloc((@:privateAccess (cast cast hl.types.ArrayObj.alloc(var280) : hl.types.ArrayDyn).array), true);
            var i: Int = 0;
            while (true) {
                dyn = pipes[i];
                child2 = (dyn : Dynamic).child;
                pipe = (dyn : Dynamic).child;
                j = 0;
                while (j < pipe.childs.length) {
                    pipes.push({ parent: pipe, child: pipe.childs[j] });
                    j++;
                }
                i++;
                if (i >= pipes.length) {
                    break;
                }
            }
            for (info in pipes) {
                infoChild2 = (info : Dynamic).child;
                infoChild = (info : Dynamic).child;
                infoParent = (info : Dynamic).parent;
                this.drawPipes(infoChild, (info : Dynamic).parent, onBW, true);
            }
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        var lmap2: LevelMap;
        var var9: Int;
        var var15: Bool;
        var var16: SpotFlags;
        var var38: Int;
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
        if (this.old) {
            if (!stonePF) {
                lmap2 = this.lmap;
                var9 = cx + cy * lmap2.wid;
                if (var9 >= lmap2.fastSpots.length) {
                    var15 = false;
                } else {
                    var16 = lmap2.fastSpots[var9];
                    if (var16 != null) {
                        if (31 < 5) {
                            var38 = var16.high;
                        } else {
                            var38 = var16.low;
                        }
                        var15 = var38 & 1 << 5 != 0;
                    } else {
                        var15 = false;
                    }
                }
            } else {
                var15 = true;
            }
            if (var15) {
                return;
            }
            var tname: String = "web";
            if (wid >= 2 && hei >= 2) {
                tname = tname + "Big";
            } else {
                if (wid >= 2) {
                    tname = tname + "Medium";
                } else {
                    tname = tname + "Small";
                }
            }
            switch (type) {
                case TopLeft:
                    super.addTile(this.groupBackProps, tname + "TR", cx, cy, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
                case TopRight:
                    super.addTile(this.groupBackProps, tname + "TL", cx, cy, 1.0, 0.0, 1.0, 0.0, null, null, null, null, null, null);
                case BotRight:
                    super.addTile(this.groupBackProps, "webSmallBL", cx, cy, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                case BotLeft:
                    super.addTile(this.groupBackProps, "webSmallBR", cx, cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
            }
        }
    }
}
