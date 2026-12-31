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
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.Foggy;
import shader.GlowKey;

class Ossuary extends BiomeDisp {
    public var frontBodyDeck: RandDeck;
    public var backBodyDeck: RandDeck;
    public var spikeDeck: RandDeck;
    public var glowShader: GlowKey;
    public var sbBodySmoke: HSpriteBatch;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, null);
        var tex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        tex.set_wrap(h3d.mat.Data.Wrap.Repeat);
        this.glowShader = new GlowKey([{ inner: 16744576, outer: 16711680, animationTextureMask: tex }]);
        this.groupBackProps.addShader(this.glowShader);
        this.groupMainProps.addShader(this.glowShader);
        this.groupGameplayProps.addShader(this.glowShader);
        this.frontBodyDeck = new RandDeck(this.rng.random);
        this.backBodyDeck = new RandDeck(this.rng.random);
        this.spikeDeck = new RandDeck(this.rng.random);
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBodySmoke = new HSpriteBatch(levelSlib.pages[0], null);
        this.sbBodySmoke.hasRotationScale = true;
        this.level.scroller.addChildAt(this.sbBodySmoke, Const.DP_ROOM_BACK_FX);
        var sbBodySmokeColor: h3d.Vector = this.sbBodySmoke.color;
        sbBodySmokeColor.x = 1.0;
        sbBodySmokeColor.y = 0.0;
        sbBodySmokeColor.z = 0.0;
        sbBodySmokeColor.w = 1.0;
        var s: Foggy = new Foggy(tex);
        s.speed = 0.04;
        (cast this.sbBodySmoke.addShader(s) : Foggy);
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var rx: Float = 0.0;
        var ry: Float = 1.0;
        var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (k.hasNext()) {
            var k1: String;
            k1 = k.next();
            var frames: Array<libs.heaps.slib.SpriteLib.FrameData> = (groups.get(k1) : LibGroup).frames;
            if (k1.indexOf("bodyGroundBack", null) == 0) {
                var framesLength: Int = frames.length;
                for (i in 0...framesLength) {
                    if (frames[i] != null) {
                        this.backBodyDeck.push(this.level.slib.getTile(k1, i, rx, ry, null));
                    }
                }
            } else {
                if (k1.indexOf("bodyGround", null) == 0) {
                    var framesLength2: Int;
                    framesLength2 = frames.length;
                    for (i in 0...framesLength2) {
                        if (frames[i] != null) {
                            this.frontBodyDeck.push(this.level.slib.getTile(k1, i, rx, ry, null));
                        }
                    }
                } else {
                    if (k1.indexOf("pike", null) == 0) {
                        var framesLength3: Int;
                        framesLength3 = frames.length;
                        for (i in 0...framesLength3) {
                            if (frames[i] != null) {
                                this.spikeDeck.push(this.level.slib.getTile(k1, i, rx, ry, null));
                            }
                        }
                    }
                }
            }
        }
        this.fxTorch = "fxTorchRed";
        this.fxCauldron = "fxTorchYellow";
        this.fxBrasero = "fxTorchYellow";
    }

    public override function getStampWallThreshold(): Float {
        return 0.5;
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.hasGround && z.ymax - z.ymin >= 2 && z.xmax - z.xmin >= 2) {
            var thei: Int = Std.int(Math.min(z.ymax - z.ymin, 3.0));
            var twid: Int = Std.int(Math.min(z.ymax - z.ymin, 3.0));
            var remainingWid: Int = z.xmax - z.xmin;
            var xmin: Int = z.xmin;
            var xmax: Int = z.xmax;
            var rng2: Rand = this.rng;
            var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed;
            var leftFirst: Bool = ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 > 0.5;

            if (leftFirst) {
                {
                    var min2: Int;
                min2 = Std.int(Math.min(remainingWid, 3.0));
                var flag: Bool;
                if (min2 >= 2) {
                    var lmap2: LevelMap;
                    lmap2 = (cast this : Ossuary).lmap;
                    var zXmin: Int;
                    zXmin = z.xmin;
                    var n: Int;
                    n = z.ymax - thei;
                    flag = (zXmin >= 0 && zXmin < lmap2.wid && n >= 0 && n < lmap2.hei ? lmap2.decoGrid[zXmin + n * lmap2.wid] : 0) & 65536 != 0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var lmap3: LevelMap;
                    lmap3 = (cast this : Ossuary).lmap;
                    var zXmin2: Int;
                    zXmin2 = z.xmin;
                    var n2: Int;
                    n2 = z.ymax - 1;
                    flag2 = (zXmin2 >= 0 && zXmin2 < lmap3.wid && n2 >= 0 && n2 < lmap3.hei ? lmap3.decoGrid[zXmin2 + n2 * lmap3.wid] : 0) & 65536 != 0;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var addTile2: h2d.Tile;
                    addTile2 = super.addTile((cast this : Ossuary).groupBackProps, "bodyStackLeft" + (min2 > 2 ? "Big" : "Medium"), z.xmin, z.ymax - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmin + 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmin += min2;
                    remainingWid -= min2 + 1;
                    var assetsFx: SpriteLib;
                    assetsFx = Assets.fx;
                    var sbAddProps2: HSpriteBatch;
                    sbAddProps2 = (cast this : Ossuary).sbAddProps;
                    var n3: Null<Int>;
                    n3 = 0;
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
                    if (n3 == null) {
                        n3 = 0;
                    }
                    if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
                        sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
                    }
                    var hSpriteBE: HSpriteBE;
                    hSpriteBE = new HSpriteBE(sbAddProps2, assetsFx, "fxGlowRed", n3);
                    var pivot2: SpritePivot;
                    pivot2 = hSpriteBE.pivot;
                    pivot2.centerFactorX = cast(centerFactorX, Float);
                    pivot2.centerFactorY = cast(centerFactorY, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    hSpriteBE.updateTile();
                    hSpriteBE.scaleX = 2.0;
                    hSpriteBE.scaleY = 2.0;
                    hSpriteBE.a = 0.1;
                    hSpriteBE.x = (z.xmin + 1) * 24;
                    hSpriteBE.y = (z.ymax - 1) * 24;
                    var assetsCommon: SpriteLib;
                    assetsCommon = Assets.common;
                    var sbBodySmoke2: HSpriteBatch;
                    sbBodySmoke2 = (cast this : Ossuary).sbBodySmoke;
                    var centerFactorX2: Null<Float>;
                    centerFactorX2 = 0.0;
                    var centerFactorY2: Null<Float>;
                    centerFactorY2 = 1.0;
                    if (centerFactorY2 == null) {
                        centerFactorY2 = 0.0;
                    }
                    if (centerFactorX2 == null) {
                        centerFactorX2 = 0.0;
                    }
                    if (sbBodySmoke2.tile.isDisposed() && assetsCommon.pages.length == 1) {
                        sbBodySmoke2.tile.setTexture(assetsCommon.pages[0].innerTex);
                    }
                    var hSpriteBE2: HSpriteBE;
                    hSpriteBE2 = new HSpriteBE(sbBodySmoke2, assetsCommon, "smokeR", 0);
                    var pivot3: SpritePivot;
                    pivot3 = hSpriteBE2.pivot;
                    pivot3.centerFactorX = cast(centerFactorX2, Float);
                    pivot3.centerFactorY = cast(centerFactorY2, Float);
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    hSpriteBE2.updateTile();
                    hSpriteBE2.x = z.xmin * 24;
                    hSpriteBE2.y = z.ymax * 24;
                    hSpriteBE2.scaleX = addTile2.width / hSpriteBE2.t.width;
                    hSpriteBE2.scaleY = addTile2.height / hSpriteBE2.t.height;
                }
                }
                var min3: Int;
                min3 = Std.int(Math.min(remainingWid, 3.0));
                var flag3: Bool;
                if (min3 >= 2) {
                    var lmap4: LevelMap;
                    lmap4 = (cast this : Ossuary).lmap;
                    var n4: Int;
                    n4 = z.xmax - 1;
                    var n5: Int;
                    n5 = z.ymax - thei;
                    flag3 = (n4 >= 0 && n4 < lmap4.wid && n5 >= 0 && n5 < lmap4.hei ? lmap4.decoGrid[n4 + n5 * lmap4.wid] : 0) & 65536 != 0;
                } else {
                    flag3 = false;
                }
                var flag4: Bool;
                if (flag3) {
                    var lmap5: LevelMap;
                    lmap5 = (cast this : Ossuary).lmap;
                    var n6: Int;
                    n6 = z.xmax - 1;
                    var n7: Int;
                    n7 = z.ymax - 1;
                    flag4 = (n6 >= 0 && n6 < lmap5.wid && n7 >= 0 && n7 < lmap5.hei ? lmap5.decoGrid[n6 + n7 * lmap5.wid] : 0) & 65536 != 0;
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var addTile3: h2d.Tile;
                    addTile3 = super.addTile((cast this : Ossuary).groupBackProps, "bodyStackRight" + (min3 > 2 ? "Big" : "Medium"), z.xmax - 1, z.ymax - 1, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmax - 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmax -= min3;
                    remainingWid -= min3 + 1;
                    var assetsFx2: SpriteLib;
                    assetsFx2 = Assets.fx;
                    var sbAddProps3: HSpriteBatch;
                    sbAddProps3 = (cast this : Ossuary).sbAddProps;
                    var n8: Null<Int>;
                    n8 = 0;
                    var centerFactorX3: Null<Float>;
                    centerFactorX3 = 0.5;
                    var centerFactorY3: Null<Float>;
                    centerFactorY3 = 0.5;
                    if (centerFactorY3 == null) {
                        centerFactorY3 = 0.0;
                    }
                    if (centerFactorX3 == null) {
                        centerFactorX3 = 0.0;
                    }
                    if (n8 == null) {
                        n8 = 0;
                    }
                    if (sbAddProps3.tile.isDisposed() && assetsFx2.pages.length == 1) {
                        sbAddProps3.tile.setTexture(assetsFx2.pages[0].innerTex);
                    }
                    var hSpriteBE3: HSpriteBE;
                    hSpriteBE3 = new HSpriteBE(sbAddProps3, assetsFx2, "fxGlowRed", n8);
                    var pivot4: SpritePivot;
                    pivot4 = hSpriteBE3.pivot;
                    pivot4.centerFactorX = cast(centerFactorX3, Float);
                    pivot4.centerFactorY = cast(centerFactorY3, Float);
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                    hSpriteBE3.updateTile();
                    hSpriteBE3.scaleX = 2.0;
                    hSpriteBE3.scaleY = 2.0;
                    hSpriteBE3.a = 0.1;
                    hSpriteBE3.x = (z.xmax - 1) * 24;
                    hSpriteBE3.y = (z.ymax - 1) * 24;
                    var assetsCommon2: SpriteLib;
                    assetsCommon2 = Assets.common;
                    var sbBodySmoke3: HSpriteBatch;
                    sbBodySmoke3 = (cast this : Ossuary).sbBodySmoke;
                    var centerFactorX4: Null<Float>;
                    centerFactorX4 = 1.0;
                    var centerFactorY4: Null<Float>;
                    centerFactorY4 = 1.0;
                    if (centerFactorY4 == null) {
                        centerFactorY4 = 0.0;
                    }
                    if (centerFactorX4 == null) {
                        centerFactorX4 = 0.0;
                    }
                    if (sbBodySmoke3.tile.isDisposed() && assetsCommon2.pages.length == 1) {
                        sbBodySmoke3.tile.setTexture(assetsCommon2.pages[0].innerTex);
                    }
                    var hSpriteBE4: HSpriteBE;
                    hSpriteBE4 = new HSpriteBE(sbBodySmoke3, assetsCommon2, "smokeL", 0);
                    var pivot5: SpritePivot;
                    pivot5 = hSpriteBE4.pivot;
                    pivot5.centerFactorX = cast(centerFactorX4, Float);
                    pivot5.centerFactorY = cast(centerFactorY4, Float);
                    pivot5.usingFactor = true;
                    pivot5.isUndefined = false;
                    hSpriteBE4.updateTile();
                    hSpriteBE4.x = z.xmax * 24;
                    hSpriteBE4.y = z.ymax * 24;
                    hSpriteBE4.scaleX = addTile3.width / hSpriteBE4.t.width;
                    hSpriteBE4.scaleY = addTile3.height / hSpriteBE4.t.height;
                }
            } else {
                {
                    var min4: Int;
                min4 = Std.int(Math.min(remainingWid, 3.0));
                var flag5: Bool;
                if (min4 >= 2) {
                    var lmap6: LevelMap;
                    lmap6 = (cast this : Ossuary).lmap;
                    var n9: Int;
                    n9 = z.xmax - 1;
                    var n10: Int;
                    n10 = z.ymax - thei;
                    flag5 = (n9 >= 0 && n9 < lmap6.wid && n10 >= 0 && n10 < lmap6.hei ? lmap6.decoGrid[n9 + n10 * lmap6.wid] : 0) & 65536 != 0;
                } else {
                    flag5 = false;
                }
                var flag6: Bool;
                if (flag5) {
                    var lmap7: LevelMap;
                    lmap7 = (cast this : Ossuary).lmap;
                    var n11: Int;
                    n11 = z.xmax - 1;
                    var n12: Int;
                    n12 = z.ymax - 1;
                    flag6 = (n11 >= 0 && n11 < lmap7.wid && n12 >= 0 && n12 < lmap7.hei ? lmap7.decoGrid[n11 + n12 * lmap7.wid] : 0) & 65536 != 0;
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    var addTile4: h2d.Tile;
                    addTile4 = super.addTile((cast this : Ossuary).groupBackProps, "bodyStackRight" + (min4 > 2 ? "Big" : "Medium"), z.xmax - 1, z.ymax - 1, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmax - 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmax -= min4;
                    remainingWid -= min4 + 1;
                    var assetsFx3: SpriteLib;
                    assetsFx3 = Assets.fx;
                    var sbAddProps4: HSpriteBatch;
                    sbAddProps4 = (cast this : Ossuary).sbAddProps;
                    var n13: Null<Int>;
                    n13 = 0;
                    var centerFactorX5: Null<Float>;
                    centerFactorX5 = 0.5;
                    var centerFactorY5: Null<Float>;
                    centerFactorY5 = 0.5;
                    if (centerFactorY5 == null) {
                        centerFactorY5 = 0.0;
                    }
                    if (centerFactorX5 == null) {
                        centerFactorX5 = 0.0;
                    }
                    if (n13 == null) {
                        n13 = 0;
                    }
                    if (sbAddProps4.tile.isDisposed() && assetsFx3.pages.length == 1) {
                        sbAddProps4.tile.setTexture(assetsFx3.pages[0].innerTex);
                    }
                    var hSpriteBE5: HSpriteBE;
                    hSpriteBE5 = new HSpriteBE(sbAddProps4, assetsFx3, "fxGlowRed", n13);
                    var pivot6: SpritePivot;
                    pivot6 = hSpriteBE5.pivot;
                    pivot6.centerFactorX = cast(centerFactorX5, Float);
                    pivot6.centerFactorY = cast(centerFactorY5, Float);
                    pivot6.usingFactor = true;
                    pivot6.isUndefined = false;
                    hSpriteBE5.updateTile();
                    hSpriteBE5.scaleX = 2.0;
                    hSpriteBE5.scaleY = 2.0;
                    hSpriteBE5.a = 0.1;
                    hSpriteBE5.x = (z.xmax - 1) * 24;
                    hSpriteBE5.y = (z.ymax - 1) * 24;
                    var assetsCommon3: SpriteLib;
                    assetsCommon3 = Assets.common;
                    var sbBodySmoke4: HSpriteBatch;
                    sbBodySmoke4 = (cast this : Ossuary).sbBodySmoke;
                    var centerFactorX6: Null<Float>;
                    centerFactorX6 = 1.0;
                    var centerFactorY6: Null<Float>;
                    centerFactorY6 = 1.0;
                    if (centerFactorY6 == null) {
                        centerFactorY6 = 0.0;
                    }
                    if (centerFactorX6 == null) {
                        centerFactorX6 = 0.0;
                    }
                    if (sbBodySmoke4.tile.isDisposed() && assetsCommon3.pages.length == 1) {
                        sbBodySmoke4.tile.setTexture(assetsCommon3.pages[0].innerTex);
                    }
                    var hSpriteBE6: HSpriteBE;
                    hSpriteBE6 = new HSpriteBE(sbBodySmoke4, assetsCommon3, "smokeL", 0);
                    var pivot7: SpritePivot;
                    pivot7 = hSpriteBE6.pivot;
                    pivot7.centerFactorX = cast(centerFactorX6, Float);
                    pivot7.centerFactorY = cast(centerFactorY6, Float);
                    pivot7.usingFactor = true;
                    pivot7.isUndefined = false;
                    hSpriteBE6.updateTile();
                    hSpriteBE6.x = z.xmax * 24;
                    hSpriteBE6.y = z.ymax * 24;
                    hSpriteBE6.scaleX = addTile4.width / hSpriteBE6.t.width;
                    hSpriteBE6.scaleY = addTile4.height / hSpriteBE6.t.height;
                }
                }
                var min5: Int;
                min5 = Std.int(Math.min(remainingWid, 3.0));
                var flag7: Bool;
                if (min5 >= 2) {
                    var lmap8: LevelMap;
                    lmap8 = (cast this : Ossuary).lmap;
                    var zXmin3: Int;
                    zXmin3 = z.xmin;
                    var n14: Int;
                    n14 = z.ymax - thei;
                    flag7 = (zXmin3 >= 0 && zXmin3 < lmap8.wid && n14 >= 0 && n14 < lmap8.hei ? lmap8.decoGrid[zXmin3 + n14 * lmap8.wid] : 0) & 65536 != 0;
                } else {
                    flag7 = false;
                }
                var flag8: Bool;
                if (flag7) {
                    var lmap9: LevelMap;
                    lmap9 = (cast this : Ossuary).lmap;
                    var zXmin4: Int;
                    zXmin4 = z.xmin;
                    var n15: Int;
                    n15 = z.ymax - 1;
                    flag8 = (zXmin4 >= 0 && zXmin4 < lmap9.wid && n15 >= 0 && n15 < lmap9.hei ? lmap9.decoGrid[zXmin4 + n15 * lmap9.wid] : 0) & 65536 != 0;
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    var addTile5: h2d.Tile;
                    addTile5 = super.addTile((cast this : Ossuary).groupBackProps, "bodyStackLeft" + (min5 > 2 ? "Big" : "Medium"), z.xmin, z.ymax - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmin + 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmin += min5;
                    remainingWid -= min5 + 1;
                    var assetsFx4: SpriteLib;
                    assetsFx4 = Assets.fx;
                    var sbAddProps5: HSpriteBatch;
                    sbAddProps5 = (cast this : Ossuary).sbAddProps;
                    var n16: Null<Int>;
                    n16 = 0;
                    var centerFactorX7: Null<Float>;
                    centerFactorX7 = 0.5;
                    var centerFactorY7: Null<Float>;
                    centerFactorY7 = 0.5;
                    if (centerFactorY7 == null) {
                        centerFactorY7 = 0.0;
                    }
                    if (centerFactorX7 == null) {
                        centerFactorX7 = 0.0;
                    }
                    if (n16 == null) {
                        n16 = 0;
                    }
                    if (sbAddProps5.tile.isDisposed() && assetsFx4.pages.length == 1) {
                        sbAddProps5.tile.setTexture(assetsFx4.pages[0].innerTex);
                    }
                    var hSpriteBE7: HSpriteBE;
                    hSpriteBE7 = new HSpriteBE(sbAddProps5, assetsFx4, "fxGlowRed", n16);
                    var pivot8: SpritePivot;
                    pivot8 = hSpriteBE7.pivot;
                    pivot8.centerFactorX = cast(centerFactorX7, Float);
                    pivot8.centerFactorY = cast(centerFactorY7, Float);
                    pivot8.usingFactor = true;
                    pivot8.isUndefined = false;
                    hSpriteBE7.updateTile();
                    hSpriteBE7.scaleX = 2.0;
                    hSpriteBE7.scaleY = 2.0;
                    hSpriteBE7.a = 0.1;
                    hSpriteBE7.x = (z.xmin + 1) * 24;
                    hSpriteBE7.y = (z.ymax - 1) * 24;
                    var assetsCommon4: SpriteLib;
                    assetsCommon4 = Assets.common;
                    var sbBodySmoke5: HSpriteBatch;
                    sbBodySmoke5 = (cast this : Ossuary).sbBodySmoke;
                    var centerFactorX8: Null<Float>;
                    centerFactorX8 = 0.0;
                    var centerFactorY8: Null<Float>;
                    centerFactorY8 = 1.0;
                    if (centerFactorY8 == null) {
                        centerFactorY8 = 0.0;
                    }
                    if (centerFactorX8 == null) {
                        centerFactorX8 = 0.0;
                    }
                    if (sbBodySmoke5.tile.isDisposed() && assetsCommon4.pages.length == 1) {
                        sbBodySmoke5.tile.setTexture(assetsCommon4.pages[0].innerTex);
                    }
                    var hSpriteBE8: HSpriteBE;
                    hSpriteBE8 = new HSpriteBE(sbBodySmoke5, assetsCommon4, "smokeR", 0);
                    var pivot9: SpritePivot;
                    pivot9 = hSpriteBE8.pivot;
                    pivot9.centerFactorX = cast(centerFactorX8, Float);
                    pivot9.centerFactorY = cast(centerFactorY8, Float);
                    pivot9.usingFactor = true;
                    pivot9.isUndefined = false;
                    hSpriteBE8.updateTile();
                    hSpriteBE8.x = z.xmin * 24;
                    hSpriteBE8.y = z.ymax * 24;
                    hSpriteBE8.scaleX = addTile5.width / hSpriteBE8.t.width;
                    hSpriteBE8.scaleY = addTile5.height / hSpriteBE8.t.height;
                }
            }
            if (z.flags & 2048 == 0 && remainingWid >= 5) {
                var flag9: Bool;
                if (z.flags & 16 == 0) {
                    var rng3: Rand;
                    rng3 = this.rng;
                    var seed2: Float;
                    seed2 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = seed2;
                    flag9 = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
                } else {
                    flag9 = true;
                }
                if (flag9) {
                    var big: Bool;
                    big = remainingWid >= 8;
                    var flag10: Bool;
                    if (big) {
                        var rng4: Rand;
                        rng4 = this.rng;
                        var seed3: Float;
                        seed3 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = seed3;
                        flag10 = ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
                    } else {
                        flag10 = false;
                    }
                    if (flag10) {
                        big = false;
                    }
                    var tname: String;
                    tname = "bodyStack";
                    var tname2: String;
                    if (big) {
                        var tname1: String;
                        tname1 = tname + "Big";
                        twid = 8;
                        tname2 = tname1;
                    } else {
                        tname = tname + "Medium";
                        twid = 5;
                        tname2 = tname;
                    }
                    var rng5: Rand;
                    rng5 = this.rng;
                    var seed4: Float;
                    seed4 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = seed4;
                    var cx: Int;
                    cx = xmin + ((Std.int(seed4) & 1073741823) : Int) % ((xmax - twid - xmin + 1) : Int);
                    var cy: Int;
                    cy = z.ymax - 1;
                    var t = super.addTile(this.groupBackProps, tname2, cx, cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight(cx * 24 + (t.width >> 1), cy * 24, "BodyStack");
                    var assetsFx5: SpriteLib;
                    assetsFx5 = Assets.fx;
                    var sbAddProps6: HSpriteBatch;
                    sbAddProps6 = this.sbAddProps;
                    var n17: Null<Int>;
                    n17 = 0;
                    var centerFactorX9: Null<Float>;
                    centerFactorX9 = 0.5;
                    var centerFactorY9: Null<Float>;
                    centerFactorY9 = 0.5;
                    if (centerFactorY9 == null) {
                        centerFactorY9 = 0.0;
                    }
                    if (centerFactorX9 == null) {
                        centerFactorX9 = 0.0;
                    }
                    if (n17 == null) {
                        n17 = 0;
                    }
                    if (sbAddProps6.tile.isDisposed() && assetsFx5.pages.length == 1) {
                        sbAddProps6.tile.setTexture(assetsFx5.pages[0].innerTex);
                    }
                    var hSpriteBE9: HSpriteBE;
                    hSpriteBE9 = new HSpriteBE(sbAddProps6, assetsFx5, "fxGlowRed", n17);
                    var pivot10: SpritePivot;
                    pivot10 = hSpriteBE9.pivot;
                    pivot10.centerFactorX = cast(centerFactorX9, Float);
                    pivot10.centerFactorY = cast(centerFactorY9, Float);
                    pivot10.usingFactor = true;
                    pivot10.isUndefined = false;
                    hSpriteBE9.updateTile();
                    hSpriteBE9.scaleX = 2.0;
                    hSpriteBE9.scaleY = 2.0;
                    hSpriteBE9.a = 0.1;
                    hSpriteBE9.x = cx * 24 + (t.width >> 1);
                    hSpriteBE9.y = cy * 24;
                    var assetsCommon5: SpriteLib;
                    assetsCommon5 = Assets.common;
                    var sbBodySmoke6: HSpriteBatch;
                    sbBodySmoke6 = this.sbBodySmoke;
                    var centerFactorX10: Null<Float>;
                    centerFactorX10 = 0.5;
                    var centerFactorY10: Null<Float>;
                    centerFactorY10 = 1.0;
                    if (centerFactorY10 == null) {
                        centerFactorY10 = 0.0;
                    }
                    if (centerFactorX10 == null) {
                        centerFactorX10 = 0.0;
                    }
                    if (sbBodySmoke6.tile.isDisposed() && assetsCommon5.pages.length == 1) {
                        sbBodySmoke6.tile.setTexture(assetsCommon5.pages[0].innerTex);
                    }
                    var e: HSpriteBE;
                    e = new HSpriteBE(sbBodySmoke6, assetsCommon5, "smokeS", 0);
                    var ePivot: SpritePivot;
                    ePivot = e.pivot;
                    ePivot.centerFactorX = cast(centerFactorX10, Float);
                    ePivot.centerFactorY = cast(centerFactorY10, Float);
                    ePivot.usingFactor = true;
                    ePivot.isUndefined = false;
                    e.updateTile();
                    e.x = cx * 24 + (t.width >> 1);
                    e.y = (cy + 1) * 24;
                    e.scaleX = t.width / e.t.width;
                    e.scaleY = t.height * 2 / e.t.height;
                } else {
                    if (z.flags & 16 == 0 && z.flags & 262144 == 0) {
                        if (remainingWid >= 10) {
                            this.addAlcoves(z);
                        } else {
                            if (remainingWid >= 5) {
                                this.addSmallArch(z);
                            }
                        }
                    }
                }
            }
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var r: Room = z.rooms[0];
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
            var px: Int;
            px = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            this.groupBackWallProps.add(px, floorY, tile);
            var lightX: Int;
            if (i < nalcoves - 1) {
                lightX = px + (Std.int(tile.width + margin) >> 1);
                this.addWallLight(r, lightX, lightY);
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
                this.addWallLight(r, lightX, lightY);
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

    public function addSmallArch(z: DecoZone): Void {
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        super.addTile(this.groupBackWallProps, "archeSmall", cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var bg2: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/archeBigBg2.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.4, null, true, null, null);
        var bg1: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/archeBigBg1.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.5, null, true, null, null);
        var bg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/archeBigBg0.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.6, null, true, null, null);
        var fg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/archeBigFg.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.7, null, true, null, null);
        (cast fg0.addShader(this.glowShader) : GlowKey);
        (cast bg0.addShader(this.glowShader) : GlowKey);
        (cast bg1.addShader(this.glowShader) : GlowKey);
        (cast bg2.addShader(this.glowShader) : GlowKey);
    }, null, null, null);
    }

    public function addWallLight(r: Room, px: Float, py: Float): Void {
        super.addTorch(px, py, null);
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var cy: Int;
        var cx: Int;
        var hei: Int;
        var value: Float;
        for (dp in this.lmap.listDecoPlatforms(4, 4194304, 4096)) {
            var cy = dp.cy;
            for (cx in dp.cx + 1...dp.cx + dp.wid) {
                var px: Int = cx * 24;
                var py: Int = cy * 24;
                var cMaxHei: Int = this.lmap.getGroundY(cx, cy) - dp.cy;
                var pMaxHei: Int = cMaxHei * 24;
                var lmap3: LevelMap = this.lmap;
                var n: Int = cy + (cMaxHei >> 1);
                var decoGrid: Int = (cx >= 0 && cx < lmap3.wid && n >= 0 && n < lmap3.hei ? lmap3.decoGrid[cx + n * lmap3.wid] : 0);
                if (decoGrid & 2 != 0) continue;
                if (cMaxHei < 5) {
                    continue;
                }
                var rng2: Rand = this.rng;
                var seed: Float = rng2.seed * 16807.0;
                seed %= 2147483647.0;
                rng2.seed = seed;
                var value2: Float = ((Std.int(seed) & 1073741823) : Int) % 10007;
                value2 /= 10007.0;
                if (value2 < 0.75) {
                    continue;
                }
                var rng3: Rand = this.rng;
                var rpMin = pMaxHei * 0.25;
                var seed4 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = seed4;
                var hei = Std.int(rpMin + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (pMaxHei * 0.75 - rpMin));
                var rng4: Rand = this.rng;
                var seed2: Float = rng4.seed;
                var seed5: Float = (seed2 * 16807.0) % 2147483647.0;
                rng4.seed = seed5;
                (new en.deco.DeadCorpse(this.level, px + (-12.0 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 24.0), py + hei)).init();
            }
        }
        for (dp in this.lmap.listDecoPlatforms(4, 512, 2263042)) {
            super.hfill(this.groupBackProps, this.spikeDeck, dp.cx, dp.cy, dp.wid, 0.3);
            super.hfill(this.groupBackProps, this.backBodyDeck, dp.cx, dp.cy, dp.wid, 0.5);
            super.hfill(this.groupFrontWalls, this.frontBodyDeck, dp.cx, dp.cy, dp.wid, 0.7);
        }
        var roomsWithBigArch: Array<Room> = ([] : Array<Room>);
        for (dp in this.lmap.listDecoPlatforms(11, 512, 2230274)) {
            var ceilY: Int = 0;
            for (cx in dp.cx...dp.cx + dp.wid) {
                var tmp: Int = this.lmap.getCeilY(cx, dp.cy, true, null);
                if (ceilY < tmp) {
                    ceilY = tmp;
                }
            }
            var can: Bool = true;
            var r: Room = this.lmap.getRoomAt(dp.cx, dp.cy);
            for (rba in roomsWithBigArch) {
                if (rba == r) {
                    can = false;
                }
            }
            if (dp.cy - ceilY >= 11 && can) {
                var rng5: Rand = this.rng;
                var dpCx: Float = dp.cx;
                var value3: Float = dp.cx + dp.wid - 11;
                var seed3: Float = rng5.seed;
                var seed6: Float = (seed3 * 16807.0) % 2147483647.0;
                rng5.seed = seed6;
                var cx = Std.int(dpCx + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * (value3 - dpCx));
                super.addTile(this.groupBackWallProps, "arche", cx, dp.cy, 0.0, 1.0, 0.0, 1.0, 262160, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var bg2: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/archeBigBg2.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.4, null, true, null, null);
        var fo2: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/fog.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.45, null, true, null, null);
        var bg1: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/archeBigBg1.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.5, null, true, null, null);
        var fo1: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/fog.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.55, null, true, null, null);
        var bg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/archeBigBg0.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.6, null, true, null, null);
        var fo0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/fog.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.65, null, true, null, null);
        var fg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/ossuary/archeBigFg.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.7, null, true, null, null);
        fo0.blendMode = fo1.blendMode = fo2.blendMode = h2d.BlendMode.Add;
        fo0.alpha = fo1.alpha = fo2.alpha = 0.25;
        (cast fg0.addShader(this.glowShader) : GlowKey);
        (cast bg0.addShader(this.glowShader) : GlowKey);
        (cast bg1.addShader(this.glowShader) : GlowKey);
        (cast bg2.addShader(this.glowShader) : GlowKey);
    }, null, null, null);
                roomsWithBigArch.push(r);
            }
        }
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.8;
        var threshold: Float = 0.66;
        var flags: Int = 16777216;
        for (y in 0...this.lmap.hei >> 1) {
            for (x in 0...this.lmap.wid >> 1) {
                var cx = x << 1;
                var cy = y << 1;
                var v: Float = 1.0 - Math.pow((this.lmap.blurredCols[cx + cy * this.lmap.wid] - 0.5) * 2.0, 1.5);
                if (v <= 0.1) {
                    continue;
                }
                var lmap4: LevelMap = this.lmap;
                var flag: Bool;
                if (lmap4.hasCollEq(cx, cy, 225, 1)) {
                    var lmap2: LevelMap = this.lmap;
                    flag = !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);
                } else {
                    flag = false;
                }
                var hasCollEq: Bool;
                if (flag) {
                    var lmap5: LevelMap = this.lmap;
                    hasCollEq = lmap5.hasCollEq(cx + 1, cy, 225, 1);
                } else {
                    hasCollEq = false;
                }
                var flag2: Bool;
                if (hasCollEq) {
                    var lmap6: LevelMap = this.lmap;
                    var rpNext = cx + 1;
                    flag2 = !(rpNext >= 0 && rpNext < lmap6.wid && cy >= 0 && cy < lmap6.hei && lmap6.collisions[rpNext + cy * lmap6.wid] & 64 != 0);
                } else {
                    flag2 = false;
                }
                var hasCollEq2: Bool;
                if (flag2) {
                    var lmap7: LevelMap = this.lmap;
                    hasCollEq2 = lmap7.hasCollEq(cx, cy + 1, 225, 1);
                } else {
                    hasCollEq2 = false;
                }
                var flag3: Bool;
                if (hasCollEq2) {
                    var lmap8: LevelMap = this.lmap;
                    var rpNext = cy + 1;
                    flag3 = !(cx >= 0 && cx < lmap8.wid && rpNext >= 0 && rpNext < lmap8.hei && lmap8.collisions[cx + rpNext * lmap8.wid] & 64 != 0);
                } else {
                    flag3 = false;
                }
                var hasCollEq3: Bool;
                if (flag3) {
                    var lmap9: LevelMap = this.lmap;
                    var n2: Int = cx + 1;
                    hasCollEq3 = lmap9.hasCollEq(n2, cy + 1, 225, 1);
                } else {
                    hasCollEq3 = false;
                }
                var flag4: Bool;
                if (hasCollEq3) {
                    var lmap10: LevelMap = this.lmap;
                    var n3: Int = cx + 1;
                    var rpNext = cy + 1;
                    flag4 = !(n3 >= 0 && n3 < lmap10.wid && rpNext >= 0 && rpNext < lmap10.hei && lmap10.collisions[n3 + rpNext * lmap10.wid] & 64 != 0);
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    var rpPerlin = (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5;
                    if (threshold < rpPerlin) {
                    var t: h2d.Tile = this.level.slib.getTileRandom("stampPipe", cast 0, cast 0, this.rng.random, null);
                    var rng6: Rand = this.rng;
                    var seed7: Float = (rng6.seed * 16807.0) % 2147483647.0;
                    rng6.seed = seed7;
                    if (((Std.int(seed7) & 1073741823) : Int) % 2 == 0) {
                        t.flipX();
                        t.dx = -Std.int(0.0 * t.width);
                        t.dy = -Std.int(0.0 * t.height);
                    }
                    super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                    }
                }
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.biomeOssuary(14100520);
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbBodySmoke: HSpriteBatch = this.sbBodySmoke;
        if (sbBodySmoke != null && sbBodySmoke.parent != null) {
            sbBodySmoke.parent.removeChild(sbBodySmoke);
        }
    }
}
