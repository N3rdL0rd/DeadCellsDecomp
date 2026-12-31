// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.heaps.SizedTileDecks.SizedTileDeck;
import libs.heaps.SizedTileDecks.SizedTileDecks;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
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
        for (dp in this.lmap.listDecoPlatforms(4, 512, 2263042)) {
            var pwid: Int = dp.wid * 24;
            var phei: Int = 75;
            var px: Int = dp.cx * 24;
            var py: Int = (dp.cy + 1) * 24;
            var phwid: Int;
            var t: { var hei: Int; var tile: h2d.Tile; var wid: Int; };
            if (dp.wid >= 2) {
                phwid = Std.int(dp.wid * 0.5 * 24.0);
                if (this.skullWallDecksL.length > 0) {
                    t = (this.skullWallDecksL : SizedTileDecks).getBestFit(phwid, phei);
                    if (t != null) {
                        super.addPixelTile(this.groupBackWallProps, t.tile, px, py, null, null, null, null, null, null);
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
                super.addPixelTile(this.groupBackWallProps, t.tile, px, py, null, null, null, null, null, null);
                pwid -= t.wid;
                px += t.wid;
            }
        }
        for (dp in this.lmap.listDecoPlatforms(4, 4194304, 2265090)) {
            var pwid: Int = dp.wid * 24;
            var phei: Int = 75;
            var px: Int = dp.cx * 24;
            var py: Int = dp.cy * 24;
            var phwid: Int;
            var t: { var hei: Int; var tile: h2d.Tile; var wid: Int; };
            if (dp.wid >= 2) {
                phwid = Std.int(dp.wid * 0.5 * 24.0);
                if (this.skullCeilingDecksL.length > 0) {
                    t = (this.skullCeilingDecksL : SizedTileDecks).getBestFit(phwid, phei);
                    if (t != null) {
                        super.addPixelTile(this.groupBackWallProps, t.tile, px, py, null, null, null, null, null, null);
                        pwid -= t.wid;
                        px += t.wid;
                    }
                }
                if (this.skullCeilingDecksR.length > 0) {
                    t = (this.skullCeilingDecksR : SizedTileDecks).getBestFit(phwid, phei);
                    if (t != null) {
                        super.addPixelTile(this.groupBackWallProps, t.tile, px + pwid - t.wid, py, null, null, null, null, null, null);
                        pwid -= t.wid;
                    }
                }
            }
            while (pwid > 0) {
                t = (this.skullCeilingDecks : SizedTileDecks).getBestFit(pwid, phei);
                if (t == null) {
                    break;
                }
                super.addPixelTile(this.groupBackWallProps, t.tile, px, py, null, null, null, null, null, null);
                pwid -= t.wid;
                px += t.wid;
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
                for (cy in r.y...r.y + r.hei) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var leftRX: Int;
                    leftRX = r.x - 1;
                    var decoGrid: Int = (leftRX >= 0 && leftRX < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[leftRX + cy * lmap5.wid] : 0);
                    if (decoGrid & 64 != 0) {
                        validLeft = false;
                    }
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var n2: Int;
                    n2 = r.x + r.wid;
                    var decoGrid2: Int = (n2 >= 0 && n2 < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[n2 + cy * lmap2.wid] : 0);
                    if (decoGrid2 & 64 != 0) {
                        validRight = false;
                    }
                    if (!validLeft && !validRight) {
                        break;
                    }
                }
                for (i in 0...3) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var n3: Int;
                    n3 = r.x + i;
                    var aboveRY: Int;
                    aboveRY = r.y - 1;
                    var decoGrid3: Int = (n3 >= 0 && n3 < lmap6.wid && aboveRY >= 0 && aboveRY < lmap6.hei ? lmap6.decoGrid[n3 + aboveRY * lmap6.wid] : 0);
                    if (decoGrid3 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var n5: Int;
                    n5 = r.x + i;
                    var n6: Int;
                    n6 = r.y + r.hei;
                    var decoGrid4: Int = (n5 >= 0 && n5 < lmap7.wid && n6 >= 0 && n6 < lmap7.hei ? lmap7.decoGrid[n5 + n6 * lmap7.wid] : 0);
                    if (decoGrid4 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var n7: Int;
                    n7 = r.x + r.wid - i - 1;
                    var aboveRY2: Int;
                    aboveRY2 = r.y - 1;
                    var decoGrid5: Int = (n7 >= 0 && n7 < lmap3.wid && aboveRY2 >= 0 && aboveRY2 < lmap3.hei ? lmap3.decoGrid[n7 + aboveRY2 * lmap3.wid] : 0);
                    if (decoGrid5 & 128 != 0) {
                        validRight = false;
                    }
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var n9: Int;
                    n9 = r.x + r.wid - i - 1;
                    var n10: Int;
                    n10 = r.y + r.hei;
                    var decoGrid6: Int = (n9 >= 0 && n9 < lmap4.wid && n10 >= 0 && n10 < lmap4.hei ? lmap4.decoGrid[n9 + n10 * lmap4.wid] : 0);
                    if (decoGrid6 & 128 != 0) {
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
                    var rng: Rand;
                    rng = this.rng;
                    var seed: Float;
                    seed = (rng.seed * 16807.0) % 2147483647.0;
                    rng.seed = seed;
                    if (((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 > 0.5) {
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
                var n: Int;
                n = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                var rng: Rand;
                rng = this.rng;
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                lightX = px + n * (((Std.int(seed) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                super.addTorch(lightX, lightY, null);
            }
        }
        var lmap: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var diff: Int = z.xmax - z.xmin;
        var diff2: Int = z.ymax - z.ymin;
        for (i2 in 0...diff2) {
            for (i3 in 0...diff) {
                var idx: Int;
                idx = zXmin + i3 + (zYmin + i2) * lmap.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap.decoGrid;
                var n5: Int;
                n5 = 1 << Type.enumIndex(wallUsed);
                var varrmw: Int;
                varrmw = decoGrid[idx];
                decoGrid[idx] = varrmw | n5;
            }
        }
    }

    public function addVault(z: DecoZone): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        var i: Int = 0;
        if (i < 0 || !levelSlib.groups.exists("vault") || (levelSlib.groups.get("vault") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "vault";
        }
        var frame: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("vault") : LibGroup).frames.length);
        var t: h2d.Tile = this.level.slib.getTile("vault", frame, 0.5, 1.0, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        super.addPixelTile(this.groupBackWallProps, t, px, py, 786432, null, null, null, null, null);
        if (fxLevelCandle != null && frame == 0) {
            var sbAlcovesTorches: HSpriteBatch = this.sbAlcovesTorches;
            if (sbAlcovesTorches.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                sbAlcovesTorches.tile.setTexture(fxLevelCandle.pages[0].innerTex);
            }
            var fx: HSpriteBE = new HSpriteBE(sbAlcovesTorches, fxLevelCandle, "fxCandleVault", 0);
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
            var animManager: AnimManager = fx._animManager;
            if (!animManager.destroyed && animManager.stack.length > 0) {
                var stack: Array<AnimInstance>;
                stack = cast animManager.stack;
                var n: Int;
                n = animManager.stack.length;
                n = animManager.stack.length - 1;
                stack[n].speed = 0.25;
            }
            super.addDecoLight(px, py - 24, "Lantern");
        }
    }

    public function addBone(z: DecoZone): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        var i: Int = 0;
        if (i < 0 || !levelSlib.groups.exists("skeletonBone") || (levelSlib.groups.get("skeletonBone") : LibGroup).frames.length <= 0) {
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
            var px2: Float = px;
            var py2: Float = py;
            super.addPixelTile(this.groupBackWallProps, t, px2, py2, 2, null, null, null, null, null);
            height -= t.height;
            py -= t.height;
        }
        if (height > 0) {
            t = this.level.slib.getTile("columnTile", 1, 0.5, 1.0, null);
            while (height >= t.height) {
                var px3: Float;
                px3 = px;
                var py3: Float;
                py3 = py;
                super.addPixelTile(this.groupBackWallProps, t, px3, py3, 2, null, null, null, null, null);
                height -= t.height;
                py -= t.height;
            }
        }
    }

    public override function clear(): Void {
        super.clear();
        if (this.sbAlcovesTorches != null) {
            var sbAlcovesTorchesChildren: Array<h2d.Object> = cast this.sbAlcovesTorches.children;
            var length: Int = sbAlcovesTorchesChildren.length;
            for (i in 0...length) {
                var e: h2d.Object;
                e = sbAlcovesTorchesChildren[i];
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var sbAlcovesTorches: HSpriteBatch = this.sbAlcovesTorches;
        if (sbAlcovesTorches != null && sbAlcovesTorches.parent != null) {
            sbAlcovesTorches.parent.removeChild(sbAlcovesTorches);
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }
}
