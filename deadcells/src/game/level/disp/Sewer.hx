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
    public var cacheArTunnel: Array<Bool>;

    public function new(p: pr.Level, map: LevelMap, old: Bool = false) {
        this.PROBA_ALCO_PARAL = 60;
        super(p, map, null);
        this.old = old;
        this.arTunnel = ([] : Array<{ var end: Int; var start: Int; var wid: Int; var y: Int; }>);
        this.cacheArTunnel = [];
        var lmapWid: Int = this.lmap.wid;
        for (x in 0...lmapWid) {
            var lmapHei: Int;
            lmapHei = this.lmap.hei;
            for (y in 0...lmapHei) {
                var cacheArTunnel2: Array<Bool>;
                cacheArTunnel2 = this.cacheArTunnel;
                var var17: Int;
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
        super.decorateRoom(r);
        this.arDPforParalax = ([] : Array<{ var cx: Int; var cy: Int; var dp: DecoPlatform; var hei: Int; var wid: Int; }>);
        for (var18 in this.lmap.listDecoPlatforms(5, 512, 2279426)) {
            if (this.lmap.getRoomAt(var18.cx, var18.cy) == r && this.lmap.getRoomAt(var18.cx, var18.cy) == this.lmap.getRoomAt(var18.cx + var18.wid - 1, var18.cy) && this.lmap.getRoomAt(var18.cx, var18.cy) == this.lmap.getRoomAt(var18.cx, var18.cy - 5)) {
                var var79: Int;
                var79 = var18.cx - r.x + (var18.wid >> 1) - 2;
                var var82: Int;
                var82 = var18.cy - r.y;
                var var22: Bool;
                var22 = true;
                for (var24 in 0...5) {
                    for (var27 in 0...5) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var var86: Int;
                        var86 = r.x + var79 + var24;
                        var var88: Int;
                        var88 = r.y + var82 - var27;
                        var var94: Int;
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
            var var115: Float;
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
            var var19: Bool;
            if (sign == -1) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var59: Int;
                var59 = r.x + cx - 1;
                var var62: Int;
                var62 = r.y + cy - 3;
                var var69: Int;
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
                var var28: Bool;
                if (sign == 1) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var86: Int;
                    var86 = r.x + cx + 5;
                    var var90: Int;
                    var90 = r.y + cy - 3;
                    var var100: Int;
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
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var var122: Int;
                var122 = r.x + cx - 1;
                var var126: Int;
                var126 = r.y + cy - 3;
                var var136: Int;
                if (var122 >= 0 && var122 < lmap5.wid && var126 >= 0 && var126 < lmap5.hei) {
                    var136 = lmap5.decoGrid[var122 + var126 * lmap5.wid];
                } else {
                    var136 = 0;
                }
                if (var136 & 262144 == 0) {
                    super.addTorch((cx - 0.5) * 24.0, (cy - 3) * 24, null);
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var152: Int;
                var152 = r.x + cx + 5;
                var var156: Int;
                var156 = r.y + cy - 3;
                var var165: Int;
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
                var var195: Int;
                var195 = cx + var193 + (cy - hei + var190) * lmap6.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap6.decoGrid;
                var var199: Int;
                var199 = 1 << Type.enumIndex(var38);
                decoGrid2[var195] = decoGrid2[var195] | var199;
            }
        }
    }

    public override function createHoleGrid(r: Room, rgrid: Array<Bool>): Array<Bool> {
        for (y in 0...r.hei) {
            for (x in 0...r.wid) {
                rgrid[x + y * r.wid] = false;
            }
        }
        var dp: { var cx: Int; var cy: Int; var dp: DecoPlatform; var hei: Int; var wid: Int; } = this.arDPforParalax.shift();
        this.createAlcoveHole(r, dp.dp, dp.wid, dp.hei, dp.cx, dp.cy, rgrid);
        return rgrid;
    }

    public function createAlcoveHole(r: Room, dp: DecoPlatform, wid: Int, hei: Int, cx: Int, cy: Int, rgrid: Array<Bool>): Void {
        for (i in 0...wid) {
            for (j in 0...hei) {
                var var51: Int;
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
                var var65: Int;
                var65 = var54 + var62 + (var57 + var60) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var var68: Int;
                var68 = 1 << Type.enumIndex(var22);
                decoGrid2[var65] = decoGrid2[var65] | var68;
            }
        }
        if (dp.wid == 6) {
            var rng2: Rand = this.rng;
            var var80: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var80;
            var sign: Int = ((Std.int(var80) & 1073741823) : Int) % 2 * 2 - 1;
            var var33: Bool;
            if (sign == -1) {
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var var94: Int;
                var94 = r.x + cx - 1;
                var var98: Int;
                var98 = r.y + cy - 3;
                var var108: Int;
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
                var var37: Bool;
                if (sign == 1) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var var133: Int;
                    var133 = r.x + cx + 5;
                    var var137: Int;
                    var137 = r.y + cy - 3;
                    var var147: Int;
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
                var lmap6: LevelMap;
                lmap6 = this.lmap;
                var var176: Int;
                var176 = r.x + cx - 1;
                var var180: Int;
                var180 = r.y + cy - 3;
                var var190: Int;
                if (var176 >= 0 && var176 < lmap6.wid && var180 >= 0 && var180 < lmap6.hei) {
                    var190 = lmap6.decoGrid[var176 + var180 * lmap6.wid];
                } else {
                    var190 = 0;
                }
                if (var190 & 262144 == 0) {
                    super.addTorch((cx + r.x - 0.5) * 24.0, (cy + r.y - 2) * 24, null);
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var216: Int;
                var216 = r.x + cx + 5;
                var var220: Int;
                var220 = r.y + cy - 3;
                var var230: Int;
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
        super.addHoleBackground(r, xmin, xmax, ymin, ymax);
        var ar: Array<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }>;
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
                var assetsFx: SpriteLib;
                assetsFx = Assets.fx;
                var sbAddProps2: HSpriteBatch;
                sbAddProps2 = this.sbAddProps;
                var var46: Null<Int>;
                var46 = 0;
                var var164: Null<Float>;
                var164 = 0.5;
                var var166: Null<Float>;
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
                var gg: HSpriteBE;
                gg = new HSpriteBE(sbAddProps2, assetsFx, "fxGlowGreen", var46);
                var ggPivot: SpritePivot;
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
                var assetsFx2: SpriteLib;
                assetsFx2 = Assets.fx;
                var sbAddProps3: HSpriteBatch;
                sbAddProps3 = this.sbAddProps;
                var var215: Null<Int>;
                var215 = 0;
                var var217: Null<Float>;
                var217 = 0.5;
                var var219: Null<Float>;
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
                var hSpriteBE: HSpriteBE;
                hSpriteBE = new HSpriteBE(sbAddProps3, assetsFx2, "fxGlowRed", var215);
                var pivot2: SpritePivot;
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
        var cacheArTunnel2: Array<Bool>;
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
                var var71: Int;
                var71 = cx + var32 + (cy - 2 + var68) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var var74: Int;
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
        super.renderFrontWalls();
        for (r in this.lmap.rooms) {
            var numPipes: Int;
            numPipes = 0;
            var rWid: Int;
            rWid = r.wid;
            var var89: Int;
            var89 = r.x + r.wid;
            for (x in r.x...var89) {
                var rHei: Int;
                rHei = r.hei;
                var var90: Int;
                var90 = r.y + r.hei;
                for (y in r.y...var90) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var var17: Bool;
                    if (x >= 0 && x < lmap7.wid && y >= 0 && y < lmap7.hei) {
                        var wid2: Int;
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
            var var104: Int;
            var104 = Std.int(numPipes / 100);
            numPipes = var104;
            var i: Int;
            i = 0;
            while (i < numPipes) {
                i++;
                var rng2: Rand;
                rng2 = this.rng;
                var rX: Int;
                rX = r.x;
                var rWid2: Int;
                rWid2 = r.wid;
                var var109: Int;
                var109 = r.x + r.wid;
                var seed2: Float;
                seed2 = rng2.seed;
                var var112: Float;
                var112 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var112;
                var cx: Int;
                cx = rX + ((Std.int(var112) & 1073741823) : Int) % ((var109 - rX + 1) : Int);
                var rng3: Rand;
                rng3 = this.rng;
                var rY: Int;
                rY = r.y;
                var rHei2: Int;
                rHei2 = r.hei;
                var var123: Int;
                var123 = r.y + r.hei;
                var seed3: Float;
                seed3 = rng3.seed;
                var var127: Float;
                var127 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var127;
                var cy: Int;
                cy = rY + ((Std.int(var127) & 1073741823) : Int) % ((var123 - rY + 1) : Int);
                var nTry: Int;
                nTry = 0;
                var var42: Int;
                var var44: Int;
                while (true) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var var149: Bool;
                    if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                        var wid3: Int;
                        wid3 = lmap8.wid;
                        var149 = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                    } else {
                        var149 = true;
                    }
                    var var34: Bool;
                    if (var149) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var var159: Int;
                        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                            var wid6: Int;
                            wid6 = lmap2.wid;
                            var159 = lmap2.decoGrid[cx + cy * lmap2.wid];
                        } else {
                            var159 = 0;
                        }
                        var34 = var159 & 262144 == 0;
                    } else {
                        var34 = false;
                    }
                    var var36: Bool;
                    if (var34) {
                        var lmap9: LevelMap;
                        lmap9 = this.lmap;
                        var var176: Int;
                        if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                            var wid7: Int;
                            wid7 = lmap9.wid;
                            var176 = lmap9.decoGrid[cx + cy * lmap9.wid];
                        } else {
                            var176 = 0;
                        }
                        var36 = var176 & 2 == 0;
                    } else {
                        var36 = false;
                    }
                    var var37: Bool;
                    if (var36 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                        var lmap10: LevelMap;
                        lmap10 = this.lmap;
                        var var200: Int;
                        if (cx - 1 >= 0 && cx - 1 < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                            var wid4: Int;
                            wid4 = lmap10.wid;
                            var200 = lmap10.decoGrid[cx - 1 + cy * lmap10.wid];
                        } else {
                            var200 = 0;
                        }
                        var37 = var200 & 65536 == 0;
                    } else {
                        var37 = false;
                    }
                    var var39: Bool;
                    if (var37) {
                        var lmap11: LevelMap;
                        lmap11 = this.lmap;
                        var var219: Int;
                        if (cx + 1 >= 0 && cx + 1 < lmap11.wid && cy >= 0 && cy < lmap11.hei) {
                            var wid8: Int;
                            wid8 = lmap11.wid;
                            var219 = lmap11.decoGrid[cx + 1 + cy * lmap11.wid];
                        } else {
                            var219 = 0;
                        }
                        var39 = var219 & 65536 == 0;
                    } else {
                        var39 = false;
                    }
                    var var40: Bool;
                    if (var39) {
                        var lmap12: LevelMap;
                        lmap12 = this.lmap;
                        var var238: Int;
                        if (cx >= 0 && cx < lmap12.wid && cy + 1 >= 0 && cy + 1 < lmap12.hei) {
                            var wid9: Int;
                            wid9 = lmap12.wid;
                            var238 = lmap12.decoGrid[cx + (cy + 1) * lmap12.wid];
                        } else {
                            var238 = 0;
                        }
                        var40 = var238 & 4194304 == 0;
                    } else {
                        var40 = false;
                    }
                    var var41: Bool;
                    if (var40) {
                        var lmap13: LevelMap;
                        lmap13 = this.lmap;
                        var var247: Int;
                        var247 = cx + 1;
                        var var258: Int;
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
                    var rng4: Rand;
                    rng4 = this.rng;
                    var rX2: Int;
                    rX2 = r.x;
                    var rWid3: Int;
                    rWid3 = r.wid;
                    var var269: Int;
                    var269 = r.x + r.wid;
                    var seed4: Float;
                    seed4 = rng4.seed;
                    var var273: Float;
                    var273 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var273;
                    cx = rX2 + ((Std.int(var273) & 1073741823) : Int) % ((var269 - rX2 + 1) : Int);
                    var rng5: Rand;
                    rng5 = this.rng;
                    var rY2: Int;
                    rY2 = r.y;
                    var rY3: Int;
                    rY3 = r.y;
                    var42 = r.hei;
                    var seed5: Float;
                    seed5 = rng5.seed;
                    var var284: Float;
                    var284 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var284;
                    var44 = Std.int(var284);
                    var44 = var44 & 1073741823;
                    var44 = var44 % ((rY3 + var42 - rY2 + 1) : Int);
                    var42 = rY2 + var44;
                    cy = var42;
                    nTry++;
                }
                var lmap14: LevelMap;
                lmap14 = this.lmap;
                var var304: Bool;
                if (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                    var wid10: Int;
                    wid10 = lmap14.wid;
                    var304 = lmap14.collisions[cx + cy * lmap14.wid] & 225 == 1;
                } else {
                    var304 = true;
                }
                var var322: Bool;
                if (var304) {
                    var lmap15: LevelMap;
                    lmap15 = this.lmap;
                    var var315: Int;
                    if (cx >= 0 && cx < lmap15.wid && cy >= 0 && cy < lmap15.hei) {
                        var wid11: Int;
                        wid11 = lmap15.wid;
                        var315 = lmap15.decoGrid[cx + cy * lmap15.wid];
                    } else {
                        var315 = 0;
                    }
                    var322 = var315 & 262144 == 0;
                } else {
                    var322 = false;
                }
                var var340: Bool;
                if (var322) {
                    var lmap16: LevelMap;
                    lmap16 = this.lmap;
                    var var333: Int;
                    if (cx >= 0 && cx < lmap16.wid && cy >= 0 && cy < lmap16.hei) {
                        var wid12: Int;
                        wid12 = lmap16.wid;
                        var333 = lmap16.decoGrid[cx + cy * lmap16.wid];
                    } else {
                        var333 = 0;
                    }
                    var340 = var333 & 2 == 0;
                } else {
                    var340 = false;
                }
                var var366: Bool;
                if (var340 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap17: LevelMap;
                    lmap17 = this.lmap;
                    var var359: Int;
                    if (cx - 1 >= 0 && cx - 1 < lmap17.wid && cy >= 0 && cy < lmap17.hei) {
                        var wid13: Int;
                        wid13 = lmap17.wid;
                        var359 = lmap17.decoGrid[cx - 1 + cy * lmap17.wid];
                    } else {
                        var359 = 0;
                    }
                    var366 = var359 & 65536 == 0;
                } else {
                    var366 = false;
                }
                var var386: Bool;
                if (var366) {
                    var lmap18: LevelMap;
                    lmap18 = this.lmap;
                    var var379: Int;
                    if (cx + 1 >= 0 && cx + 1 < lmap18.wid && cy >= 0 && cy < lmap18.hei) {
                        var wid14: Int;
                        wid14 = lmap18.wid;
                        var379 = lmap18.decoGrid[cx + 1 + cy * lmap18.wid];
                    } else {
                        var379 = 0;
                    }
                    var386 = var379 & 65536 == 0;
                } else {
                    var386 = false;
                }
                var var406: Bool;
                if (var386) {
                    var lmap19: LevelMap;
                    lmap19 = this.lmap;
                    var var399: Int;
                    if (cx >= 0 && cx < lmap19.wid && cy + 1 >= 0 && cy + 1 < lmap19.hei) {
                        var wid15: Int;
                        wid15 = lmap19.wid;
                        var399 = lmap19.decoGrid[cx + (cy + 1) * lmap19.wid];
                    } else {
                        var399 = 0;
                    }
                    var406 = var399 & 4194304 == 0;
                } else {
                    var406 = false;
                }
                var var427: Bool;
                if (var406) {
                    var lmap20: LevelMap;
                    lmap20 = this.lmap;
                    var var409: Int;
                    var409 = cx + 1;
                    var var420: Int;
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
                var origin: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; };
                origin = this.drawPipe(cx, cy, ([] : Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>));
                var off: Array<{ var x: Int; var y: Int; }>;
                off = ([] : Array<{ var x: Int; var y: Int; }>);
                var var438: Int;
                var438 = cy + 1;
                var lmap21: LevelMap;
                lmap21 = this.lmap;
                var var456: Bool;
                if (cx >= 0 && cx < lmap21.wid && var438 >= 0 && var438 < lmap21.hei) {
                    var wid16: Int;
                    wid16 = lmap21.wid;
                    var456 = lmap21.collisions[cx + var438 * lmap21.wid] & 225 == 1;
                } else {
                    var456 = true;
                }
                var var50: Bool;
                if (var456) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var466: Int;
                    if (cx >= 0 && cx < lmap3.wid && var438 >= 0 && var438 < lmap3.hei) {
                        var wid17: Int;
                        wid17 = lmap3.wid;
                        var466 = lmap3.decoGrid[cx + var438 * lmap3.wid];
                    } else {
                        var466 = 0;
                    }
                    var50 = var466 & 262144 == 0;
                } else {
                    var50 = false;
                }
                var var52: Bool;
                if (var50) {
                    var lmap22: LevelMap;
                    lmap22 = this.lmap;
                    var var483: Int;
                    if (cx >= 0 && cx < lmap22.wid && var438 >= 0 && var438 < lmap22.hei) {
                        var wid18: Int;
                        wid18 = lmap22.wid;
                        var483 = lmap22.decoGrid[cx + var438 * lmap22.wid];
                    } else {
                        var483 = 0;
                    }
                    var52 = var483 & 2 == 0;
                } else {
                    var52 = false;
                }
                var var53: Bool;
                if (var52 && cx >= 0 && cx < this.lmap.wid && var438 >= 0 && var438 < this.lmap.hei) {
                    var lmap23: LevelMap;
                    lmap23 = this.lmap;
                    var var507: Int;
                    if (cx - 1 >= 0 && cx - 1 < lmap23.wid && var438 >= 0 && var438 < lmap23.hei) {
                        var507 = lmap23.decoGrid[cx - 1 + var438 * lmap23.wid];
                    } else {
                        var507 = 0;
                    }
                    var53 = var507 & 65536 == 0;
                } else {
                    var53 = false;
                }
                var var54: Bool;
                if (var53) {
                    var lmap24: LevelMap;
                    lmap24 = this.lmap;
                    var var525: Int;
                    if (cx + 1 >= 0 && cx + 1 < lmap24.wid && var438 >= 0 && var438 < lmap24.hei) {
                        var525 = lmap24.decoGrid[cx + 1 + var438 * lmap24.wid];
                    } else {
                        var525 = 0;
                    }
                    var54 = var525 & 65536 == 0;
                } else {
                    var54 = false;
                }
                var var55: Bool;
                if (var54) {
                    var lmap25: LevelMap;
                    lmap25 = this.lmap;
                    var var543: Int;
                    if (cx >= 0 && cx < lmap25.wid && var438 + 1 >= 0 && var438 + 1 < lmap25.hei) {
                        var543 = lmap25.decoGrid[cx + (var438 + 1) * lmap25.wid];
                    } else {
                        var543 = 0;
                    }
                    var55 = var543 & 4194304 == 0;
                } else {
                    var55 = false;
                }
                var var56: Bool;
                if (var55) {
                    var lmap26: LevelMap;
                    lmap26 = this.lmap;
                    var var552: Int;
                    var552 = cx + 1;
                    var var554: Int;
                    var554 = var438 - 1;
                    var var557: Int;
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
                var var564: Int;
                var564 = cy - 1;
                var lmap27: LevelMap;
                lmap27 = this.lmap;
                var var59: Bool;
                if (cx < 0 || cx >= lmap27.wid || var564 < 0 || var564 >= lmap27.hei || lmap27.collisions[cx + var564 * lmap27.wid] & 225 == 1) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var590: Int;
                    if (cx >= 0 && cx < lmap4.wid && var564 >= 0 && var564 < lmap4.hei) {
                        var590 = lmap4.decoGrid[cx + var564 * lmap4.wid];
                    } else {
                        var590 = 0;
                    }
                    var59 = var590 & 262144 == 0;
                } else {
                    var59 = false;
                }
                var var61: Bool;
                if (var59) {
                    var lmap28: LevelMap;
                    lmap28 = this.lmap;
                    var var606: Int;
                    if (cx >= 0 && cx < lmap28.wid && var564 >= 0 && var564 < lmap28.hei) {
                        var606 = lmap28.decoGrid[cx + var564 * lmap28.wid];
                    } else {
                        var606 = 0;
                    }
                    var61 = var606 & 2 == 0;
                } else {
                    var61 = false;
                }
                var var62: Bool;
                if (var61 && cx >= 0 && cx < this.lmap.wid && var564 >= 0 && var564 < this.lmap.hei) {
                    var lmap29: LevelMap;
                    lmap29 = this.lmap;
                    var var621: Int;
                    var621 = cx - 1;
                    var var624: Int;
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
                var var63: Bool;
                if (var62) {
                    var lmap30: LevelMap;
                    lmap30 = this.lmap;
                    var var629: Int;
                    var629 = cx + 1;
                    var var632: Int;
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
                var var64: Bool;
                if (var63) {
                    var lmap31: LevelMap;
                    lmap31 = this.lmap;
                    var var637: Int;
                    var637 = var564 + 1;
                    var var640: Int;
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
                var var65: Bool;
                if (var64) {
                    var lmap32: LevelMap;
                    lmap32 = this.lmap;
                    var var645: Int;
                    var645 = cx + 1;
                    var var646: Int;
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
                var var655: Int;
                var655 = cx + 1;
                var lmap33: LevelMap;
                lmap33 = this.lmap;
                var var662: Bool;
                if (var655 >= 0 && var655 < lmap33.wid && cy >= 0 && cy < lmap33.hei) {
                    var44 = lmap33.wid;
                    var var659: Int;
                    var659 = lmap33.collisions[var655 + cy * var44];
                    var42 = 225;
                    var662 = var659 & 225 == 1;
                } else {
                    var662 = true;
                }
                var var66: Bool;
                if (var662) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var var665: Int;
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
                var var68: Bool;
                if (var66) {
                    var lmap34: LevelMap;
                    lmap34 = this.lmap;
                    var var671: Int;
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
                var var69: Bool;
                if (var68 && var655 >= 0 && var655 < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap35: LevelMap;
                    lmap35 = this.lmap;
                    var var677: Int;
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
                var var70: Bool;
                if (var69) {
                    var lmap36: LevelMap;
                    lmap36 = this.lmap;
                    var var682: Int;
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
                var var71: Bool;
                if (var70) {
                    var lmap37: LevelMap;
                    lmap37 = this.lmap;
                    var var687: Int;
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
                var var72: Bool;
                if (var71) {
                    var lmap38: LevelMap;
                    lmap38 = this.lmap;
                    var42 = 1;
                    var var692: Int;
                    var692 = var655 + 1;
                    if (var692 >= 0 && var692 < lmap38.wid && cy - 1 >= 0 && cy - 1 < lmap38.hei) {
                        var wid19: Int;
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
                var var710: Int;
                var710 = cx - 1;
                var lmap39: LevelMap;
                lmap39 = this.lmap;
                var var715: Bool;
                if (var710 >= 0 && var710 < lmap39.wid && cy >= 0 && cy < lmap39.hei) {
                    var42 = var710 + cy * lmap39.wid;
                    var42 = lmap39.collisions[var42];
                    var44 = 225;
                    var42 = var42 & 225;
                    var715 = var42 == 1;
                } else {
                    var715 = true;
                }
                var var73: Bool;
                if (var715) {
                    var lmap6: LevelMap;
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
                var var74: Bool;
                if (var73) {
                    var lmap40: LevelMap;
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
                var var75: Bool;
                if (var74 && var710 >= 0 && var710 < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap41: LevelMap;
                    lmap41 = this.lmap;
                    if (var710 - 1 >= 0 && var710 - 1 < lmap41.wid && cy >= 0 && cy < lmap41.hei) {
                        var wid20: Int;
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
                var var76: Bool;
                if (var75) {
                    var lmap42: LevelMap;
                    lmap42 = this.lmap;
                    if (var710 + 1 >= 0 && var710 + 1 < lmap42.wid && cy >= 0 && cy < lmap42.hei) {
                        var wid21: Int;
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
                var var77: Bool;
                if (var76) {
                    var lmap43: LevelMap;
                    lmap43 = this.lmap;
                    if (var710 >= 0 && var710 < lmap43.wid && cy + 1 >= 0 && cy + 1 < lmap43.hei) {
                        var wid22: Int;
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
                var var78: Bool;
                if (var77) {
                    var lmap44: LevelMap;
                    lmap44 = this.lmap;
                    var42 = var710 + 1;
                    var var777: Int;
                    if (var42 >= 0 && var42 < lmap44.wid && cy - 1 >= 0 && cy - 1 < lmap44.hei) {
                        var wid5: Int;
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
                    var var784: { var x: Int; var y: Int; };
                    var784 = cast {};
                    var784.x = -1;
                    var784.y = 0;
                    off.push(var784);
                }
                var42 = off.length;
                var44 = 0;
                if (var42 > 0) {
                    var offset: { var x: Int; var y: Int; };
                    offset = this.rng.arrayPick((cast off : Array<Dynamic>));
                    this.setPipes(origin, offset.x, offset.y, false);
                }
                var originChilds: Array<Dynamic>;
                originChilds = origin.childs;
                if (origin.childs.length > 0) {
                    this.drawPipes(origin, null, false);
                }
            }
        }
    }

    public override function renderBackWalls(): Void {
        super.renderBackWalls();
        for (t in this.arTunnel) {
            var tY: Int;
            tY = t.y;
            super.addTile(this.groupBackWallProps, "tunnelLeft", t.start, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
            var tEnd: Int;
            tEnd = t.end;
            var var87: Int;
            var87 = (t.end : Int) - 2;
            var tY2: Int;
            tY2 = t.y;
            super.addTile(this.groupBackWallProps, "tunnelRight", var87, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
            var tStart: Int;
            tStart = t.start;
            var tx: Int;
            tx = t.start + 3;
            while (t.wid > 0) {
                if (t.wid >= 3) {
                    super.addTile(this.groupBackWallProps, "tunnel", tx, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
                    tx += 3;
                    var tWid: Int;
                    tWid = t.wid;
                    t.wid -= 3;
                } else {
                    super.addTile(this.groupBackWallProps, "tunnelSmall", tx, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
                    tx++;
                    var tWid2: Int;
                    tWid2 = t.wid;
                    t.wid -= 1;
                }
            }
        }
        for (r in this.lmap.rooms) {
            var numPipes: Int;
            numPipes = 0;
            var rWid: Int;
            rWid = r.wid;
            var var174: Int;
            var174 = r.x + r.wid;
            for (x in r.x...var174) {
                var rHei: Int;
                rHei = r.hei;
                var var175: Int;
                var175 = r.y + r.hei;
                for (y in r.y...var175) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var32: Bool;
                    if (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei) {
                        var wid2: Int;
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
            var var189: Int;
            var189 = Std.int(numPipes / 100);
            numPipes = var189;
            var i: Int;
            i = 0;
            while (i < numPipes) {
                i++;
                var rng2: Rand;
                rng2 = this.rng;
                var rX: Int;
                rX = r.x;
                var rWid2: Int;
                rWid2 = r.wid;
                var var194: Int;
                var194 = r.x + r.wid;
                var seed2: Float;
                seed2 = rng2.seed;
                var var198: Float;
                var198 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var198;
                var cx: Int;
                cx = rX + ((Std.int(var198) & 1073741823) : Int) % ((var194 - rX + 1) : Int);
                var rng3: Rand;
                rng3 = this.rng;
                var rY: Int;
                rY = r.y;
                var rHei2: Int;
                rHei2 = r.hei;
                var var209: Int;
                var209 = r.y + r.hei;
                var seed3: Float;
                seed3 = rng3.seed;
                var var213: Float;
                var213 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var213;
                var cy: Int;
                cy = rY + ((Std.int(var213) & 1073741823) : Int) % ((var209 - rY + 1) : Int);
                var nTry: Int;
                nTry = 0;
                var var56: Int;
                while (true) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var235: Bool;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        var wid3: Int;
                        wid3 = lmap4.wid;
                        var235 = lmap4.collisions[cx + cy * lmap4.wid] & 225 == 1;
                    } else {
                        var235 = true;
                    }
                    var var48: Bool;
                    if (!var235) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var var245: Int;
                        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                            var wid4: Int;
                            wid4 = lmap2.wid;
                            var245 = lmap2.decoGrid[cx + cy * lmap2.wid];
                        } else {
                            var245 = 0;
                        }
                        var48 = var245 & 262144 == 0;
                    } else {
                        var48 = false;
                    }
                    var var49: Bool;
                    if (var48) {
                        var lmap5: LevelMap;
                        lmap5 = this.lmap;
                        var var262: Int;
                        if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                            var wid5: Int;
                            wid5 = lmap5.wid;
                            var262 = lmap5.decoGrid[cx + cy * lmap5.wid];
                        } else {
                            var262 = 0;
                        }
                        var49 = var262 & 16384 == 0;
                    } else {
                        var49 = false;
                    }
                    var var50: Bool;
                    if (var49) {
                        var lmap6: LevelMap;
                        lmap6 = this.lmap;
                        var var279: Int;
                        if (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                            var wid6: Int;
                            wid6 = lmap6.wid;
                            var279 = lmap6.decoGrid[cx + cy * lmap6.wid];
                        } else {
                            var279 = 0;
                        }
                        var50 = var279 & 32768 == 0;
                    } else {
                        var50 = false;
                    }
                    var var51: Bool;
                    if (var50) {
                        var lmap7: LevelMap;
                        lmap7 = this.lmap;
                        var var296: Int;
                        if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                            var wid7: Int;
                            wid7 = lmap7.wid;
                            var296 = lmap7.decoGrid[cx + cy * lmap7.wid];
                        } else {
                            var296 = 0;
                        }
                        var51 = var296 & 2 == 0;
                    } else {
                        var51 = false;
                    }
                    var var52: Bool;
                    if (var51) {
                        var lmap8: LevelMap;
                        lmap8 = this.lmap;
                        var var313: Int;
                        if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                            var wid8: Int;
                            wid8 = lmap8.wid;
                            var313 = lmap8.decoGrid[cx + cy * lmap8.wid];
                        } else {
                            var313 = 0;
                        }
                        var52 = var313 & 16 == 0;
                    } else {
                        var52 = false;
                    }
                    var var320: Bool;
                    var320 = var52 && !this.hasTunnelAt(cx, cy);
                    if (var320 || nTry >= 5) {
                        break;
                    }
                    var rng4: Rand;
                    rng4 = this.rng;
                    var rX2: Int;
                    rX2 = r.x;
                    var rWid3: Int;
                    rWid3 = r.wid;
                    var var325: Int;
                    var325 = r.x + r.wid;
                    var seed4: Float;
                    seed4 = rng4.seed;
                    var var329: Float;
                    var329 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var329;
                    cx = rX2 + ((Std.int(var329) & 1073741823) : Int) % ((var325 - rX2 + 1) : Int);
                    var rng5: Rand;
                    rng5 = this.rng;
                    var rY2: Int;
                    rY2 = r.y;
                    var rY3: Int;
                    rY3 = r.y;
                    var56 = r.hei;
                    var seed5: Float;
                    seed5 = rng5.seed;
                    var var339: Float;
                    var339 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var339;
                    var var57: Int;
                    var57 = Std.int(var339);
                    var57 = var57 & 1073741823;
                    var57 = var57 % ((rY3 + var56 - rY2 + 1) : Int);
                    var56 = rY2 + var57;
                    cy = var56;
                    nTry++;
                }
                var lmap9: LevelMap;
                lmap9 = this.lmap;
                var var359: Bool;
                if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                    var wid9: Int;
                    wid9 = lmap9.wid;
                    var359 = lmap9.collisions[cx + cy * lmap9.wid] & 225 == 1;
                } else {
                    var359 = true;
                }
                var var377: Bool;
                if (!var359) {
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    var var370: Int;
                    if (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                        var wid10: Int;
                        wid10 = lmap10.wid;
                        var370 = lmap10.decoGrid[cx + cy * lmap10.wid];
                    } else {
                        var370 = 0;
                    }
                    var377 = var370 & 262144 == 0;
                } else {
                    var377 = false;
                }
                var var395: Bool;
                if (var377) {
                    var lmap11: LevelMap;
                    lmap11 = this.lmap;
                    var var388: Int;
                    if (cx >= 0 && cx < lmap11.wid && cy >= 0 && cy < lmap11.hei) {
                        var wid11: Int;
                        wid11 = lmap11.wid;
                        var388 = lmap11.decoGrid[cx + cy * lmap11.wid];
                    } else {
                        var388 = 0;
                    }
                    var395 = var388 & 16384 == 0;
                } else {
                    var395 = false;
                }
                var var413: Bool;
                if (var395) {
                    var lmap12: LevelMap;
                    lmap12 = this.lmap;
                    var var406: Int;
                    if (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                        var wid12: Int;
                        wid12 = lmap12.wid;
                        var406 = lmap12.decoGrid[cx + cy * lmap12.wid];
                    } else {
                        var406 = 0;
                    }
                    var413 = var406 & 32768 == 0;
                } else {
                    var413 = false;
                }
                var var431: Bool;
                if (var413) {
                    var lmap13: LevelMap;
                    lmap13 = this.lmap;
                    var var424: Int;
                    if (cx >= 0 && cx < lmap13.wid && cy >= 0 && cy < lmap13.hei) {
                        var wid13: Int;
                        wid13 = lmap13.wid;
                        var424 = lmap13.decoGrid[cx + cy * lmap13.wid];
                    } else {
                        var424 = 0;
                    }
                    var431 = var424 & 2 == 0;
                } else {
                    var431 = false;
                }
                var var449: Bool;
                if (var431) {
                    var lmap14: LevelMap;
                    lmap14 = this.lmap;
                    var var442: Int;
                    if (cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                        var wid14: Int;
                        wid14 = lmap14.wid;
                        var442 = lmap14.decoGrid[cx + cy * lmap14.wid];
                    } else {
                        var442 = 0;
                    }
                    var449 = var442 & 16 == 0;
                } else {
                    var449 = false;
                }
                var var451: Bool;
                var451 = var449 && !this.hasTunnelAt(cx, cy);
                if (!var451) {
                    continue;
                }
                this.arPipes = ([] : Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>);
                var origin: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; };
                origin = this.drawPipe(cx, cy, ([] : Array<{ var childs: Array<Dynamic>; var cx: Int; var cy: Int; }>));
                var off: Array<{ var x: Int; var y: Int; }>;
                off = ([] : Array<{ var x: Int; var y: Int; }>);
                var var462: Int;
                var462 = cy + 1;
                var lmap15: LevelMap;
                lmap15 = this.lmap;
                var var480: Bool;
                if (cx >= 0 && cx < lmap15.wid && var462 >= 0 && var462 < lmap15.hei) {
                    var wid15: Int;
                    wid15 = lmap15.wid;
                    var480 = lmap15.collisions[cx + var462 * lmap15.wid] & 225 == 1;
                } else {
                    var480 = true;
                }
                var var498: Bool;
                if (!var480) {
                    var lmap16: LevelMap;
                    lmap16 = this.lmap;
                    var var491: Int;
                    if (cx >= 0 && cx < lmap16.wid && var462 >= 0 && var462 < lmap16.hei) {
                        var wid16: Int;
                        wid16 = lmap16.wid;
                        var491 = lmap16.decoGrid[cx + var462 * lmap16.wid];
                    } else {
                        var491 = 0;
                    }
                    var498 = var491 & 262144 == 0;
                } else {
                    var498 = false;
                }
                var var516: Bool;
                if (var498) {
                    var lmap17: LevelMap;
                    lmap17 = this.lmap;
                    var var509: Int;
                    if (cx >= 0 && cx < lmap17.wid && var462 >= 0 && var462 < lmap17.hei) {
                        var wid17: Int;
                        wid17 = lmap17.wid;
                        var509 = lmap17.decoGrid[cx + var462 * lmap17.wid];
                    } else {
                        var509 = 0;
                    }
                    var516 = var509 & 16384 == 0;
                } else {
                    var516 = false;
                }
                var var534: Bool;
                if (var516) {
                    var lmap18: LevelMap;
                    lmap18 = this.lmap;
                    var var527: Int;
                    if (cx >= 0 && cx < lmap18.wid && var462 >= 0 && var462 < lmap18.hei) {
                        var wid18: Int;
                        wid18 = lmap18.wid;
                        var527 = lmap18.decoGrid[cx + var462 * lmap18.wid];
                    } else {
                        var527 = 0;
                    }
                    var534 = var527 & 32768 == 0;
                } else {
                    var534 = false;
                }
                var var552: Bool;
                if (var534) {
                    var lmap19: LevelMap;
                    lmap19 = this.lmap;
                    var var545: Int;
                    if (cx >= 0 && cx < lmap19.wid && var462 >= 0 && var462 < lmap19.hei) {
                        var wid19: Int;
                        wid19 = lmap19.wid;
                        var545 = lmap19.decoGrid[cx + var462 * lmap19.wid];
                    } else {
                        var545 = 0;
                    }
                    var552 = var545 & 2 == 0;
                } else {
                    var552 = false;
                }
                var var570: Bool;
                if (var552) {
                    var lmap20: LevelMap;
                    lmap20 = this.lmap;
                    var var563: Int;
                    if (cx >= 0 && cx < lmap20.wid && var462 >= 0 && var462 < lmap20.hei) {
                        var wid20: Int;
                        wid20 = lmap20.wid;
                        var563 = lmap20.decoGrid[cx + var462 * lmap20.wid];
                    } else {
                        var563 = 0;
                    }
                    var570 = var563 & 16 == 0;
                } else {
                    var570 = false;
                }
                var var571: Bool;
                var571 = var570 && !this.hasTunnelAt(cx, var462);
                if (var571) {
                    off.push({ x: 0, y: 1 });
                }
                var var576: Int;
                var576 = cy - 1;
                var lmap21: LevelMap;
                lmap21 = this.lmap;
                var var610: Bool;
                if (!(cx < 0 || cx >= lmap21.wid || var576 < 0 || var576 >= lmap21.hei || lmap21.collisions[cx + var576 * lmap21.wid] & 225 == 1)) {
                    var lmap22: LevelMap;
                    lmap22 = this.lmap;
                    var var603: Int;
                    if (cx >= 0 && cx < lmap22.wid && var576 >= 0 && var576 < lmap22.hei) {
                        var603 = lmap22.decoGrid[cx + var576 * lmap22.wid];
                    } else {
                        var603 = 0;
                    }
                    var610 = var603 & 262144 == 0;
                } else {
                    var610 = false;
                }
                var var627: Bool;
                if (var610) {
                    var lmap23: LevelMap;
                    lmap23 = this.lmap;
                    var var620: Int;
                    if (cx >= 0 && cx < lmap23.wid && var576 >= 0 && var576 < lmap23.hei) {
                        var620 = lmap23.decoGrid[cx + var576 * lmap23.wid];
                    } else {
                        var620 = 0;
                    }
                    var627 = var620 & 16384 == 0;
                } else {
                    var627 = false;
                }
                var var644: Bool;
                if (var627) {
                    var lmap24: LevelMap;
                    lmap24 = this.lmap;
                    var var637: Int;
                    if (cx >= 0 && cx < lmap24.wid && var576 >= 0 && var576 < lmap24.hei) {
                        var637 = lmap24.decoGrid[cx + var576 * lmap24.wid];
                    } else {
                        var637 = 0;
                    }
                    var644 = var637 & 32768 == 0;
                } else {
                    var644 = false;
                }
                var var661: Bool;
                if (var644) {
                    var lmap25: LevelMap;
                    lmap25 = this.lmap;
                    var var654: Int;
                    if (cx >= 0 && cx < lmap25.wid && var576 >= 0 && var576 < lmap25.hei) {
                        var654 = lmap25.decoGrid[cx + var576 * lmap25.wid];
                    } else {
                        var654 = 0;
                    }
                    var661 = var654 & 2 == 0;
                } else {
                    var661 = false;
                }
                var var678: Bool;
                if (var661) {
                    var lmap26: LevelMap;
                    lmap26 = this.lmap;
                    var var671: Int;
                    if (cx >= 0 && cx < lmap26.wid && var576 >= 0 && var576 < lmap26.hei) {
                        var671 = lmap26.decoGrid[cx + var576 * lmap26.wid];
                    } else {
                        var671 = 0;
                    }
                    var678 = var671 & 16 == 0;
                } else {
                    var678 = false;
                }
                var var679: Bool;
                var679 = var678 && !this.hasTunnelAt(cx, var576);
                if (var679) {
                    off.push({ x: 0, y: -1 });
                }
                var var685: Int;
                var685 = cx + 1;
                var lmap27: LevelMap;
                lmap27 = this.lmap;
                var var692: Bool;
                if (var685 >= 0 && var685 < lmap27.wid && cy >= 0 && cy < lmap27.hei) {
                    var var689: Int;
                    var689 = lmap27.collisions[var685 + cy * lmap27.wid];
                    var56 = 225;
                    var692 = var689 & 225 == 1;
                } else {
                    var692 = true;
                }
                var var699: Bool;
                if (!var692) {
                    var lmap28: LevelMap;
                    lmap28 = this.lmap;
                    var var696: Int;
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
                var var706: Bool;
                if (var699) {
                    var lmap29: LevelMap;
                    lmap29 = this.lmap;
                    var var703: Int;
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
                var var713: Bool;
                if (var706) {
                    var lmap30: LevelMap;
                    lmap30 = this.lmap;
                    var var710: Int;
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
                var var720: Bool;
                if (var713) {
                    var lmap31: LevelMap;
                    lmap31 = this.lmap;
                    var var717: Int;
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
                var var727: Bool;
                if (var720) {
                    var lmap32: LevelMap;
                    lmap32 = this.lmap;
                    var var724: Int;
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
                var var728: Bool;
                var728 = var727 && !this.hasTunnelAt(var685, cy);
                if (var728) {
                    off.push({ x: 1, y: 0 });
                }
                var var733: Int;
                var733 = cx - 1;
                var lmap33: LevelMap;
                lmap33 = this.lmap;
                var var738: Bool;
                if (var733 >= 0 && var733 < lmap33.wid && cy >= 0 && cy < lmap33.hei) {
                    var56 = var733 + cy * lmap33.wid;
                    var56 = lmap33.collisions[var56];
                    var56 = var56 & 225;
                    var738 = var56 == 1;
                } else {
                    var738 = true;
                }
                var var743: Bool;
                if (!var738) {
                    var lmap34: LevelMap;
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
                var var748: Bool;
                if (var743) {
                    var lmap35: LevelMap;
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
                var var753: Bool;
                if (var748) {
                    var lmap36: LevelMap;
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
                var var758: Bool;
                if (var753) {
                    var lmap37: LevelMap;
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
                var var763: Bool;
                if (var758) {
                    var lmap38: LevelMap;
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
                var var764: Bool;
                var764 = var763 && !this.hasTunnelAt(var733, cy);
                if (var764) {
                    var var765: { var x: Int; var y: Int; };
                    var765 = cast {};
                    var765.x = -1;
                    var765.y = 0;
                    off.push(var765);
                }
                var56 = off.length;
                if (var56 > 0) {
                    var offset: { var x: Int; var y: Int; };
                    offset = this.rng.arrayPick((cast off : Array<Dynamic>));
                    this.setPipes(origin, offset.x, offset.y);
                }
                var originChilds: Array<Dynamic>;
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
        var cx: Int = lastP.cx + offX;
        var cy: Int = lastP.cy + offY;
        var last: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; } = lastP;
        var proba: Int = 100;
        var i: Int = 0;
        var var22: Bool;
        var var23: Bool;
        var var24: Bool;
        var var25: Bool;
        var var26: Bool;
        var var27: Bool;
        while (true) {
            if (onBW) {
                var lmap2: LevelMap = this.lmap;
                var var68: Bool;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    var wid2: Int;
                    wid2 = lmap2.wid;
                    var68 = lmap2.collisions[cx + cy * lmap2.wid] & 225 == 1;
                } else {
                    var68 = true;
                }
                if (!var68) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var78: Int;
                    if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                        var wid5: Int;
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
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var95: Int;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        var wid6: Int;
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
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var var112: Int;
                    if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                        var wid7: Int;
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
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var var129: Int;
                    if (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                        var wid8: Int;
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
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var var146: Int;
                    if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                        var wid9: Int;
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
                var var170: Bool;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    var wid10: Int;
                    wid10 = lmap8.wid;
                    var170 = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                } else {
                    var170 = true;
                }
                if (var170) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var var181: Int;
                    if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                        var wid11: Int;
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
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    var var198: Int;
                    if (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                        var wid12: Int;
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
                    var lmap11: LevelMap;
                    lmap11 = this.lmap;
                    var var213: Int;
                    var213 = cx - 1;
                    var var222: Int;
                    if (cx - 1 >= 0 && cx - 1 < lmap11.wid && cy >= 0 && cy < lmap11.hei) {
                        var wid3: Int;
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
                    var lmap12: LevelMap;
                    lmap12 = this.lmap;
                    var var231: Int;
                    var231 = cx + 1;
                    var var241: Int;
                    if (cx + 1 >= 0 && cx + 1 < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                        var wid13: Int;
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
                    var lmap13: LevelMap;
                    lmap13 = this.lmap;
                    var var250: Int;
                    var250 = cy + 1;
                    var var260: Int;
                    if (cx >= 0 && cx < lmap13.wid && cy + 1 >= 0 && cy + 1 < lmap13.hei) {
                        var wid14: Int;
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
                    var lmap14: LevelMap;
                    lmap14 = this.lmap;
                    var var269: Int;
                    var269 = cx + 1;
                    var var271: Int;
                    var271 = cy - 1;
                    var var280: Int;
                    if (var269 >= 0 && var269 < lmap14.wid && cy - 1 >= 0 && cy - 1 < lmap14.hei) {
                        var wid4: Int;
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
                    var rng2: Rand;
                    rng2 = this.rng;
                    var seed2: Float;
                    seed2 = rng2.seed;
                    var var290: Float;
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
            var dir: Null<Int>;
            if (offX != 0) {
                var var310: Int;
                var310 = ny + 1;
                var var38: Int;
                var var40: Int;
                var var41: Int;
                if (onBW) {
                    var lmap15: LevelMap;
                    lmap15 = this.lmap;
                    var38 = 0;
                    if (!(nx < 0 || nx >= lmap15.wid || var310 < 0 || var310 >= lmap15.hei || lmap15.collisions[nx + var310 * lmap15.wid] & 225 == 1)) {
                        var lmap16: LevelMap;
                        lmap16 = this.lmap;
                        var38 = 0;
                        var var320: Int;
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
                        var lmap17: LevelMap;
                        lmap17 = this.lmap;
                        var38 = 0;
                        var var326: Int;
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
                        var lmap18: LevelMap;
                        lmap18 = this.lmap;
                        var38 = 0;
                        var var332: Int;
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
                        var lmap19: LevelMap;
                        lmap19 = this.lmap;
                        var38 = 0;
                        var var338: Int;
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
                        var lmap20: LevelMap;
                        lmap20 = this.lmap;
                        var38 = 0;
                        var var344: Int;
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
                    var lmap21: LevelMap;
                    lmap21 = this.lmap;
                    var38 = 0;
                    if (nx < 0 || nx >= lmap21.wid || var310 < 0 || var310 >= lmap21.hei || lmap21.collisions[nx + var310 * lmap21.wid] & 225 == 1) {
                        var lmap22: LevelMap;
                        lmap22 = this.lmap;
                        var38 = 0;
                        var var357: Int;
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
                        var lmap23: LevelMap;
                        lmap23 = this.lmap;
                        var38 = 0;
                        var var363: Int;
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
                        var lmap24: LevelMap;
                        lmap24 = this.lmap;
                        var var369: Int;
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
                        var lmap25: LevelMap;
                        lmap25 = this.lmap;
                        var var373: Int;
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
                        var lmap26: LevelMap;
                        lmap26 = this.lmap;
                        var var377: Int;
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
                        var lmap27: LevelMap;
                        lmap27 = this.lmap;
                        var var381: Int;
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
                var var386: Int;
                var386 = ny - 1;
                var var406: Bool;
                if (onBW) {
                    var lmap28: LevelMap;
                    lmap28 = this.lmap;
                    var var390: Bool;
                    if (nx >= 0 && nx < lmap28.wid && var386 >= 0 && var386 < lmap28.hei) {
                        var38 = lmap28.collisions[nx + var386 * lmap28.wid] & 225;
                        var390 = var38 == 1;
                    } else {
                        var390 = true;
                    }
                    if (!var390) {
                        var lmap29: LevelMap;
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
                        var lmap30: LevelMap;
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
                        var lmap31: LevelMap;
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
                        var lmap32: LevelMap;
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
                        var lmap33: LevelMap;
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
                    var lmap34: LevelMap;
                    lmap34 = this.lmap;
                    var40 = 0;
                    var var410: Bool;
                    if (nx >= 0 && nx < lmap34.wid && var386 >= 0 && var386 < lmap34.hei) {
                        var38 = lmap34.collisions[nx + var386 * lmap34.wid] & 225;
                        var410 = var38 == 1;
                    } else {
                        var410 = true;
                    }
                    if (var410) {
                        var lmap35: LevelMap;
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
                        var lmap36: LevelMap;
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
                        var lmap37: LevelMap;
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
                        var lmap38: LevelMap;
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
                    var var428: Bool;
                    if (var25) {
                        var lmap39: LevelMap;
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
                        var lmap40: LevelMap;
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
                    var rng3: Rand;
                    rng3 = this.rng;
                    var var437: Float;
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
                    var offLength: Int;
                    offLength = off.length;
                    var var45: Int;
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
                    var var441: Int;
                    var441 = nx + 1;
                    var var48: Int;
                    var var480: Bool;
                    var var49: Int;
                    var var52: Int;
                    if (onBW) {
                        var lmap41: LevelMap;
                        lmap41 = this.lmap;
                        var48 = 0;
                        if (!(var441 < 0 || var441 >= lmap41.wid || ny < 0 || ny >= lmap41.hei || lmap41.collisions[var441 + ny * lmap41.wid] & 225 == 1)) {
                            var lmap42: LevelMap;
                            lmap42 = this.lmap;
                            var48 = 0;
                            var var452: Int;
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
                            var lmap43: LevelMap;
                            lmap43 = this.lmap;
                            var48 = 0;
                            var var458: Int;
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
                            var lmap44: LevelMap;
                            lmap44 = this.lmap;
                            var48 = 0;
                            var var464: Int;
                            if (var441 >= 0 && var441 < lmap44.wid && ny >= 0 && ny < lmap44.hei) {
                                var464 = lmap44.decoGrid[var441 + ny * lmap44.wid];
                            } else {
                                var464 = 0;
                            }
                            var27 = var464 & 32768 == 0;
                        } else {
                            var27 = false;
                        }
                        var var473: Bool;
                        if (var27) {
                            var lmap45: LevelMap;
                            lmap45 = this.lmap;
                            var48 = 0;
                            var var470: Int;
                            if (var441 >= 0 && var441 < lmap45.wid && ny >= 0 && ny < lmap45.hei) {
                                var470 = lmap45.decoGrid[var441 + ny * lmap45.wid];
                            } else {
                                var470 = 0;
                            }
                            var473 = var470 & 2 == 0;
                        } else {
                            var473 = false;
                        }
                        var var50: Bool;
                        if (var473) {
                            var lmap46: LevelMap;
                            lmap46 = this.lmap;
                            var48 = 0;
                            var var477: Int;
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
                        var lmap47: LevelMap;
                        lmap47 = this.lmap;
                        var48 = 0;
                        if (var441 < 0 || var441 >= lmap47.wid || ny < 0 || ny >= lmap47.hei || lmap47.collisions[var441 + ny * lmap47.wid] & 225 == 1) {
                            var lmap48: LevelMap;
                            lmap48 = this.lmap;
                            var48 = 0;
                            var var491: Int;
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
                            var lmap49: LevelMap;
                            lmap49 = this.lmap;
                            var48 = 0;
                            var var497: Int;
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
                            var lmap50: LevelMap;
                            lmap50 = this.lmap;
                            var var503: Int;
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
                        var var510: Bool;
                        if (var27) {
                            var lmap51: LevelMap;
                            lmap51 = this.lmap;
                            var var507: Int;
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
                        var var515: Bool;
                        if (var510) {
                            var lmap52: LevelMap;
                            lmap52 = this.lmap;
                            var var512: Int;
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
                            var lmap53: LevelMap;
                            lmap53 = this.lmap;
                            var var517: Int;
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
                    var var522: Int;
                    var522 = nx - 1;
                    var var544: Bool;
                    var var55: Int;
                    if (onBW) {
                        var lmap54: LevelMap;
                        lmap54 = this.lmap;
                        var var526: Bool;
                        if (var522 >= 0 && var522 < lmap54.wid && ny >= 0 && ny < lmap54.hei) {
                            var48 = lmap54.collisions[var522 + ny * lmap54.wid] & 225;
                            var526 = var48 == 1;
                        } else {
                            var526 = true;
                        }
                        if (!var526) {
                            var lmap55: LevelMap;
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
                            var lmap56: LevelMap;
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
                            var lmap57: LevelMap;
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
                        var var539: Bool;
                        if (var27) {
                            var lmap58: LevelMap;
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
                        var var543: Bool;
                        if (var539) {
                            var lmap59: LevelMap;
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
                        var lmap60: LevelMap;
                        lmap60 = this.lmap;
                        var49 = 0;
                        var var548: Bool;
                        if (var522 >= 0 && var522 < lmap60.wid && ny >= 0 && ny < lmap60.hei) {
                            var48 = lmap60.collisions[var522 + ny * lmap60.wid] & 225;
                            var548 = var48 == 1;
                        } else {
                            var548 = true;
                        }
                        if (var548) {
                            var lmap61: LevelMap;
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
                            var lmap62: LevelMap;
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
                            var lmap63: LevelMap;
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
                        var var563: Bool;
                        if (var27) {
                            var lmap64: LevelMap;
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
                        var var567: Bool;
                        if (var563) {
                            var lmap65: LevelMap;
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
                            var lmap66: LevelMap;
                            lmap66 = this.lmap;
                            var48 = var522 + 1;
                            var49 = ny - 1;
                            if (var48 >= 0 && var48 < lmap66.wid && var49 >= 0 && var49 < lmap66.hei) {
                                var decoGrid2: Array<Int>;
                                decoGrid2 = lmap66.decoGrid;
                                var55 = lmap66.wid;
                                var var53: Int;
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
                        var rng4: Rand;
                        rng4 = this.rng;
                        var var576: Float;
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

    public function drawPipe(cx: Int, cy: Int, childs: Array<Dynamic>): { var childs: Array<Dynamic>; var cx: Int; var cy: Int; } {
        var pipe: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; } = { cx: cx, cy: cy, childs: childs };
        var lmap2: LevelMap = this.lmap;
        var var5: Int = cx + cy * lmap2.wid;
        var decoGrid2: Array<Int> = lmap2.decoGrid;
        decoGrid2[var5] = decoGrid2[var5] | 262144;
        return pipe;
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        var levelFx: Fx = this.level.fx;
        var smokeColor2: h3d.Vector = this.smokeColor;
        var w2: Float = smokeColor2.w;
        var var8: Float;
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
        var var14: Float;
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
        var var20: Float;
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
        var var25: Float;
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
        var var63: Null<Int>;
        if (this.lmap.biome.waterLight == null) {
            var63 = Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25);
        } else {
            var63 = this.lmap.biome.waterLight;
        }
        levelFx.waterDropOnViewport(var56, cast(var63, Int), this.old);
    }

    public function drawPipes(p: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; }, parent: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; }, onBW: Bool = true, breakRecursion: Bool = false): Void {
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
        var pipe: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; };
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
            var var32: StaticGeometryGroup;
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
                var dyn: Dynamic;
                dyn = pipes[i];
                var child2: Dynamic;
                child2 = (dyn : Dynamic).child;
                pipe = (dyn : Dynamic).child;
                var j: Int;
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
                var infoChild2: Dynamic;
                infoChild2 = (info : Dynamic).child;
                var infoChild: { var childs: Array<Dynamic>; var cx: Int; var cy: Int; };
                infoChild = (info : Dynamic).child;
                var infoParent: Dynamic;
                infoParent = (info : Dynamic).parent;
                this.drawPipes(infoChild, (info : Dynamic).parent, onBW, true);
            }
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
        if (this.old) {
            var var15: Bool;
            if (!stonePF) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var9: Int;
                var9 = cx + cy * lmap2.wid;
                if (var9 >= lmap2.fastSpots.length) {
                    var15 = false;
                } else {
                    var var16: SpotFlags;
                    var16 = lmap2.fastSpots[var9];
                    if (var16 != null) {
                        var var38: Int;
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
