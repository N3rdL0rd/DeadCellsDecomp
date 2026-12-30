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
    public var arPipes: Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>;
    public var arDPforParalax: Array<{ var cx: Int; var cy: Int; var dp: DecoPlatform; var hei: Int; var wid: Int; }>;
    public var arTunnel: Array<{ var end: Int; var start: Int; var wid: Int; var y: Int; }>;
    public var cacheArTunnel: Array<Bool>;

    public function new(p: pr.Level, map: LevelMap, old: Bool = false) {
        this.PROBA_ALCO_PARAL = 60;
        super(p, map, null);
        this.old = old;
        this.arTunnel = ([] : Array<{ var end: Int; var start: Int; var wid: Int; var y: Int; }>);
        this.cacheArTunnel = [];
        for (x in 0...this.lmap.wid) {
            for (y in 0...this.lmap.hei) {
                this.cacheArTunnel[x + y * this.lmap.wid] = false;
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
            var51[0] = cast { inner: 13466880, outer: (5515264 : Null<Int>), animationTextureMask: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture() };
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
                        var var94: Int = (var86 >= 0 && var86 < lmap2.wid && var88 >= 0 && var88 < lmap2.hei ? lmap2.decoGrid[var86 + var88 * lmap2.wid] : 0);
                        if (var94 & 2 == 0 && this.lmap.toCeilY(var79 + r.x + var24, var18.cy, null) + 1 >= 5) {
                            continue;
                        }
                        var22 = false;
                    }
                }
                if (var22) {
                    this.arDPforParalax.push({ cx: var79, cy: var82, wid: 5, hei: 5, dp: var18 });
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
                var var69: Int = (var59 >= 0 && var59 < lmap2.wid && var62 >= 0 && var62 < lmap2.hei ? lmap2.decoGrid[var59 + var62 * lmap2.wid] : 0);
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
                    var var100: Int = (var86 >= 0 && var86 < lmap4.wid && var90 >= 0 && var90 < lmap4.hei ? lmap4.decoGrid[var86 + var90 * lmap4.wid] : 0);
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
                var var136: Int = (var122 >= 0 && var122 < lmap5.wid && var126 >= 0 && var126 < lmap5.hei ? lmap5.decoGrid[var122 + var126 * lmap5.wid] : 0);
                if (var136 & 262144 == 0) {
                    super.addTorch((cx - 0.5) * 24.0, (cy - 3) * 24, null);
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var152: Int;
                var152 = r.x + cx + 5;
                var var156: Int;
                var156 = r.y + cy - 3;
                var var165: Int = (var152 >= 0 && var152 < lmap3.wid && var156 >= 0 && var156 < lmap3.hei ? lmap3.decoGrid[var152 + var156 * lmap3.wid] : 0);
                if (var165 & 262144 == 0) {
                    super.addTorch((cx + 5.5) * 24.0, (cy - 3) * 24, null);
                }
            }
        }
        this.groupBackWallProps.add(cx * 24, cy * 24, this.level.slib.getTileRandom("alcove", cast 0, cast 1, this.rng.random, null));
        var lmap6: LevelMap = this.lmap;
        var var38: DecoFlag = DecoFlag.WallUsed;
        var var187: Int = cy - hei;
        for (var190 in 0...hei) {
            for (var193 in 0...wid) {
                var var195: Int;
                var195 = cx + var193 + (var187 + var190) * lmap6.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap6.decoGrid;
                var var199: Int;
                var199 = 1 << Type.enumIndex(var38);
                var var201: Int;
                var201 = decoGrid2[var195];
                decoGrid2[var195] = var201 | var199;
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
                rgrid[cx + i + (cy - j) * r.wid] = true;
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
                var varrmw: Int;
                varrmw = decoGrid2[var65];
                decoGrid2[var65] = varrmw | var68;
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
                var var108: Int = (var94 >= 0 && var94 < lmap4.wid && var98 >= 0 && var98 < lmap4.hei ? lmap4.decoGrid[var94 + var98 * lmap4.wid] : 0);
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
                    var var147: Int = (var133 >= 0 && var133 < lmap5.wid && var137 >= 0 && var137 < lmap5.hei ? lmap5.decoGrid[var133 + var137 * lmap5.wid] : 0);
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
                var var190: Int = (var176 >= 0 && var176 < lmap6.wid && var180 >= 0 && var180 < lmap6.hei ? lmap6.decoGrid[var176 + var180 * lmap6.wid] : 0);
                if (var190 & 262144 == 0) {
                    super.addTorch((cx + r.x - 0.5) * 24.0, (cy + r.y - 2) * 24, null);
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var216: Int;
                var216 = r.x + cx + 5;
                var var220: Int;
                var220 = r.y + cy - 3;
                var var230: Int = (var216 >= 0 && var216 < lmap3.wid && var220 >= 0 && var220 < lmap3.hei ? lmap3.decoGrid[var216 + var220 * lmap3.wid] : 0);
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
            var toTile2: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewersOld/archeSmallBg_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
            var var19: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile2, fg: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewersOld/archeSmallFg_0.png", hxd.res.Image); }) : hxd.res.Image).toTile(), greenGlow: true };
            var toTile3: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewersOld/archeSmallBg_1.png", hxd.res.Image); }) : hxd.res.Image).toTile();
            var var23: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile3, fg: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewersOld/archeSmallFg_1.png", hxd.res.Image); }) : hxd.res.Image).toTile(), greenGlow: false };
            var toTile4: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewersOld/archeSmallBg_2.png", hxd.res.Image); }) : hxd.res.Image).toTile();
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var var28: hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }> = new hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }>(3);
            var28[0] = var19;
            var28[1] = var23;
            var28[2] = cast { bg: toTile4, fg: (cast loader.loadCache("scroller/sewersOld/archeSmallFg_2.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: false };
            ar = cast hl.types.ArrayObj.alloc(var28);
        } else {
            var toTile5: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewers/archeSmallBg_0.png", hxd.res.Image); }) : hxd.res.Image).toTile();
            var var91: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile5, fg: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewers/archeSmallFg_0.png", hxd.res.Image); }) : hxd.res.Image).toTile(), greenGlow: true };
            var toTile6: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewers/archeSmallBg_1.png", hxd.res.Image); }) : hxd.res.Image).toTile();
            var var105: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile6, fg: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewers/archeSmallFg_1.png", hxd.res.Image); }) : hxd.res.Image).toTile(), greenGlow: false };
            var toTile7: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewers/archeSmallBg_2.png", hxd.res.Image); }) : hxd.res.Image).toTile();
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            var var121: hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }> = new hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }>(3);
            var121[0] = var91;
            var121[1] = var105;
            var121[2] = cast { bg: toTile7, fg: (cast loader2.loadCache("scroller/sewers/archeSmallFg_2.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: false };
            ar = cast hl.types.ArrayObj.alloc(var121);
        }
        var bg: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = this.rng.arrayPick((cast ar : Array<Dynamic>));
        super.addBgScroller(xmin, xmax, ymin, ymax + 1, bg.bg, 0.9, cast 1, (null : Null<Float>), null);
        super.addBgScroller(xmin, xmax, ymin, ymax + 1, bg.fg, 0.95, cast 1, (null : Null<Float>), null);
        var fo0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/sewers/fog.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.98, cast 1, (null : Null<Float>), null);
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
        var var55: Int;
        var var25: Bool;
        var wid: Int;
        var t: { var end: Int; var start: Int; var wid: Int; var y: Int; };
        var var107: Int;
        var var141: Int;
        var var182: Int;
        var var217: Int;
        for (l in this.lmap.listDecoPlatforms(0, 512, 182274)) {
            var xStart: Int = -1;
            var xEnd: Int = -1;
            if (l.wid < 6) {
                continue;
            }
            for (i in 0...l.wid) {
                if (this.lmap.toCeilY(l.cx + i, l.cy + 1, null) == 3) {
                    var lmap4: LevelMap = this.lmap;
                    var var45: Int = l.cx + i;
                    var var48: Int = l.cy - 3;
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
                    for (x in xStart...xEnd + 1) {
                        for (y in t.y...t.y + 3) {
                            this.cacheArTunnel[(x + y * this.lmap.wid)] = true;
                        }
                    }
                }
            }
        }
        for (i in 0...this.lmap.wid) {
            for (j in 0...this.lmap.hei) {
                if (this.hasTunnelAt(i, j)) {
                    var lmap5: LevelMap = this.lmap;
                    if (i >= 0 && i < lmap5.wid && j >= 0 && j < lmap5.hei) {
                        var107 = lmap5.decoGrid[i + j * lmap5.wid];
                    } else {
                        var107 = 0;
                    }
                    if (var107 & 4194304 != 0) {
                        var lmap2: LevelMap = this.lmap;
                        var var118: Int = i + (j - 1) * lmap2.wid;
                        var decoGrid2: Array<Int> = lmap2.decoGrid;
                        decoGrid2[var118] = (decoGrid2[var118] : Int) | 33554432;
                    }
                    var lmap6: LevelMap = this.lmap;
                    if (i >= 0 && i < lmap6.wid && j >= 0 && j < lmap6.hei) {
                        var141 = lmap6.decoGrid[i + j * lmap6.wid];
                    } else {
                        var141 = 0;
                    }
                    if (var141 & 512 != 0) {
                        var lmap3: LevelMap = this.lmap;
                        var var152: Int = i + (j + 1) * lmap3.wid;
                        var decoGrid3: Array<Int> = lmap3.decoGrid;
                        decoGrid3[var152] = (decoGrid3[var152] : Int) | 16777216;
                    }
                }
            }
        }
        super.renderFloorStamps();
        for (i in 0...this.lmap.wid) {
            for (j in 0...this.lmap.hei) {
                if (this.hasTunnelAt(i, j)) {
                    var lmap7: LevelMap = this.lmap;
                    if (i >= 0 && i < lmap7.wid && j >= 0 && j < lmap7.hei) {
                        var182 = lmap7.decoGrid[i + j * lmap7.wid];
                    } else {
                        var182 = 0;
                    }
                    if (var182 & 4194304 != 0) {
                        var lmap8: LevelMap = this.lmap;
                        var var194: Int = i + (j - 1) * lmap8.wid;
                        var decoGrid4: Array<Int> = lmap8.decoGrid;
                        decoGrid4[var194] = (decoGrid4[var194] : Int) & -33554433;
                    }
                    var lmap9: LevelMap = this.lmap;
                    if (i >= 0 && i < lmap9.wid && j >= 0 && j < lmap9.hei) {
                        var217 = lmap9.decoGrid[i + j * lmap9.wid];
                    } else {
                        var217 = 0;
                    }
                    if (var217 & 512 != 0) {
                        var lmap10: LevelMap = this.lmap;
                        var var229: Int = i + (j + 1) * lmap10.wid;
                        var decoGrid5: Array<Int> = lmap10.decoGrid;
                        decoGrid5[var229] = (decoGrid5[var229] : Int) & -16777217;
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
        var y0: Int = cy - 2;
        var rows: Int = 2;
        for (var68 in 0...rows) {
            for (var32 in 0...widGF) {
                var var71: Int = cx + var32 + (y0 + var68) * lmap2.wid;
                var decoGrid2: Array<Int> = lmap2.decoGrid;
                var var74: Int = 1 << Type.enumIndex(var30);
                var merged: Int = decoGrid2[var71] | var74;
                decoGrid2[var71] = merged;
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
                var spotK: Int = 5;
                if (var21 != null && (spotK > 31 ? var21.high : var21.low) & 1 << spotK != 0) { var20 = true; } else { var20 = false; }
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
            var numPipes: Int = 0;
            for (x in r.x...(r.x + r.wid)) {
                for (y in r.y...(r.y + r.hei)) {
                    var lmap7: LevelMap = this.lmap;
                    var var17: Bool;
                    if (x >= 0 && x < lmap7.wid && y >= 0 && y < lmap7.hei) {
                        var17 = lmap7.collisions[x + y * lmap7.wid] & 225 == 1;
                    } else {
                        var17 = true;
                    }
                    if (var17) {
                        numPipes++;
                    }
                }
            }
            numPipes = Std.int(numPipes / 100);
            for (i in 0...numPipes) {
                var rng2: Rand = this.rng;
                var rX: Int = r.x;
                var var109: Int = r.x + r.wid;
                var var112: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var112;
                var cx: Int = rX + ((Std.int(var112) & 1073741823) : Int) % ((var109 - rX + 1) : Int);
                var rng3: Rand = this.rng;
                var rY: Int = r.y;
                var var123: Int = r.y + r.hei;
                var var127: Float = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var127;
                var cy: Int = rY + ((Std.int(var127) & 1073741823) : Int) % ((var123 - rY + 1) : Int);
                var nTry: Int = 0;
                while (true) {
                var var41:Bool;
                var lmap8: LevelMap = this.lmap;
                var var170: Bool;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    var170 = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                } else {
                    var170 = true;
                }
                var var22:Bool;
                if (var170) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[cx + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                var var23:Bool;
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[cx + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                var var24:Bool;
                if (var23 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = cx - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[var213 + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                var var25:Bool;
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = cx + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[var231 + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                var var26:Bool;
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = cy + 1;
                    var26 = (cx >= 0 && cx < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[cx + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var26 = false;
                }
                if (var26) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = cx + 1;
                    var var411: Int = cy - 1;
                    var41 = (var269 >= 0 && var269 < lmap14.wid && var411 >= 0 && var411 < lmap14.hei ? lmap14.decoGrid[var269 + var411 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    var41 = false;
                }
                    if (var41 || nTry >= 5) {
                        break;
                    }
                    var rng4: Rand = this.rng;
                    var rX2: Int = r.x;
                    var var269: Int = r.x + r.wid;
                    var var273: Float = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var273;
                    cx = rX2 + ((Std.int(var273) & 1073741823) : Int) % ((var269 - rX2 + 1) : Int);
                    var rng5: Rand = this.rng;
                    var rY2: Int = r.y;
                    var rpYMax = r.y + r.hei;
                    var var284: Float = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var284;
                    cy = rY2 + ((Std.int(var284) & 1073741823) : Int) % ((rpYMax - rY2 + 1) : Int);
                    nTry++;
                }
                var var427:Bool;
                var lmap8: LevelMap = this.lmap;
                var var170: Bool;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    var170 = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                } else {
                    var170 = true;
                }
                var var22:Bool;
                if (var170) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[cx + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                var var23:Bool;
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[cx + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                var var24:Bool;
                if (var23 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = cx - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[var213 + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                var var25:Bool;
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = cx + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[var231 + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                var var26:Bool;
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = cy + 1;
                    var26 = (cx >= 0 && cx < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[cx + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var26 = false;
                }
                if (var26) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = cx + 1;
                    var var4271: Int = cy - 1;
                    var427 = (var269 >= 0 && var269 < lmap14.wid && var4271 >= 0 && var4271 < lmap14.hei ? lmap14.decoGrid[var269 + var4271 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    var427 = false;
                }
                if (!var427) {
                    continue;
                }
                this.arPipes = ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>);
                var origin: { var childs: Array<DynElem>; var cx: Int; var cy: Int; };
                origin = this.drawPipe(cx, cy, (cast ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>) : Array<DynElem>));
                var off: Array<{ var x: Int; var y: Int; }>;
                off = ([] : Array<{ var x: Int; var y: Int; }>);
                var var438: Int = cy + 1;
                var rpOkD:Bool;
                var lmap8: LevelMap = this.lmap;
                var var170: Bool;
                if (cx >= 0 && cx < lmap8.wid && var438 >= 0 && var438 < lmap8.hei) {
                    var170 = lmap8.collisions[cx + var438 * lmap8.wid] & 225 == 1;
                } else {
                    var170 = true;
                }
                var var22:Bool;
                if (var170) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (cx >= 0 && cx < lmap9.wid && var438 >= 0 && var438 < lmap9.hei ? lmap9.decoGrid[cx + var438 * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                var var23:Bool;
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (cx >= 0 && cx < lmap10.wid && var438 >= 0 && var438 < lmap10.hei ? lmap10.decoGrid[cx + var438 * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                var var24:Bool;
                if (var23 && cx >= 0 && cx < this.lmap.wid && var438 >= 0 && var438 < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = cx - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && var438 >= 0 && var438 < lmap11.hei ? lmap11.decoGrid[var213 + var438 * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                var var25:Bool;
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = cx + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && var438 >= 0 && var438 < lmap12.hei ? lmap12.decoGrid[var231 + var438 * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                var var26:Bool;
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = var438 + 1;
                    var26 = (cx >= 0 && cx < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[cx + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var26 = false;
                }
                if (var26) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = cx + 1;
                    var rpOkD1: Int = var438 - 1;
                    rpOkD = (var269 >= 0 && var269 < lmap14.wid && rpOkD1 >= 0 && rpOkD1 < lmap14.hei ? lmap14.decoGrid[var269 + rpOkD1 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    rpOkD = false;
                }
                if (rpOkD) {
                    off.push({ x: 0, y: 1 });
                }
                var var564: Int = cy - 1;
                var rpOkU:Bool;
                var lmap8: LevelMap = this.lmap;
                var var170: Bool;
                if (cx >= 0 && cx < lmap8.wid && var564 >= 0 && var564 < lmap8.hei) {
                    var170 = lmap8.collisions[cx + var564 * lmap8.wid] & 225 == 1;
                } else {
                    var170 = true;
                }
                var var22:Bool;
                if (var170) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (cx >= 0 && cx < lmap9.wid && var564 >= 0 && var564 < lmap9.hei ? lmap9.decoGrid[cx + var564 * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                var var23:Bool;
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (cx >= 0 && cx < lmap10.wid && var564 >= 0 && var564 < lmap10.hei ? lmap10.decoGrid[cx + var564 * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                var var24:Bool;
                if (var23 && cx >= 0 && cx < this.lmap.wid && var564 >= 0 && var564 < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = cx - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && var564 >= 0 && var564 < lmap11.hei ? lmap11.decoGrid[var213 + var564 * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                var var25:Bool;
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = cx + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && var564 >= 0 && var564 < lmap12.hei ? lmap12.decoGrid[var231 + var564 * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                var var26:Bool;
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = var564 + 1;
                    var26 = (cx >= 0 && cx < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[cx + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var26 = false;
                }
                if (var26) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = cx + 1;
                    var rpOkU1: Int = var564 - 1;
                    rpOkU = (var269 >= 0 && var269 < lmap14.wid && rpOkU1 >= 0 && rpOkU1 < lmap14.hei ? lmap14.decoGrid[var269 + rpOkU1 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    rpOkU = false;
                }
                if (rpOkU) {
                    off.push({ x: 0, y: -1 });
                }
                var var655: Int = cx + 1;
                var rpOkR:Bool;
                var lmap8: LevelMap = this.lmap;
                var var170: Bool;
                if (var655 >= 0 && var655 < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    var170 = lmap8.collisions[var655 + cy * lmap8.wid] & 225 == 1;
                } else {
                    var170 = true;
                }
                var var22:Bool;
                if (var170) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (var655 >= 0 && var655 < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[var655 + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                var var23:Bool;
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (var655 >= 0 && var655 < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[var655 + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                var var24:Bool;
                if (var23 && var655 >= 0 && var655 < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = var655 - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[var213 + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                var var25:Bool;
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = var655 + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[var231 + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                var var26:Bool;
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = cy + 1;
                    var26 = (var655 >= 0 && var655 < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[var655 + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var26 = false;
                }
                if (var26) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = var655 + 1;
                    var rpOkR1: Int = cy - 1;
                    rpOkR = (var269 >= 0 && var269 < lmap14.wid && rpOkR1 >= 0 && rpOkR1 < lmap14.hei ? lmap14.decoGrid[var269 + rpOkR1 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    rpOkR = false;
                }
                if (rpOkR) {
                    off.push({ x: 1, y: 0 });
                }
                var var710: Int = cx - 1;
                var rpOkL:Bool;
                var lmap8: LevelMap = this.lmap;
                var var170: Bool;
                if (var710 >= 0 && var710 < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    var170 = lmap8.collisions[var710 + cy * lmap8.wid] & 225 == 1;
                } else {
                    var170 = true;
                }
                var var22:Bool;
                if (var170) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (var710 >= 0 && var710 < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[var710 + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                var var23:Bool;
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (var710 >= 0 && var710 < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[var710 + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                var var24:Bool;
                if (var23 && var710 >= 0 && var710 < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = var710 - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[var213 + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                var var25:Bool;
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = var710 + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[var231 + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                var var26:Bool;
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = cy + 1;
                    var26 = (var710 >= 0 && var710 < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[var710 + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var26 = false;
                }
                if (var26) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = var710 + 1;
                    var rpOkL1: Int = cy - 1;
                    rpOkL = (var269 >= 0 && var269 < lmap14.wid && rpOkL1 >= 0 && rpOkL1 < lmap14.hei ? lmap14.decoGrid[var269 + rpOkL1 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    rpOkL = false;
                }
                if (rpOkL) {
                    off.push({x:-1, y:0});
                }
                if (off.length > 0) {
                    var offset: { var x: Int; var y: Int; };
                    offset = this.rng.arrayPick((cast off : Array<Dynamic>));
                    this.setPipes(origin, offset.x, offset.y, false);
                }
                if (origin.childs.length > 0) {
                    this.drawPipes(origin, null, false);
                }
            }
        }
    }

    public override function renderBackWalls(): Void {
        super.renderBackWalls();
        for (t in this.arTunnel) {
            super.addTile(this.groupBackWallProps, "tunnelLeft", t.start, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
            super.addTile(this.groupBackWallProps, "tunnelRight", (t.end : Int) - 2, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
            var tx: Int = t.start + 3;
            while (t.wid > 0) {
                if (t.wid >= 3) {
                    super.addTile(this.groupBackWallProps, "tunnel", tx, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
                    tx += 3;
                    t.wid -= 3;
                } else {
                    super.addTile(this.groupBackWallProps, "tunnelSmall", tx, t.y, cast 0, cast 0, cast 0, cast 0, null, null, null, null, null, null);
                    tx++;
                    t.wid -= 1;
                }
            }
        }
        for (r in this.lmap.rooms) {
            var numPipes: Int = 0;
            for (x in r.x...(r.x + r.wid)) {
                for (y in r.y...(r.y + r.hei)) {
                    var lmap3: LevelMap = this.lmap;
                    var var32: Bool;
                    if (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei) {
                        var32 = lmap3.collisions[x + y * lmap3.wid] & 225 == 1;
                    } else {
                        var32 = true;
                    }
                    if (!var32) {
                        numPipes++;
                    }
                }
            }
                numPipes = Std.int(numPipes / 100);
                for (i in 0...numPipes) {
                var rng2: Rand = this.rng;
                var rX: Int = r.x;
                var var194: Int = r.x + r.wid;
                var var198: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var198;
                var cx: Int = rX + ((Std.int(var198) & 1073741823) : Int) % ((var194 - rX + 1) : Int);
                var rng3: Rand = this.rng;
                var rY: Int = r.y;
                var var209: Int = r.y + r.hei;
                var var213: Float = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var213;
                var cy: Int = rY + ((Std.int(var213) & 1073741823) : Int) % ((var209 - rY + 1) : Int);
                var nTry: Int = 0;
                while (true) {
                    var lmap4: LevelMap = this.lmap;
                    var var235: Bool;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        var235 = lmap4.collisions[cx + cy * lmap4.wid] & 225 == 1;
                    } else {
                        var235 = true;
                    }
                    var var48: Bool;
                    if (!var235) {
                        var lmap2: LevelMap = this.lmap;
                        var48 = ((cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0) & 262144 == 0;
                    } else {
                        var48 = false;
                    }
                    var var49: Bool;
                    if (var48) {
                        var lmap5: LevelMap = this.lmap;
                        var49 = ((cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0) & 16384 == 0;
                    } else {
                        var49 = false;
                    }
                    var var50: Bool;
                    if (var49) {
                        var lmap6: LevelMap = this.lmap;
                        var50 = ((cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) ? lmap6.decoGrid[cx + cy * lmap6.wid] : 0) & 32768 == 0;
                    } else {
                        var50 = false;
                    }
                    var var51: Bool;
                    if (var50) {
                        var lmap7: LevelMap = this.lmap;
                        var51 = ((cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) ? lmap7.decoGrid[cx + cy * lmap7.wid] : 0) & 2 == 0;
                    } else {
                        var51 = false;
                    }
                    var var52: Bool;
                    if (var51) {
                        var lmap8: LevelMap = this.lmap;
                        var52 = ((cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) ? lmap8.decoGrid[cx + cy * lmap8.wid] : 0) & 16 == 0;
                    } else {
                        var52 = false;
                    }
                    var var320: Bool = var52 && !this.hasTunnelAt(cx, cy);
                    if (var320 || nTry >= 5) {
                        break;
                    }
                    var rng4: Rand = this.rng;
                    var rX2: Int = r.x;
                    var var325: Int = r.x + r.wid;
                    var var329: Float = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var329;
                    cx = rX2 + ((Std.int(var329) & 1073741823) : Int) % ((var325 - rX2 + 1) : Int);
                    var rng5: Rand = this.rng;
                    var rY2: Int = r.y;
                    var rpEnd = r.y + r.hei;
                    var var339: Float = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var339;
                    cy = rY2 + ((Std.int(var339) & 1073741823) : Int) % ((rpEnd - rY2 + 1) : Int);
                    nTry++;
                }
                var lmap9: LevelMap = this.lmap;
                var var359: Bool;
                if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                    var359 = lmap9.collisions[cx + cy * lmap9.wid] & 225 == 1;
                } else {
                    var359 = true;
                }
                var var377: Bool;
                if (!var359) {
                    var lmap10: LevelMap = this.lmap;
                    var377 = ((cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei) ? lmap10.decoGrid[cx + cy * lmap10.wid] : 0) & 262144 == 0;
                } else {
                    var377 = false;
                }
                var var395: Bool;
                if (var377) {
                    var lmap11: LevelMap = this.lmap;
                    var395 = ((cx >= 0 && cx < lmap11.wid && cy >= 0 && cy < lmap11.hei) ? lmap11.decoGrid[cx + cy * lmap11.wid] : 0) & 16384 == 0;
                } else {
                    var395 = false;
                }
                var var413: Bool;
                if (var395) {
                    var lmap12: LevelMap = this.lmap;
                    var413 = ((cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) ? lmap12.decoGrid[cx + cy * lmap12.wid] : 0) & 32768 == 0;
                } else {
                    var413 = false;
                }
                var var431: Bool;
                if (var413) {
                    var lmap13: LevelMap = this.lmap;
                    var431 = ((cx >= 0 && cx < lmap13.wid && cy >= 0 && cy < lmap13.hei) ? lmap13.decoGrid[cx + cy * lmap13.wid] : 0) & 2 == 0;
                } else {
                    var431 = false;
                }
                var var449: Bool;
                if (var431) {
                    var lmap14: LevelMap = this.lmap;
                    var449 = ((cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) ? lmap14.decoGrid[cx + cy * lmap14.wid] : 0) & 16 == 0;
                } else {
                    var449 = false;
                }
                var var451: Bool = var449 && !this.hasTunnelAt(cx, cy);
                if (!var451) {
                    continue;
                }
                this.arPipes = ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>);
                var origin: { var childs: Array<DynElem>; var cx: Int; var cy: Int; };
                origin = this.drawPipe(cx, cy, (cast ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>) : Array<DynElem>));
                var off: Array<{ var x: Int; var y: Int; }>;
                off = ([] : Array<{ var x: Int; var y: Int; }>);
                var var462: Int = cy + 1;
                var lmap15: LevelMap = this.lmap;
                var var480: Bool;
                if (cx >= 0 && cx < lmap15.wid && var462 >= 0 && var462 < lmap15.hei) {
                    var480 = lmap15.collisions[cx + var462 * lmap15.wid] & 225 == 1;
                } else {
                    var480 = true;
                }
                var var498: Bool;
                if (!var480) {
                    var lmap16: LevelMap = this.lmap;
                    var498 = ((cx >= 0 && cx < lmap16.wid && var462 >= 0 && var462 < lmap16.hei) ? lmap16.decoGrid[cx + var462 * lmap16.wid] : 0) & 262144 == 0;
                } else {
                    var498 = false;
                }
                var var516: Bool;
                if (var498) {
                    var lmap17: LevelMap = this.lmap;
                    var516 = ((cx >= 0 && cx < lmap17.wid && var462 >= 0 && var462 < lmap17.hei) ? lmap17.decoGrid[cx + var462 * lmap17.wid] : 0) & 16384 == 0;
                } else {
                    var516 = false;
                }
                var var534: Bool;
                if (var516) {
                    var lmap18: LevelMap = this.lmap;
                    var534 = ((cx >= 0 && cx < lmap18.wid && var462 >= 0 && var462 < lmap18.hei) ? lmap18.decoGrid[cx + var462 * lmap18.wid] : 0) & 32768 == 0;
                } else {
                    var534 = false;
                }
                var var552: Bool;
                if (var534) {
                    var lmap19: LevelMap = this.lmap;
                    var552 = ((cx >= 0 && cx < lmap19.wid && var462 >= 0 && var462 < lmap19.hei) ? lmap19.decoGrid[cx + var462 * lmap19.wid] : 0) & 2 == 0;
                } else {
                    var552 = false;
                }
                var var570: Bool;
                if (var552) {
                    var lmap20: LevelMap = this.lmap;
                    var570 = ((cx >= 0 && cx < lmap20.wid && var462 >= 0 && var462 < lmap20.hei) ? lmap20.decoGrid[cx + var462 * lmap20.wid] : 0) & 16 == 0;
                } else {
                    var570 = false;
                }
                var var571: Bool = var570 && !this.hasTunnelAt(cx, var462);
                if (var571) {
                    off.push({ x: 0, y: 1 });
                }
                var var576: Int = cy - 1;
                var lmap21: LevelMap = this.lmap;
                var var610: Bool;
                if (!(lmap21.hasCollEq(cx, var576, 225, 1))) {
                    var lmap22: LevelMap = this.lmap;
                    var610 = ((cx >= 0 && cx < lmap22.wid && var576 >= 0 && var576 < lmap22.hei ? lmap22.decoGrid[cx + var576 * lmap22.wid] : 0)) & 262144 == 0;
                } else {
                    var610 = false;
                }
                var var627: Bool;
                if (var610) {
                    var lmap23: LevelMap = this.lmap;
                    var627 = ((cx >= 0 && cx < lmap23.wid && var576 >= 0 && var576 < lmap23.hei ? lmap23.decoGrid[cx + var576 * lmap23.wid] : 0)) & 16384 == 0;
                } else {
                    var627 = false;
                }
                var var644: Bool;
                if (var627) {
                    var lmap24: LevelMap = this.lmap;
                    var644 = ((cx >= 0 && cx < lmap24.wid && var576 >= 0 && var576 < lmap24.hei ? lmap24.decoGrid[cx + var576 * lmap24.wid] : 0)) & 32768 == 0;
                } else {
                    var644 = false;
                }
                var var661: Bool;
                if (var644) {
                    var lmap25: LevelMap = this.lmap;
                    var661 = ((cx >= 0 && cx < lmap25.wid && var576 >= 0 && var576 < lmap25.hei ? lmap25.decoGrid[cx + var576 * lmap25.wid] : 0)) & 2 == 0;
                } else {
                    var661 = false;
                }
                var var678: Bool;
                if (var661) {
                    var lmap26: LevelMap = this.lmap;
                    var678 = ((cx >= 0 && cx < lmap26.wid && var576 >= 0 && var576 < lmap26.hei ? lmap26.decoGrid[cx + var576 * lmap26.wid] : 0)) & 16 == 0;
                } else {
                    var678 = false;
                }
                var var679: Bool = var678 && !this.hasTunnelAt(cx, var576);
                if (var679) {
                    off.push({ x: 0, y: -1 });
                }
                var var685: Int = cx + 1;
                var lmap27: LevelMap = this.lmap;
                var var692: Bool;
                if (var685 >= 0 && var685 < lmap27.wid && cy >= 0 && cy < lmap27.hei) {
                    var692 = (lmap27.collisions[var685 + cy * lmap27.wid]) & 225 == 1;
                } else {
                    var692 = true;
                }
                var var699: Bool;
                if (!var692) {
                    var lmap28: LevelMap = this.lmap;
                    var699 = ((var685 >= 0 && var685 < lmap28.wid && cy >= 0 && cy < lmap28.hei ? lmap28.decoGrid[var685 + cy * lmap28.wid] : 0)) & 262144 == 0;
                } else {
                    var699 = false;
                }
                var var706: Bool;
                if (var699) {
                    var lmap29: LevelMap = this.lmap;
                    var706 = ((var685 >= 0 && var685 < lmap29.wid && cy >= 0 && cy < lmap29.hei ? lmap29.decoGrid[var685 + cy * lmap29.wid] : 0)) & 16384 == 0;
                } else {
                    var706 = false;
                }
                var var713: Bool;
                if (var706) {
                    var lmap30: LevelMap = this.lmap;
                    var713 = ((var685 >= 0 && var685 < lmap30.wid && cy >= 0 && cy < lmap30.hei ? lmap30.decoGrid[var685 + cy * lmap30.wid] : 0)) & 32768 == 0;
                } else {
                    var713 = false;
                }
                var var720: Bool;
                if (var713) {
                    var lmap31: LevelMap = this.lmap;
                    var720 = ((var685 >= 0 && var685 < lmap31.wid && cy >= 0 && cy < lmap31.hei ? lmap31.decoGrid[var685 + cy * lmap31.wid] : 0)) & 2 == 0;
                } else {
                    var720 = false;
                }
                var var727: Bool;
                if (var720) {
                    var lmap32: LevelMap = this.lmap;
                    var727 = ((var685 >= 0 && var685 < lmap32.wid && cy >= 0 && cy < lmap32.hei ? lmap32.decoGrid[var685 + cy * lmap32.wid] : 0)) & 16 == 0;
                } else {
                    var727 = false;
                }
                var var728: Bool = var727 && !this.hasTunnelAt(var685, cy);
                if (var728) {
                    off.push({ x: 1, y: 0 });
                }
                var var733: Int = cx - 1;
                var lmap33: LevelMap = this.lmap;
                var var738: Bool;
                if (var733 >= 0 && var733 < lmap33.wid && cy >= 0 && cy < lmap33.hei) {
                        var738 = lmap33.collisions[var733 + cy * lmap33.wid] & 225 == 1;
                } else {
                    var738 = true;
                }
                var var743: Bool;
                if (!var738) {
                    var lmap34: LevelMap = this.lmap;
                    var743 = ((var733 >= 0 && var733 < lmap34.wid && cy >= 0 && cy < lmap34.hei) ? lmap34.decoGrid[var733 + cy * lmap34.wid] : 0) & 262144 == 0;
                } else {
                    var743 = false;
                }
                var var748: Bool;
                if (var743) {
                    var lmap35: LevelMap = this.lmap;
                    var748 = ((var733 >= 0 && var733 < lmap35.wid && cy >= 0 && cy < lmap35.hei) ? lmap35.decoGrid[var733 + cy * lmap35.wid] : 0) & 16384 == 0;
                } else {
                    var748 = false;
                }
                var var753: Bool;
                if (var748) {
                    var lmap36: LevelMap = this.lmap;
                    var753 = ((var733 >= 0 && var733 < lmap36.wid && cy >= 0 && cy < lmap36.hei) ? lmap36.decoGrid[var733 + cy * lmap36.wid] : 0) & 32768 == 0;
                } else {
                    var753 = false;
                }
                var var758: Bool;
                if (var753) {
                    var lmap37: LevelMap = this.lmap;
                    var758 = ((var733 >= 0 && var733 < lmap37.wid && cy >= 0 && cy < lmap37.hei) ? lmap37.decoGrid[var733 + cy * lmap37.wid] : 0) & 2 == 0;
                } else {
                    var758 = false;
                }
                var var763: Bool;
                if (var758) {
                    var lmap38: LevelMap = this.lmap;
                    var763 = ((var733 >= 0 && var733 < lmap38.wid && cy >= 0 && cy < lmap38.hei) ? lmap38.decoGrid[var733 + cy * lmap38.wid] : 0) & 16 == 0;
                } else {
                    var763 = false;
                }
                var var764: Bool = var763 && !this.hasTunnelAt(var733, cy);
                if (var764) {
                    off.push({x:-1, y:0});
                }
                if (off.length > 0) {
                    var offset: { var x: Int; var y: Int; };
                    offset = this.rng.arrayPick((cast off : Array<Dynamic>));
                    this.setPipes(origin, offset.x, offset.y);
                }
                if (origin.childs.length > 0) {
                    this.drawPipes(origin, null);
                }
            }
        }
    }

    public function hasTunnelAt(cx: Int, cy: Int): Bool {
        return this.cacheArTunnel[cx + cy * this.lmap.wid];
    }

    public function setPipes(lastP: { var childs: Array<DynElem>; var cx: Int; var cy: Int; }, offX: Int = 0, offY: Int = 0, onBW: Bool = true): Void {
        var cx: Int = lastP.cx + offX;
        var cy: Int = lastP.cy + offY;
        var last: { var childs: Array<DynElem>; var cx: Int; var cy: Int; } = lastP;
        var proba: Int = 100;
        var i: Int = 0;
        var rpColl:Bool;
        while (true) {
                        var var27:Bool = if (onBW) {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool;
                var lmap2: LevelMap = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    rpColl = lmap2.collisions[cx + cy * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    var22 = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap4: LevelMap = this.lmap;
                    var23 = (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[cx + cy * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    var lmap5: LevelMap = this.lmap;
                    var24 = (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap6: LevelMap = this.lmap;
                    var25 = (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei ? lmap6.decoGrid[cx + cy * lmap6.wid] : 0) & 2 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap7: LevelMap = this.lmap;
                    var26 = (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei ? lmap7.decoGrid[cx + cy * lmap7.wid] : 0) & 16 == 0;
                } else {
                    var26 = false;
                }
                var26 && !this.hasTunnelAt(cx, cy);
            } else {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool; var var27:Bool;
                var lmap8: LevelMap = this.lmap;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    rpColl = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[cx + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[cx + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                if (var23 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = cx - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[var213 + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = cx + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[var231 + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = cy + 1;
                    var27 = (cx >= 0 && cx < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[cx + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = cx + 1;
                    var var271: Int = cy - 1;
                    (var269 >= 0 && var269 < lmap14.wid && var271 >= 0 && var271 < lmap14.hei ? lmap14.decoGrid[var269 + var271 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                var var22:Bool;
            if (var27) {
                if (i >= 5) {
                    var rng2: Rand = this.rng;
                    var var290: Float = (rng2.seed * 16807.0) % 2147483647.0;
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
            var var34: Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }> = ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>);
            var p: { var childs: Array<DynElem>; var cx: Int; var cy: Int; } = this.drawPipe(cx, cy, (cast var34 : Array<DynElem>));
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
                var var310: Int = ny + 1;
                        var var27:Bool = if (onBW) {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool;
                var lmap2: LevelMap = this.lmap;
                if (nx >= 0 && nx < lmap2.wid && var310 >= 0 && var310 < lmap2.hei) {
                    rpColl = lmap2.collisions[nx + var310 * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    var22 = (nx >= 0 && nx < lmap3.wid && var310 >= 0 && var310 < lmap3.hei ? lmap3.decoGrid[nx + var310 * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap4: LevelMap = this.lmap;
                    var23 = (nx >= 0 && nx < lmap4.wid && var310 >= 0 && var310 < lmap4.hei ? lmap4.decoGrid[nx + var310 * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    var lmap5: LevelMap = this.lmap;
                    var24 = (nx >= 0 && nx < lmap5.wid && var310 >= 0 && var310 < lmap5.hei ? lmap5.decoGrid[nx + var310 * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap6: LevelMap = this.lmap;
                    var25 = (nx >= 0 && nx < lmap6.wid && var310 >= 0 && var310 < lmap6.hei ? lmap6.decoGrid[nx + var310 * lmap6.wid] : 0) & 2 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap7: LevelMap = this.lmap;
                    var26 = (nx >= 0 && nx < lmap7.wid && var310 >= 0 && var310 < lmap7.hei ? lmap7.decoGrid[nx + var310 * lmap7.wid] : 0) & 16 == 0;
                } else {
                    var26 = false;
                }
                var26 && !this.hasTunnelAt(nx, var310);
            } else {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool; var var27:Bool;
                var lmap8: LevelMap = this.lmap;
                if (nx >= 0 && nx < lmap8.wid && var310 >= 0 && var310 < lmap8.hei) {
                    rpColl = lmap8.collisions[nx + var310 * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (nx >= 0 && nx < lmap9.wid && var310 >= 0 && var310 < lmap9.hei ? lmap9.decoGrid[nx + var310 * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (nx >= 0 && nx < lmap10.wid && var310 >= 0 && var310 < lmap10.hei ? lmap10.decoGrid[nx + var310 * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                if (var23 && nx >= 0 && nx < this.lmap.wid && var310 >= 0 && var310 < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = nx - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && var310 >= 0 && var310 < lmap11.hei ? lmap11.decoGrid[var213 + var310 * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = nx + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && var310 >= 0 && var310 < lmap12.hei ? lmap12.decoGrid[var231 + var310 * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = var310 + 1;
                    var27 = (nx >= 0 && nx < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[nx + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = nx + 1;
                    var var271: Int = var310 - 1;
                    (var269 >= 0 && var269 < lmap14.wid && var271 >= 0 && var271 < lmap14.hei ? lmap14.decoGrid[var269 + var271 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                if (var27) {
                    off.push(1);
                }
                var var386: Int = ny - 1;
                        var var27:Bool = if (onBW) {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool;
                var lmap2: LevelMap = this.lmap;
                if (nx >= 0 && nx < lmap2.wid && var386 >= 0 && var386 < lmap2.hei) {
                    rpColl = lmap2.collisions[nx + var386 * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    var22 = (nx >= 0 && nx < lmap3.wid && var386 >= 0 && var386 < lmap3.hei ? lmap3.decoGrid[nx + var386 * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap4: LevelMap = this.lmap;
                    var23 = (nx >= 0 && nx < lmap4.wid && var386 >= 0 && var386 < lmap4.hei ? lmap4.decoGrid[nx + var386 * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    var lmap5: LevelMap = this.lmap;
                    var24 = (nx >= 0 && nx < lmap5.wid && var386 >= 0 && var386 < lmap5.hei ? lmap5.decoGrid[nx + var386 * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap6: LevelMap = this.lmap;
                    var25 = (nx >= 0 && nx < lmap6.wid && var386 >= 0 && var386 < lmap6.hei ? lmap6.decoGrid[nx + var386 * lmap6.wid] : 0) & 2 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap7: LevelMap = this.lmap;
                    var26 = (nx >= 0 && nx < lmap7.wid && var386 >= 0 && var386 < lmap7.hei ? lmap7.decoGrid[nx + var386 * lmap7.wid] : 0) & 16 == 0;
                } else {
                    var26 = false;
                }
                var26 && !this.hasTunnelAt(nx, var386);
            } else {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool; var var27:Bool;
                var lmap8: LevelMap = this.lmap;
                if (nx >= 0 && nx < lmap8.wid && var386 >= 0 && var386 < lmap8.hei) {
                    rpColl = lmap8.collisions[nx + var386 * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (nx >= 0 && nx < lmap9.wid && var386 >= 0 && var386 < lmap9.hei ? lmap9.decoGrid[nx + var386 * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (nx >= 0 && nx < lmap10.wid && var386 >= 0 && var386 < lmap10.hei ? lmap10.decoGrid[nx + var386 * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                if (var23 && nx >= 0 && nx < this.lmap.wid && var386 >= 0 && var386 < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = nx - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && var386 >= 0 && var386 < lmap11.hei ? lmap11.decoGrid[var213 + var386 * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = nx + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && var386 >= 0 && var386 < lmap12.hei ? lmap12.decoGrid[var231 + var386 * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = var386 + 1;
                    var27 = (nx >= 0 && nx < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[nx + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = nx + 1;
                    var var271: Int = var386 - 1;
                    (var269 >= 0 && var269 < lmap14.wid && var271 >= 0 && var271 < lmap14.hei ? lmap14.decoGrid[var269 + var271 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                if (var27) {
                    off.push(-1);
                }
                var var22:Bool;
                if (off.length == 2) {
                    var rng3: Rand = this.rng;
                    var var437: Float = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var437;
                    var22 = ((Std.int(var437) & 1073741823) : Int) % 100 < probaDivergence;
                } else {
                    var22 = false;
                }
                if (var22) {
                    this.setPipes(last, 0, 1, onBW);
                    this.setPipes(last, 0, -1, onBW);
                } else {
                    if (off.length > 0) {
                        dir = this.rng.arraySplice((cast off : Array<Dynamic>));
                        this.setPipes(last, 0, dir, onBW);
                    }
                }
            } else {
                if (offY != 0) {
                    var var441: Int = nx + 1;
                        var var27:Bool = if (onBW) {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool;
                var lmap2: LevelMap = this.lmap;
                if (var441 >= 0 && var441 < lmap2.wid && ny >= 0 && ny < lmap2.hei) {
                    rpColl = lmap2.collisions[var441 + ny * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    var22 = (var441 >= 0 && var441 < lmap3.wid && ny >= 0 && ny < lmap3.hei ? lmap3.decoGrid[var441 + ny * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap4: LevelMap = this.lmap;
                    var23 = (var441 >= 0 && var441 < lmap4.wid && ny >= 0 && ny < lmap4.hei ? lmap4.decoGrid[var441 + ny * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    var lmap5: LevelMap = this.lmap;
                    var24 = (var441 >= 0 && var441 < lmap5.wid && ny >= 0 && ny < lmap5.hei ? lmap5.decoGrid[var441 + ny * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap6: LevelMap = this.lmap;
                    var25 = (var441 >= 0 && var441 < lmap6.wid && ny >= 0 && ny < lmap6.hei ? lmap6.decoGrid[var441 + ny * lmap6.wid] : 0) & 2 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap7: LevelMap = this.lmap;
                    var26 = (var441 >= 0 && var441 < lmap7.wid && ny >= 0 && ny < lmap7.hei ? lmap7.decoGrid[var441 + ny * lmap7.wid] : 0) & 16 == 0;
                } else {
                    var26 = false;
                }
                var26 && !this.hasTunnelAt(var441, ny);
            } else {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool; var var27:Bool;
                var lmap8: LevelMap = this.lmap;
                if (var441 >= 0 && var441 < lmap8.wid && ny >= 0 && ny < lmap8.hei) {
                    rpColl = lmap8.collisions[var441 + ny * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (var441 >= 0 && var441 < lmap9.wid && ny >= 0 && ny < lmap9.hei ? lmap9.decoGrid[var441 + ny * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (var441 >= 0 && var441 < lmap10.wid && ny >= 0 && ny < lmap10.hei ? lmap10.decoGrid[var441 + ny * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                if (var23 && var441 >= 0 && var441 < this.lmap.wid && ny >= 0 && ny < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = var441 - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && ny >= 0 && ny < lmap11.hei ? lmap11.decoGrid[var213 + ny * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = var441 + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && ny >= 0 && ny < lmap12.hei ? lmap12.decoGrid[var231 + ny * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = ny + 1;
                    var27 = (var441 >= 0 && var441 < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[var441 + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = var441 + 1;
                    var var271: Int = ny - 1;
                    (var269 >= 0 && var269 < lmap14.wid && var271 >= 0 && var271 < lmap14.hei ? lmap14.decoGrid[var269 + var271 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                if (var27) {
                        off.push(1);
                    }
                    var var522: Int = nx - 1;
                        var var27:Bool = if (onBW) {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool;
                var lmap2: LevelMap = this.lmap;
                if (var522 >= 0 && var522 < lmap2.wid && ny >= 0 && ny < lmap2.hei) {
                    rpColl = lmap2.collisions[var522 + ny * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    var22 = (var522 >= 0 && var522 < lmap3.wid && ny >= 0 && ny < lmap3.hei ? lmap3.decoGrid[var522 + ny * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap4: LevelMap = this.lmap;
                    var23 = (var522 >= 0 && var522 < lmap4.wid && ny >= 0 && ny < lmap4.hei ? lmap4.decoGrid[var522 + ny * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    var23 = false;
                }
                if (var23) {
                    var lmap5: LevelMap = this.lmap;
                    var24 = (var522 >= 0 && var522 < lmap5.wid && ny >= 0 && ny < lmap5.hei ? lmap5.decoGrid[var522 + ny * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap6: LevelMap = this.lmap;
                    var25 = (var522 >= 0 && var522 < lmap6.wid && ny >= 0 && ny < lmap6.hei ? lmap6.decoGrid[var522 + ny * lmap6.wid] : 0) & 2 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap7: LevelMap = this.lmap;
                    var26 = (var522 >= 0 && var522 < lmap7.wid && ny >= 0 && ny < lmap7.hei ? lmap7.decoGrid[var522 + ny * lmap7.wid] : 0) & 16 == 0;
                } else {
                    var26 = false;
                }
                var26 && !this.hasTunnelAt(var522, ny);
            } else {
                var var22:Bool;var var23:Bool;var var24:Bool;var var25:Bool;var var26:Bool; var var27:Bool;
                var lmap8: LevelMap = this.lmap;
                if (var522 >= 0 && var522 < lmap8.wid && ny >= 0 && ny < lmap8.hei) {
                    rpColl = lmap8.collisions[var522 + ny * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    var22 = (var522 >= 0 && var522 < lmap9.wid && ny >= 0 && ny < lmap9.hei ? lmap9.decoGrid[var522 + ny * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var lmap10: LevelMap = this.lmap;
                    var23 = (var522 >= 0 && var522 < lmap10.wid && ny >= 0 && ny < lmap10.hei ? lmap10.decoGrid[var522 + ny * lmap10.wid] : 0) & 2 == 0;
                } else {
                    var23 = false;
                }
                if (var23 && var522 >= 0 && var522 < this.lmap.wid && ny >= 0 && ny < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var var213: Int = var522 - 1;
                    var24 = (var213 >= 0 && var213 < lmap11.wid && ny >= 0 && ny < lmap11.hei ? lmap11.decoGrid[var213 + ny * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    var24 = false;
                }
                if (var24) {
                    var lmap12: LevelMap = this.lmap;
                    var var231: Int = var522 + 1;
                    var25 = (var231 >= 0 && var231 < lmap12.wid && ny >= 0 && ny < lmap12.hei ? lmap12.decoGrid[var231 + ny * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    var25 = false;
                }
                if (var25) {
                    var lmap13: LevelMap = this.lmap;
                    var var250: Int = ny + 1;
                    var27 = (var522 >= 0 && var522 < lmap13.wid && var250 >= 0 && var250 < lmap13.hei ? lmap13.decoGrid[var522 + var250 * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    var lmap14: LevelMap = this.lmap;
                    var var269: Int = var522 + 1;
                    var var271: Int = ny - 1;
                    (var269 >= 0 && var269 < lmap14.wid && var271 >= 0 && var271 < lmap14.hei ? lmap14.decoGrid[var269 + var271 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                if (var27) {
                        off.push(-1);
                    }
                var var22:Bool;
                    if (off.length == 2) {
                        var rng4: Rand = this.rng;
                        var var576: Float = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = var576;
                        var22 = ((Std.int(var576) & 1073741823) : Int) % 100 < probaDivergence;
                    } else {
                        var22 = false;
                    }
                    if (var22) {
                        this.setPipes(last, 1, 0, onBW);
                        this.setPipes(last, -1, 0, onBW);
                    } else {
                        if (off.length > 0) {
                            dir = this.rng.arraySplice((cast off : Array<Dynamic>));
                        this.setPipes(last, dir, 0, onBW);
                        }
                    }
                }
            }
        }
    }

    public function drawPipe(cx: Int, cy: Int, childs: Array<DynElem>): { var childs: Array<DynElem>; var cx: Int; var cy: Int; } {
        var pipe: { var childs: Array<DynElem>; var cx: Int; var cy: Int; } = { cx: cx, cy: cy, childs: childs };
        var lmap2: LevelMap = this.lmap;
        var var5: Int = cx + cy * lmap2.wid;
        var decoGrid2: Array<Int> = lmap2.decoGrid;
        var varrmw0: Int;
        varrmw0 = decoGrid2[var5];
        decoGrid2[var5] = varrmw0 | 262144;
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
        levelFx.waterDropOnViewport(var48 | Std.int(var25 * 255.0 + 0.499) & 16777215, cast((this.lmap.biome.waterLight == null ? Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25) : this.lmap.biome.waterLight), Int), this.old);
    }

    public function drawPipes(p: { var childs: Array<DynElem>; var cx: Int; var cy: Int; }, parent: { var childs: Array<DynElem>; var cx: Int; var cy: Int; }, onBW: Bool = true, breakRecursion: Bool = false): Void {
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
        for (c in (cast p.childs : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>)) {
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
            var var32: StaticGeometryGroup = (onBW ? this.groupBackWallProps : this.groupFrontWallProps);
            super.addTile(var32, id, p.cx, p.cy, 0.5, 0.5, 0.5, 0.5, null, null, null, null, null, null);
        }
        if (!breakRecursion) {
            var pipes: Array<Dynamic> = ([{ parent: null, child: p }] : Array<Dynamic>);
            var i: Int = 0;
            while (true) {
                var pipe: { var childs: Array<DynElem>; var cx: Int; var cy: Int; } = pipes[i].child;
                var j: Int = 0;
                while (j < pipe.childs.length) {
                    var next = { parent: pipe, child: (cast pipe.childs : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>)[j] };
                    pipes.push(next);
                    j++;
                }
                i++;
                if (i >= pipes.length) {
                    break;
                }
            }
            for (info in pipes) {
                this.drawPipes(info.child, info.parent, onBW, true);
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
                    var spotK2: Int = 5;
                    if (var16 != null && (spotK2 > 31 ? var16.high : var16.low) & 1 << spotK2 != 0) { var15 = true; } else { var15 = false; }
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
