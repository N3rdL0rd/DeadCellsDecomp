// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoPlatform;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.heaps.SizedTileDecks.SizedTileDeck;
import libs.heaps.SizedTileDecks.SizedTileDecks;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;

class Crypt extends BiomeDisp {
    public var skullWallDecks: Array<SizedTileDeck>;
    public var skullWallDecksL: Array<SizedTileDeck>;
    public var skullWallDecksR: Array<SizedTileDeck>;
    public var skullCeilingDecks: Array<SizedTileDeck>;
    public var skullCeilingDecksL: Array<SizedTileDeck>;
    public var skullCeilingDecksR: Array<SizedTileDeck>;
    public var sbAlcovesTorches: HSpriteBatch;

    public function new(p: pr.Level, map: LevelMap) {
        super(p, map, null);
        this.fxTorch = "fxTorchGreen";
        this.skullWallDecks = SizedTileDecks.fromGroup(this.level.slib, "skullWall", 0.0, 1.0, null);
        this.skullWallDecksL = SizedTileDecks.fromGroup(this.level.slib, "skullWallLeft", 0.0, 1.0, null);
        this.skullWallDecksR = SizedTileDecks.fromGroup(this.level.slib, "skullWallRight", 0.0, 1.0, null);
        this.skullCeilingDecks = SizedTileDecks.fromGroup(this.level.slib, "skullCeiling", null, null, null);
        this.skullCeilingDecksL = SizedTileDecks.fromGroup(this.level.slib, "skullCeilingLeft", null, null, null);
        this.skullCeilingDecksR = SizedTileDecks.fromGroup(this.level.slib, "skullCeilingRight", null, null, null);
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null) {
            if (fxLevelCandle.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbAlcovesTorches = new HSpriteBatch(fxLevelCandle.pages[0], null);
            this.sbAlcovesTorches.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.sbAlcovesTorches, Const.DP_ROOM_WALLS_FX);
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var dp: DecoPlatform = null;
        var pwid: Int;
        var phei: Int;
        var px: Int;
        var py: Int;
        var phwid: Int;
        var t: { var hei: Int; var tile: h2d.Tile; var wid: Int; };
        for (dp_it in this.lmap.listDecoPlatforms(4, 512, 2263042)) {
            dp = dp_it;
            pwid = dp.wid * 24;
            phei = 75;
            var dpCx: Int;
            dpCx = dp.cx;
            px = dp.cx * 24;
            py = (dp.cy + 1) * 24;
            if (dp.wid >= 2) {
                phwid = Std.int(dp.wid * 0.5 * 24.0);
                if (this.skullWallDecksL.length > 0) {
                    t = (this.skullWallDecksL : SizedTileDecks).getBestFit(phwid, phei);
                    if (t != null) {
                        var var68: Float;
                        var68 = px;
                        super.addPixelTile(this.groupBackWallProps, t.tile, var68, py, null, null, null, null, null, null);
                        pwid -= t.wid;
                        px += t.wid;
                    }
                }
                if (this.skullWallDecksR.length > 0) {
                    t = (this.skullWallDecksR : SizedTileDecks).getBestFit(phwid, phei);
                    if (t != null) {
                        super.addPixelTile(this.groupBackWallProps, t.tile, px + pwid - t.wid, py, null, null, null, null, null, null);
                        pwid -= t.wid;
                    }
                }
            }
            while (pwid > 0) {
                t = (this.skullWallDecks : SizedTileDecks).getBestFit(pwid, phei);
                if (t == null) {
                    break;
                }
                var var98: Float;
                var98 = px;
                super.addPixelTile(this.groupBackWallProps, t.tile, var98, py, null, null, null, null, null, null);
                pwid -= t.wid;
                px += t.wid;
            }
        }
        for (dp in this.lmap.listDecoPlatforms(4, 4194304, 2265090)) {
            pwid = dp.wid * 24;
            phei = 75;
            var var125: Int;
            var125 = dp.cx;
            var125 = dp.cx * 24;
            py = dp.cy * 24;
            var var1912: Int;
            if (dp.wid >= 2) {
                phwid = Std.int(dp.wid * 0.5 * 24.0);
                var var1911: Int;
                if (this.skullCeilingDecksL.length > 0) {
                    t = (this.skullCeilingDecksL : SizedTileDecks).getBestFit(phwid, phei);
                    var var1910: Int;
                    if (t != null) {
                        super.addPixelTile(this.groupBackWallProps, t.tile, var125, py, null, null, null, null, null, null);
                        pwid -= t.wid;
                        px = var125 + t.wid;
                        var1910 = px;
                    } else {
                        var1910 = var125;
                    }
                    var1911 = var1910;
                } else {
                    var1911 = var125;
                }
                if (this.skullCeilingDecksR.length > 0) {
                    t = (this.skullCeilingDecksR : SizedTileDecks).getBestFit(phwid, phei);
                    if (t != null) {
                        super.addPixelTile(this.groupBackWallProps, t.tile, var1911 + pwid - t.wid, py, null, null, null, null, null, null);
                        pwid -= t.wid;
                    }
                }
                var1912 = var1911;
            } else {
                var1912 = var125;
            }
            while (pwid > 0) {
                t = (this.skullCeilingDecks : SizedTileDecks).getBestFit(pwid, phei);
                if (t == null) {
                    break;
                }
                super.addPixelTile(this.groupBackWallProps, t.tile, var1912, py, null, null, null, null, null, null);
                pwid -= t.wid;
                px = var1912 + t.wid;
            }
        }
        var ncolSelector: Selector = new Selector(0, 320, Compare.Equal, 64, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        for (r in rects) {
            if (r.wid >= 6 && r.hei >= 3) {
                var validLeft: Bool;
                validLeft = true;
                var validRight: Bool;
                validRight = true;
                var var208: Int;
                var208 = r.y + r.hei;
                for (cy in r.y...var208) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var var212: Int;
                    var212 = r.x - 1;
                    var var221: Int;
                    if (var212 >= 0 && var212 < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                        var221 = lmap5.decoGrid[var212 + cy * lmap5.wid];
                    } else {
                        var221 = 0;
                    }
                    if (var221 & 64 != 0) {
                        validLeft = false;
                    }
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var229: Int;
                    var229 = r.x + r.wid;
                    var var238: Int;
                    if (var229 >= 0 && var229 < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                        var238 = lmap2.decoGrid[var229 + cy * lmap2.wid];
                    } else {
                        var238 = 0;
                    }
                    if (var238 & 64 != 0) {
                        validRight = false;
                    }
                    if (!validLeft && !validRight) {
                        break;
                    }
                }
                for (i in 0...3) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var var250: Int;
                    var250 = r.x + i;
                    var var253: Int;
                    var253 = r.y - 1;
                    var var263: Int;
                    if (var250 >= 0 && var250 < lmap6.wid && var253 >= 0 && var253 < lmap6.hei) {
                        var263 = lmap6.decoGrid[var250 + var253 * lmap6.wid];
                    } else {
                        var263 = 0;
                    }
                    if (var263 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var var273: Int;
                    var273 = r.x + i;
                    var var276: Int;
                    var276 = r.y + r.hei;
                    var var285: Int;
                    if (var273 >= 0 && var273 < lmap7.wid && var276 >= 0 && var276 < lmap7.hei) {
                        var285 = lmap7.decoGrid[var273 + var276 * lmap7.wid];
                    } else {
                        var285 = 0;
                    }
                    if (var285 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var298: Int;
                    var298 = r.x + r.wid - i - 1;
                    var var301: Int;
                    var301 = r.y - 1;
                    var var309: Int;
                    if (var298 >= 0 && var298 < lmap3.wid && var301 >= 0 && var301 < lmap3.hei) {
                        var309 = lmap3.decoGrid[var298 + var301 * lmap3.wid];
                    } else {
                        var309 = 0;
                    }
                    if (var309 & 128 != 0) {
                        validRight = false;
                    }
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var322: Int;
                    var322 = r.x + r.wid - i - 1;
                    var var325: Int;
                    var325 = r.y + r.hei;
                    var var333: Int;
                    if (var322 >= 0 && var322 < lmap4.wid && var325 >= 0 && var325 < lmap4.hei) {
                        var333 = lmap4.decoGrid[var322 + var325 * lmap4.wid];
                    } else {
                        var333 = 0;
                    }
                    if (var333 & 128 != 0) {
                        validRight = false;
                    }
                    if (!validLeft && !validRight) {
                        break;
                    }
                }
                if (!validLeft && !validRight) {
                    continue;
                }
                if (validLeft && validRight && r.wid < 9) {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var347: Float;
                    var347 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var347;
                    if (((Std.int(var347) & 1073741823) : Int) % 10007 / 10007.0 > 0.5) {
                        validRight = false;
                    } else {
                        validLeft = false;
                    }
                }
                if (validLeft) {
                    this.addColumn(Std.int((r.x + 1.5) * 24.0), (r.y + r.hei) * 24, r.hei * 24);
                }
                if (validRight) {
                    this.addColumn(Std.int((r.x + r.wid - 1.5) * 24.0), (r.y + r.hei) * 24, r.hei * 24);
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (!z.hasGround && z.xmax - z.xmin >= 5 && z.ymax - z.ymin >= 5) {
            super.addRandomPixelTile(this.groupBackWallProps, "CircleWall", (z.xmax + z.xmin) * 0.5 * 24.0, (z.ymax + z.ymin) * 0.5 * 24.0, 0.5, 0.5, 262144, 262144, null, null, null, null, null);
        } else {
            if (z.hasGround) {
                if (z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
                    this.addAlcoves(z);
                } else {
                    if (z.xmax - z.xmin >= 5 && z.ymax - z.ymin >= 3) {
                        this.addVault(z);
                    } else {
                        if (z.xmax - z.xmin >= 3 && z.ymax - z.ymin >= 4) {
                            this.addBone(z);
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
            super.addPixelTile(this.groupBackWallProps, tile, px, floorY, null, 2048, null, null, null, null);
            var lightX: Int;
            if (i < nalcoves - 1) {
                lightX = px + (Std.int(tile.width + margin) >> 1);
                super.addTorch(lightX, lightY, null);
            }
            if (nalcoves == 1) {
                var var112: Int;
                var112 = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                var rng2: Rand;
                rng2 = this.rng;
                var var118: Float;
                var118 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var118;
                lightX = px + var112 * (((Std.int(var118) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                super.addTorch(lightX, lightY, null);
            }
        }
        var lmap2: LevelMap = this.lmap;
        var var47: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var var131: Int = z.xmax - z.xmin;
        var var135: Int = z.ymax - z.ymin;
        for (var136 in 0...var135) {
            for (var139 in 0...var131) {
                var var141: Int;
                var141 = zXmin + var139 + (zYmin + var136) * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var var144: Int;
                var144 = 1 << Type.enumIndex(var47);
                decoGrid2[var141] = decoGrid2[var141] | var144;
            }
        }
    }

    public function addVault(z: DecoZone): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        if (0 < 0 || !levelSlib.groups.exists("vault") || (levelSlib.groups.get("vault") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "vault";
        }
        var frame: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("vault") : LibGroup).frames.length);
        var t: h2d.Tile = this.level.slib.getTile("vault", frame, 0.5, 1.0, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        super.addPixelTile(this.groupBackWallProps, t, px, py, 786432, null, null, null, null, null);
        if (fxLevelCandle != null && frame == 0) {
            var sbAlcovesTorches2: HSpriteBatch = this.sbAlcovesTorches;
            if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                sbAlcovesTorches2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
            }
            var fx: HSpriteBE = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, "fxCandleVault", 0);
            var fxPivot: SpritePivot = fx.pivot;
            fxPivot.centerFactorX = 0.0;
            fxPivot.centerFactorY = 0.0;
            fxPivot.usingFactor = true;
            fxPivot.isUndefined = false;
            fx.updateTile();
            if (fx._animManager == null) {
                fx._animManager = new AnimManager(fx);
                if (fx.batch != null) {
                    fx.batch.hasUpdate = true;
                }
                if (fx.onAnimManAlloc != null) {
                    fx.onAnimManAlloc(fx._animManager);
                }
            }
            fx._animManager.play("fxCandleVault", 99999, null);
            var fxPivot2: SpritePivot = fx.pivot;
            fxPivot2.centerFactorX = 0.5;
            fxPivot2.centerFactorY = 1.0;
            fxPivot2.usingFactor = true;
            fxPivot2.isUndefined = false;
            fx.updateTile();
            fx.x = px;
            fx.y = py;
            if (fx._animManager == null) {
                fx._animManager = new AnimManager(fx);
                if (fx.batch != null) {
                    fx.batch.hasUpdate = true;
                }
                if (fx.onAnimManAlloc != null) {
                    fx.onAnimManAlloc(fx._animManager);
                }
            }
            var var111: AnimManager = fx._animManager;
            if (!var111.destroyed && var111.stack.length > 0) {
                var111.stack[var111.stack.length - 1].speed = 0.25;
            }
            super.addDecoLight(px, py - 24, "Lantern");
        }
    }

    public function addBone(z: DecoZone): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        if (0 < 0 || !levelSlib.groups.exists("skeletonBone") || (levelSlib.groups.get("skeletonBone") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "skeletonBone";
        }
        var frame: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("skeletonBone") : LibGroup).frames.length);
        var t: h2d.Tile = this.level.slib.getTile("skeletonBone", frame, 0.5, 1.0, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        super.addPixelTile(this.groupBackWallProps, t, px, py, 786432, 2048, null, null, null, null);
    }

    public function addColumn(px: Int, py: Int, height: Int): Void {
        var t: h2d.Tile = this.level.slib.getTile("columnTile", 0, 0.5, 1.0, null);
        while (height >= t.height) {
            var var20: Float = px;
            var var21: Float = py;
            super.addPixelTile(this.groupBackWallProps, t, var20, var21, 2, null, null, null, null, null);
            height -= t.height;
            py -= t.height;
        }
        if (height > 0) {
            t = this.level.slib.getTile("columnTile", 1, 0.5, 1.0, null);
            while (height >= t.height) {
                var var29: Float;
                var29 = px;
                var var30: Float;
                var30 = py;
                super.addPixelTile(this.groupBackWallProps, t, var29, var30, 2, null, null, null, null, null);
                height -= t.height;
                py -= t.height;
            }
        }
    }

    public override function clear(): Void {
        super.clear();
        if (this.sbAlcovesTorches != null) {
            var sbAlcovesTorchesChildren: Array<h2d.Object<Dynamic>> = cast this.sbAlcovesTorches.children;
            var length2: Int = sbAlcovesTorchesChildren.length;
            for (var6 in 0...length2) {
                var e: h2d.Object<Dynamic>;
                e = sbAlcovesTorchesChildren[var6];
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbAlcovesTorches2: HSpriteBatch = this.sbAlcovesTorches;
        if (sbAlcovesTorches2 != null && sbAlcovesTorches2.parent != null) {
            sbAlcovesTorches2.parent.removeChild(sbAlcovesTorches2);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }
}
