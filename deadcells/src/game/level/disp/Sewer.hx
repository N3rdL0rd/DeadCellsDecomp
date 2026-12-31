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
import libs.heaps.slib.SpriteLib;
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
            var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            nativeArray[0] = cast { inner: 13466880, outer: (5515264 : Null<Int>), animationTextureMask: hxd.Res.rgbCloud.toTexture() };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
            this.groupMainProps.addShader(new GlowKey(colorsData));
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        this.arDPforParalax = ([] : Array<{ var cx: Int; var cy: Int; var dp: DecoPlatform; var hei: Int; var wid: Int; }>);
        for (listDecoPlatform in this.lmap.listDecoPlatforms(5, 512, 2279426)) {
            if (this.lmap.getRoomAt(listDecoPlatform.cx, listDecoPlatform.cy) == r && this.lmap.getRoomAt(listDecoPlatform.cx, listDecoPlatform.cy) == this.lmap.getRoomAt(listDecoPlatform.cx + listDecoPlatform.wid - 1, listDecoPlatform.cy) && this.lmap.getRoomAt(listDecoPlatform.cx, listDecoPlatform.cy) == this.lmap.getRoomAt(listDecoPlatform.cx, listDecoPlatform.cy - 5)) {
                var n: Int;
                n = listDecoPlatform.cx - r.x + (listDecoPlatform.wid >> 1) - 2;
                var dy: Int;
                dy = listDecoPlatform.cy - r.y;
                var flag: Bool;
                flag = true;
                for (i2 in 0...5) {
                    for (i3 in 0...5) {
                        var lmap: LevelMap;
                        lmap = this.lmap;
                        var n3: Int;
                        n3 = r.x + n + i2;
                        var n4: Int;
                        n4 = r.y + dy - i3;
                        var decoGrid: Int = (n3 >= 0 && n3 < lmap.wid && n4 >= 0 && n4 < lmap.hei ? lmap.decoGrid[n3 + n4 * lmap.wid] : 0);
                        if (decoGrid & 2 == 0 && this.lmap.toCeilY(n + r.x + i2, listDecoPlatform.cy, null) + 1 >= 5) {
                            continue;
                        }
                        flag = false;
                    }
                }
                if (flag) {
                    this.arDPforParalax.push({ cx: n, cy: dy, wid: 5, hei: 5, dp: listDecoPlatform });
                }
            }
        }
        var i: Int = 0;
        var arDPforParalaxLength: Int = this.arDPforParalax.length;
        while (i < arDPforParalaxLength) {
            i++;
            var rng: Rand = this.rng;
            var seed: Float = rng.seed;
            var seed3: Float;
            seed3 = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed3;
            if (((Std.int(seed3) & 1073741823) : Int) % 100 < this.PROBA_ALCO_PARAL) {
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
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            var sign: Int = ((Std.int(seed) & 1073741823) : Int) % 2 * 2 - 1;
            var flag: Bool;
            if (sign == -1) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var n: Int;
                n = r.x + cx - 1;
                var n2: Int;
                n2 = r.y + cy - 3;
                var decoGrid3: Int = (n >= 0 && n < lmap2.wid && n2 >= 0 && n2 < lmap2.hei ? lmap2.decoGrid[n + n2 * lmap2.wid] : 0);
                flag = decoGrid3 & 262144 == 0;
            } else {
                flag = false;
            }
            if (flag) {
                super.addTorch((cx - 0.5) * 24.0, (cy - 3) * 24, null);
            } else {
                var flag2: Bool;
                if (sign == 1) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var n3: Int;
                    n3 = r.x + cx + 5;
                    var n4: Int;
                    n4 = r.y + cy - 3;
                    var decoGrid4: Int = (n3 >= 0 && n3 < lmap4.wid && n4 >= 0 && n4 < lmap4.hei ? lmap4.decoGrid[n3 + n4 * lmap4.wid] : 0);
                    flag2 = decoGrid4 & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    super.addTorch((cx + 5.5) * 24.0, (cy - 3) * 24, null);
                }
            }
        } else {
            if (dp.wid >= 7) {
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var n5: Int;
                n5 = r.x + cx - 1;
                var n6: Int;
                n6 = r.y + cy - 3;
                var decoGrid5: Int = (n5 >= 0 && n5 < lmap5.wid && n6 >= 0 && n6 < lmap5.hei ? lmap5.decoGrid[n5 + n6 * lmap5.wid] : 0);
                if (decoGrid5 & 262144 == 0) {
                    super.addTorch((cx - 0.5) * 24.0, (cy - 3) * 24, null);
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var n7: Int;
                n7 = r.x + cx + 5;
                var n8: Int;
                n8 = r.y + cy - 3;
                var decoGrid6: Int = (n7 >= 0 && n7 < lmap3.wid && n8 >= 0 && n8 < lmap3.hei ? lmap3.decoGrid[n7 + n8 * lmap3.wid] : 0);
                if (decoGrid6 & 262144 == 0) {
                    super.addTorch((cx + 5.5) * 24.0, (cy - 3) * 24, null);
                }
            }
        }
        this.groupBackWallProps.add(cx * 24, cy * 24, this.level.slib.getTileRandom("alcove", cast 0, cast 1, this.rng.random, null));
        var lmap6: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var diff: Int = cy - hei;
        for (i in 0...hei) {
            for (i2 in 0...wid) {
                var idx: Int;
                idx = cx + i2 + (diff + i) * lmap6.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap6.decoGrid;
                var n11: Int;
                n11 = 1 << Type.enumIndex(wallUsed);
                var decoGrid7: Int;
                decoGrid7 = decoGrid[idx];
                decoGrid[idx] = decoGrid7 | n11;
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
        var noDeco: DecoFlag = DecoFlag.NoDeco;
        var n: Int = cx + r.x;
        var nextDiff: Int = dp.cy - hei + 1;
        for (i2 in 0...hei) {
            for (i3 in 0...wid) {
                var idx: Int;
                idx = n + i3 + (nextDiff + i2) * lmap2.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap2.decoGrid;
                var n4: Int;
                n4 = 1 << Type.enumIndex(noDeco);
                var varrmw: Int;
                varrmw = decoGrid[idx];
                decoGrid[idx] = varrmw | n4;
            }
        }
        if (dp.wid == 6) {
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            var sign: Int = ((Std.int(seed) & 1073741823) : Int) % 2 * 2 - 1;
            var flag: Bool;
            if (sign == -1) {
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var n5: Int;
                n5 = r.x + cx - 1;
                var n6: Int;
                n6 = r.y + cy - 3;
                var decoGrid3: Int = (n5 >= 0 && n5 < lmap4.wid && n6 >= 0 && n6 < lmap4.hei ? lmap4.decoGrid[n5 + n6 * lmap4.wid] : 0);
                flag = decoGrid3 & 262144 == 0;
            } else {
                flag = false;
            }
            if (flag) {
                super.addTorch((cx + r.x - 0.5) * 24.0, (cy + r.y - 2) * 24, null);
            } else {
                var flag2: Bool;
                if (sign == 1) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var n7: Int;
                    n7 = r.x + cx + 5;
                    var n8: Int;
                    n8 = r.y + cy - 3;
                    var decoGrid4: Int = (n7 >= 0 && n7 < lmap5.wid && n8 >= 0 && n8 < lmap5.hei ? lmap5.decoGrid[n7 + n8 * lmap5.wid] : 0);
                    flag2 = decoGrid4 & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    super.addTorch((cx + r.x + 5.5) * 24.0, (cy + r.y - 2) * 24, null);
                }
            }
        } else {
            if (dp.wid >= 7) {
                var lmap6: LevelMap;
                lmap6 = this.lmap;
                var n9: Int;
                n9 = r.x + cx - 1;
                var n10: Int;
                n10 = r.y + cy - 3;
                var decoGrid5: Int = (n9 >= 0 && n9 < lmap6.wid && n10 >= 0 && n10 < lmap6.hei ? lmap6.decoGrid[n9 + n10 * lmap6.wid] : 0);
                if (decoGrid5 & 262144 == 0) {
                    super.addTorch((cx + r.x - 0.5) * 24.0, (cy + r.y - 2) * 24, null);
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var n11: Int;
                n11 = r.x + cx + 5;
                var n12: Int;
                n12 = r.y + cy - 3;
                var decoGrid6: Int = (n11 >= 0 && n11 < lmap3.wid && n12 >= 0 && n12 < lmap3.hei ? lmap3.decoGrid[n11 + n12 * lmap3.wid] : 0);
                if (decoGrid6 & 262144 == 0) {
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
            var toTile2: h2d.Tile = hxd.Res.scroller.sewersOld.archeSmallBg_0.toTile();
            var archeSmallFg: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile2, fg: hxd.Res.scroller.sewersOld.archeSmallFg_0.toTile(), greenGlow: true };
            var toTile3: h2d.Tile = hxd.Res.scroller.sewersOld.archeSmallBg_1.toTile();
            var archeSmallFg2: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile3, fg: hxd.Res.scroller.sewersOld.archeSmallFg_1.toTile(), greenGlow: false };
            var toTile4: h2d.Tile = hxd.Res.scroller.sewersOld.archeSmallBg_2.toTile();
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            var nativeArray: hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }> = new hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }>(3);
            nativeArray[0] = archeSmallFg;
            nativeArray[1] = archeSmallFg2;
            nativeArray[2] = cast { bg: toTile4, fg: (cast loader.loadCache("scroller/sewersOld/archeSmallFg_2.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: false };
            ar = cast hl.types.ArrayObj.alloc(nativeArray);
        } else {
            var toTile5: h2d.Tile = hxd.Res.scroller.sewers.archeSmallBg_0.toTile();
            var archeSmallFg3: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile5, fg: hxd.Res.scroller.sewers.archeSmallFg_0.toTile(), greenGlow: true };
            var toTile6: h2d.Tile = hxd.Res.scroller.sewers.archeSmallBg_1.toTile();
            var archeSmallFg4: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = { bg: toTile6, fg: hxd.Res.scroller.sewers.archeSmallFg_1.toTile(), greenGlow: false };
            var toTile7: h2d.Tile = hxd.Res.scroller.sewers.archeSmallBg_2.toTile();
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            var nativeArray2: hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }> = new hl.NativeArray<{ var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; }>(3);
            nativeArray2[0] = archeSmallFg3;
            nativeArray2[1] = archeSmallFg4;
            nativeArray2[2] = cast { bg: toTile7, fg: (cast loader2.loadCache("scroller/sewers/archeSmallFg_2.png", hxd.res.Image) : hxd.res.Image).toTile(), greenGlow: false };
            ar = cast hl.types.ArrayObj.alloc(nativeArray2);
        }
        var bg: { var bg: h2d.Tile; var fg: h2d.Tile; var greenGlow: Bool; } = this.rng.arrayPick(cast ar);
        super.addBgScroller(xmin, xmax, ymin, ymax + 1, bg.bg, 0.9, cast 1, (null : Null<Float>), null);
        super.addBgScroller(xmin, xmax, ymin, ymax + 1, bg.fg, 0.95, cast 1, (null : Null<Float>), null);
        var fo0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, hxd.Res.scroller.sewers.fog.toTile(), 0.98, cast 1, (null : Null<Float>), null);
        fo0.blendMode = h2d.BlendMode.Add;
        fo0.alpha = 0.25;
        if (!this.old) {
            if (bg.greenGlow) {
                var assetsFx: SpriteLib;
                assetsFx = Assets.fx;
                var sbAddProps2: HSpriteBatch;
                sbAddProps2 = this.sbAddProps;
                var n: Null<Int>;
                n = 0;
                var centerFactorX: Null<Float>;
                centerFactorX = 0.5;
                var centerFactorY: Null<Float>;
                centerFactorY = 0.5;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n == null) {
                    n = 0;
                }
                if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
                    sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
                }
                var gg: HSpriteBE;
                gg = new HSpriteBE(sbAddProps2, assetsFx, "fxGlowGreen", n);
                var ggPivot: SpritePivot;
                ggPivot = gg.pivot;
                ggPivot.centerFactorX = cast(centerFactorX, Float);
                ggPivot.centerFactorY = cast(centerFactorY, Float);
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
                var n2: Null<Int>;
                n2 = 0;
                var centerFactorX2: Null<Float>;
                centerFactorX2 = 0.5;
                var centerFactorY2: Null<Float>;
                centerFactorY2 = 0.5;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX2 == null) {
                    centerFactorX2 = 0.0;
                }
                if (n2 == null) {
                    n2 = 0;
                }
                if (sbAddProps3.tile.isDisposed() && assetsFx2.pages.length == 1) {
                    sbAddProps3.tile.setTexture(assetsFx2.pages[0].innerTex);
                }
                var gg: HSpriteBE;
                gg = new HSpriteBE(sbAddProps3, assetsFx2, "fxGlowRed", n2);
                var pivot: SpritePivot;
                pivot = gg.pivot;
                pivot.centerFactorX = cast(centerFactorX2, Float);
                pivot.centerFactorY = cast(centerFactorY2, Float);
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                gg.updateTile();
                gg.scaleX = 1.5;
                gg.scaleY = 1.5;
                gg.a = 0.1;
                gg.x = (xmin + (xmax - xmin + 1) * 0.5) * 24.0;
                gg.y = (ymin + (ymax - ymin + 1) * 0.5) * 24.0;
                super.addDecoLight(gg.x, gg.y, "SewersAlcove_Red");
            }
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var i: Int = 0;
        while (i < this.lmap.wid - 5) {
            new WaterFall(this, i, 0, this.lmap.hei, Const.DP_FOREGROUND_FX, null, null);
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            var dx: Int = 20 + ((Std.int(seed) & 1073741823) : Int) % 31;
            if (this.old) {
                dx = dx >> 1;
            }
            i += dx;
        }
    }

    public override function renderFloorStamps(): Void {
        var decoGrid: Int;
        var flag: Bool;
        var wid: Int;
        var t: { var end: Int; var start: Int; var wid: Int; var y: Int; };
        var decoGrid6: Int;
        var decoGrid7: Int;
        var decoGrid8: Int;
        var decoGrid9: Int;
        for (l in this.lmap.listDecoPlatforms(0, 512, 182274)) {
            var xStart: Int = -1;
            var xEnd: Int = -1;
            if (l.wid < 6) {
                continue;
            }
            for (i in 0...l.wid) {
                if (this.lmap.toCeilY(l.cx + i, l.cy + 1, null) == 3) {
                    var lmap4: LevelMap = this.lmap;
                    var n: Int = l.cx + i;
                    var n2: Int = l.cy - 3;
                    if (n >= 0 && n < lmap4.wid && n2 >= 0 && n2 < lmap4.hei) {
                        decoGrid = lmap4.decoGrid[n + n2 * lmap4.wid];
                    } else {
                        decoGrid = 0;
                    }
                    flag = decoGrid & 128 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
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
                        decoGrid6 = lmap5.decoGrid[i + j * lmap5.wid];
                    } else {
                        decoGrid6 = 0;
                    }
                    if (decoGrid6 & 4194304 != 0) {
                        var lmap2: LevelMap = this.lmap;
                        var cellIdx: Int = i + (j - 1) * lmap2.wid;
                        var decoGrid2: Array<Int> = lmap2.decoGrid;
                        decoGrid2[cellIdx] = (decoGrid2[cellIdx] : Int) | 33554432;
                    }
                    var lmap6: LevelMap = this.lmap;
                    if (i >= 0 && i < lmap6.wid && j >= 0 && j < lmap6.hei) {
                        decoGrid7 = lmap6.decoGrid[i + j * lmap6.wid];
                    } else {
                        decoGrid7 = 0;
                    }
                    if (decoGrid7 & 512 != 0) {
                        var lmap3: LevelMap = this.lmap;
                        var cellIdx: Int = i + (j + 1) * lmap3.wid;
                        var decoGrid3: Array<Int> = lmap3.decoGrid;
                        decoGrid3[cellIdx] = (decoGrid3[cellIdx] : Int) | 16777216;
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
                        decoGrid8 = lmap7.decoGrid[i + j * lmap7.wid];
                    } else {
                        decoGrid8 = 0;
                    }
                    if (decoGrid8 & 4194304 != 0) {
                        var lmap8: LevelMap = this.lmap;
                        var cellIdx: Int = i + (j - 1) * lmap8.wid;
                        var decoGrid4: Array<Int> = lmap8.decoGrid;
                        decoGrid4[cellIdx] = (decoGrid4[cellIdx] : Int) & -33554433;
                    }
                    var lmap9: LevelMap = this.lmap;
                    if (i >= 0 && i < lmap9.wid && j >= 0 && j < lmap9.hei) {
                        decoGrid9 = lmap9.decoGrid[i + j * lmap9.wid];
                    } else {
                        decoGrid9 = 0;
                    }
                    if (decoGrid9 & 512 != 0) {
                        var lmap10: LevelMap = this.lmap;
                        var cellIdx: Int = i + (j + 1) * lmap10.wid;
                        var decoGrid5: Array<Int> = lmap10.decoGrid;
                        decoGrid5[cellIdx] = (decoGrid5[cellIdx] : Int) & -16777217;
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
        var lmap: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var y0: Int = cy - 2;
        var rows: Int = 2;
        for (i2 in 0...rows) {
            for (i3 in 0...widGF) {
                var idx: Int = cx + i3 + (y0 + i2) * lmap.wid;
                var decoGrid: Array<Int> = lmap.decoGrid;
                var n2: Int = 1 << Type.enumIndex(wallUsed);
                var merged: Int = decoGrid[idx] | n2;
                decoGrid[idx] = merged;
            }
        }
    }

    public function addPipeFall(z: DecoZone): Void {
        var lmap: LevelMap;
        var wid: Int;
        var cellIdx: Int;
        var flag: Bool;
        var fastSpot: SpotFlags;
        var n2: Int;
        var rng: Rand = this.rng;
        var n3: Int = z.xmin + 2;
        var n4: Int = z.xmax - 2;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var cx: Int = n3 + ((Std.int(seed) & 1073741823) : Int) % ((n4 - n3 + 1) : Int);
        var heiAvailable: Int = 0;
        var zYmax: Int = z.ymax;
        for (y in z.ymin...zYmax) {
            lmap = this.lmap;
            wid = lmap.wid;
            cellIdx = cx + y * lmap.wid;
            if (cellIdx >= lmap.fastSpots.length) {
                flag = false;
            } else {
                fastSpot = lmap.fastSpots[cellIdx];
                var spotK: Int = 5;
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
            }
            if (flag) {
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
                    var flag: Bool;
                    if (x >= 0 && x < lmap7.wid && y >= 0 && y < lmap7.hei) {
                        flag = lmap7.collisions[x + y * lmap7.wid] & 225 == 1;
                    } else {
                        flag = true;
                    }
                    if (flag) {
                        numPipes++;
                    }
                }
            }
            numPipes = Std.int(numPipes / 100);
            for (i in 0...numPipes) {
                var rng2: Rand = this.rng;
                var rX: Int = r.x;
                var n: Int = r.x + r.wid;
                var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed;
                var cx: Int = rX + ((Std.int(seed) & 1073741823) : Int) % ((n - rX + 1) : Int);
                var rng3: Rand = this.rng;
                var rY: Int = r.y;
                var n2: Int = r.y + r.hei;
                var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = seed2;
                var cy: Int = rY + ((Std.int(seed2) & 1073741823) : Int) % ((n2 - rY + 1) : Int);
                var nTry: Int = 0;
                while (true) {
                var flag2:Bool;
                var lmap8: LevelMap = this.lmap;
                var flag3: Bool;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    flag3 = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                } else {
                    flag3 = true;
                }
                var flag4:Bool;
                if (flag3) {
                    var lmap9: LevelMap = this.lmap;
                    flag4 = (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[cx + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag4 = false;
                }
                var flag5:Bool;
                if (flag4) {
                    var lmap10: LevelMap = this.lmap;
                    flag5 = (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[cx + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                var flag6:Bool;
                if (flag5 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var leftCx: Int = cx - 1;
                    flag6 = (leftCx >= 0 && leftCx < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[leftCx + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag6 = false;
                }
                var flag7:Bool;
                if (flag6) {
                    var lmap12: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    flag7 = (rightCx >= 0 && rightCx < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[rightCx + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag7 = false;
                }
                var flag8:Bool;
                if (flag7) {
                    var lmap13: LevelMap = this.lmap;
                    var belowCy: Int = cy + 1;
                    flag8 = (cx >= 0 && cx < lmap13.wid && belowCy >= 0 && belowCy < lmap13.hei ? lmap13.decoGrid[cx + belowCy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var lmap14: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    var aboveCy: Int = cy - 1;
                    flag2 = (rightCx >= 0 && rightCx < lmap14.wid && aboveCy >= 0 && aboveCy < lmap14.hei ? lmap14.decoGrid[rightCx + aboveCy * lmap14.wid] : 0) & 512 == 0;
                } else {
                    flag2 = false;
                }
                    if (flag2 || nTry >= 5) {
                        break;
                    }
                    var rng4: Rand = this.rng;
                    var rX2: Int = r.x;
                    var n6: Int = r.x + r.wid;
                    var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = seed3;
                    cx = rX2 + ((Std.int(seed3) & 1073741823) : Int) % ((n6 - rX2 + 1) : Int);
                    var rng5: Rand = this.rng;
                    var rY2: Int = r.y;
                    var rpYMax = r.y + r.hei;
                    var seed4: Float = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = seed4;
                    cy = rY2 + ((Std.int(seed4) & 1073741823) : Int) % ((rpYMax - rY2 + 1) : Int);
                    nTry++;
                }
                var flag9:Bool;
                var lmap8: LevelMap = this.lmap;
                var flag3: Bool;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    flag3 = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                } else {
                    flag3 = true;
                }
                var flag4:Bool;
                if (flag3) {
                    var lmap9: LevelMap = this.lmap;
                    flag4 = (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[cx + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag4 = false;
                }
                var flag5:Bool;
                if (flag4) {
                    var lmap10: LevelMap = this.lmap;
                    flag5 = (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[cx + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                var flag6:Bool;
                if (flag5 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var leftCx: Int = cx - 1;
                    flag6 = (leftCx >= 0 && leftCx < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[leftCx + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag6 = false;
                }
                var flag7:Bool;
                if (flag6) {
                    var lmap12: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    flag7 = (rightCx >= 0 && rightCx < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[rightCx + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag7 = false;
                }
                var flag8:Bool;
                if (flag7) {
                    var lmap13: LevelMap = this.lmap;
                    var belowCy: Int = cy + 1;
                    flag8 = (cx >= 0 && cx < lmap13.wid && belowCy >= 0 && belowCy < lmap13.hei ? lmap13.decoGrid[cx + belowCy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var lmap14: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    var aboveCy: Int = cy - 1;
                    flag9 = (rightCx >= 0 && rightCx < lmap14.wid && aboveCy >= 0 && aboveCy < lmap14.hei ? lmap14.decoGrid[rightCx + aboveCy * lmap14.wid] : 0) & 512 == 0;
                } else {
                    flag9 = false;
                }
                if (!flag9) {
                    continue;
                }
                this.arPipes = ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>);
                var origin: { var childs: Array<DynElem>; var cx: Int; var cy: Int; };
                origin = this.drawPipe(cx, cy, (cast ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>) : Array<DynElem>));
                var off: Array<{ var x: Int; var y: Int; }>;
                off = ([] : Array<{ var x: Int; var y: Int; }>);
                var belowCy: Int = cy + 1;
                var rpOkD:Bool;
                var lmap8: LevelMap = this.lmap;
                var flag3: Bool;
                if (cx >= 0 && cx < lmap8.wid && belowCy >= 0 && belowCy < lmap8.hei) {
                    flag3 = lmap8.collisions[cx + belowCy * lmap8.wid] & 225 == 1;
                } else {
                    flag3 = true;
                }
                var flag4:Bool;
                if (flag3) {
                    var lmap9: LevelMap = this.lmap;
                    flag4 = (cx >= 0 && cx < lmap9.wid && belowCy >= 0 && belowCy < lmap9.hei ? lmap9.decoGrid[cx + belowCy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag4 = false;
                }
                var flag5:Bool;
                if (flag4) {
                    var lmap10: LevelMap = this.lmap;
                    flag5 = (cx >= 0 && cx < lmap10.wid && belowCy >= 0 && belowCy < lmap10.hei ? lmap10.decoGrid[cx + belowCy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                var flag6:Bool;
                if (flag5 && cx >= 0 && cx < this.lmap.wid && belowCy >= 0 && belowCy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var leftCx: Int = cx - 1;
                    flag6 = (leftCx >= 0 && leftCx < lmap11.wid && belowCy >= 0 && belowCy < lmap11.hei ? lmap11.decoGrid[leftCx + belowCy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag6 = false;
                }
                var flag7:Bool;
                if (flag6) {
                    var lmap12: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    flag7 = (rightCx >= 0 && rightCx < lmap12.wid && belowCy >= 0 && belowCy < lmap12.hei ? lmap12.decoGrid[rightCx + belowCy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag7 = false;
                }
                var flag8:Bool;
                if (flag7) {
                    var lmap13: LevelMap = this.lmap;
                    var belowBelowCy: Int = belowCy + 1;
                    flag8 = (cx >= 0 && cx < lmap13.wid && belowBelowCy >= 0 && belowBelowCy < lmap13.hei ? lmap13.decoGrid[cx + belowBelowCy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var lmap14: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    var rpOkD1: Int = belowCy - 1;
                    rpOkD = (rightCx >= 0 && rightCx < lmap14.wid && rpOkD1 >= 0 && rpOkD1 < lmap14.hei ? lmap14.decoGrid[rightCx + rpOkD1 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    rpOkD = false;
                }
                if (rpOkD) {
                    off.push({ x: 0, y: 1 });
                }
                var aboveCy: Int = cy - 1;
                var rpOkU:Bool;
                var lmap8: LevelMap = this.lmap;
                var flag3: Bool;
                if (cx >= 0 && cx < lmap8.wid && aboveCy >= 0 && aboveCy < lmap8.hei) {
                    flag3 = lmap8.collisions[cx + aboveCy * lmap8.wid] & 225 == 1;
                } else {
                    flag3 = true;
                }
                var flag4:Bool;
                if (flag3) {
                    var lmap9: LevelMap = this.lmap;
                    flag4 = (cx >= 0 && cx < lmap9.wid && aboveCy >= 0 && aboveCy < lmap9.hei ? lmap9.decoGrid[cx + aboveCy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag4 = false;
                }
                var flag5:Bool;
                if (flag4) {
                    var lmap10: LevelMap = this.lmap;
                    flag5 = (cx >= 0 && cx < lmap10.wid && aboveCy >= 0 && aboveCy < lmap10.hei ? lmap10.decoGrid[cx + aboveCy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                var flag6:Bool;
                if (flag5 && cx >= 0 && cx < this.lmap.wid && aboveCy >= 0 && aboveCy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var leftCx: Int = cx - 1;
                    flag6 = (leftCx >= 0 && leftCx < lmap11.wid && aboveCy >= 0 && aboveCy < lmap11.hei ? lmap11.decoGrid[leftCx + aboveCy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag6 = false;
                }
                var flag7:Bool;
                if (flag6) {
                    var lmap12: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    flag7 = (rightCx >= 0 && rightCx < lmap12.wid && aboveCy >= 0 && aboveCy < lmap12.hei ? lmap12.decoGrid[rightCx + aboveCy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag7 = false;
                }
                var flag8:Bool;
                if (flag7) {
                    var lmap13: LevelMap = this.lmap;
                    var belowAboveCy: Int = aboveCy + 1;
                    flag8 = (cx >= 0 && cx < lmap13.wid && belowAboveCy >= 0 && belowAboveCy < lmap13.hei ? lmap13.decoGrid[cx + belowAboveCy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var lmap14: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    var rpOkU1: Int = aboveCy - 1;
                    rpOkU = (rightCx >= 0 && rightCx < lmap14.wid && rpOkU1 >= 0 && rpOkU1 < lmap14.hei ? lmap14.decoGrid[rightCx + rpOkU1 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    rpOkU = false;
                }
                if (rpOkU) {
                    off.push({ x: 0, y: -1 });
                }
                var rightCx: Int = cx + 1;
                var rpOkR:Bool;
                var lmap8: LevelMap = this.lmap;
                var flag3: Bool;
                if (rightCx >= 0 && rightCx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    flag3 = lmap8.collisions[rightCx + cy * lmap8.wid] & 225 == 1;
                } else {
                    flag3 = true;
                }
                var flag4:Bool;
                if (flag3) {
                    var lmap9: LevelMap = this.lmap;
                    flag4 = (rightCx >= 0 && rightCx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[rightCx + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag4 = false;
                }
                var flag5:Bool;
                if (flag4) {
                    var lmap10: LevelMap = this.lmap;
                    flag5 = (rightCx >= 0 && rightCx < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[rightCx + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                var flag6:Bool;
                if (flag5 && rightCx >= 0 && rightCx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var leftRightCx: Int = rightCx - 1;
                    flag6 = (leftRightCx >= 0 && leftRightCx < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[leftRightCx + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag6 = false;
                }
                var flag7:Bool;
                if (flag6) {
                    var lmap12: LevelMap = this.lmap;
                    var rightRightCx: Int = rightCx + 1;
                    flag7 = (rightRightCx >= 0 && rightRightCx < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[rightRightCx + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag7 = false;
                }
                var flag8:Bool;
                if (flag7) {
                    var lmap13: LevelMap = this.lmap;
                    var belowCy: Int = cy + 1;
                    flag8 = (rightCx >= 0 && rightCx < lmap13.wid && belowCy >= 0 && belowCy < lmap13.hei ? lmap13.decoGrid[rightCx + belowCy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var lmap14: LevelMap = this.lmap;
                    var rightRightCx: Int = rightCx + 1;
                    var rpOkR1: Int = cy - 1;
                    rpOkR = (rightRightCx >= 0 && rightRightCx < lmap14.wid && rpOkR1 >= 0 && rpOkR1 < lmap14.hei ? lmap14.decoGrid[rightRightCx + rpOkR1 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    rpOkR = false;
                }
                if (rpOkR) {
                    off.push({ x: 1, y: 0 });
                }
                var leftCx: Int = cx - 1;
                var rpOkL:Bool;
                var lmap8: LevelMap = this.lmap;
                var flag3: Bool;
                if (leftCx >= 0 && leftCx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    flag3 = lmap8.collisions[leftCx + cy * lmap8.wid] & 225 == 1;
                } else {
                    flag3 = true;
                }
                var flag4:Bool;
                if (flag3) {
                    var lmap9: LevelMap = this.lmap;
                    flag4 = (leftCx >= 0 && leftCx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[leftCx + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag4 = false;
                }
                var flag5:Bool;
                if (flag4) {
                    var lmap10: LevelMap = this.lmap;
                    flag5 = (leftCx >= 0 && leftCx < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[leftCx + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                var flag6:Bool;
                if (flag5 && leftCx >= 0 && leftCx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var leftLeftCx: Int = leftCx - 1;
                    flag6 = (leftLeftCx >= 0 && leftLeftCx < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[leftLeftCx + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag6 = false;
                }
                var flag7:Bool;
                if (flag6) {
                    var lmap12: LevelMap = this.lmap;
                    var rightLeftCx: Int = leftCx + 1;
                    flag7 = (rightLeftCx >= 0 && rightLeftCx < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[rightLeftCx + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag7 = false;
                }
                var flag8:Bool;
                if (flag7) {
                    var lmap13: LevelMap = this.lmap;
                    var belowCy: Int = cy + 1;
                    flag8 = (leftCx >= 0 && leftCx < lmap13.wid && belowCy >= 0 && belowCy < lmap13.hei ? lmap13.decoGrid[leftCx + belowCy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var lmap14: LevelMap = this.lmap;
                    var rightLeftCx: Int = leftCx + 1;
                    var rpOkL1: Int = cy - 1;
                    rpOkL = (rightLeftCx >= 0 && rightLeftCx < lmap14.wid && rpOkL1 >= 0 && rpOkL1 < lmap14.hei ? lmap14.decoGrid[rightLeftCx + rpOkL1 * lmap14.wid] : 0) & 512 == 0;
                } else {
                    rpOkL = false;
                }
                if (rpOkL) {
                    off.push({x:-1, y:0});
                }
                if (off.length > 0) {
                    var offset: { var x: Int; var y: Int; };
                    offset = this.rng.arrayPick(cast off);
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
                    var flag: Bool;
                    if (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei) {
                        flag = lmap3.collisions[x + y * lmap3.wid] & 225 == 1;
                    } else {
                        flag = true;
                    }
                    if (!flag) {
                        numPipes++;
                    }
                }
            }
                numPipes = Std.int(numPipes / 100);
                for (i in 0...numPipes) {
                var rng2: Rand = this.rng;
                var rX: Int = r.x;
                var n: Int = r.x + r.wid;
                var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed;
                var cx: Int = rX + ((Std.int(seed) & 1073741823) : Int) % ((n - rX + 1) : Int);
                var rng3: Rand = this.rng;
                var rY: Int = r.y;
                var n2: Int = r.y + r.hei;
                var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = seed2;
                var cy: Int = rY + ((Std.int(seed2) & 1073741823) : Int) % ((n2 - rY + 1) : Int);
                var nTry: Int = 0;
                while (true) {
                    var lmap4: LevelMap = this.lmap;
                    var flag2: Bool;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        flag2 = lmap4.collisions[cx + cy * lmap4.wid] & 225 == 1;
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (!flag2) {
                        var lmap2: LevelMap = this.lmap;
                        flag3 = ((cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0) & 262144 == 0;
                    } else {
                        flag3 = false;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var lmap5: LevelMap = this.lmap;
                        flag4 = ((cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0) & 16384 == 0;
                    } else {
                        flag4 = false;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var lmap6: LevelMap = this.lmap;
                        flag5 = ((cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) ? lmap6.decoGrid[cx + cy * lmap6.wid] : 0) & 32768 == 0;
                    } else {
                        flag5 = false;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var lmap7: LevelMap = this.lmap;
                        flag6 = ((cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) ? lmap7.decoGrid[cx + cy * lmap7.wid] : 0) & 2 == 0;
                    } else {
                        flag6 = false;
                    }
                    var flag7: Bool;
                    if (flag6) {
                        var lmap8: LevelMap = this.lmap;
                        flag7 = ((cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) ? lmap8.decoGrid[cx + cy * lmap8.wid] : 0) & 16 == 0;
                    } else {
                        flag7 = false;
                    }
                    var flag8: Bool = flag7 && !this.hasTunnelAt(cx, cy);
                    if (flag8 || nTry >= 5) {
                        break;
                    }
                    var rng4: Rand = this.rng;
                    var rX2: Int = r.x;
                    var n3: Int = r.x + r.wid;
                    var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = seed3;
                    cx = rX2 + ((Std.int(seed3) & 1073741823) : Int) % ((n3 - rX2 + 1) : Int);
                    var rng5: Rand = this.rng;
                    var rY2: Int = r.y;
                    var rpEnd = r.y + r.hei;
                    var seed4: Float = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = seed4;
                    cy = rY2 + ((Std.int(seed4) & 1073741823) : Int) % ((rpEnd - rY2 + 1) : Int);
                    nTry++;
                }
                var lmap9: LevelMap = this.lmap;
                var flag9: Bool;
                if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                    flag9 = lmap9.collisions[cx + cy * lmap9.wid] & 225 == 1;
                } else {
                    flag9 = true;
                }
                var flag10: Bool;
                if (!flag9) {
                    var lmap10: LevelMap = this.lmap;
                    flag10 = ((cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei) ? lmap10.decoGrid[cx + cy * lmap10.wid] : 0) & 262144 == 0;
                } else {
                    flag10 = false;
                }
                var flag11: Bool;
                if (flag10) {
                    var lmap11: LevelMap = this.lmap;
                    flag11 = ((cx >= 0 && cx < lmap11.wid && cy >= 0 && cy < lmap11.hei) ? lmap11.decoGrid[cx + cy * lmap11.wid] : 0) & 16384 == 0;
                } else {
                    flag11 = false;
                }
                var flag12: Bool;
                if (flag11) {
                    var lmap12: LevelMap = this.lmap;
                    flag12 = ((cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) ? lmap12.decoGrid[cx + cy * lmap12.wid] : 0) & 32768 == 0;
                } else {
                    flag12 = false;
                }
                var flag13: Bool;
                if (flag12) {
                    var lmap13: LevelMap = this.lmap;
                    flag13 = ((cx >= 0 && cx < lmap13.wid && cy >= 0 && cy < lmap13.hei) ? lmap13.decoGrid[cx + cy * lmap13.wid] : 0) & 2 == 0;
                } else {
                    flag13 = false;
                }
                var flag14: Bool;
                if (flag13) {
                    var lmap14: LevelMap = this.lmap;
                    flag14 = ((cx >= 0 && cx < lmap14.wid && cy >= 0 && cy < lmap14.hei) ? lmap14.decoGrid[cx + cy * lmap14.wid] : 0) & 16 == 0;
                } else {
                    flag14 = false;
                }
                var flag15: Bool = flag14 && !this.hasTunnelAt(cx, cy);
                if (!flag15) {
                    continue;
                }
                this.arPipes = ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>);
                var origin: { var childs: Array<DynElem>; var cx: Int; var cy: Int; };
                origin = this.drawPipe(cx, cy, (cast ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>) : Array<DynElem>));
                var off: Array<{ var x: Int; var y: Int; }>;
                off = ([] : Array<{ var x: Int; var y: Int; }>);
                var belowCy: Int = cy + 1;
                var lmap15: LevelMap = this.lmap;
                var flag16: Bool;
                if (cx >= 0 && cx < lmap15.wid && belowCy >= 0 && belowCy < lmap15.hei) {
                    flag16 = lmap15.collisions[cx + belowCy * lmap15.wid] & 225 == 1;
                } else {
                    flag16 = true;
                }
                var flag17: Bool;
                if (!flag16) {
                    var lmap16: LevelMap = this.lmap;
                    flag17 = ((cx >= 0 && cx < lmap16.wid && belowCy >= 0 && belowCy < lmap16.hei) ? lmap16.decoGrid[cx + belowCy * lmap16.wid] : 0) & 262144 == 0;
                } else {
                    flag17 = false;
                }
                var flag18: Bool;
                if (flag17) {
                    var lmap17: LevelMap = this.lmap;
                    flag18 = ((cx >= 0 && cx < lmap17.wid && belowCy >= 0 && belowCy < lmap17.hei) ? lmap17.decoGrid[cx + belowCy * lmap17.wid] : 0) & 16384 == 0;
                } else {
                    flag18 = false;
                }
                var flag19: Bool;
                if (flag18) {
                    var lmap18: LevelMap = this.lmap;
                    flag19 = ((cx >= 0 && cx < lmap18.wid && belowCy >= 0 && belowCy < lmap18.hei) ? lmap18.decoGrid[cx + belowCy * lmap18.wid] : 0) & 32768 == 0;
                } else {
                    flag19 = false;
                }
                var flag20: Bool;
                if (flag19) {
                    var lmap19: LevelMap = this.lmap;
                    flag20 = ((cx >= 0 && cx < lmap19.wid && belowCy >= 0 && belowCy < lmap19.hei) ? lmap19.decoGrid[cx + belowCy * lmap19.wid] : 0) & 2 == 0;
                } else {
                    flag20 = false;
                }
                var flag21: Bool;
                if (flag20) {
                    var lmap20: LevelMap = this.lmap;
                    flag21 = ((cx >= 0 && cx < lmap20.wid && belowCy >= 0 && belowCy < lmap20.hei) ? lmap20.decoGrid[cx + belowCy * lmap20.wid] : 0) & 16 == 0;
                } else {
                    flag21 = false;
                }
                var flag22: Bool = flag21 && !this.hasTunnelAt(cx, belowCy);
                if (flag22) {
                    off.push({ x: 0, y: 1 });
                }
                var aboveCy: Int = cy - 1;
                var lmap21: LevelMap = this.lmap;
                var flag23: Bool;
                if (!(lmap21.hasCollEq(cx, aboveCy, 225, 1))) {
                    var lmap22: LevelMap = this.lmap;
                    flag23 = ((cx >= 0 && cx < lmap22.wid && aboveCy >= 0 && aboveCy < lmap22.hei ? lmap22.decoGrid[cx + aboveCy * lmap22.wid] : 0)) & 262144 == 0;
                } else {
                    flag23 = false;
                }
                var flag24: Bool;
                if (flag23) {
                    var lmap23: LevelMap = this.lmap;
                    flag24 = ((cx >= 0 && cx < lmap23.wid && aboveCy >= 0 && aboveCy < lmap23.hei ? lmap23.decoGrid[cx + aboveCy * lmap23.wid] : 0)) & 16384 == 0;
                } else {
                    flag24 = false;
                }
                var flag25: Bool;
                if (flag24) {
                    var lmap24: LevelMap = this.lmap;
                    flag25 = ((cx >= 0 && cx < lmap24.wid && aboveCy >= 0 && aboveCy < lmap24.hei ? lmap24.decoGrid[cx + aboveCy * lmap24.wid] : 0)) & 32768 == 0;
                } else {
                    flag25 = false;
                }
                var flag26: Bool;
                if (flag25) {
                    var lmap25: LevelMap = this.lmap;
                    flag26 = ((cx >= 0 && cx < lmap25.wid && aboveCy >= 0 && aboveCy < lmap25.hei ? lmap25.decoGrid[cx + aboveCy * lmap25.wid] : 0)) & 2 == 0;
                } else {
                    flag26 = false;
                }
                var flag27: Bool;
                if (flag26) {
                    var lmap26: LevelMap = this.lmap;
                    flag27 = ((cx >= 0 && cx < lmap26.wid && aboveCy >= 0 && aboveCy < lmap26.hei ? lmap26.decoGrid[cx + aboveCy * lmap26.wid] : 0)) & 16 == 0;
                } else {
                    flag27 = false;
                }
                var flag28: Bool = flag27 && !this.hasTunnelAt(cx, aboveCy);
                if (flag28) {
                    off.push({ x: 0, y: -1 });
                }
                var rightCx: Int = cx + 1;
                var lmap27: LevelMap = this.lmap;
                var flag29: Bool;
                if (rightCx >= 0 && rightCx < lmap27.wid && cy >= 0 && cy < lmap27.hei) {
                    flag29 = (lmap27.collisions[rightCx + cy * lmap27.wid]) & 225 == 1;
                } else {
                    flag29 = true;
                }
                var flag30: Bool;
                if (!flag29) {
                    var lmap28: LevelMap = this.lmap;
                    flag30 = ((rightCx >= 0 && rightCx < lmap28.wid && cy >= 0 && cy < lmap28.hei ? lmap28.decoGrid[rightCx + cy * lmap28.wid] : 0)) & 262144 == 0;
                } else {
                    flag30 = false;
                }
                var flag31: Bool;
                if (flag30) {
                    var lmap29: LevelMap = this.lmap;
                    flag31 = ((rightCx >= 0 && rightCx < lmap29.wid && cy >= 0 && cy < lmap29.hei ? lmap29.decoGrid[rightCx + cy * lmap29.wid] : 0)) & 16384 == 0;
                } else {
                    flag31 = false;
                }
                var flag32: Bool;
                if (flag31) {
                    var lmap30: LevelMap = this.lmap;
                    flag32 = ((rightCx >= 0 && rightCx < lmap30.wid && cy >= 0 && cy < lmap30.hei ? lmap30.decoGrid[rightCx + cy * lmap30.wid] : 0)) & 32768 == 0;
                } else {
                    flag32 = false;
                }
                var flag33: Bool;
                if (flag32) {
                    var lmap31: LevelMap = this.lmap;
                    flag33 = ((rightCx >= 0 && rightCx < lmap31.wid && cy >= 0 && cy < lmap31.hei ? lmap31.decoGrid[rightCx + cy * lmap31.wid] : 0)) & 2 == 0;
                } else {
                    flag33 = false;
                }
                var flag34: Bool;
                if (flag33) {
                    var lmap32: LevelMap = this.lmap;
                    flag34 = ((rightCx >= 0 && rightCx < lmap32.wid && cy >= 0 && cy < lmap32.hei ? lmap32.decoGrid[rightCx + cy * lmap32.wid] : 0)) & 16 == 0;
                } else {
                    flag34 = false;
                }
                var flag35: Bool = flag34 && !this.hasTunnelAt(rightCx, cy);
                if (flag35) {
                    off.push({ x: 1, y: 0 });
                }
                var leftCx: Int = cx - 1;
                var lmap33: LevelMap = this.lmap;
                var flag36: Bool;
                if (leftCx >= 0 && leftCx < lmap33.wid && cy >= 0 && cy < lmap33.hei) {
                        flag36 = lmap33.collisions[leftCx + cy * lmap33.wid] & 225 == 1;
                } else {
                    flag36 = true;
                }
                var flag37: Bool;
                if (!flag36) {
                    var lmap34: LevelMap = this.lmap;
                    flag37 = ((leftCx >= 0 && leftCx < lmap34.wid && cy >= 0 && cy < lmap34.hei) ? lmap34.decoGrid[leftCx + cy * lmap34.wid] : 0) & 262144 == 0;
                } else {
                    flag37 = false;
                }
                var flag38: Bool;
                if (flag37) {
                    var lmap35: LevelMap = this.lmap;
                    flag38 = ((leftCx >= 0 && leftCx < lmap35.wid && cy >= 0 && cy < lmap35.hei) ? lmap35.decoGrid[leftCx + cy * lmap35.wid] : 0) & 16384 == 0;
                } else {
                    flag38 = false;
                }
                var flag39: Bool;
                if (flag38) {
                    var lmap36: LevelMap = this.lmap;
                    flag39 = ((leftCx >= 0 && leftCx < lmap36.wid && cy >= 0 && cy < lmap36.hei) ? lmap36.decoGrid[leftCx + cy * lmap36.wid] : 0) & 32768 == 0;
                } else {
                    flag39 = false;
                }
                var flag40: Bool;
                if (flag39) {
                    var lmap37: LevelMap = this.lmap;
                    flag40 = ((leftCx >= 0 && leftCx < lmap37.wid && cy >= 0 && cy < lmap37.hei) ? lmap37.decoGrid[leftCx + cy * lmap37.wid] : 0) & 2 == 0;
                } else {
                    flag40 = false;
                }
                var flag41: Bool;
                if (flag40) {
                    var lmap38: LevelMap = this.lmap;
                    flag41 = ((leftCx >= 0 && leftCx < lmap38.wid && cy >= 0 && cy < lmap38.hei) ? lmap38.decoGrid[leftCx + cy * lmap38.wid] : 0) & 16 == 0;
                } else {
                    flag41 = false;
                }
                var flag42: Bool = flag41 && !this.hasTunnelAt(leftCx, cy);
                if (flag42) {
                    off.push({x:-1, y:0});
                }
                if (off.length > 0) {
                    var offset: { var x: Int; var y: Int; };
                    offset = this.rng.arrayPick(cast off);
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
                        var flag:Bool = if (onBW) {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool;
                var lmap2: LevelMap = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    rpColl = lmap2.collisions[cx + cy * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    flag2 = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap4: LevelMap = this.lmap;
                    flag3 = (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[cx + cy * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    var lmap5: LevelMap = this.lmap;
                    flag4 = (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap6: LevelMap = this.lmap;
                    flag5 = (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei ? lmap6.decoGrid[cx + cy * lmap6.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap7: LevelMap = this.lmap;
                    flag6 = (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei ? lmap7.decoGrid[cx + cy * lmap7.wid] : 0) & 16 == 0;
                } else {
                    flag6 = false;
                }
                flag6 && !this.hasTunnelAt(cx, cy);
            } else {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool; var flag:Bool;
                var lmap8: LevelMap = this.lmap;
                if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                    rpColl = lmap8.collisions[cx + cy * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    flag2 = (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[cx + cy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap10: LevelMap = this.lmap;
                    flag3 = (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[cx + cy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3 && cx >= 0 && cx < this.lmap.wid && cy >= 0 && cy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var leftCx: Int = cx - 1;
                    flag4 = (leftCx >= 0 && leftCx < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[leftCx + cy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap12: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    flag5 = (rightCx >= 0 && rightCx < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[rightCx + cy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap13: LevelMap = this.lmap;
                    var belowCy: Int = cy + 1;
                    flag = (cx >= 0 && cx < lmap13.wid && belowCy >= 0 && belowCy < lmap13.hei ? lmap13.decoGrid[cx + belowCy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var lmap14: LevelMap = this.lmap;
                    var rightCx: Int = cx + 1;
                    var aboveCy: Int = cy - 1;
                    (rightCx >= 0 && rightCx < lmap14.wid && aboveCy >= 0 && aboveCy < lmap14.hei ? lmap14.decoGrid[rightCx + aboveCy * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                var flag2:Bool;
            if (flag) {
                if (i >= 5) {
                    var rng2: Rand = this.rng;
                    var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = seed;
                    flag2 = ((Std.int(seed) & 1073741823) : Int) % 100 < proba;
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
            if (!flag2) {
                break;
            }
            var list: Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }> = ([] : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>);
            var p: { var childs: Array<DynElem>; var cx: Int; var cy: Int; } = this.drawPipe(cx, cy, (cast list : Array<DynElem>));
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
                var nextNy: Int = ny + 1;
                        var flag:Bool = if (onBW) {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool;
                var lmap2: LevelMap = this.lmap;
                if (nx >= 0 && nx < lmap2.wid && nextNy >= 0 && nextNy < lmap2.hei) {
                    rpColl = lmap2.collisions[nx + nextNy * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    flag2 = (nx >= 0 && nx < lmap3.wid && nextNy >= 0 && nextNy < lmap3.hei ? lmap3.decoGrid[nx + nextNy * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap4: LevelMap = this.lmap;
                    flag3 = (nx >= 0 && nx < lmap4.wid && nextNy >= 0 && nextNy < lmap4.hei ? lmap4.decoGrid[nx + nextNy * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    var lmap5: LevelMap = this.lmap;
                    flag4 = (nx >= 0 && nx < lmap5.wid && nextNy >= 0 && nextNy < lmap5.hei ? lmap5.decoGrid[nx + nextNy * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap6: LevelMap = this.lmap;
                    flag5 = (nx >= 0 && nx < lmap6.wid && nextNy >= 0 && nextNy < lmap6.hei ? lmap6.decoGrid[nx + nextNy * lmap6.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap7: LevelMap = this.lmap;
                    flag6 = (nx >= 0 && nx < lmap7.wid && nextNy >= 0 && nextNy < lmap7.hei ? lmap7.decoGrid[nx + nextNy * lmap7.wid] : 0) & 16 == 0;
                } else {
                    flag6 = false;
                }
                flag6 && !this.hasTunnelAt(nx, nextNy);
            } else {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool; var flag:Bool;
                var lmap8: LevelMap = this.lmap;
                if (nx >= 0 && nx < lmap8.wid && nextNy >= 0 && nextNy < lmap8.hei) {
                    rpColl = lmap8.collisions[nx + nextNy * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    flag2 = (nx >= 0 && nx < lmap9.wid && nextNy >= 0 && nextNy < lmap9.hei ? lmap9.decoGrid[nx + nextNy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap10: LevelMap = this.lmap;
                    flag3 = (nx >= 0 && nx < lmap10.wid && nextNy >= 0 && nextNy < lmap10.hei ? lmap10.decoGrid[nx + nextNy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3 && nx >= 0 && nx < this.lmap.wid && nextNy >= 0 && nextNy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var prevNx: Int = nx - 1;
                    flag4 = (prevNx >= 0 && prevNx < lmap11.wid && nextNy >= 0 && nextNy < lmap11.hei ? lmap11.decoGrid[prevNx + nextNy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap12: LevelMap = this.lmap;
                    var nextNx: Int = nx + 1;
                    flag5 = (nextNx >= 0 && nextNx < lmap12.wid && nextNy >= 0 && nextNy < lmap12.hei ? lmap12.decoGrid[nextNx + nextNy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap13: LevelMap = this.lmap;
                    var nextNextNy: Int = nextNy + 1;
                    flag = (nx >= 0 && nx < lmap13.wid && nextNextNy >= 0 && nextNextNy < lmap13.hei ? lmap13.decoGrid[nx + nextNextNy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var lmap14: LevelMap = this.lmap;
                    var nextNx: Int = nx + 1;
                    var prevNextNy: Int = nextNy - 1;
                    (nextNx >= 0 && nextNx < lmap14.wid && prevNextNy >= 0 && prevNextNy < lmap14.hei ? lmap14.decoGrid[nextNx + prevNextNy * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                if (flag) {
                    off.push(1);
                }
                var prevNy: Int = ny - 1;
                        var flag:Bool = if (onBW) {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool;
                var lmap2: LevelMap = this.lmap;
                if (nx >= 0 && nx < lmap2.wid && prevNy >= 0 && prevNy < lmap2.hei) {
                    rpColl = lmap2.collisions[nx + prevNy * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    flag2 = (nx >= 0 && nx < lmap3.wid && prevNy >= 0 && prevNy < lmap3.hei ? lmap3.decoGrid[nx + prevNy * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap4: LevelMap = this.lmap;
                    flag3 = (nx >= 0 && nx < lmap4.wid && prevNy >= 0 && prevNy < lmap4.hei ? lmap4.decoGrid[nx + prevNy * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    var lmap5: LevelMap = this.lmap;
                    flag4 = (nx >= 0 && nx < lmap5.wid && prevNy >= 0 && prevNy < lmap5.hei ? lmap5.decoGrid[nx + prevNy * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap6: LevelMap = this.lmap;
                    flag5 = (nx >= 0 && nx < lmap6.wid && prevNy >= 0 && prevNy < lmap6.hei ? lmap6.decoGrid[nx + prevNy * lmap6.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap7: LevelMap = this.lmap;
                    flag6 = (nx >= 0 && nx < lmap7.wid && prevNy >= 0 && prevNy < lmap7.hei ? lmap7.decoGrid[nx + prevNy * lmap7.wid] : 0) & 16 == 0;
                } else {
                    flag6 = false;
                }
                flag6 && !this.hasTunnelAt(nx, prevNy);
            } else {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool; var flag:Bool;
                var lmap8: LevelMap = this.lmap;
                if (nx >= 0 && nx < lmap8.wid && prevNy >= 0 && prevNy < lmap8.hei) {
                    rpColl = lmap8.collisions[nx + prevNy * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    flag2 = (nx >= 0 && nx < lmap9.wid && prevNy >= 0 && prevNy < lmap9.hei ? lmap9.decoGrid[nx + prevNy * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap10: LevelMap = this.lmap;
                    flag3 = (nx >= 0 && nx < lmap10.wid && prevNy >= 0 && prevNy < lmap10.hei ? lmap10.decoGrid[nx + prevNy * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3 && nx >= 0 && nx < this.lmap.wid && prevNy >= 0 && prevNy < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var prevNx: Int = nx - 1;
                    flag4 = (prevNx >= 0 && prevNx < lmap11.wid && prevNy >= 0 && prevNy < lmap11.hei ? lmap11.decoGrid[prevNx + prevNy * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap12: LevelMap = this.lmap;
                    var nextNx: Int = nx + 1;
                    flag5 = (nextNx >= 0 && nextNx < lmap12.wid && prevNy >= 0 && prevNy < lmap12.hei ? lmap12.decoGrid[nextNx + prevNy * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap13: LevelMap = this.lmap;
                    var nextPrevNy: Int = prevNy + 1;
                    flag = (nx >= 0 && nx < lmap13.wid && nextPrevNy >= 0 && nextPrevNy < lmap13.hei ? lmap13.decoGrid[nx + nextPrevNy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var lmap14: LevelMap = this.lmap;
                    var nextNx: Int = nx + 1;
                    var prevPrevNy: Int = prevNy - 1;
                    (nextNx >= 0 && nextNx < lmap14.wid && prevPrevNy >= 0 && prevPrevNy < lmap14.hei ? lmap14.decoGrid[nextNx + prevPrevNy * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                if (flag) {
                    off.push(-1);
                }
                var rollOk:Bool;
                if (off.length == 2) {
                    var rng3: Rand = this.rng;
                    var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = seed2;
                    rollOk = ((Std.int(seed2) & 1073741823) : Int) % 100 < probaDivergence;
                } else {
                    rollOk = false;
                }
                if (rollOk) {
                    this.setPipes(last, 0, 1, onBW);
                    this.setPipes(last, 0, -1, onBW);
                } else {
                    if (off.length > 0) {
                        dir = this.rng.arraySplice(cast off);
                        this.setPipes(last, 0, dir, onBW);
                    }
                }
            } else {
                if (offY != 0) {
                    var nextNx: Int = nx + 1;
                        var flag:Bool = if (onBW) {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool;
                var lmap2: LevelMap = this.lmap;
                if (nextNx >= 0 && nextNx < lmap2.wid && ny >= 0 && ny < lmap2.hei) {
                    rpColl = lmap2.collisions[nextNx + ny * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    flag2 = (nextNx >= 0 && nextNx < lmap3.wid && ny >= 0 && ny < lmap3.hei ? lmap3.decoGrid[nextNx + ny * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap4: LevelMap = this.lmap;
                    flag3 = (nextNx >= 0 && nextNx < lmap4.wid && ny >= 0 && ny < lmap4.hei ? lmap4.decoGrid[nextNx + ny * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    var lmap5: LevelMap = this.lmap;
                    flag4 = (nextNx >= 0 && nextNx < lmap5.wid && ny >= 0 && ny < lmap5.hei ? lmap5.decoGrid[nextNx + ny * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap6: LevelMap = this.lmap;
                    flag5 = (nextNx >= 0 && nextNx < lmap6.wid && ny >= 0 && ny < lmap6.hei ? lmap6.decoGrid[nextNx + ny * lmap6.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap7: LevelMap = this.lmap;
                    flag6 = (nextNx >= 0 && nextNx < lmap7.wid && ny >= 0 && ny < lmap7.hei ? lmap7.decoGrid[nextNx + ny * lmap7.wid] : 0) & 16 == 0;
                } else {
                    flag6 = false;
                }
                flag6 && !this.hasTunnelAt(nextNx, ny);
            } else {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool; var flag:Bool;
                var lmap8: LevelMap = this.lmap;
                if (nextNx >= 0 && nextNx < lmap8.wid && ny >= 0 && ny < lmap8.hei) {
                    rpColl = lmap8.collisions[nextNx + ny * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    flag2 = (nextNx >= 0 && nextNx < lmap9.wid && ny >= 0 && ny < lmap9.hei ? lmap9.decoGrid[nextNx + ny * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap10: LevelMap = this.lmap;
                    flag3 = (nextNx >= 0 && nextNx < lmap10.wid && ny >= 0 && ny < lmap10.hei ? lmap10.decoGrid[nextNx + ny * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3 && nextNx >= 0 && nextNx < this.lmap.wid && ny >= 0 && ny < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var prevNextNx: Int = nextNx - 1;
                    flag4 = (prevNextNx >= 0 && prevNextNx < lmap11.wid && ny >= 0 && ny < lmap11.hei ? lmap11.decoGrid[prevNextNx + ny * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap12: LevelMap = this.lmap;
                    var nextNextNx: Int = nextNx + 1;
                    flag5 = (nextNextNx >= 0 && nextNextNx < lmap12.wid && ny >= 0 && ny < lmap12.hei ? lmap12.decoGrid[nextNextNx + ny * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap13: LevelMap = this.lmap;
                    var nextNy: Int = ny + 1;
                    flag = (nextNx >= 0 && nextNx < lmap13.wid && nextNy >= 0 && nextNy < lmap13.hei ? lmap13.decoGrid[nextNx + nextNy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var lmap14: LevelMap = this.lmap;
                    var nextNextNx: Int = nextNx + 1;
                    var prevNy: Int = ny - 1;
                    (nextNextNx >= 0 && nextNextNx < lmap14.wid && prevNy >= 0 && prevNy < lmap14.hei ? lmap14.decoGrid[nextNextNx + prevNy * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                if (flag) {
                        off.push(1);
                    }
                    var prevNx: Int = nx - 1;
                        var flag:Bool = if (onBW) {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool;
                var lmap2: LevelMap = this.lmap;
                if (prevNx >= 0 && prevNx < lmap2.wid && ny >= 0 && ny < lmap2.hei) {
                    rpColl = lmap2.collisions[prevNx + ny * lmap2.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (!rpColl) {
                    var lmap3: LevelMap = this.lmap;
                    flag2 = (prevNx >= 0 && prevNx < lmap3.wid && ny >= 0 && ny < lmap3.hei ? lmap3.decoGrid[prevNx + ny * lmap3.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap4: LevelMap = this.lmap;
                    flag3 = (prevNx >= 0 && prevNx < lmap4.wid && ny >= 0 && ny < lmap4.hei ? lmap4.decoGrid[prevNx + ny * lmap4.wid] : 0) & 16384 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    var lmap5: LevelMap = this.lmap;
                    flag4 = (prevNx >= 0 && prevNx < lmap5.wid && ny >= 0 && ny < lmap5.hei ? lmap5.decoGrid[prevNx + ny * lmap5.wid] : 0) & 32768 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap6: LevelMap = this.lmap;
                    flag5 = (prevNx >= 0 && prevNx < lmap6.wid && ny >= 0 && ny < lmap6.hei ? lmap6.decoGrid[prevNx + ny * lmap6.wid] : 0) & 2 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap7: LevelMap = this.lmap;
                    flag6 = (prevNx >= 0 && prevNx < lmap7.wid && ny >= 0 && ny < lmap7.hei ? lmap7.decoGrid[prevNx + ny * lmap7.wid] : 0) & 16 == 0;
                } else {
                    flag6 = false;
                }
                flag6 && !this.hasTunnelAt(prevNx, ny);
            } else {
                var flag2:Bool;var flag3:Bool;var flag4:Bool;var flag5:Bool;var flag6:Bool; var flag:Bool;
                var lmap8: LevelMap = this.lmap;
                if (prevNx >= 0 && prevNx < lmap8.wid && ny >= 0 && ny < lmap8.hei) {
                    rpColl = lmap8.collisions[prevNx + ny * lmap8.wid] & 225 == 1;
                } else {
                    rpColl = true;
                }
                if (rpColl) {
                    var lmap9: LevelMap = this.lmap;
                    flag2 = (prevNx >= 0 && prevNx < lmap9.wid && ny >= 0 && ny < lmap9.hei ? lmap9.decoGrid[prevNx + ny * lmap9.wid] : 0) & 262144 == 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var lmap10: LevelMap = this.lmap;
                    flag3 = (prevNx >= 0 && prevNx < lmap10.wid && ny >= 0 && ny < lmap10.hei ? lmap10.decoGrid[prevNx + ny * lmap10.wid] : 0) & 2 == 0;
                } else {
                    flag3 = false;
                }
                if (flag3 && prevNx >= 0 && prevNx < this.lmap.wid && ny >= 0 && ny < this.lmap.hei) {
                    var lmap11: LevelMap = this.lmap;
                    var prevPrevNx: Int = prevNx - 1;
                    flag4 = (prevPrevNx >= 0 && prevPrevNx < lmap11.wid && ny >= 0 && ny < lmap11.hei ? lmap11.decoGrid[prevPrevNx + ny * lmap11.wid] : 0) & 65536 == 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var lmap12: LevelMap = this.lmap;
                    var nextPrevNx: Int = prevNx + 1;
                    flag5 = (nextPrevNx >= 0 && nextPrevNx < lmap12.wid && ny >= 0 && ny < lmap12.hei ? lmap12.decoGrid[nextPrevNx + ny * lmap12.wid] : 0) & 65536 == 0;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var lmap13: LevelMap = this.lmap;
                    var nextNy: Int = ny + 1;
                    flag = (prevNx >= 0 && prevNx < lmap13.wid && nextNy >= 0 && nextNy < lmap13.hei ? lmap13.decoGrid[prevNx + nextNy * lmap13.wid] : 0) & 4194304 == 0;
                } else {
                    flag = false;
                }
                if (flag) {
                    var lmap14: LevelMap = this.lmap;
                    var nextPrevNx: Int = prevNx + 1;
                    var prevNy: Int = ny - 1;
                    (nextPrevNx >= 0 && nextPrevNx < lmap14.wid && prevNy >= 0 && prevNy < lmap14.hei ? lmap14.decoGrid[nextPrevNx + prevNy * lmap14.wid] : 0) & 512 == 0;
                } else {
                    false;
                }
            };
                if (flag) {
                        off.push(-1);
                    }
                var rollOk:Bool;
                    if (off.length == 2) {
                        var rng4: Rand = this.rng;
                        var seed3: Float = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = seed3;
                        rollOk = ((Std.int(seed3) & 1073741823) : Int) % 100 < probaDivergence;
                    } else {
                        rollOk = false;
                    }
                    if (rollOk) {
                        this.setPipes(last, 1, 0, onBW);
                        this.setPipes(last, -1, 0, onBW);
                    } else {
                        if (off.length > 0) {
                            dir = this.rng.arraySplice(cast off);
                        this.setPipes(last, dir, 0, onBW);
                        }
                    }
                }
            }
        }
    }

    public function drawPipe(cx: Int, cy: Int, childs: Array<DynElem>): { var childs: Array<DynElem>; var cx: Int; var cy: Int; } {
        var pipe: { var childs: Array<DynElem>; var cx: Int; var cy: Int; } = { cx: cx, cy: cy, childs: childs };
        var lmap: LevelMap = this.lmap;
        var cellIdx: Int = cx + cy * lmap.wid;
        var decoGrid: Array<Int> = lmap.decoGrid;
        var varrmw: Int;
        varrmw = decoGrid[cellIdx];
        decoGrid[cellIdx] = varrmw | 262144;
        return pipe;
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        var levelFx: Fx = this.level.fx;
        var smokeColor: h3d.Vector = this.smokeColor;
        var w2: Float = smokeColor.w;
        var w2_2: Float;
        if (w2 < 0.0) {
            w2_2 = 0.0;
        } else {
            if (w2 > 1.0) {
                w2_2 = 1.0;
            } else {
                w2_2 = w2;
            }
        }
        var n: Int = Std.int(w2_2 * 255.0 + 0.499) << 24;
        var x2: Float = smokeColor.x;
        var x2_2: Float;
        if (x2 < 0.0) {
            x2_2 = 0.0;
        } else {
            if (x2 > 1.0) {
                x2_2 = 1.0;
            } else {
                x2_2 = x2;
            }
        }
        var color: Int = n | Std.int(x2_2 * 255.0 + 0.499) << 16;
        var y2: Float = smokeColor.y;
        var y2_2: Float;
        if (y2 < 0.0) {
            y2_2 = 0.0;
        } else {
            if (y2 > 1.0) {
                y2_2 = 1.0;
            } else {
                y2_2 = y2;
            }
        }
        var n3: Int = color | Std.int(y2_2 * 255.0 + 0.499) << 8;
        var z2: Float = smokeColor.z;
        var z2_2: Float;
        if (z2 < 0.0) {
            z2_2 = 0.0;
        } else {
            if (z2 > 1.0) {
                z2_2 = 1.0;
            } else {
                z2_2 = z2;
            }
        }
        levelFx.waterDropOnViewport(n3 | Std.int(z2_2 * 255.0 + 0.499) & 16777215, cast((this.lmap.biome.waterLight == null ? Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25) : this.lmap.biome.waterLight), Int), this.old);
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
            var groupBackWallProps: StaticGeometryGroup = (onBW ? this.groupBackWallProps : this.groupFrontWallProps);
            super.addTile(groupBackWallProps, id, p.cx, p.cy, 0.5, 0.5, 0.5, 0.5, null, null, null, null, null, null);
        }
        if (!breakRecursion) {
            var pipes: Array<Dynamic> = ([{ parent: null, child: p }] : Array<Dynamic>);
            var i: Int = 0;
            while (true) {
                var pipe: { var childs: Array<DynElem>; var cx: Int; var cy: Int; } = pipes[i].child;
                var j: Int = 0;
                while (j < pipe.childs.length) {
                    var info = { parent: pipe, child: (cast pipe.childs : Array<{ var childs: Array<DynElem>; var cx: Int; var cy: Int; }>)[j] };
                    pipes.push(info);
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
            var stonePF2: Bool;
            if (!stonePF) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var cellIdx: Int;
                cellIdx = cx + cy * lmap.wid;
                if (cellIdx >= lmap.fastSpots.length) {
                    stonePF2 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = lmap.fastSpots[cellIdx];
                    var spotK2: Int = 5;
                    if (fastSpot != null && (spotK2 > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK2 != 0) { stonePF2 = true; } else { stonePF2 = false; }
                }
            } else {
                stonePF2 = true;
            }
            if (stonePF2) {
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
