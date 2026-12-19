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
        var tex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tex.set_wrap(h3d.mat.Wrap.Repeat);
        var var13: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var13[0] = cast { inner: 16744576, outer: 16711680, animationTextureMask: tex };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var13);
        this.glowShader = new GlowKey(colorsData);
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
        s.speed__ = 0.04;
        (cast this.sbBodySmoke.addShader(s) : Foggy);
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var rx: Float = 0.0;
        var ry: Float = 1.0;
        var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (k.hasNext()) {
            var k1: String;
            k1 = k.next();
            var frames: Array<Dynamic> = (groups.get(k1) : LibGroup).frames;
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
            var var93: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var93;
            var leftFirst: Bool = ((Std.int(var93) & 1073741823) : Int) % 10007 / 10007.0 > 0.5;
            var t: h2d.Tile;
            if (leftFirst) {
                var min2: Int;
                min2 = Std.int(Math.min(remainingWid, 3.0));
                var var22: Bool;
                if (min2 >= 2) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var zXmin: Int;
                    zXmin = z.xmin;
                    var var106: Int;
                    var106 = z.ymax - thei;
                    var var112: Int;
                    if (zXmin >= 0 && zXmin < lmap2.wid && var106 >= 0 && var106 < lmap2.hei) {
                        var112 = lmap2.decoGrid[zXmin + var106 * lmap2.wid];
                    } else {
                        var112 = 0;
                    }
                    var22 = var112 & 65536 != 0;
                } else {
                    var22 = false;
                }
                var var27: Bool;
                if (var22) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var zXmin2: Int;
                    zXmin2 = z.xmin;
                    var var122: Int;
                    var122 = z.ymax - 1;
                    var var132: Int;
                    if (zXmin2 >= 0 && zXmin2 < lmap3.wid && var122 >= 0 && var122 < lmap3.hei) {
                        var132 = lmap3.decoGrid[zXmin2 + var122 * lmap3.wid];
                    } else {
                        var132 = 0;
                    }
                    var27 = var132 & 65536 != 0;
                } else {
                    var27 = false;
                }
                if (var27) {
                    var addTile2: h2d.Tile;
                    addTile2 = super.addTile(this.groupBackProps, "bodyStackLeft" + (min2 > 2 ? "Big" : "Medium"), z.xmin, z.ymax - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmin + 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmin += min2;
                    remainingWid -= min2 + 1;
                    var assetsFx: SpriteLib;
                    assetsFx = Assets.fx;
                    var sbAddProps2: HSpriteBatch;
                    sbAddProps2 = this.sbAddProps;
                    var var167: Null<Int>;
                    var167 = 0;
                    var var169: Null<Float>;
                    var169 = 0.5;
                    var var171: Null<Float>;
                    var171 = 0.5;
                    if (var171 == null) {
                        var171 = 0.0;
                    }
                    if (var169 == null) {
                        var169 = 0.0;
                    }
                    if (var167 == null) {
                        var167 = 0;
                    }
                    if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
                        sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
                    }
                    var hSpriteBE: HSpriteBE;
                    hSpriteBE = new HSpriteBE(sbAddProps2, assetsFx, "fxGlowRed", var167);
                    var pivot2: SpritePivot;
                    pivot2 = hSpriteBE.pivot;
                    pivot2.centerFactorX = cast(var169, Float);
                    pivot2.centerFactorY = cast(var171, Float);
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
                    sbBodySmoke2 = this.sbBodySmoke;
                    var var208: Null<Float>;
                    var208 = 0.0;
                    var var210: Null<Float>;
                    var210 = 1.0;
                    if (var210 == null) {
                        var210 = 0.0;
                    }
                    if (var208 == null) {
                        var208 = 0.0;
                    }
                    if (sbBodySmoke2.tile.isDisposed() && assetsCommon.pages.length == 1) {
                        sbBodySmoke2.tile.setTexture(assetsCommon.pages[0].innerTex);
                    }
                    var hSpriteBE2: HSpriteBE;
                    hSpriteBE2 = new HSpriteBE(sbBodySmoke2, assetsCommon, "smokeR", 0);
                    var pivot3: SpritePivot;
                    pivot3 = hSpriteBE2.pivot;
                    pivot3.centerFactorX = cast(var208, Float);
                    pivot3.centerFactorY = cast(var210, Float);
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    hSpriteBE2.updateTile();
                    hSpriteBE2.x = z.xmin * 24;
                    hSpriteBE2.y = z.ymax * 24;
                    hSpriteBE2.scaleX = addTile2.width / hSpriteBE2.t.width;
                    hSpriteBE2.scaleY = addTile2.height / hSpriteBE2.t.height;
                }
                var min3: Int;
                min3 = Std.int(Math.min(remainingWid, 3.0));
                var var280: Bool;
                if (min3 >= 2) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var263: Int;
                    var263 = z.xmax - 1;
                    var var265: Int;
                    var265 = z.ymax - thei;
                    var var273: Int;
                    if (var263 >= 0 && var263 < lmap4.wid && var265 >= 0 && var265 < lmap4.hei) {
                        var273 = lmap4.decoGrid[var263 + var265 * lmap4.wid];
                    } else {
                        var273 = 0;
                    }
                    var280 = var273 & 65536 != 0;
                } else {
                    var280 = false;
                }
                var var304: Bool;
                if (var280) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var var284: Int;
                    var284 = z.xmax - 1;
                    var var287: Int;
                    var287 = z.ymax - 1;
                    var var297: Int;
                    if (var284 >= 0 && var284 < lmap5.wid && var287 >= 0 && var287 < lmap5.hei) {
                        var297 = lmap5.decoGrid[var284 + var287 * lmap5.wid];
                    } else {
                        var297 = 0;
                    }
                    var304 = var297 & 65536 != 0;
                } else {
                    var304 = false;
                }
                if (var304) {
                    var addTile3: h2d.Tile;
                    addTile3 = super.addTile(this.groupBackProps, "bodyStackRight" + (min3 > 2 ? "Big" : "Medium"), z.xmax - 1, z.ymax - 1, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmax - 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmax -= min3;
                    remainingWid -= min3 + 1;
                    var assetsFx2: SpriteLib;
                    assetsFx2 = Assets.fx;
                    var sbAddProps3: HSpriteBatch;
                    sbAddProps3 = this.sbAddProps;
                    var var354: Null<Int>;
                    var354 = 0;
                    var var356: Null<Float>;
                    var356 = 0.5;
                    var var358: Null<Float>;
                    var358 = 0.5;
                    if (var358 == null) {
                        var358 = 0.0;
                    }
                    if (var356 == null) {
                        var356 = 0.0;
                    }
                    if (var354 == null) {
                        var354 = 0;
                    }
                    if (sbAddProps3.tile.isDisposed() && assetsFx2.pages.length == 1) {
                        sbAddProps3.tile.setTexture(assetsFx2.pages[0].innerTex);
                    }
                    var hSpriteBE3: HSpriteBE;
                    hSpriteBE3 = new HSpriteBE(sbAddProps3, assetsFx2, "fxGlowRed", var354);
                    var pivot4: SpritePivot;
                    pivot4 = hSpriteBE3.pivot;
                    pivot4.centerFactorX = cast(var356, Float);
                    pivot4.centerFactorY = cast(var358, Float);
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
                    sbBodySmoke3 = this.sbBodySmoke;
                    var var406: Null<Float>;
                    var406 = 1.0;
                    var var408: Null<Float>;
                    var408 = 1.0;
                    if (var408 == null) {
                        var408 = 0.0;
                    }
                    if (var406 == null) {
                        var406 = 0.0;
                    }
                    if (sbBodySmoke3.tile.isDisposed() && assetsCommon2.pages.length == 1) {
                        sbBodySmoke3.tile.setTexture(assetsCommon2.pages[0].innerTex);
                    }
                    var hSpriteBE4: HSpriteBE;
                    hSpriteBE4 = new HSpriteBE(sbBodySmoke3, assetsCommon2, "smokeL", 0);
                    var pivot5: SpritePivot;
                    pivot5 = hSpriteBE4.pivot;
                    pivot5.centerFactorX = cast(var406, Float);
                    pivot5.centerFactorY = cast(var408, Float);
                    pivot5.usingFactor = true;
                    pivot5.isUndefined = false;
                    hSpriteBE4.updateTile();
                    hSpriteBE4.x = z.xmax * 24;
                    hSpriteBE4.y = z.ymax * 24;
                    hSpriteBE4.scaleX = addTile3.width / hSpriteBE4.t.width;
                    hSpriteBE4.scaleY = addTile3.height / hSpriteBE4.t.height;
                }
            } else {
                var min4: Int;
                min4 = Std.int(Math.min(remainingWid, 3.0));
                var var480: Bool;
                if (min4 >= 2) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var var463: Int;
                    var463 = z.xmax - 1;
                    var var465: Int;
                    var465 = z.ymax - thei;
                    var var473: Int;
                    if (var463 >= 0 && var463 < lmap6.wid && var465 >= 0 && var465 < lmap6.hei) {
                        var473 = lmap6.decoGrid[var463 + var465 * lmap6.wid];
                    } else {
                        var473 = 0;
                    }
                    var480 = var473 & 65536 != 0;
                } else {
                    var480 = false;
                }
                var var504: Bool;
                if (var480) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var var484: Int;
                    var484 = z.xmax - 1;
                    var var487: Int;
                    var487 = z.ymax - 1;
                    var var497: Int;
                    if (var484 >= 0 && var484 < lmap7.wid && var487 >= 0 && var487 < lmap7.hei) {
                        var497 = lmap7.decoGrid[var484 + var487 * lmap7.wid];
                    } else {
                        var497 = 0;
                    }
                    var504 = var497 & 65536 != 0;
                } else {
                    var504 = false;
                }
                if (var504) {
                    var addTile4: h2d.Tile;
                    addTile4 = super.addTile(this.groupBackProps, "bodyStackRight" + (min4 > 2 ? "Big" : "Medium"), z.xmax - 1, z.ymax - 1, 1.0, 1.0, 1.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmax - 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmax -= min4;
                    remainingWid -= min4 + 1;
                    var assetsFx3: SpriteLib;
                    assetsFx3 = Assets.fx;
                    var sbAddProps4: HSpriteBatch;
                    sbAddProps4 = this.sbAddProps;
                    var var554: Null<Int>;
                    var554 = 0;
                    var var556: Null<Float>;
                    var556 = 0.5;
                    var var558: Null<Float>;
                    var558 = 0.5;
                    if (var558 == null) {
                        var558 = 0.0;
                    }
                    if (var556 == null) {
                        var556 = 0.0;
                    }
                    if (var554 == null) {
                        var554 = 0;
                    }
                    if (sbAddProps4.tile.isDisposed() && assetsFx3.pages.length == 1) {
                        sbAddProps4.tile.setTexture(assetsFx3.pages[0].innerTex);
                    }
                    var hSpriteBE5: HSpriteBE;
                    hSpriteBE5 = new HSpriteBE(sbAddProps4, assetsFx3, "fxGlowRed", var554);
                    var pivot6: SpritePivot;
                    pivot6 = hSpriteBE5.pivot;
                    pivot6.centerFactorX = cast(var556, Float);
                    pivot6.centerFactorY = cast(var558, Float);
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
                    sbBodySmoke4 = this.sbBodySmoke;
                    var var606: Null<Float>;
                    var606 = 1.0;
                    var var608: Null<Float>;
                    var608 = 1.0;
                    if (var608 == null) {
                        var608 = 0.0;
                    }
                    if (var606 == null) {
                        var606 = 0.0;
                    }
                    if (sbBodySmoke4.tile.isDisposed() && assetsCommon3.pages.length == 1) {
                        sbBodySmoke4.tile.setTexture(assetsCommon3.pages[0].innerTex);
                    }
                    var hSpriteBE6: HSpriteBE;
                    hSpriteBE6 = new HSpriteBE(sbBodySmoke4, assetsCommon3, "smokeL", 0);
                    var pivot7: SpritePivot;
                    pivot7 = hSpriteBE6.pivot;
                    pivot7.centerFactorX = cast(var606, Float);
                    pivot7.centerFactorY = cast(var608, Float);
                    pivot7.usingFactor = true;
                    pivot7.isUndefined = false;
                    hSpriteBE6.updateTile();
                    hSpriteBE6.x = z.xmax * 24;
                    hSpriteBE6.y = z.ymax * 24;
                    hSpriteBE6.scaleX = addTile4.width / hSpriteBE6.t.width;
                    hSpriteBE6.scaleY = addTile4.height / hSpriteBE6.t.height;
                }
                var min5: Int;
                min5 = Std.int(Math.min(remainingWid, 3.0));
                var var678: Bool;
                if (min5 >= 2) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var zXmin3: Int;
                    zXmin3 = z.xmin;
                    var var663: Int;
                    var663 = z.ymax - thei;
                    var var671: Int;
                    if (zXmin3 >= 0 && zXmin3 < lmap8.wid && var663 >= 0 && var663 < lmap8.hei) {
                        var671 = lmap8.decoGrid[zXmin3 + var663 * lmap8.wid];
                    } else {
                        var671 = 0;
                    }
                    var678 = var671 & 65536 != 0;
                } else {
                    var678 = false;
                }
                var var700: Bool;
                if (var678) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var zXmin4: Int;
                    zXmin4 = z.xmin;
                    var var683: Int;
                    var683 = z.ymax - 1;
                    var var693: Int;
                    if (zXmin4 >= 0 && zXmin4 < lmap9.wid && var683 >= 0 && var683 < lmap9.hei) {
                        var693 = lmap9.decoGrid[zXmin4 + var683 * lmap9.wid];
                    } else {
                        var693 = 0;
                    }
                    var700 = var693 & 65536 != 0;
                } else {
                    var700 = false;
                }
                if (var700) {
                    var addTile5: h2d.Tile;
                    addTile5 = super.addTile(this.groupBackProps, "bodyStackLeft" + (min5 > 2 ? "Big" : "Medium"), z.xmin, z.ymax - 1, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight((z.xmin + 1) * 24, (z.ymax - 1) * 24, "BodyStack");
                    xmin += min5;
                    remainingWid -= min5 + 1;
                    var assetsFx4: SpriteLib;
                    assetsFx4 = Assets.fx;
                    var sbAddProps5: HSpriteBatch;
                    sbAddProps5 = this.sbAddProps;
                    var var748: Null<Int>;
                    var748 = 0;
                    var var750: Null<Float>;
                    var750 = 0.5;
                    var var752: Null<Float>;
                    var752 = 0.5;
                    if (var752 == null) {
                        var752 = 0.0;
                    }
                    if (var750 == null) {
                        var750 = 0.0;
                    }
                    if (var748 == null) {
                        var748 = 0;
                    }
                    if (sbAddProps5.tile.isDisposed() && assetsFx4.pages.length == 1) {
                        sbAddProps5.tile.setTexture(assetsFx4.pages[0].innerTex);
                    }
                    var hSpriteBE7: HSpriteBE;
                    hSpriteBE7 = new HSpriteBE(sbAddProps5, assetsFx4, "fxGlowRed", var748);
                    var pivot8: SpritePivot;
                    pivot8 = hSpriteBE7.pivot;
                    pivot8.centerFactorX = cast(var750, Float);
                    pivot8.centerFactorY = cast(var752, Float);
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
                    sbBodySmoke5 = this.sbBodySmoke;
                    var var800: Null<Float>;
                    var800 = 0.0;
                    var var802: Null<Float>;
                    var802 = 1.0;
                    if (var802 == null) {
                        var802 = 0.0;
                    }
                    if (var800 == null) {
                        var800 = 0.0;
                    }
                    if (sbBodySmoke5.tile.isDisposed() && assetsCommon4.pages.length == 1) {
                        sbBodySmoke5.tile.setTexture(assetsCommon4.pages[0].innerTex);
                    }
                    var hSpriteBE8: HSpriteBE;
                    hSpriteBE8 = new HSpriteBE(sbBodySmoke5, assetsCommon4, "smokeR", 0);
                    var pivot9: SpritePivot;
                    pivot9 = hSpriteBE8.pivot;
                    pivot9.centerFactorX = cast(var800, Float);
                    pivot9.centerFactorY = cast(var802, Float);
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
                var var872: Bool;
                if (z.flags & 16 == 0) {
                    var rng3: Rand;
                    rng3 = this.rng;
                    var var862: Float;
                    var862 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var862;
                    var872 = ((Std.int(var862) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
                } else {
                    var872 = true;
                }
                if (var872) {
                    var big: Bool;
                    big = remainingWid >= 8;
                    var var65: Bool;
                    if (big) {
                        var rng4: Rand;
                        rng4 = this.rng;
                        var var879: Float;
                        var879 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = var879;
                        var65 = ((Std.int(var879) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
                    } else {
                        var65 = false;
                    }
                    if (var65) {
                        big = false;
                    }
                    var tname: String;
                    tname = "bodyStack";
                    var var3110: String;
                    if (big) {
                        var tname1: String;
                        tname1 = tname + "Big";
                        twid = 8;
                        var3110 = tname1;
                    } else {
                        tname = tname + "Medium";
                        twid = 5;
                        var3110 = tname;
                    }
                    var rng5: Rand;
                    rng5 = this.rng;
                    var var898: Float;
                    var898 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var898;
                    var cx: Int;
                    cx = xmin + ((Std.int(var898) & 1073741823) : Int) % ((xmax - twid - xmin + 1) : Int);
                    var cy: Int;
                    cy = z.ymax - 1;
                    t = super.addTile(this.groupBackProps, var3110, cx, cy, 0.0, 1.0, 0.0, 1.0, null, null, null, null, null, null);
                    super.addDecoLight(cx * 24 + (t.width >> 1), cy * 24, "BodyStack");
                    var assetsFx5: SpriteLib;
                    assetsFx5 = Assets.fx;
                    var sbAddProps6: HSpriteBatch;
                    sbAddProps6 = this.sbAddProps;
                    var var939: Null<Int>;
                    var939 = 0;
                    var var941: Null<Float>;
                    var941 = 0.5;
                    var var943: Null<Float>;
                    var943 = 0.5;
                    if (var943 == null) {
                        var943 = 0.0;
                    }
                    if (var941 == null) {
                        var941 = 0.0;
                    }
                    if (var939 == null) {
                        var939 = 0;
                    }
                    if (sbAddProps6.tile.isDisposed() && assetsFx5.pages.length == 1) {
                        sbAddProps6.tile.setTexture(assetsFx5.pages[0].innerTex);
                    }
                    var hSpriteBE9: HSpriteBE;
                    hSpriteBE9 = new HSpriteBE(sbAddProps6, assetsFx5, "fxGlowRed", var939);
                    var pivot10: SpritePivot;
                    pivot10 = hSpriteBE9.pivot;
                    pivot10.centerFactorX = cast(var941, Float);
                    pivot10.centerFactorY = cast(var943, Float);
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
                    var var988: Null<Float>;
                    var988 = 0.5;
                    var var990: Null<Float>;
                    var990 = 1.0;
                    if (var990 == null) {
                        var990 = 0.0;
                    }
                    if (var988 == null) {
                        var988 = 0.0;
                    }
                    if (sbBodySmoke6.tile.isDisposed() && assetsCommon5.pages.length == 1) {
                        sbBodySmoke6.tile.setTexture(assetsCommon5.pages[0].innerTex);
                    }
                    var e: HSpriteBE;
                    e = new HSpriteBE(sbBodySmoke6, assetsCommon5, "smokeS", 0);
                    var ePivot: SpritePivot;
                    ePivot = e.pivot;
                    ePivot.centerFactorX = cast(var988, Float);
                    ePivot.centerFactorY = cast(var990, Float);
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
                var var100: Int;
                var100 = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                var rng2: Rand;
                rng2 = this.rng;
                var var106: Float;
                var106 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var106;
                lightX = px + var100 * (((Std.int(var106) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                this.addWallLight(r, lightX, lightY);
            }
        }
        var lmap2: LevelMap = this.lmap;
        var var40: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var var117: Int = z.xmax - z.xmin;
        var var121: Int = z.ymax - z.ymin;
        for (var122 in 0...var121) {
            for (var125 in 0...var117) {
                var var127: Int;
                var127 = zXmin + var125 + (zYmin + var122) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var var130: Int;
                var130 = 1 << Type.enumIndex(var40);
                decoGrid2[var127] = decoGrid2[var127] | var130;
            }
        }
    }

    public function addSmallArch(z: DecoZone): Void {
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        super.addTile(this.groupBackWallProps, "archeSmall", cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var bg2: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/archeBigBg2.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.4, null, true, null, null);
        var bg1: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/archeBigBg1.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.5, null, true, null, null);
        var bg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/archeBigBg0.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.6, null, true, null, null);
        var fg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/archeBigFg.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.7, null, true, null, null);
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
        var dp: DecoPlatform = null;
        var cy: Int;
        var cx: Int;
        var hei: Int;
        var var43: Float;
        for (dp_it in this.lmap.listDecoPlatforms(4, 4194304, 4096)) {
            dp = dp_it;
            cy = dp.cy;
            var var13: Int;
            var13 = dp.cx;
            var13 = dp.cx + 1;
            var var18: Int;
            var18 = dp.cx;
            var18 = dp.cx + dp.wid;
            for (cx in var13...var18) {
                var px: Int;
                px = cx * 24;
                var py: Int;
                py = cy * 24;
                var cMaxHei: Int;
                cMaxHei = this.lmap.getGroundY(cx, cy) - dp.cy;
                var pMaxHei: Int;
                pMaxHei = cMaxHei * 24;
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var91: Int;
                var91 = cy + (cMaxHei >> 1);
                var var99: Int;
                if (cx >= 0 && cx < lmap3.wid && cy + (cMaxHei >> 1) >= 0 && cy + (cMaxHei >> 1) < lmap3.hei) {
                    var99 = lmap3.decoGrid[cx + var91 * lmap3.wid];
                } else {
                    var99 = 0;
                }
                if (var99 & 2 != 0 || cMaxHei < 5) {
                    continue;
                }
                var rng2: Rand;
                rng2 = this.rng;
                var var33: Float;
                var33 = rng2.seed;
                var33 = rng2.seed * 16807.0;
                var33 %= 2147483647.0;
                rng2.seed = var33;
                var var35: Float;
                var35 = ((Std.int(var33) & 1073741823) : Int) % 10007;
                var35 /= 10007.0;
                if (var35 < 0.75) {
                    continue;
                }
                var rng3: Rand;
                rng3 = this.rng;
                var35 = pMaxHei;
                var35 *= 0.25;
                var var36: Float;
                var36 = rng3.seed;
                var36 = rng3.seed * 16807.0;
                var36 %= 2147483647.0;
                rng3.seed = var36;
                hei = Std.int(var35 + ((Std.int(var36) & 1073741823) : Int) % 10007 / 10007.0 * (pMaxHei * 0.75 - var35));
                var rng4: Rand;
                rng4 = this.rng;
                var seed2: Float;
                seed2 = rng4.seed;
                var var127: Float;
                var127 = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = var127;
                var level2: pr.Level;
                level2 = this.level;
                var var128: Float;
                var128 = px;
                var43 = ((Std.int(var127) & 1073741823) : Int) % 10007;
                var43 /= 10007.0;
                var43 *= 24.0;
                (new en.deco.DeadCorpse(level2, var128 + (-12.0 + var43), py + hei)).init();
            }
        }
        var dp: DecoPlatform = null;
        for (dp_it in this.lmap.listDecoPlatforms(4, 512, 2263042)) {
            dp = dp_it;
            super.hfill(this.groupBackProps, this.spikeDeck, dp.cx, dp.cy, dp.wid, 0.3);
            super.hfill(this.groupBackProps, this.backBodyDeck, dp.cx, dp.cy, dp.wid, 0.5);
            super.hfill(this.groupFrontWalls, this.frontBodyDeck, dp.cx, dp.cy, dp.wid, 0.7);
        }
        var roomsWithBigArch: Array<Room> = ([] : Array<Room>);
        for (dp in this.lmap.listDecoPlatforms(11, 512, 2230274)) {
            var ceilY: Int;
            ceilY = 0;
            var var174: Int;
            var174 = dp.cx + dp.wid;
            for (cx in dp.cx...var174) {
                var tmp: Int;
                tmp = this.lmap.getCeilY(cx, dp.cy, true, null);
                if (ceilY < tmp) {
                    ceilY = tmp;
                }
            }
            var can: Bool;
            can = true;
            var r: Room;
            r = this.lmap.getRoomAt(dp.cx, dp.cy);
            for (rba in roomsWithBigArch) {
                if (rba == r) {
                    can = false;
                }
            }
            if (dp.cy - ceilY >= 11 && can) {
                var rng5: Rand;
                rng5 = this.rng;
                var dpCx: Float;
                dpCx = dp.cx;
                var var196: Float;
                var196 = dp.cx + dp.wid - 11;
                var seed3: Float;
                seed3 = rng5.seed;
                var var201: Float;
                var201 = (rng5.seed * 16807.0) % 2147483647.0;
                rng5.seed = var201;
                var43 = ((Std.int(var201) & 1073741823) : Int) % 10007;
                var43 /= 10007.0;
                var43 *= var196 - dpCx;
                cx = Std.int(dpCx + var43);
                super.addTile(this.groupBackWallProps, "arche", cx, dp.cy, 0.0, 1.0, 0.0, 1.0, 262160, null, function(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float) {
        var bg2: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/archeBigBg2.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.4, null, true, null, null);
        var fo2: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/fog.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.45, null, true, null, null);
        var bg1: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/archeBigBg1.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.5, null, true, null, null);
        var fo1: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/fog.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.55, null, true, null, null);
        var bg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/archeBigBg0.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.6, null, true, null, null);
        var fo0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/fog.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.65, null, true, null, null);
        var fg0: h2d.Bitmap = this.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/ossuary/archeBigFg.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.7, null, true, null, null);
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
        var var217: Int = this.lmap.hei >> 1;
        for (y in 0...var217) {
            var var222: Int;
            var222 = this.lmap.wid >> 1;
            for (x in 0...var222) {
                cx = x << 1;
                cy = y << 1;
                var v: Float;
                v = 1.0 - Math.pow((this.lmap.blurredCols[cx + cy * this.lmap.wid] - 0.5) * 2.0, 1.5);
                if (v <= 0.1) {
                    continue;
                }
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var var271: Bool;
                if (cx < 0 || cx >= lmap4.wid || cy < 0 || cy >= lmap4.hei || lmap4.collisions[cx + cy * lmap4.wid] & 225 == 1) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var271 = !(cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0);
                } else {
                    var271 = false;
                }
                var var72: Bool;
                if (var271) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var72 = cx + 1 < 0 || cx + 1 >= lmap5.wid || cy < 0 || cy >= lmap5.hei || lmap5.collisions[cx + 1 + cy * lmap5.wid] & 225 == 1;
                } else {
                    var72 = false;
                }
                var var309: Bool;
                if (var72) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var309 = !(cx + 1 >= 0 && cx + 1 < lmap6.wid && cy >= 0 && cy < lmap6.hei && lmap6.collisions[cx + 1 + cy * lmap6.wid] & 64 != 0);
                } else {
                    var309 = false;
                }
                var var75: Bool;
                if (var309) {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var75 = cx < 0 || cx >= lmap7.wid || cy + 1 < 0 || cy + 1 >= lmap7.hei || lmap7.collisions[cx + (cy + 1) * lmap7.wid] & 225 == 1;
                } else {
                    var75 = false;
                }
                var var348: Bool;
                if (var75) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var348 = !(cx >= 0 && cx < lmap8.wid && cy + 1 >= 0 && cy + 1 < lmap8.hei && lmap8.collisions[cx + (cy + 1) * lmap8.wid] & 64 != 0);
                } else {
                    var348 = false;
                }
                var var77: Bool;
                if (var348) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var var351: Int;
                    var351 = cx + 1;
                    var77 = var351 < 0 || var351 >= lmap9.wid || cy + 1 < 0 || cy + 1 >= lmap9.hei || lmap9.collisions[var351 + (cy + 1) * lmap9.wid] & 225 == 1;
                } else {
                    var77 = false;
                }
                var var390: Bool;
                if (var77) {
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    var var371: Int;
                    var371 = cx + 1;
                    var390 = !(var371 >= 0 && var371 < lmap10.wid && cy + 1 >= 0 && cy + 1 < lmap10.hei && lmap10.collisions[var371 + (cy + 1) * lmap10.wid] & 64 != 0);
                } else {
                    var390 = false;
                }
                if (var390 && threshold < (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.5) {
                    var t: h2d.Tile;
                    t = this.level.slib.getTileRandom("stampPipe", cast 0, cast 0, this.rng.random, null);
                    var rng6: Rand;
                    rng6 = this.rng;
                    var var411: Float;
                    var411 = (rng6.seed * 16807.0) % 2147483647.0;
                    rng6.seed = var411;
                    if (((Std.int(var411) & 1073741823) : Int) % 2 == 0) {
                        t.flipX();
                        t.dx = -Std.int(0.0 * t.width);
                        t.dy = -Std.int(0.0 * t.height);
                    }
                    super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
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
        var sbBodySmoke2: HSpriteBatch = this.sbBodySmoke;
        if (sbBodySmoke2 != null && sbBodySmoke2.parent != null) {
            sbBodySmoke2.parent.removeChild(sbBodySmoke2);
        }
    }
}
