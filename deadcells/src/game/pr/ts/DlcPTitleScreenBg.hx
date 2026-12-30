// This file has been completely decompiled.
package pr.ts;

import libs.Process;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.Cooldown;
import libs.Cooldown.__ClosureCtx_20564;
import libs.Cooldown.__ClosureCtx_8229;
import libs.Cooldown.CdInst;
class DlcPTitleScreenBg extends pr.TitleScreenBgBase {
    public var gameOverVersion: Bool;
    public var sb_fxSmoke: HSpriteBatch;
    public var sb_frontGrass: HSpriteBatch;
    public var sb_bats: HSpriteBatch;
    public var layer: h2d.Layers;
    public var frontRock: HSprite;
    public var pineTreeFront1: HSprite;
    public var pineTreeFront2: HSprite;
    public var pineTreeFront3: HSprite;
    public var pineTreeMid1: HSprite;
    public var pineTreeMid2: HSprite;
    public var pineTreeBack1: HSprite;
    public var lightWindow: HSprite;
    public var castle: HSprite;
    public var mountainBG: HSprite;
    public var lowCloudsBack: HSprite;
    public var lowCloudsFront: HSprite;
    public var topClouds: HSprite;
    public var windInfluenceObj: Array<{ var e: HSprite; var r: Float; var rotPow: Float; var sXPow: Float; var sYPow: Float; }>;
    public var birds: Array<{ var e: HSprite; var ox: Float; var oy: Float; var x: Float; var y: Float; }>;
    public var grass: Array<{ var alpha: Float; var dr: Float; var e: HSpriteBE; var ox: Float; var oy: Float; var r: Float; var s: Float; }>;

    public function new(wrapper: h2d.Object<Dynamic>, titleLib: SpriteLib, gameOverVersion: Bool = false) {
        this.gameOverVersion = false;
        super(wrapper, titleLib);
        this.gameOverVersion = gameOverVersion;
        this.layer = new h2d.Layers(wrapper);
        var hSprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "tilteFrontPineTree_DLCP", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: libs.heaps.slib.SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.front = hSprite;
        var hSprite2: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "tilteFrontRock_DLCP", 0, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: libs.heaps.slib.SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.frontRock = hSprite2;
        var hSprite3: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "PineTree1", 0, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: libs.heaps.slib.SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.pineTreeFront1 = hSprite3;
        var hSprite4: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "PineTree2", 0, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: libs.heaps.slib.SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.pineTreeFront2 = hSprite4;
        var hSprite5: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "PineTree3", 0, null);
        if (null != null) {
            null.addChild(hSprite5);
        }
        var pivot6: libs.heaps.slib.SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
        }
        this.pineTreeFront3 = hSprite5;
        var hSprite6: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "PineTree4", 0, null);
        if (null != null) {
            null.addChild(hSprite6);
        }
        var pivot7: libs.heaps.slib.SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = 0.0;
        pivot7.centerFactorY = 0.0;
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (null != null) {
            hSprite6.smooth = null;
        }
        this.pineTreeMid1 = hSprite6;
        var hSprite7: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "PineTree5", 0, null);
        if (null != null) {
            null.addChild(hSprite7);
        }
        var pivot8: libs.heaps.slib.SpritePivot = hSprite7.pivot;
        pivot8.centerFactorX = 0.0;
        pivot8.centerFactorY = 0.0;
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        if (null != null) {
            hSprite7.smooth = null;
        }
        this.pineTreeMid2 = hSprite7;
        var hSprite8: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "tilteBGPineTree3_DLCP", 0, null);
        if (null != null) {
            null.addChild(hSprite8);
        }
        var pivot9: libs.heaps.slib.SpritePivot = hSprite8.pivot;
        pivot9.centerFactorX = 0.0;
        pivot9.centerFactorY = 0.0;
        pivot9.usingFactor = true;
        pivot9.isUndefined = false;
        if (null != null) {
            hSprite8.smooth = null;
        }
        this.pineTreeBack1 = hSprite8;
        var hSprite9: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "lightPixel", 0, null);
        if (null != null) {
            null.addChild(hSprite9);
        }
        var pivot10: libs.heaps.slib.SpritePivot = hSprite9.pivot;
        pivot10.centerFactorX = 0.0;
        pivot10.centerFactorY = 0.0;
        pivot10.usingFactor = true;
        pivot10.isUndefined = false;
        if (null != null) {
            hSprite9.smooth = null;
        }
        this.lightWindow = hSprite9;
        var hSprite10: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "castle_DLCP", 0, null);
        if (null != null) {
            null.addChild(hSprite10);
        }
        var pivot11: libs.heaps.slib.SpritePivot = hSprite10.pivot;
        pivot11.centerFactorX = 0.0;
        pivot11.centerFactorY = 0.0;
        pivot11.usingFactor = true;
        pivot11.isUndefined = false;
        if (null != null) {
            hSprite10.smooth = null;
        }
        this.castle = hSprite10;
        var hSprite11: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "mountainBG_DLCP", 0, null);
        if (null != null) {
            null.addChild(hSprite11);
        }
        var pivot12: libs.heaps.slib.SpritePivot = hSprite11.pivot;
        pivot12.centerFactorX = 0.0;
        pivot12.centerFactorY = 0.0;
        pivot12.usingFactor = true;
        pivot12.isUndefined = false;
        if (null != null) {
            hSprite11.smooth = null;
        }
        this.mountainBG = hSprite11;
        var hSprite12: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "clouds002_DLCP", 0, null);
        if (null != null) {
            null.addChild(hSprite12);
        }
        var pivot13: libs.heaps.slib.SpritePivot = hSprite12.pivot;
        pivot13.centerFactorX = 0.0;
        pivot13.centerFactorY = 0.0;
        pivot13.usingFactor = true;
        pivot13.isUndefined = false;
        if (null != null) {
            hSprite12.smooth = null;
        }
        this.lowCloudsFront = hSprite12;
        var hSprite13: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "clouds001_DLCP", 0, null);
        if (null != null) {
            null.addChild(hSprite13);
        }
        var pivot14: libs.heaps.slib.SpritePivot = hSprite13.pivot;
        pivot14.centerFactorX = 0.0;
        pivot14.centerFactorY = 0.0;
        pivot14.usingFactor = true;
        pivot14.isUndefined = false;
        if (null != null) {
            hSprite13.smooth = null;
        }
        this.lowCloudsBack = hSprite13;
        var hSprite14: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "clouds003_DLCP", 0, null);
        if (null != null) {
            null.addChild(hSprite14);
        }
        var pivot15: libs.heaps.slib.SpritePivot = hSprite14.pivot;
        pivot15.centerFactorX = 0.0;
        pivot15.centerFactorY = 0.0;
        pivot15.usingFactor = true;
        pivot15.isUndefined = false;
        if (null != null) {
            hSprite14.smooth = null;
        }
        this.topClouds = hSprite14;
        var hSprite15: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(titleLib, "titleScreen_DLCP", 0, null);
        if (null != null) {
            null.addChild(hSprite15);
        }
        var pivot16: libs.heaps.slib.SpritePivot = hSprite15.pivot;
        pivot16.centerFactorX = 0.0;
        pivot16.centerFactorY = 0.0;
        pivot16.usingFactor = true;
        pivot16.isUndefined = false;
        if (null != null) {
            hSprite15.smooth = null;
        }
        this.bg = hSprite15;
        this.initTitleScreen();
        super.onResize();
    }

    public override function initTitleScreen(): Void {
        var grassCount: Int = 30;
        this.grass = ([] : Array<{ var alpha: Float; var dr: Float; var e: HSpriteBE; var ox: Float; var oy: Float; var r: Float; var s: Float; }>);
        this.windInfluenceObj = ([] : Array<{ var e: HSprite; var r: Float; var rotPow: Float; var sXPow: Float; var sYPow: Float; }>);
        this.birds = ([] : Array<{ var e: HSprite; var ox: Float; var oy: Float; var x: Float; var y: Float; }>);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sb_fxSmoke = new HSpriteBatch(assetsFx.pages[0], null);
        this.sb_fxSmoke.hasRotationScale = true;
        this.sb_fxSmoke.blendMode = h2d.BlendMode.Add;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sb_bats = new HSpriteBatch(assetsGameElements.pages[0], null);
        this.sb_bats.hasRotationScale = true;
        {
            var sb_bats2: HSpriteBatch = this.sb_bats;
            sb_bats2.posChanged = true;
            sb_bats2.x = this.wrapper.x;
        }
        {
            var sb_bats3: HSpriteBatch = this.sb_bats;
            sb_bats3.posChanged = true;
            sb_bats3.y = this.wrapper.y;
        }
        var sb_bats4: HSpriteBatch = this.sb_bats;
        var var103: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var179: Float = var103 / ({
        var bg2: HSprite = this.bg;
        var var29: h2d.col.IPoint;
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData2: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData2.x, frameData2.y);
            bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var29 = new h2d.col.IPoint();
            var checkedPivot = bg2.pivot;
            if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                var29.x = -Std.int(bg2.pivot.coordX + realX2);
                var29.y = -Std.int(bg2.pivot.coordY + realY2);
            } else {
                var checkedPivot2 = bg2.pivot;
                if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                    var29.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                    var29.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg2.rawTile.width;
            var rawTileHeight: Float = bg2.rawTile.height;
            var29 = new h2d.col.IPoint();
            var checkedPivot3 = bg2.pivot;
            if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                var29.x = -Std.int(bg2.pivot.coordX);
                var29.y = -Std.int(bg2.pivot.coordY);
            } else {
                var checkedPivot4 = bg2.pivot;
                if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                    var29.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                    var29.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                }
            }
        }
        bg2.rawTile.dx = var29.x;
        bg2.rawTile.dy = var29.y;
        bg2.rawTile;
        }).width;
        var var184: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var274: Float = var184 / ({
        var bg3: HSprite = this.bg;
        var var204: h2d.col.IPoint;
        if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
            var frameData3: FrameData = bg3.frameData;
            bg3.rawTile.setPosition(frameData3.x, frameData3.y);
            bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var204 = new h2d.col.IPoint();
            var checkedPivot5 = bg3.pivot;
            if (!checkedPivot5.isUndefined && !checkedPivot5.usingFactor) {
                var204.x = -Std.int(bg3.pivot.coordX + realX3);
                var204.y = -Std.int(bg3.pivot.coordY + realY3);
            } else {
                var checkedPivot6 = bg3.pivot;
                if (!checkedPivot6.isUndefined && checkedPivot6.usingFactor) {
                    var204.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                    var204.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = bg3.rawTile.width;
            var rawTileHeight2: Float = bg3.rawTile.height;
            var204 = new h2d.col.IPoint();
            var checkedPivot7 = bg3.pivot;
            if (!checkedPivot7.isUndefined && !checkedPivot7.usingFactor) {
                var204.x = -Std.int(bg3.pivot.coordX);
                var204.y = -Std.int(bg3.pivot.coordY);
            } else {
                var checkedPivot8 = bg3.pivot;
                if (!checkedPivot8.isUndefined && checkedPivot8.usingFactor) {
                    var204.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                    var204.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                }
            }
        }
        bg3.rawTile.dx = var204.x;
        bg3.rawTile.dy = var204.y;
        bg3.rawTile;
        }).height;
        sb_bats4.posChanged = true;
        var var276: Float = (var274 < var179 ? var179 : var274);
        sb_bats4.scaleX = var276;
        var sb_bats5: HSpriteBatch = this.sb_bats;
        var var282: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var var375: Float = var282 / ({
        var bg4: HSprite = this.bg;
        var var304: h2d.col.IPoint;
        if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
            var frameData4: FrameData = bg4.frameData;
            bg4.rawTile.setPosition(frameData4.x, frameData4.y);
            bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var304 = new h2d.col.IPoint();
            var checkedPivot9 = bg4.pivot;
            if (!checkedPivot9.isUndefined && !checkedPivot9.usingFactor) {
                var304.x = -Std.int(bg4.pivot.coordX + realX4);
                var304.y = -Std.int(bg4.pivot.coordY + realY4);
            } else {
                var checkedPivot10 = bg4.pivot;
                if (!checkedPivot10.isUndefined && checkedPivot10.usingFactor) {
                    var304.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                    var304.y = -Std.int(realHei4 * bg4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = bg4.rawTile.width;
            var rawTileHeight3: Float = bg4.rawTile.height;
            var304 = new h2d.col.IPoint();
            var checkedPivot11 = bg4.pivot;
            if (!checkedPivot11.isUndefined && !checkedPivot11.usingFactor) {
                var304.x = -Std.int(bg4.pivot.coordX);
                var304.y = -Std.int(bg4.pivot.coordY);
            } else {
                var checkedPivot12 = bg4.pivot;
                if (!checkedPivot12.isUndefined && checkedPivot12.usingFactor) {
                    var304.x = -Std.int(rawTileWidth3 * bg4.pivot.centerFactorX);
                    var304.y = -Std.int(rawTileHeight3 * bg4.pivot.centerFactorY);
                }
            }
        }
        bg4.rawTile.dx = var304.x;
        bg4.rawTile.dy = var304.y;
        bg4.rawTile;
        }).width;
        var var380: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var473: Float = var380 / ({
        var bg5: HSprite = this.bg;
        var var402: h2d.col.IPoint;
        if (!bg5.destroyed && bg5.lib != null && bg5.groupName != null && bg5.frameData != null) {
            var frameData5: FrameData = bg5.frameData;
            bg5.rawTile.setPosition(frameData5.x, frameData5.y);
            bg5.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var402 = new h2d.col.IPoint();
            var checkedPivot13 = bg5.pivot;
            if (!checkedPivot13.isUndefined && !checkedPivot13.usingFactor) {
                var402.x = -Std.int(bg5.pivot.coordX + realX5);
                var402.y = -Std.int(bg5.pivot.coordY + realY5);
            } else {
                var checkedPivot14 = bg5.pivot;
                if (!checkedPivot14.isUndefined && checkedPivot14.usingFactor) {
                    var402.x = -Std.int(realWid5 * bg5.pivot.centerFactorX + realX5);
                    var402.y = -Std.int(realHei5 * bg5.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = bg5.rawTile.width;
            var rawTileHeight4: Float = bg5.rawTile.height;
            var402 = new h2d.col.IPoint();
            var checkedPivot15 = bg5.pivot;
            if (!checkedPivot15.isUndefined && !checkedPivot15.usingFactor) {
                var402.x = -Std.int(bg5.pivot.coordX);
                var402.y = -Std.int(bg5.pivot.coordY);
            } else {
                var checkedPivot16 = bg5.pivot;
                if (!checkedPivot16.isUndefined && checkedPivot16.usingFactor) {
                    var402.x = -Std.int(rawTileWidth4 * bg5.pivot.centerFactorX);
                    var402.y = -Std.int(rawTileHeight4 * bg5.pivot.centerFactorY);
                }
            }
        }
        bg5.rawTile.dx = var402.x;
        bg5.rawTile.dy = var402.y;
        bg5.rawTile;
        }).height;
        sb_bats5.posChanged = true;
        var var475: Float = (var473 < var375 ? var375 : var473);
        sb_bats5.scaleY = var475;
        Main.ME.root.addChildAt(this.sb_bats, Const.ROOT_DP_MAIN);
        var titleLib3: SpriteLib = this.titleLib;
        if (titleLib3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sb_frontGrass = new HSpriteBatch(titleLib3.pages[0], null);
        this.sb_frontGrass.hasRotationScale = true;
        this.layer.addChildAt(this.front, 65);
        this.layer.addChildAt(this.sb_frontGrass, 62);
        this.layer.addChildAt(this.frontRock, 60);
        this.layer.addChildAt(this.pineTreeFront1, 50);
        this.layer.addChildAt(this.pineTreeFront2, 45);
        this.layer.addChildAt(this.pineTreeFront3, 40);
        this.layer.addChildAt(this.sb_fxSmoke, 37);
        this.layer.addChildAt(this.pineTreeMid1, 35);
        this.layer.addChildAt(this.pineTreeMid2, 30);
        this.layer.addChildAt(this.pineTreeBack1, 25);
        this.layer.addChildAt(this.lightWindow, 82);
        this.layer.addChildAt(this.castle, 20);
        this.layer.addChildAt(this.mountainBG, 17);
        this.layer.addChildAt(this.lowCloudsFront, 15);
        this.layer.addChildAt(this.lowCloudsBack, 10);
        this.layer.addChildAt(this.topClouds, 5);
        this.layer.addChildAt(this.bg, 0);
        var frontPivot: SpritePivot = this.front.pivot;
        frontPivot.centerFactorX = 0.0;
        frontPivot.centerFactorY = 1.0;
        frontPivot.usingFactor = true;
        frontPivot.isUndefined = false;
        var frontRockPivot: SpritePivot = this.frontRock.pivot;
        frontRockPivot.centerFactorX = 0.0;
        frontRockPivot.centerFactorY = 1.0;
        frontRockPivot.usingFactor = true;
        frontRockPivot.isUndefined = false;
        var pineTreeFront1Pivot: SpritePivot = this.pineTreeFront1.pivot;
        pineTreeFront1Pivot.centerFactorX = 0.0;
        pineTreeFront1Pivot.centerFactorY = 1.0;
        pineTreeFront1Pivot.usingFactor = true;
        pineTreeFront1Pivot.isUndefined = false;
        var pineTreeFront2Pivot: SpritePivot = this.pineTreeFront2.pivot;
        pineTreeFront2Pivot.centerFactorX = 0.0;
        pineTreeFront2Pivot.centerFactorY = 1.0;
        pineTreeFront2Pivot.usingFactor = true;
        pineTreeFront2Pivot.isUndefined = false;
        var pineTreeFront3Pivot: SpritePivot = this.pineTreeFront3.pivot;
        pineTreeFront3Pivot.centerFactorX = 0.0;
        pineTreeFront3Pivot.centerFactorY = 1.0;
        pineTreeFront3Pivot.usingFactor = true;
        pineTreeFront3Pivot.isUndefined = false;
        var pineTreeMid1Pivot: SpritePivot = this.pineTreeMid1.pivot;
        pineTreeMid1Pivot.centerFactorX = 0.0;
        pineTreeMid1Pivot.centerFactorY = 1.0;
        pineTreeMid1Pivot.usingFactor = true;
        pineTreeMid1Pivot.isUndefined = false;
        var pineTreeMid2Pivot: SpritePivot = this.pineTreeMid2.pivot;
        pineTreeMid2Pivot.centerFactorX = 0.0;
        pineTreeMid2Pivot.centerFactorY = 1.0;
        pineTreeMid2Pivot.usingFactor = true;
        pineTreeMid2Pivot.isUndefined = false;
        var pineTreeBack1Pivot: SpritePivot = this.pineTreeBack1.pivot;
        pineTreeBack1Pivot.centerFactorX = 0.0;
        pineTreeBack1Pivot.centerFactorY = 1.0;
        pineTreeBack1Pivot.usingFactor = true;
        pineTreeBack1Pivot.isUndefined = false;
        var lightWindowPivot: SpritePivot = this.lightWindow.pivot;
        lightWindowPivot.centerFactorX = 0.0;
        lightWindowPivot.centerFactorY = 1.0;
        lightWindowPivot.usingFactor = true;
        lightWindowPivot.isUndefined = false;
        var castlePivot: SpritePivot = this.castle.pivot;
        castlePivot.centerFactorX = 0.0;
        castlePivot.centerFactorY = 1.0;
        castlePivot.usingFactor = true;
        castlePivot.isUndefined = false;
        var mountainBGPivot: SpritePivot = this.mountainBG.pivot;
        mountainBGPivot.centerFactorX = 0.0;
        mountainBGPivot.centerFactorY = 1.0;
        mountainBGPivot.usingFactor = true;
        mountainBGPivot.isUndefined = false;
        var lowCloudsFrontPivot: SpritePivot = this.lowCloudsFront.pivot;
        lowCloudsFrontPivot.centerFactorX = 0.0;
        lowCloudsFrontPivot.centerFactorY = 1.0;
        lowCloudsFrontPivot.usingFactor = true;
        lowCloudsFrontPivot.isUndefined = false;
        var lowCloudsBackPivot: SpritePivot = this.lowCloudsBack.pivot;
        lowCloudsBackPivot.centerFactorX = 0.0;
        lowCloudsBackPivot.centerFactorY = 1.0;
        lowCloudsBackPivot.usingFactor = true;
        lowCloudsBackPivot.isUndefined = false;
        var topCloudsPivot: SpritePivot = this.topClouds.pivot;
        topCloudsPivot.centerFactorX = 0.0;
        topCloudsPivot.centerFactorY = 0.0;
        topCloudsPivot.usingFactor = true;
        topCloudsPivot.isUndefined = false;
        var i: Int = 0;
        while (i < 30) {
            i++;
            this.birds.push({ e: this.makeBird("bat", 7538696), x: cast 382, y: cast 200, ox: -50.0 + Math.random() * 80.0, oy: -30.0 + Math.random() * 75.0 });
        }
        for (i in 0...grassCount) {
            var titleLib2: SpriteLib;
            titleLib2 = this.titleLib;
            var sb_frontGrass2: HSpriteBatch;
            sb_frontGrass2 = this.sb_frontGrass;
            var rnd: (Int) -> Int = null;
            var fr: Int = 0;
            if (fr < 0 || !titleLib2.groups.exists("DLCP_titleFrontGrass") || (titleLib2.groups.get("DLCP_titleFrontGrass") : LibGroup).frames.length <= fr) {
                throw "Unknown group " + "DLCP_titleFrontGrass";
            }
            var var52: ((Int) -> Int);
            var52 = (rnd == null ? Std.random : rnd);
            var var53: Null<Int>;
            var53 = var52((titleLib2.groups.get("DLCP_titleFrontGrass") : LibGroup).frames.length);
            if (var53 == null) {
                var53 = 0;
            }
            if (sb_frontGrass2.tile.isDisposed() && titleLib2.pages.length == 1) {
                sb_frontGrass2.tile.setTexture(titleLib2.pages[0].innerTex);
            }
            var hSpriteBE: HSpriteBE;
            hSpriteBE = new HSpriteBE(sb_frontGrass2, titleLib2, "DLCP_titleFrontGrass", var53);
            var pivot2: SpritePivot;
            pivot2 = hSpriteBE.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            hSpriteBE.updateTile();
            var pivot3: SpritePivot;
            pivot3 = hSpriteBE.pivot;
            pivot3.centerFactorX = 0.5;
            pivot3.centerFactorY = 0.5;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            hSpriteBE.updateTile();
            hSpriteBE.a = 0.9 + Math.random() * 0.09999999999999998;
            this.grass.push({ e: hSpriteBE, ox: Math.random() * 25.0 * (Std.random(2) * 2 - 1) + 300 * i / grassCount, oy: -36.0 + Math.random() * 4.0 + 40 * i / grassCount, s: (0.7 + Math.random() * 0.6000000000000001) * (Std.random(2) * 2 - 1), r: Math.random() * 0.3 * (Std.random(2) * 2 - 1), dr: 0.04 + Math.random() * 0.07999999999999999, alpha: hSpriteBE.a });
        }
        this.windInfluenceObj.push({ e: this.front, rotPow: 0.05, sXPow: 0.001, sYPow: 0.001, r: (0.7 + Math.random() * 0.6000000000000001) * (Std.random(2) * 2 - 1) });
        this.windInfluenceObj.push({ e: this.pineTreeFront1, rotPow: 0.27, sXPow: 0.007, sYPow: 0.003, r: (0.7 + Math.random() * 0.6000000000000001) * (Std.random(2) * 2 - 1) });
        this.windInfluenceObj.push({ e: this.pineTreeFront2, rotPow: cast 0, sXPow: 0.0005, sYPow: 0.0012, r: (0.7 + Math.random() * 0.6000000000000001) * (Std.random(2) * 2 - 1) });
        this.windInfluenceObj.push({ e: this.pineTreeFront3, rotPow: cast 0, sXPow: 0.00034, sYPow: 0.0008, r: (0.7 + Math.random() * 0.6000000000000001) * (Std.random(2) * 2 - 1) });
        this.windInfluenceObj.push({ e: this.pineTreeMid1, rotPow: cast 0, sXPow: 0.00019, sYPow: 0.0006, r: (0.7 + Math.random() * 0.6000000000000001) * (Std.random(2) * 2 - 1) });
        super.initTitleScreen();
    }

    public function makeBird(id: String, c: Int): HSprite {
        var __dcNs: Null<Bool> = null;
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        var e: HSprite = new HSprite(this.titleLib, id, 0, null);
        if (wrapper2 != null) {
            wrapper2.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = 0.0;
        ePivot.centerFactorY = 0.0;
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (__dcNs != null) {
            e.smooth = __dcNs;
        }
        e.get_anim().play(id, 99999, null);
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = 0.5;
        ePivot2.centerFactorY = 0.5;
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        e.get_anim().unsync();
        var anim: AnimManager = e.get_anim();
        var var43: Float = 0.17 + Math.random() * 0.07999999999999999;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var43;
        }
        var eColor: h3d.Vector = e.color;
        var var27: Null<Float> = 1.0;
        if (var27 == null) {
            var27 = 1.0;
        }
        var var59: Int = Std.int(cast(var27, Float) * 255.0) << 24 | c;
        eColor.x = (var59 >> 16 & 255) / 255.0;
        eColor.y = (var59 >> 8 & 255) / 255.0;
        eColor.z = (var59 & 255) / 255.0;
        eColor.w = (var59 >>> 24) / 255.0;
        return e;
    }

    public override function reset(): Void {
        super.reset();
        var sb_fxSmoke2: HSpriteBatch = this.sb_fxSmoke;
        if (sb_fxSmoke2 != null && sb_fxSmoke2.parent != null) {
            sb_fxSmoke2.parent.removeChild(sb_fxSmoke2);
        }
        this.sb_fxSmoke = null;
        var sb_frontGrass2: HSpriteBatch = this.sb_frontGrass;
        if (sb_frontGrass2 != null && sb_frontGrass2.parent != null) {
            sb_frontGrass2.parent.removeChild(sb_frontGrass2);
        }
        this.sb_frontGrass = null;
        var sb_bats2: HSpriteBatch = this.sb_bats;
        if (sb_bats2 != null && sb_bats2.parent != null) {
            sb_bats2.parent.removeChild(sb_bats2);
        }
        this.sb_bats = null;
    }

    public override function updateTitleScreen(): Void {
        super.updateTitleScreen();
        var front2: HSprite = this.front;
        var bg2: HSprite = this.bg;
        var var15: h2d.col.IPoint;
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData2: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData2.x, frameData2.y);
            bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            var rpPivot = bg2.pivot;
            if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX + realX2);
                var15.y = -Std.int(bg2.pivot.coordY + realY2);
            } else {
                var rpPivot2 = bg2.pivot;
                if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                    var15.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg2.rawTile.width;
            var rawTileHeight: Float = bg2.rawTile.height;
            var15 = new h2d.col.IPoint();
            var rpPivot3 = bg2.pivot;
            if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX);
                var15.y = -Std.int(bg2.pivot.coordY);
            } else {
                var rpPivot4 = bg2.pivot;
                if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                    var15.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                }
            }
        }
        bg2.rawTile.dx = var15.x;
        bg2.rawTile.dy = var15.y;
        front2.posChanged = true;
        front2.x = -30.0;
        front2.posChanged = true;
        front2.y = bg2.rawTile.height + 5.0;
        var frontRock2: HSprite = this.frontRock;
        var bg3: HSprite = this.bg;
        var var150: h2d.col.IPoint;
        if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
            var frameData3: FrameData = bg3.frameData;
            bg3.rawTile.setPosition(frameData3.x, frameData3.y);
            bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei4: Float = frameData3.realHei;
            var150 = new h2d.col.IPoint();
            var rpPivot5 = bg3.pivot;
            if (!rpPivot5.isUndefined && !rpPivot5.usingFactor) {
                var150.x = -Std.int(bg3.pivot.coordX + realX3);
                var150.y = -Std.int(bg3.pivot.coordY + realY3);
            } else {
                var rpPivot6 = bg3.pivot;
                if (!rpPivot6.isUndefined && rpPivot6.usingFactor) {
                    var150.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                    var150.y = -Std.int(realHei4 * bg3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = bg3.rawTile.width;
            var rawTileHeight2: Float = bg3.rawTile.height;
            var150 = new h2d.col.IPoint();
            var rpPivot7 = bg3.pivot;
            if (!rpPivot7.isUndefined && !rpPivot7.usingFactor) {
                var150.x = -Std.int(bg3.pivot.coordX);
                var150.y = -Std.int(bg3.pivot.coordY);
            } else {
                var rpPivot8 = bg3.pivot;
                if (!rpPivot8.isUndefined && rpPivot8.usingFactor) {
                    var150.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                    var150.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                }
            }
        }
        bg3.rawTile.dx = var150.x;
        bg3.rawTile.dy = var150.y;
        frontRock2.posChanged = true;
        frontRock2.x = 0.0;
        frontRock2.posChanged = true;
        frontRock2.y = bg3.rawTile.height;
        var pineTreeFront12: HSprite = this.pineTreeFront1;
        var bg4: HSprite = this.bg;
        var var244: h2d.col.IPoint;
        if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
            var frameData4: FrameData = bg4.frameData;
            bg4.rawTile.setPosition(frameData4.x, frameData4.y);
            bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei5: Float = frameData4.realHei;
            var244 = new h2d.col.IPoint();
            var rpPivot9 = bg4.pivot;
            if (!rpPivot9.isUndefined && !rpPivot9.usingFactor) {
                var244.x = -Std.int(bg4.pivot.coordX + realX4);
                var244.y = -Std.int(bg4.pivot.coordY + realY4);
            } else {
                var rpPivot10 = bg4.pivot;
                if (!rpPivot10.isUndefined && rpPivot10.usingFactor) {
                    var244.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                    var244.y = -Std.int(realHei5 * bg4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = bg4.rawTile.width;
            var rawTileHeight3: Float = bg4.rawTile.height;
            var244 = new h2d.col.IPoint();
            var rpPivot11 = bg4.pivot;
            if (!rpPivot11.isUndefined && !rpPivot11.usingFactor) {
                var244.x = -Std.int(bg4.pivot.coordX);
                var244.y = -Std.int(bg4.pivot.coordY);
            } else {
                var rpPivot12 = bg4.pivot;
                if (!rpPivot12.isUndefined && rpPivot12.usingFactor) {
                    var244.x = -Std.int(rawTileWidth3 * bg4.pivot.centerFactorX);
                    var244.y = -Std.int(rawTileHeight3 * bg4.pivot.centerFactorY);
                }
            }
        }
        bg4.rawTile.dx = var244.x;
        bg4.rawTile.dy = var244.y;
        pineTreeFront12.posChanged = true;
        pineTreeFront12.x = 690.0;
        pineTreeFront12.posChanged = true;
        pineTreeFront12.y = bg4.rawTile.height + 5.0;
        var pineTreeFront22: HSprite = this.pineTreeFront2;
        var bg5: HSprite = this.bg;
        var var340: h2d.col.IPoint;
        if (!bg5.destroyed && bg5.lib != null && bg5.groupName != null && bg5.frameData != null) {
            var frameData5: FrameData = bg5.frameData;
            bg5.rawTile.setPosition(frameData5.x, frameData5.y);
            bg5.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei6: Float = frameData5.realHei;
            var340 = new h2d.col.IPoint();
            var rpPivot13 = bg5.pivot;
            if (!rpPivot13.isUndefined && !rpPivot13.usingFactor) {
                var340.x = -Std.int(bg5.pivot.coordX + realX5);
                var340.y = -Std.int(bg5.pivot.coordY + realY5);
            } else {
                var rpPivot14 = bg5.pivot;
                if (!rpPivot14.isUndefined && rpPivot14.usingFactor) {
                    var340.x = -Std.int(realWid5 * bg5.pivot.centerFactorX + realX5);
                    var340.y = -Std.int(realHei6 * bg5.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = bg5.rawTile.width;
            var rawTileHeight4: Float = bg5.rawTile.height;
            var340 = new h2d.col.IPoint();
            var rpPivot15 = bg5.pivot;
            if (!rpPivot15.isUndefined && !rpPivot15.usingFactor) {
                var340.x = -Std.int(bg5.pivot.coordX);
                var340.y = -Std.int(bg5.pivot.coordY);
            } else {
                var rpPivot16 = bg5.pivot;
                if (!rpPivot16.isUndefined && rpPivot16.usingFactor) {
                    var340.x = -Std.int(rawTileWidth4 * bg5.pivot.centerFactorX);
                    var340.y = -Std.int(rawTileHeight4 * bg5.pivot.centerFactorY);
                }
            }
        }
        bg5.rawTile.dx = var340.x;
        bg5.rawTile.dy = var340.y;
        pineTreeFront22.posChanged = true;
        pineTreeFront22.x = 70.0;
        pineTreeFront22.posChanged = true;
        pineTreeFront22.y = bg5.rawTile.height;
        var pineTreeFront32: HSprite = this.pineTreeFront3;
        var bg6: HSprite = this.bg;
        var var434: h2d.col.IPoint;
        if (!bg6.destroyed && bg6.lib != null && bg6.groupName != null && bg6.frameData != null) {
            var frameData6: FrameData = bg6.frameData;
            bg6.rawTile.setPosition(frameData6.x, frameData6.y);
            bg6.rawTile.setSize(frameData6.wid, frameData6.hei);
            var realX6: Float = frameData6.realX;
            var realY6: Float = frameData6.realY;
            var realWid6: Float = frameData6.realWid;
            var realHei7: Float = frameData6.realHei;
            var434 = new h2d.col.IPoint();
            var rpPivot17 = bg6.pivot;
            if (!rpPivot17.isUndefined && !rpPivot17.usingFactor) {
                var434.x = -Std.int(bg6.pivot.coordX + realX6);
                var434.y = -Std.int(bg6.pivot.coordY + realY6);
            } else {
                var rpPivot18 = bg6.pivot;
                if (!rpPivot18.isUndefined && rpPivot18.usingFactor) {
                    var434.x = -Std.int(realWid6 * bg6.pivot.centerFactorX + realX6);
                    var434.y = -Std.int(realHei7 * bg6.pivot.centerFactorY + realY6);
                }
            }
        } else {
            var rawTileWidth5: Float = bg6.rawTile.width;
            var rawTileHeight5: Float = bg6.rawTile.height;
            var434 = new h2d.col.IPoint();
            var rpPivot19 = bg6.pivot;
            if (!rpPivot19.isUndefined && !rpPivot19.usingFactor) {
                var434.x = -Std.int(bg6.pivot.coordX);
                var434.y = -Std.int(bg6.pivot.coordY);
            } else {
                var rpPivot20 = bg6.pivot;
                if (!rpPivot20.isUndefined && rpPivot20.usingFactor) {
                    var434.x = -Std.int(rawTileWidth5 * bg6.pivot.centerFactorX);
                    var434.y = -Std.int(rawTileHeight5 * bg6.pivot.centerFactorY);
                }
            }
        }
        bg6.rawTile.dx = var434.x;
        bg6.rawTile.dy = var434.y;
        pineTreeFront32.posChanged = true;
        pineTreeFront32.x = 123.0;
        pineTreeFront32.posChanged = true;
        pineTreeFront32.y = bg6.rawTile.height;
        var pineTreeMid12: HSprite = this.pineTreeMid1;
        var bg7: HSprite = this.bg;
        var var528: h2d.col.IPoint;
        if (!bg7.destroyed && bg7.lib != null && bg7.groupName != null && bg7.frameData != null) {
            var frameData7: FrameData = bg7.frameData;
            bg7.rawTile.setPosition(frameData7.x, frameData7.y);
            bg7.rawTile.setSize(frameData7.wid, frameData7.hei);
            var realX7: Float = frameData7.realX;
            var realY7: Float = frameData7.realY;
            var realWid7: Float = frameData7.realWid;
            var realHei8: Float = frameData7.realHei;
            var528 = new h2d.col.IPoint();
            var rpPivot21 = bg7.pivot;
            if (!rpPivot21.isUndefined && !rpPivot21.usingFactor) {
                var528.x = -Std.int(bg7.pivot.coordX + realX7);
                var528.y = -Std.int(bg7.pivot.coordY + realY7);
            } else {
                var rpPivot22 = bg7.pivot;
                if (!rpPivot22.isUndefined && rpPivot22.usingFactor) {
                    var528.x = -Std.int(realWid7 * bg7.pivot.centerFactorX + realX7);
                    var528.y = -Std.int(realHei8 * bg7.pivot.centerFactorY + realY7);
                }
            }
        } else {
            var rawTileWidth6: Float = bg7.rawTile.width;
            var rawTileHeight6: Float = bg7.rawTile.height;
            var528 = new h2d.col.IPoint();
            var rpPivot23 = bg7.pivot;
            if (!rpPivot23.isUndefined && !rpPivot23.usingFactor) {
                var528.x = -Std.int(bg7.pivot.coordX);
                var528.y = -Std.int(bg7.pivot.coordY);
            } else {
                var rpPivot24 = bg7.pivot;
                if (!rpPivot24.isUndefined && rpPivot24.usingFactor) {
                    var528.x = -Std.int(rawTileWidth6 * bg7.pivot.centerFactorX);
                    var528.y = -Std.int(rawTileHeight6 * bg7.pivot.centerFactorY);
                }
            }
        }
        bg7.rawTile.dx = var528.x;
        bg7.rawTile.dy = var528.y;
        pineTreeMid12.posChanged = true;
        pineTreeMid12.x = 123.0;
        pineTreeMid12.posChanged = true;
        pineTreeMid12.y = bg7.rawTile.height;
        var pineTreeMid22: HSprite = this.pineTreeMid2;
        var bg8: HSprite = this.bg;
        var var622: h2d.col.IPoint;
        if (!bg8.destroyed && bg8.lib != null && bg8.groupName != null && bg8.frameData != null) {
            var frameData8: FrameData = bg8.frameData;
            bg8.rawTile.setPosition(frameData8.x, frameData8.y);
            bg8.rawTile.setSize(frameData8.wid, frameData8.hei);
            var realX8: Float = frameData8.realX;
            var realY8: Float = frameData8.realY;
            var realWid8: Float = frameData8.realWid;
            var realHei9: Float = frameData8.realHei;
            var622 = new h2d.col.IPoint();
            var rpPivot25 = bg8.pivot;
            if (!rpPivot25.isUndefined && !rpPivot25.usingFactor) {
                var622.x = -Std.int(bg8.pivot.coordX + realX8);
                var622.y = -Std.int(bg8.pivot.coordY + realY8);
            } else {
                var rpPivot26 = bg8.pivot;
                if (!rpPivot26.isUndefined && rpPivot26.usingFactor) {
                    var622.x = -Std.int(realWid8 * bg8.pivot.centerFactorX + realX8);
                    var622.y = -Std.int(realHei9 * bg8.pivot.centerFactorY + realY8);
                }
            }
        } else {
            var rawTileWidth7: Float = bg8.rawTile.width;
            var rawTileHeight7: Float = bg8.rawTile.height;
            var622 = new h2d.col.IPoint();
            var rpPivot27 = bg8.pivot;
            if (!rpPivot27.isUndefined && !rpPivot27.usingFactor) {
                var622.x = -Std.int(bg8.pivot.coordX);
                var622.y = -Std.int(bg8.pivot.coordY);
            } else {
                var rpPivot28 = bg8.pivot;
                if (!rpPivot28.isUndefined && rpPivot28.usingFactor) {
                    var622.x = -Std.int(rawTileWidth7 * bg8.pivot.centerFactorX);
                    var622.y = -Std.int(rawTileHeight7 * bg8.pivot.centerFactorY);
                }
            }
        }
        bg8.rawTile.dx = var622.x;
        bg8.rawTile.dy = var622.y;
        pineTreeMid22.posChanged = true;
        pineTreeMid22.x = 123.0;
        pineTreeMid22.posChanged = true;
        pineTreeMid22.y = bg8.rawTile.height;
        var pineTreeBack12: HSprite = this.pineTreeBack1;
        var bg9: HSprite = this.bg;
        var var716: h2d.col.IPoint;
        if (!bg9.destroyed && bg9.lib != null && bg9.groupName != null && bg9.frameData != null) {
            var frameData9: FrameData = bg9.frameData;
            bg9.rawTile.setPosition(frameData9.x, frameData9.y);
            bg9.rawTile.setSize(frameData9.wid, frameData9.hei);
            var realX9: Float = frameData9.realX;
            var realY9: Float = frameData9.realY;
            var realWid9: Float = frameData9.realWid;
            var realHei10: Float = frameData9.realHei;
            var716 = new h2d.col.IPoint();
            var rpPivot29 = bg9.pivot;
            if (!rpPivot29.isUndefined && !rpPivot29.usingFactor) {
                var716.x = -Std.int(bg9.pivot.coordX + realX9);
                var716.y = -Std.int(bg9.pivot.coordY + realY9);
            } else {
                var rpPivot30 = bg9.pivot;
                if (!rpPivot30.isUndefined && rpPivot30.usingFactor) {
                    var716.x = -Std.int(realWid9 * bg9.pivot.centerFactorX + realX9);
                    var716.y = -Std.int(realHei10 * bg9.pivot.centerFactorY + realY9);
                }
            }
        } else {
            var rawTileWidth8: Float = bg9.rawTile.width;
            var rawTileHeight8: Float = bg9.rawTile.height;
            var716 = new h2d.col.IPoint();
            var rpPivot31 = bg9.pivot;
            if (!rpPivot31.isUndefined && !rpPivot31.usingFactor) {
                var716.x = -Std.int(bg9.pivot.coordX);
                var716.y = -Std.int(bg9.pivot.coordY);
            } else {
                var rpPivot32 = bg9.pivot;
                if (!rpPivot32.isUndefined && rpPivot32.usingFactor) {
                    var716.x = -Std.int(rawTileWidth8 * bg9.pivot.centerFactorX);
                    var716.y = -Std.int(rawTileHeight8 * bg9.pivot.centerFactorY);
                }
            }
        }
        bg9.rawTile.dx = var716.x;
        bg9.rawTile.dy = var716.y;
        pineTreeBack12.posChanged = true;
        pineTreeBack12.x = 123.0;
        pineTreeBack12.posChanged = true;
        pineTreeBack12.y = bg9.rawTile.height - 4.0;
        var lightWindow2: HSprite = this.lightWindow;
        lightWindow2.posChanged = true;
        lightWindow2.x = 478.0;
        lightWindow2.posChanged = true;
        lightWindow2.y = 151.0;
        var castle2: HSprite = this.castle;
        var bg10: HSprite = this.bg;
        var var817: h2d.col.IPoint;
        if (!bg10.destroyed && bg10.lib != null && bg10.groupName != null && bg10.frameData != null) {
            var frameData10: FrameData = bg10.frameData;
            bg10.rawTile.setPosition(frameData10.x, frameData10.y);
            bg10.rawTile.setSize(frameData10.wid, frameData10.hei);
            var realX10: Float = frameData10.realX;
            var realY10: Float = frameData10.realY;
            var realWid10: Float = frameData10.realWid;
            var realHei11: Float = frameData10.realHei;
            var817 = new h2d.col.IPoint();
            var rpPivot33 = bg10.pivot;
            if (!rpPivot33.isUndefined && !rpPivot33.usingFactor) {
                var817.x = -Std.int(bg10.pivot.coordX + realX10);
                var817.y = -Std.int(bg10.pivot.coordY + realY10);
            } else {
                var rpPivot34 = bg10.pivot;
                if (!rpPivot34.isUndefined && rpPivot34.usingFactor) {
                    var817.x = -Std.int(realWid10 * bg10.pivot.centerFactorX + realX10);
                    var817.y = -Std.int(realHei11 * bg10.pivot.centerFactorY + realY10);
                }
            }
        } else {
            var rawTileWidth9: Float = bg10.rawTile.width;
            var rawTileHeight9: Float = bg10.rawTile.height;
            var817 = new h2d.col.IPoint();
            var rpPivot35 = bg10.pivot;
            if (!rpPivot35.isUndefined && !rpPivot35.usingFactor) {
                var817.x = -Std.int(bg10.pivot.coordX);
                var817.y = -Std.int(bg10.pivot.coordY);
            } else {
                var rpPivot36 = bg10.pivot;
                if (!rpPivot36.isUndefined && rpPivot36.usingFactor) {
                    var817.x = -Std.int(rawTileWidth9 * bg10.pivot.centerFactorX);
                    var817.y = -Std.int(rawTileHeight9 * bg10.pivot.centerFactorY);
                }
            }
        }
        bg10.rawTile.dx = var817.x;
        bg10.rawTile.dy = var817.y;
        castle2.posChanged = true;
        castle2.x = 250.0;
        castle2.posChanged = true;
        castle2.y = bg10.rawTile.height;
        var mountainBG2: HSprite = this.mountainBG;
        var bg11: HSprite = this.bg;
        var var911: h2d.col.IPoint;
        if (!bg11.destroyed && bg11.lib != null && bg11.groupName != null && bg11.frameData != null) {
            var frameData11: FrameData = bg11.frameData;
            bg11.rawTile.setPosition(frameData11.x, frameData11.y);
            bg11.rawTile.setSize(frameData11.wid, frameData11.hei);
            var realX11: Float = frameData11.realX;
            var realY11: Float = frameData11.realY;
            var realWid11: Float = frameData11.realWid;
            var realHei12: Float = frameData11.realHei;
            var911 = new h2d.col.IPoint();
            var rpPivot37 = bg11.pivot;
            if (!rpPivot37.isUndefined && !rpPivot37.usingFactor) {
                var911.x = -Std.int(bg11.pivot.coordX + realX11);
                var911.y = -Std.int(bg11.pivot.coordY + realY11);
            } else {
                var rpPivot38 = bg11.pivot;
                if (!rpPivot38.isUndefined && rpPivot38.usingFactor) {
                    var911.x = -Std.int(realWid11 * bg11.pivot.centerFactorX + realX11);
                    var911.y = -Std.int(realHei12 * bg11.pivot.centerFactorY + realY11);
                }
            }
        } else {
            var rawTileWidth10: Float = bg11.rawTile.width;
            var rawTileHeight10: Float = bg11.rawTile.height;
            var911 = new h2d.col.IPoint();
            var rpPivot39 = bg11.pivot;
            if (!rpPivot39.isUndefined && !rpPivot39.usingFactor) {
                var911.x = -Std.int(bg11.pivot.coordX);
                var911.y = -Std.int(bg11.pivot.coordY);
            } else {
                var rpPivot40 = bg11.pivot;
                if (!rpPivot40.isUndefined && rpPivot40.usingFactor) {
                    var911.x = -Std.int(rawTileWidth10 * bg11.pivot.centerFactorX);
                    var911.y = -Std.int(rawTileHeight10 * bg11.pivot.centerFactorY);
                }
            }
        }
        bg11.rawTile.dx = var911.x;
        bg11.rawTile.dy = var911.y;
        mountainBG2.posChanged = true;
        mountainBG2.x = 0.0;
        mountainBG2.posChanged = true;
        mountainBG2.y = bg11.rawTile.height;
        var lowCloudsFront2: HSprite = this.lowCloudsFront;
        var bg12: HSprite = this.bg;
        var var1005: h2d.col.IPoint;
        if (!bg12.destroyed && bg12.lib != null && bg12.groupName != null && bg12.frameData != null) {
            var frameData12: FrameData = bg12.frameData;
            bg12.rawTile.setPosition(frameData12.x, frameData12.y);
            bg12.rawTile.setSize(frameData12.wid, frameData12.hei);
            var realX12: Float = frameData12.realX;
            var realY12: Float = frameData12.realY;
            var realWid12: Float = frameData12.realWid;
            var realHei13: Float = frameData12.realHei;
            var1005 = new h2d.col.IPoint();
            var rpPivot41 = bg12.pivot;
            if (!rpPivot41.isUndefined && !rpPivot41.usingFactor) {
                var1005.x = -Std.int(bg12.pivot.coordX + realX12);
                var1005.y = -Std.int(bg12.pivot.coordY + realY12);
            } else {
                var rpPivot42 = bg12.pivot;
                if (!rpPivot42.isUndefined && rpPivot42.usingFactor) {
                    var1005.x = -Std.int(realWid12 * bg12.pivot.centerFactorX + realX12);
                    var1005.y = -Std.int(realHei13 * bg12.pivot.centerFactorY + realY12);
                }
            }
        } else {
            var rawTileWidth11: Float = bg12.rawTile.width;
            var rawTileHeight11: Float = bg12.rawTile.height;
            var1005 = new h2d.col.IPoint();
            var rpPivot43 = bg12.pivot;
            if (!rpPivot43.isUndefined && !rpPivot43.usingFactor) {
                var1005.x = -Std.int(bg12.pivot.coordX);
                var1005.y = -Std.int(bg12.pivot.coordY);
            } else {
                var rpPivot44 = bg12.pivot;
                if (!rpPivot44.isUndefined && rpPivot44.usingFactor) {
                    var1005.x = -Std.int(rawTileWidth11 * bg12.pivot.centerFactorX);
                    var1005.y = -Std.int(rawTileHeight11 * bg12.pivot.centerFactorY);
                }
            }
        }
        bg12.rawTile.dx = var1005.x;
        bg12.rawTile.dy = var1005.y;
        lowCloudsFront2.posChanged = true;
        lowCloudsFront2.x = 0.0;
        lowCloudsFront2.posChanged = true;
        lowCloudsFront2.y = bg12.rawTile.height;
        var lowCloudsBack2: HSprite = this.lowCloudsBack;
        var bg13: HSprite = this.bg;
        var var1099: h2d.col.IPoint;
        if (!bg13.destroyed && bg13.lib != null && bg13.groupName != null && bg13.frameData != null) {
            var frameData13: FrameData = bg13.frameData;
            bg13.rawTile.setPosition(frameData13.x, frameData13.y);
            bg13.rawTile.setSize(frameData13.wid, frameData13.hei);
            var realX13: Float = frameData13.realX;
            var realY13: Float = frameData13.realY;
            var realWid13: Float = frameData13.realWid;
            var realHei14: Float = frameData13.realHei;
            var1099 = new h2d.col.IPoint();
            var rpPivot45 = bg13.pivot;
            if (!rpPivot45.isUndefined && !rpPivot45.usingFactor) {
                var1099.x = -Std.int(bg13.pivot.coordX + realX13);
                var1099.y = -Std.int(bg13.pivot.coordY + realY13);
            } else {
                var rpPivot46 = bg13.pivot;
                if (!rpPivot46.isUndefined && rpPivot46.usingFactor) {
                    var1099.x = -Std.int(realWid13 * bg13.pivot.centerFactorX + realX13);
                    var1099.y = -Std.int(realHei14 * bg13.pivot.centerFactorY + realY13);
                }
            }
        } else {
            var rawTileWidth12: Float = bg13.rawTile.width;
            var rawTileHeight12: Float = bg13.rawTile.height;
            var1099 = new h2d.col.IPoint();
            var rpPivot47 = bg13.pivot;
            if (!rpPivot47.isUndefined && !rpPivot47.usingFactor) {
                var1099.x = -Std.int(bg13.pivot.coordX);
                var1099.y = -Std.int(bg13.pivot.coordY);
            } else {
                var rpPivot48 = bg13.pivot;
                if (!rpPivot48.isUndefined && rpPivot48.usingFactor) {
                    var1099.x = -Std.int(rawTileWidth12 * bg13.pivot.centerFactorX);
                    var1099.y = -Std.int(rawTileHeight12 * bg13.pivot.centerFactorY);
                }
            }
        }
        bg13.rawTile.dx = var1099.x;
        bg13.rawTile.dy = var1099.y;
        lowCloudsBack2.posChanged = true;
        lowCloudsBack2.x = 0.0;
        lowCloudsBack2.posChanged = true;
        lowCloudsBack2.y = bg13.rawTile.height;
        var topClouds2: HSprite = this.topClouds;
        topClouds2.posChanged = true;
        topClouds2.x = 0.0;
        topClouds2.posChanged = true;
        topClouds2.y = 0.0;
        var i: Int = 0;
        for (b in this.birds) {
            var off: Int;
            off = i * 2;
            var bE: HSprite;
            bE = b.e;
            var bOx: Float;
            bOx = b.ox;
            var var1183: Float;
            var1183 = b.x + b.ox;
            var ftime2: Float;
            ftime2 = this.ftime;
            var var1190: Float;
            var1190 = Math.cos(off + this.ftime * 0.016);
            bE.posChanged = true;
            bE.x = var1183 + 8.0 * var1190;
            var bE2: HSprite;
            bE2 = b.e;
            var bOy: Float;
            bOy = b.oy;
            var var1197: Float;
            var1197 = b.y + b.oy;
            var ftime3: Float;
            ftime3 = this.ftime;
            var var1206: Float;
            var1206 = Math.sin(off + this.ftime * 0.009);
            bE2.posChanged = true;
            bE2.y = var1197 + (2 + i) * var1206;
            i++;
        }
        for (l in this.windInfluenceObj) {
            var pow_: Float;
            pow_ = l.r;
            var lE: HSprite;
            lE = l.e;
            var lRotPow: Float;
            lRotPow = l.rotPow;
            var var1218: Float;
            var1218 = l.rotPow * pow_;
            var ftime4: Float;
            ftime4 = this.ftime;
            var var1223: Float;
            var1223 = Math.cos(this.ftime * 0.04);
            var ftime5: Float;
            ftime5 = this.ftime;
            var var1229: Float;
            var1229 = Math.sin(this.ftime * 0.01);
            lE.posChanged = true;
            lE.rotation = var1218 * (0.06 * var1223 + 0.1 * var1229);
            var lE2: HSprite;
            lE2 = l.e;
            var lSXPow: Float;
            lSXPow = l.sXPow;
            var var1237: Float;
            var1237 = l.sXPow * pow_;
            var ftime6: Float;
            ftime6 = this.ftime;
            var var1241: Float;
            var1241 = Math.cos(this.ftime * 0.1);
            lE2.posChanged = true;
            lE2.scaleX = 1.0 + var1237 * var1241;
            var lE3: HSprite;
            lE3 = l.e;
            var lSYPow: Float;
            lSYPow = l.sYPow;
            var var1248: Float;
            var1248 = l.sYPow * pow_;
            var ftime7: Float;
            ftime7 = this.ftime;
            var var1252: Float;
            var1252 = Math.sin(this.ftime * 0.12);
            lE3.posChanged = true;
            lE3.scaleY = 1.0 + var1248 * var1252;
        }
        var i = 0;
        for (e in this.grass) {
            var var1262: Float;
            var1262 = 6.28 * i;
            var grass2: Array<{ var alpha: Float; var dr: Float; var e: HSpriteBE; var ox: Float; var oy: Float; var r: Float; var s: Float; }>;
            grass2 = cast this.grass;
            var var1265: Float;
            var1265 = var1262 / this.grass.length;
            var eR: Float;
            eR = e.r;
            var eDr: Float;
            eDr = e.dr;
            var ftime8: Float;
            ftime8 = this.ftime;
            var var1272: Float;
            var1272 = Math.cos(var1265 + this.ftime * 0.04);
            var var1274: Float;
            var1274 = eR + eDr * var1272;
            var ftime9: Float;
            ftime9 = this.ftime;
            var var1280: Float;
            var1280 = Math.sin(var1265 + this.ftime * 0.01);
            var eE: HSpriteBE;
            eE = e.e;
            eE.rotation = var1274 + 0.1 * var1280;
            var eS: Float;
            eS = e.s;
            var var1288: Float;
            var1288 = i * 0.3 + var1265;
            var ftime10: Float;
            ftime10 = this.ftime;
            var var1292: Float;
            var1292 = Math.cos(var1288 + this.ftime * 0.1);
            var eE2: HSpriteBE;
            eE2 = e.e;
            eE2.scaleX = eS * (1.0 + 0.03 * var1292);
            var eS2: Float;
            eS2 = e.s;
            var var1302: Float;
            var1302 = i * 0.3 + var1265;
            var ftime11: Float;
            ftime11 = this.ftime;
            var var1306: Float;
            var1306 = Math.sin(var1302 + this.ftime * 0.12);
            e.e.scaleY = (eS2 < 0.0 ? -eS2 : eS2) * (1.0 + 0.015 * var1306);
            var eOx: Float;
            eOx = e.ox;
            var ftime12: Float;
            ftime12 = this.ftime;
            var var1322: Float;
            var1322 = Math.cos(var1265 + this.ftime * 0.1 + i * 0.2);
            var eE3: HSpriteBE;
            eE3 = e.e;
            eE3.x = eOx + 0.66 * var1322;
            var bg14: HSprite;
            bg14 = this.bg;
            var var1345: h2d.col.IPoint;
            if (!bg14.destroyed && bg14.lib != null && bg14.groupName != null && bg14.frameData != null) {
                var frameData14: FrameData;
                frameData14 = bg14.frameData;
                var y2: Int;
                y2 = frameData14.y;
                bg14.rawTile.setPosition(frameData14.x, frameData14.y);
                var hei2: Int;
                hei2 = frameData14.hei;
                bg14.rawTile.setSize(frameData14.wid, frameData14.hei);
                var realX14: Int;
                realX14 = frameData14.realX;
                var realX15: Float;
                realX15 = frameData14.realX;
                var realY14: Int;
                realY14 = frameData14.realY;
                var realY15: Float;
                realY15 = frameData14.realY;
                var realWid14: Int;
                realWid14 = frameData14.realWid;
                var realWid15: Float;
                realWid15 = frameData14.realWid;
                var realHei15: Int;
                realHei15 = frameData14.realHei;
                var realHei3: Float;
                realHei3 = frameData14.realHei;
                var1345 = new h2d.col.IPoint();
                var rpPivot49 = bg14.pivot;
                if (!rpPivot49.isUndefined && !rpPivot49.usingFactor) {
                    var pivot2: SpritePivot;
                    pivot2 = bg14.pivot;
                    var1345.x = -Std.int(bg14.pivot.coordX + realX15);
                    var pivot3: SpritePivot;
                    pivot3 = bg14.pivot;
                    var1345.y = -Std.int(bg14.pivot.coordY + realY15);
                } else {
                    var rpPivot50 = bg14.pivot;
                    if (!rpPivot50.isUndefined && rpPivot50.usingFactor) {
                        var pivot4: SpritePivot;
                        pivot4 = bg14.pivot;
                        var1345.x = -Std.int(realWid15 * bg14.pivot.centerFactorX + realX15);
                        var pivot5: SpritePivot;
                        pivot5 = bg14.pivot;
                        var1345.y = -Std.int(realHei3 * bg14.pivot.centerFactorY + realY15);
                    }
                }
            } else {
                var rawTile2: h2d.Tile;
                rawTile2 = bg14.rawTile;
                var rawTileWidth13: Float;
                rawTileWidth13 = bg14.rawTile.width;
                var rawTile3: h2d.Tile;
                rawTile3 = bg14.rawTile;
                var rawTileHeight13: Float;
                rawTileHeight13 = bg14.rawTile.height;
                var1345 = new h2d.col.IPoint();
                var rpPivot51 = bg14.pivot;
                if (!rpPivot51.isUndefined && !rpPivot51.usingFactor) {
                    var pivot6: SpritePivot;
                    pivot6 = bg14.pivot;
                    var1345.x = -Std.int(bg14.pivot.coordX);
                    var pivot7: SpritePivot;
                    pivot7 = bg14.pivot;
                    var1345.y = -Std.int(bg14.pivot.coordY);
                } else {
                    var rpPivot52 = bg14.pivot;
                    if (!rpPivot52.isUndefined && rpPivot52.usingFactor) {
                        var pivot8: SpritePivot;
                        pivot8 = bg14.pivot;
                        var1345.x = -Std.int(rawTileWidth13 * bg14.pivot.centerFactorX);
                        var pivot9: SpritePivot;
                        pivot9 = bg14.pivot;
                        var1345.y = -Std.int(rawTileHeight13 * bg14.pivot.centerFactorY);
                    }
                }
            }
            bg14.rawTile.dx = var1345.x;
            bg14.rawTile.dy = var1345.y;
            e.e.y = bg14.rawTile.height + e.oy;
            i++;
        }
        var var1455: Bool;
        if (!this.gameOverVersion) {
            var cd2: Cooldown = this.cd;
            var rpBat = this.cd;
            var var1422: Float = (4.0 + Math.random() * 6.0) * rpBat.baseFps;
            var var47: Bool;
            if (cd2.fastCheck.exists(314572800)) {
                var47 = true;
            } else {
                var var1428: Float;
                cd2._setCd(314572800, var1422, false, null);
                var47 = false;
            }
            var1455 = !var47;
        } else {
            var1455 = false;
        }
        if (var1455) {
            this.doBatWave();
        }
    }

    public override function blur(sigma: Float = 6.0, gain: Float = 1.0): Void {
        super.blur(sigma, gain);
        for (g in this.grass) {
            g.e.a = 1.0;
        }
    }

    public override function unblur(): Void {
        for (g in this.grass) {
            g.e.a = g.alpha;
        }
    }

    public override function onDispose(): Void {
        var layer2: h2d.Layers = this.layer;
        if (layer2 != null && layer2.parent != null) {
            layer2.parent.removeChild(layer2);
        }
        super.onDispose();
    }

    public function doBatWave(): Void {
        var f: (Float, Float, Int) -> Void = this.createBatPack;
        var bg2: HSprite = this.bg;
        var var15: h2d.col.IPoint;
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData2: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData2.x, frameData2.y);
            bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            var pivot: SpritePivot = bg2.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX + realX2);
                var15.y = -Std.int(bg2.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = bg2.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    var15.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg2.rawTile.width;
            var rawTileHeight: Float = bg2.rawTile.height;
            var15 = new h2d.col.IPoint();
            var pivot3: SpritePivot = bg2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX);
                var15.y = -Std.int(bg2.pivot.coordY);
            } else {
                var pivot4: SpritePivot = bg2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    var15.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                }
            }
        }
        bg2.rawTile.dx = var15.x;
        bg2.rawTile.dy = var15.y;
        var x: Float = bg2.rawTile.width;
        var bg3: HSprite = this.bg;
        if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
            var frameData3: FrameData = bg3.frameData;
            bg3.rawTile.setPosition(frameData3.x, frameData3.y);
            bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var15 = new h2d.col.IPoint();
            var pivot5: SpritePivot = bg3.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                var15.x = -Std.int(bg3.pivot.coordX + realX3);
                var15.y = -Std.int(bg3.pivot.coordY + realY3);
            } else {
                var pivot6: SpritePivot = bg3.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    var15.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                    var15.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = bg3.rawTile.width;
            var rawTileHeight2: Float = bg3.rawTile.height;
            var15 = new h2d.col.IPoint();
            var pivot7: SpritePivot = bg3.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                var15.x = -Std.int(bg3.pivot.coordX);
                var15.y = -Std.int(bg3.pivot.coordY);
            } else {
                var pivot8: SpritePivot = bg3.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    var15.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                }
            }
        }
        bg3.rawTile.dx = var15.x;
        bg3.rawTile.dy = var15.y;
        var y: Float = bg3.rawTile.height;
        var count: Int = 1;
        if (this.gameOverVersion) {
            count = 3000;
            this.createBatPack(x, y, Std.int(count * 0.1));
            var n1: Int = Std.int(count * 0.3);
            var n2: Int = Std.int(count * 0.6);
            this.delayer.addS(null, function(): Void {
                f(x, y, n1);
            }, 0.4);
            this.delayer.addS(null, function(): Void {
                f(x, y, n2);
            }, 0.8);
        } else {
            this.createBatPack(x, y, 3 + Std.random(4));
        }
    }

    public function createBatPack(baseX: Float, baseY: Float, count: Int): Void {
        for (i in 0...count) {
            var bg2: HSprite = this.bg;
            var var20: h2d.col.IPoint;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                var frameData2: FrameData = bg2.frameData;
                bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                var20 = new h2d.col.IPoint();
                var pivot2: SpritePivot = bg2.pivot;
                if (!pivot2.isUndefined && !pivot2.usingFactor) {
                    var20.x = -Std.int(bg2.pivot.coordX + realX2);
                    var20.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    var pivot3: SpritePivot = bg2.pivot;
                    if (!pivot3.isUndefined && pivot3.usingFactor) {
                        var20.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                        var20.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = bg2.rawTile.width;
                var rawTileHeight: Float = bg2.rawTile.height;
                var20 = new h2d.col.IPoint();
                var pivot4: SpritePivot = bg2.pivot;
                if (!pivot4.isUndefined && !pivot4.usingFactor) {
                    var20.x = -Std.int(bg2.pivot.coordX);
                    var20.y = -Std.int(bg2.pivot.coordY);
                } else {
                    var pivot5: SpritePivot = bg2.pivot;
                    if (!pivot5.isUndefined && pivot5.usingFactor) {
                        var20.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        var20.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = var20.x;
            bg2.rawTile.dy = var20.y;
            var var103: Float = (bg2.rawTile.width * 1.5) * Math.random();
            var bg3: HSprite = this.bg;
            var var123: h2d.col.IPoint;
            if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                var frameData3: FrameData = bg3.frameData;
                bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                var123 = new h2d.col.IPoint();
                var pivot6: SpritePivot = bg3.pivot;
                if (!pivot6.isUndefined && !pivot6.usingFactor) {
                    var123.x = -Std.int(bg3.pivot.coordX + realX3);
                    var123.y = -Std.int(bg3.pivot.coordY + realY3);
                } else {
                    var pivot7: SpritePivot = bg3.pivot;
                    if (!pivot7.isUndefined && pivot7.usingFactor) {
                        var123.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                        var123.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth3: Float = bg3.rawTile.width;
                var rawTileHeight2: Float = bg3.rawTile.height;
                var123 = new h2d.col.IPoint();
                var pivot8: SpritePivot = bg3.pivot;
                if (!pivot8.isUndefined && !pivot8.usingFactor) {
                    var123.x = -Std.int(bg3.pivot.coordX);
                    var123.y = -Std.int(bg3.pivot.coordY);
                } else {
                    var pivot9: SpritePivot = bg3.pivot;
                    if (!pivot9.isUndefined && pivot9.usingFactor) {
                        var123.x = -Std.int(rawTileWidth3 * bg3.pivot.centerFactorX);
                        var123.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                    }
                }
            }
            bg3.rawTile.dx = var123.x;
            bg3.rawTile.dy = var123.y;
            var rawTileHeight3: Float = bg3.rawTile.height;
            this.addBat(2434341, baseX + var103, baseY - Math.random() * rawTileHeight3, -1, 0.2 + Math.random() * 0.09999999999999998, 0.8 + Math.random() * 0.5999999999999999);
        }
    }

    public function addBat(col: Int, x: Float, y: Float, dir: Int, vy: Float, z: Float): Void {
        var spdMul: Float = 0.97 + Math.random() * 0.06000000000000005;
        var spd: Float = (0.97 + Math.random() * 0.06000000000000005) * z;
        var sb_bats2: HSpriteBatch = this.sb_bats;
        var rtSpriteSmooth4: Null<Bool> = null;
        var e: HSprite = new HSprite(Assets.gameElements, "brigittePurple", 0, null);
        if (sb_bats2 != null) {
            sb_bats2.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = 0.0;
        ePivot.centerFactorY = 0.0;
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (rtSpriteSmooth4 != null) {
            e.smooth = rtSpriteSmooth4;
        }
        e.get_anim().play("brigittePurple", 99999, null);
        var anim: AnimManager = e.get_anim();
        var var63: Float = 0.35 + Math.random() * 0.15000000000000002;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var63;
        }
        e.get_anim().unsync();
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = 0.5;
        ePivot2.centerFactorY = 0.5;
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
        var eColor: h3d.Vector = e.color;
        var var36: Null<Float> = 1.0;
        if (var36 == null) {
            var36 = 1.0;
        }
        var var86: Int = Std.int(cast(var36, Float) * 255.0) << 24 | col;
        eColor.x = (var86 >> 16 & 255) / 255.0;
        eColor.y = (var86 >> 8 & 255) / 255.0;
        eColor.z = (var86 & 255) / 255.0;
        eColor.w = (var86 >>> 24) / 255.0;
        var var115: Float = (0.7 + Math.random() * 0.30000000000000004) * z;
        e.posChanged = true;
        e.scaleX = var115;
        e.posChanged = true;
        e.scaleY = var115;
        e.alpha = 1.0;
        e.posChanged = true;
        e.scaleX *= dir;
        e.posChanged = true;
        e.x = x;
        e.posChanged = true;
        e.y = y;
        var dx: Float = dir * (5.0 + (Math.random() * 2.0)) * spd;
        var dy: Float = -(dx < 0.0 ? -dx : dx) * vy * (0.9 + Math.random() * 0.20000000000000007) * spd;
        this.createChildProcess(function(e_p: Process): Void {

        var var2: HSprite = e;
        var var32: Float = var2.x + spdMul * dx * (0.9 + 0.1 * Math.cos(this.ftime * 0.03)) * this.tmod;
        var2.posChanged = true;
        var2.x = var32;
        if (!this.gameOverVersion) {
            var var35: HSprite = e;
            var var59: Float = var35.y + spdMul * dy * (0.9 + 0.1 * Math.cos(this.ftime * 0.03)) * this.tmod;
            var35.posChanged = true;
            var35.y = var59;
        }
        var var61: HSprite = e;
        var var73: Float = var61.y + 0.5 * Math.cos(this.ftime * 0.2) * this.tmod;
        var61.posChanged = true;
        var61.y = var73;
        spdMul += (1.0 - spdMul) * 0.025 * this.tmod;
        var x2: Float = e.x;
        if (x2 <= -20.0) {
            e_p.destroyed = true;
        }
    
        }, function(p: Process) {
        if (e != null && e.parent != null) {
            e.parent.removeChild(e);
        }
    }, true);
    }

    public override function addFx(): Void {
        super.addFx();
        this.fogFx();
        this.godLights();
        this.dustFx();
        var cd2: Cooldown = this.cd;
        var var27: Float = 0.1 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(318767104)) {
            var9 = true;
        } else {
            cd2._setCd(318767104, var27, false, null);
            var9 = false;
        }
        if (!var9) {
            if (this.gameOverVersion) {
                this.dustParticlesFX(0, 0.9 + Math.random() * 0.4999999999999999, 0, 0.9 + Math.random() * 0.4999999999999999);
            } else {
                this.dustParticlesFX(13369344, 0.5 + Math.random() * 0.4, 6684672, 0.5 + Math.random() * 0.4);
            }
        }
        var cd3: Cooldown = this.cd;
        var var91: Float = (0.05 + Math.random() * 0.05) * cd3.baseFps;
        var var25: Bool;
        if (cd3.fastCheck.exists(322961408)) {
            var25 = true;
        } else {
            cd3._setCd(322961408, var91, false, null);
            var25 = false;
        }
        if (var25) {
            var var152: Float = this.lightWindow.alpha + Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            this.lightWindow.alpha = (var152 < 0.5 ? 0.5 : (var152 > 1.0 ? 1.0 : var152));
        }
    }

    public function fogFx(): Void {
        var bg2: HSprite = this.bg;
        var var15: h2d.col.IPoint;
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData2: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData2.x, frameData2.y);
            bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            var checkedPivot = bg2.pivot;
            if (!checkedPivot.isUndefined && !checkedPivot.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX + realX2);
                var15.y = -Std.int(bg2.pivot.coordY + realY2);
            } else {
                var checkedPivot2 = bg2.pivot;
                if (!checkedPivot2.isUndefined && checkedPivot2.usingFactor) {
                    var15.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg2.rawTile.width;
            var rawTileHeight: Float = bg2.rawTile.height;
            var15 = new h2d.col.IPoint();
            var checkedPivot3 = bg2.pivot;
            if (!checkedPivot3.isUndefined && !checkedPivot3.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX);
                var15.y = -Std.int(bg2.pivot.coordY);
            } else {
                var checkedPivot4 = bg2.pivot;
                if (!checkedPivot4.isUndefined && checkedPivot4.usingFactor) {
                    var15.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                }
            }
        }
        bg2.rawTile.dx = var15.x;
        bg2.rawTile.dy = var15.y;
        var rawTileWidth2: Int = bg2.rawTile.width;
        var var113: Float = Math.random() * rawTileWidth2;
        var bg3: HSprite = this.bg;
        var var133: h2d.col.IPoint;
        if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
            var frameData3: FrameData = bg3.frameData;
            bg3.rawTile.setPosition(frameData3.x, frameData3.y);
            bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var133 = new h2d.col.IPoint();
            var checkedPivot5 = bg3.pivot;
            if (!checkedPivot5.isUndefined && !checkedPivot5.usingFactor) {
                var133.x = -Std.int(bg3.pivot.coordX + realX3);
                var133.y = -Std.int(bg3.pivot.coordY + realY3);
            } else {
                var checkedPivot6 = bg3.pivot;
                if (!checkedPivot6.isUndefined && checkedPivot6.usingFactor) {
                    var133.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                    var133.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth3: Float = bg3.rawTile.width;
            var rawTileHeight2: Float = bg3.rawTile.height;
            var133 = new h2d.col.IPoint();
            var checkedPivot7 = bg3.pivot;
            if (!checkedPivot7.isUndefined && !checkedPivot7.usingFactor) {
                var133.x = -Std.int(bg3.pivot.coordX);
                var133.y = -Std.int(bg3.pivot.coordY);
            } else {
                var checkedPivot8 = bg3.pivot;
                if (!checkedPivot8.isUndefined && checkedPivot8.usingFactor) {
                    var133.x = -Std.int(rawTileWidth3 * bg3.pivot.centerFactorX);
                    var133.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                }
            }
        }
        bg3.rawTile.dx = var133.x;
        bg3.rawTile.dy = var133.y;
        var rawTileHeight3: Int = bg3.rawTile.height;
        var var203: Float = Math.random() * 33.0;
        var p: HParticle = this.pool.alloc(this.sb_fxSmoke, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxBlurrySmoke", (null : ((Int) -> Int)), null)), var113, rawTileHeight3 - var203, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        var var212: Float = (((16777215 : UInt) >>> 16) : UInt);
        p.r = libs.MLib.round(var212 + ((((202020 : UInt) >>> 16) : UInt) - var212) * 0.99) / 255.0;
        var var235: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        p.g = libs.MLib.round(var235 + ((((202020 : UInt) >>> 8 & 255) : UInt) - var235) * 0.99) / 255.0;
        var var257: Float = (((16777215 : UInt) & 255) : UInt);
        p.b = libs.MLib.round(var257 + ((((202020 : UInt) & 255) : UInt) - var257) * 0.99) / 255.0;
        p.setFadeS(0.05 + Math.random() * 0.09999999999999999, 0.6, 2.0);
        p.scaleX = p.scaleY = 2.5 + Math.random() * 1.5;
        p.dx = 0.1 + Math.random() * 0.19999999999999998;
        p.dy = -(0.02 + Math.random() * 0.18000000000000002);
        p.rotation = Math.random() * 6.28;
        p.dr = Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        p.scaleMul = 0.99 + Math.random() * 0.010000000000000009;
        p.set_lifeS(1.0 + Math.random());
        var bg4: HSprite = this.bg;
        var var339: h2d.col.IPoint;
        if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
            var frameData4: FrameData = bg4.frameData;
            bg4.rawTile.setPosition(frameData4.x, frameData4.y);
            bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var339 = new h2d.col.IPoint();
            var checkedPivot9 = bg4.pivot;
            if (!checkedPivot9.isUndefined && !checkedPivot9.usingFactor) {
                var339.x = -Std.int(bg4.pivot.coordX + realX4);
                var339.y = -Std.int(bg4.pivot.coordY + realY4);
            } else {
                var checkedPivot10 = bg4.pivot;
                if (!checkedPivot10.isUndefined && checkedPivot10.usingFactor) {
                    var339.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                    var339.y = -Std.int(realHei4 * bg4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth4: Float = bg4.rawTile.width;
            var rawTileHeight4: Float = bg4.rawTile.height;
            var339 = new h2d.col.IPoint();
            var checkedPivot11 = bg4.pivot;
            if (!checkedPivot11.isUndefined && !checkedPivot11.usingFactor) {
                var339.x = -Std.int(bg4.pivot.coordX);
                var339.y = -Std.int(bg4.pivot.coordY);
            } else {
                var checkedPivot12 = bg4.pivot;
                if (!checkedPivot12.isUndefined && checkedPivot12.usingFactor) {
                    var339.x = -Std.int(rawTileWidth4 * bg4.pivot.centerFactorX);
                    var339.y = -Std.int(rawTileHeight4 * bg4.pivot.centerFactorY);
                }
            }
        }
        bg4.rawTile.dx = var339.x;
        bg4.rawTile.dy = var339.y;
        var rawTileWidth5: Int = bg4.rawTile.width;
        var var410: Float = Math.random() * rawTileWidth5;
        var bg5: HSprite = this.bg;
        var var431: h2d.col.IPoint;
        if (!bg5.destroyed && bg5.lib != null && bg5.groupName != null && bg5.frameData != null) {
            var frameData5: FrameData = bg5.frameData;
            bg5.rawTile.setPosition(frameData5.x, frameData5.y);
            bg5.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var431 = new h2d.col.IPoint();
            var checkedPivot13 = bg5.pivot;
            if (!checkedPivot13.isUndefined && !checkedPivot13.usingFactor) {
                var431.x = -Std.int(bg5.pivot.coordX + realX5);
                var431.y = -Std.int(bg5.pivot.coordY + realY5);
            } else {
                var checkedPivot14 = bg5.pivot;
                if (!checkedPivot14.isUndefined && checkedPivot14.usingFactor) {
                    var431.x = -Std.int(realWid5 * bg5.pivot.centerFactorX + realX5);
                    var431.y = -Std.int(realHei5 * bg5.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth6: Float = bg5.rawTile.width;
            var rawTileHeight5: Float = bg5.rawTile.height;
            var431 = new h2d.col.IPoint();
            var checkedPivot15 = bg5.pivot;
            if (!checkedPivot15.isUndefined && !checkedPivot15.usingFactor) {
                var431.x = -Std.int(bg5.pivot.coordX);
                var431.y = -Std.int(bg5.pivot.coordY);
            } else {
                var checkedPivot16 = bg5.pivot;
                if (!checkedPivot16.isUndefined && checkedPivot16.usingFactor) {
                    var431.x = -Std.int(rawTileWidth6 * bg5.pivot.centerFactorX);
                    var431.y = -Std.int(rawTileHeight5 * bg5.pivot.centerFactorY);
                }
            }
        }
        bg5.rawTile.dx = var431.x;
        bg5.rawTile.dy = var431.y;
        var rawTileHeight6: Int = bg5.rawTile.height;
        var var503: Float = Math.random() * 33.0;
        p = this.pool.alloc(this.sb_fxSmoke, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxBlurrySmoke", (null : ((Int) -> Int)), null)), var410, rawTileHeight6 - var503, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        var var525: Float = (((16777215 : UInt) >>> 16) : UInt);
        p.r = libs.MLib.round(var525 + ((((202020 : UInt) >>> 16) : UInt) - var525) * 0.99) / 255.0;
        var var548: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        p.g = libs.MLib.round(var548 + ((((202020 : UInt) >>> 8 & 255) : UInt) - var548) * 0.99) / 255.0;
        var var571: Float = (((16777215 : UInt) & 255) : UInt);
        p.b = libs.MLib.round(var571 + ((((202020 : UInt) & 255) : UInt) - var571) * 0.99) / 255.0;
        p.setFadeS(0.05 + Math.random() * 0.09999999999999999, 0.6, 2.0);
        p.scaleX = p.scaleY = 2.5 + Math.random() * 1.5;
        p.dx = 0.1 + Math.random() * 0.19999999999999998;
        p.dy = -(0.02 + Math.random() * 0.18000000000000002);
        p.rotation = Math.random() * 6.28;
        p.dr = Math.random() * 0.01 * (Std.random(2) * 2 - 1);
        p.scaleMul = 0.99 + Math.random() * 0.010000000000000009;
        p.set_lifeS(1.0 + Math.random());
    }

    public function godLights(): Void {
        var var43: Float = Math.random() * 17.0;
        var bg2: HSprite = this.bg;
        var var15: h2d.col.IPoint;
        if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
            var frameData2: FrameData = bg2.frameData;
            bg2.rawTile.setPosition(frameData2.x, frameData2.y);
            bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            var pivot: SpritePivot = bg2.pivot;
            if (!pivot.isUndefined && !pivot.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX + realX2);
                var15.y = -Std.int(bg2.pivot.coordY + realY2);
            } else {
                var pivot2: SpritePivot = bg2.pivot;
                if (!pivot2.isUndefined && pivot2.usingFactor) {
                    var15.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = bg2.rawTile.width;
            var rawTileHeight: Float = bg2.rawTile.height;
            var15 = new h2d.col.IPoint();
            var pivot3: SpritePivot = bg2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                var15.x = -Std.int(bg2.pivot.coordX);
                var15.y = -Std.int(bg2.pivot.coordY);
            } else {
                var pivot4: SpritePivot = bg2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    var15.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                }
            }
        }
        bg2.rawTile.dx = var15.x;
        bg2.rawTile.dy = var15.y;
        var var114: Float = var43 + bg2.rawTile.width;
        var var119: Float = -67.0 + Math.random() * 234.0;
        var p: HParticle = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxWhiteRay", (null : ((Int) -> Int)), null)), var114, var119, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
        p.setFadeS((this.gameOverVersion ? 1.0 : 0.4 + Math.random() * 0.09999999999999998), 0.6, 0.6);
        p.scaleX = 15.0 + Math.random() * 25.0;
        p.scaleY = 4.0 + Math.random() * 2.0;
        p.scaleMul = 0.97 + Math.random() * 0.040000000000000036;
        p.rotation = 3.14 - 0.35 * (0.8 + Math.random() * 0.3999999999999999);
        var var157: Int = (this.gameOverVersion ? 0 : 16766678);
        {
            var rtRgbMix: Float = 1.0;
            var rFrom: Float = (((16777215 : UInt) >>> 16) : UInt);
            var rMix: Float = rFrom + ((((var157 : UInt) >>> 16) : UInt) - rFrom) * rtRgbMix;
            p.r = Std.int((rMix > 0.0 ? rMix + 0.5 : (rMix < 0.0 ? rMix - 0.5 : 0.0))) / 255.0;
            var gFrom: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var gMix: Float = gFrom + ((((var157 : UInt) >>> 8 & 255) : UInt) - gFrom) * rtRgbMix;
            p.g = Std.int((gMix > 0.0 ? gMix + 0.5 : (gMix < 0.0 ? gMix - 0.5 : 0.0))) / 255.0;
            var bFrom: Float = (((16777215 : UInt) & 255) : UInt);
            var bMix: Float = bFrom + ((((var157 : UInt) & 255) : UInt) - bFrom) * rtRgbMix;
            p.b = Std.int((bMix > 0.0 ? bMix + 0.5 : (bMix < 0.0 ? bMix - 0.5 : 0.0))) / 255.0;
        }
        p.set_lifeS(0.6 + Math.random() * 0.4);
    }

    public function dustFx(): Void {
        var i: Int = 0;
        while (i < 3) {
            i++;
            var z: Float = Math.random() * 0.7;
            var iz: Float = 1.0 - z;
            var bg2: HSprite = this.bg;
            var var18: h2d.col.IPoint;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                var frameData2: FrameData = bg2.frameData;
                bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float = frameData2.realX;
                var realY2: Float = frameData2.realY;
                var realWid2: Float = frameData2.realWid;
                var realHei2: Float = frameData2.realHei;
                var18 = new h2d.col.IPoint();
                var owner741 = bg2.pivot;
                if (!owner741.isUndefined && !owner741.usingFactor) {
                    var18.x = -Std.int(bg2.pivot.coordX + realX2);
                    var18.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    var owner1060 = bg2.pivot;
                    if (!owner1060.isUndefined && owner1060.usingFactor) {
                        var18.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                        var18.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float = bg2.rawTile.width;
                var rawTileHeight: Float = bg2.rawTile.height;
                var18 = new h2d.col.IPoint();
                var pv1 = bg2.pivot;
                if (!pv1.isUndefined && !pv1.usingFactor) {
                    var18.x = -Std.int(bg2.pivot.coordX);
                    var18.y = -Std.int(bg2.pivot.coordY);
                } else {
                    var pv2 = bg2.pivot;
                    if (!pv2.isUndefined && pv2.usingFactor) {
                        var18.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        var18.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = var18.x;
            bg2.rawTile.dy = var18.y;
            var rawTileWidth2: Float = bg2.rawTile.width;
            var var120: Float = Math.random() * rawTileWidth2;
            var bg3: HSprite = this.bg;
            var var140: h2d.col.IPoint;
            if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                var frameData3: FrameData = bg3.frameData;
                bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float = frameData3.realX;
                var realY3: Float = frameData3.realY;
                var realWid3: Float = frameData3.realWid;
                var realHei3: Float = frameData3.realHei;
                var140 = new h2d.col.IPoint();
                var owner2875 = bg3.pivot;
                if (!owner2875.isUndefined && !owner2875.usingFactor) {
                    var140.x = -Std.int(bg3.pivot.coordX + realX3);
                    var140.y = -Std.int(bg3.pivot.coordY + realY3);
                } else {
                    var owner3293 = bg3.pivot;
                    if (!owner3293.isUndefined && owner3293.usingFactor) {
                        var140.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                        var140.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth3: Float = bg3.rawTile.width;
                var rawTileHeight2: Float = bg3.rawTile.height;
                var140 = new h2d.col.IPoint();
                var pv3 = bg3.pivot;
                if (!pv3.isUndefined && !pv3.usingFactor) {
                    var140.x = -Std.int(bg3.pivot.coordX);
                    var140.y = -Std.int(bg3.pivot.coordY);
                } else {
                    var pv4 = bg3.pivot;
                    if (!pv4.isUndefined && pv4.usingFactor) {
                        var140.x = -Std.int(rawTileWidth3 * bg3.pivot.centerFactorX);
                        var140.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                    }
                }
            }
            bg3.rawTile.dx = var140.x;
            bg3.rawTile.dy = var140.y;
            var rawTileHeight3: Float = bg3.rawTile.height;
            var var212: Float = 0.6 + Math.random() * 0.35;
            var p: HParticle = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxParallaxDust", (null : ((Int) -> Int)), null)), var120, rawTileHeight3 * var212, (null : { var __alloc: Int; }), (null : tool.FxTileCache.FxTile));
            var var219: Int = (this.gameOverVersion ? 0 : 9849115);
            p.colorize(var219);
            var var281: Float = 0.05 + Math.random() * 0.09999999999999999;
            p.scaleX = p.scaleY = var281 * iz;
            p.rotation = Math.random() * 6.28;
            var var291: Float = (0.8 + Math.random() * 0.09999999999999998) * iz;
            p.setFadeS(var291, 1.0, 1.0);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.dx = -(1.5 + Math.random()) * iz;
            var var315: Float = (-0.15 + Math.random() * 0.25) * iz;
            p.dy = var315;
            p.gy = Math.random() * 0.005;
            p.set_lifeS(0.6 + Math.random() * 0.4);
        }
    }

    public function dustParticlesFX(bigDustColor: Int, bigDustAlpha: Float, smallDustColor: Int, smallDustAlpha: Float): Void {
        var padding: Int;
        var z: Float;
        var p: HParticle;
        if (bigDustAlpha > 0.0) {
            padding = 100;
            z = 0.5 + Math.random() * 0.5;
            var var54: Float = -padding;
            var bg2: HSprite = this.bg;
            var var22: h2d.col.IPoint;
            if (!bg2.destroyed && bg2.lib != null && bg2.groupName != null && bg2.frameData != null) {
                var frameData2: FrameData;
                frameData2 = bg2.frameData;
                bg2.rawTile.setPosition(frameData2.x, frameData2.y);
                bg2.rawTile.setSize(frameData2.wid, frameData2.hei);
                var realX2: Float;
                realX2 = frameData2.realX;
                var realY2: Float;
                realY2 = frameData2.realY;
                var realWid2: Float;
                realWid2 = frameData2.realWid;
                var realHei2: Float;
                realHei2 = frameData2.realHei;
                var22 = new h2d.col.IPoint();
                var rtDustPivot = bg2.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var22.x = -Std.int(bg2.pivot.coordX + realX2);
                    var22.y = -Std.int(bg2.pivot.coordY + realY2);
                } else {
                    var rtDustPivot = bg2.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var22.x = -Std.int(realWid2 * bg2.pivot.centerFactorX + realX2);
                        var22.y = -Std.int(realHei2 * bg2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = bg2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = bg2.rawTile.height;
                var22 = new h2d.col.IPoint();
                var rtDustPivot = bg2.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var22.x = -Std.int(bg2.pivot.coordX);
                    var22.y = -Std.int(bg2.pivot.coordY);
                } else {
                    var rtDustPivot = bg2.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var22.x = -Std.int(rawTileWidth * bg2.pivot.centerFactorX);
                        var22.y = -Std.int(rawTileHeight * bg2.pivot.centerFactorY);
                    }
                }
            }
            bg2.rawTile.dx = var22.x;
            bg2.rawTile.dy = var22.y;
            var var127: Float = (bg2.rawTile.width:Float) + padding;
            var var131: Float = var54 + Math.random() * (var127 - var54);
            var var133: Float = -padding;
            var bg3: HSprite = this.bg;
            var var153: h2d.col.IPoint;
            if (!bg3.destroyed && bg3.lib != null && bg3.groupName != null && bg3.frameData != null) {
                var frameData3: FrameData;
                frameData3 = bg3.frameData;
                bg3.rawTile.setPosition(frameData3.x, frameData3.y);
                bg3.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                var153 = new h2d.col.IPoint();
                var rtDustPivot = bg3.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var153.x = -Std.int(bg3.pivot.coordX + realX3);
                    var153.y = -Std.int(bg3.pivot.coordY + realY3);
                } else {
                    var rtDustPivot = bg3.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var153.x = -Std.int(realWid3 * bg3.pivot.centerFactorX + realX3);
                        var153.y = -Std.int(realHei3 * bg3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = bg3.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = bg3.rawTile.height;
                var153 = new h2d.col.IPoint();
                var rtDustPivot = bg3.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var153.x = -Std.int(bg3.pivot.coordX);
                    var153.y = -Std.int(bg3.pivot.coordY);
                } else {
                    var rtDustPivot = bg3.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var153.x = -Std.int(rawTileWidth2 * bg3.pivot.centerFactorX);
                        var153.y = -Std.int(rawTileHeight2 * bg3.pivot.centerFactorY);
                    }
                }
            }
            bg3.rawTile.dx = var153.x;
            bg3.rawTile.dy = var153.y;
            var var221: Float = (bg3.rawTile.height:Float) + padding;
            var var225: Float = var133 + Math.random() * (var221 - var133);
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("dustLensFG", (null:Int->Int), null)), var131, var225, (null:{var __alloc:Int;}), null);
            var rtMix = 1.0;
            var rtWhitevar234 = 16777215;
            var var234: Float = (rtWhitevar234 >>> 16 : UInt);
            var var240: Float = var234 + ((((bigDustColor >>> 16 : UInt))) - var234) * rtMix;
            p.r = Std.int((var240 > 0.0 ? var240 + 0.5 : (var240 < 0.0 ? var240 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar255 = 16777215;
            var var255: Float = (rtWhitevar255 >>> 8 & 255 : UInt);
            var var262: Float = var255 + ((((bigDustColor >>> 8 & 255 : UInt))) - var255) * rtMix;
            p.g = Std.int((var262 > 0.0 ? var262 + 0.5 : (var262 < 0.0 ? var262 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar274 = 16777215;
            var var274: Float = (rtWhitevar274 & 255 : UInt);
            var var279: Float = var274 + (((bigDustColor & 255 : UInt)) - var274) * rtMix;
            p.b = Std.int((var279 > 0.0 ? var279 + 0.5 : (var279 < 0.0 ? var279 - 0.5 : 0.0))) / 255.0;
            p.setFadeS((0.5 + Math.random() * 0.25) * (0.2 + 0.8 * (1.0 - z)) * bigDustAlpha, 0.9, 1.0);
            p.scaleX = p.scaleY = 0.2 + z * (0.4 + Math.random() * 0.19999999999999996);
            p.dx = (-0.02 + Math.random() * 0.22) * (0.3 + 0.7 * z);
            p.dy = (0.06 + Math.random() * 0.24) * (0.3 + 0.7 * z);
            p.set_lifeS(1.0 + Math.random() * 2.0);
        }
        if (smallDustAlpha > 0.0) {
            padding = 100;
            z = Math.random() * 0.9;
            var var341: Float = -padding;
            var bg4: HSprite = this.bg;
            var var362: h2d.col.IPoint;
            if (!bg4.destroyed && bg4.lib != null && bg4.groupName != null && bg4.frameData != null) {
                var frameData4: FrameData;
                frameData4 = bg4.frameData;
                bg4.rawTile.setPosition(frameData4.x, frameData4.y);
                bg4.rawTile.setSize(frameData4.wid, frameData4.hei);
                var realX4: Float;
                realX4 = frameData4.realX;
                var realY4: Float;
                realY4 = frameData4.realY;
                var realWid4: Float;
                realWid4 = frameData4.realWid;
                var realHei4: Float;
                realHei4 = frameData4.realHei;
                var362 = new h2d.col.IPoint();
                var rtDustPivot = bg4.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var362.x = -Std.int(bg4.pivot.coordX + realX4);
                    var362.y = -Std.int(bg4.pivot.coordY + realY4);
                } else {
                    var rtDustPivot = bg4.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var362.x = -Std.int(realWid4 * bg4.pivot.centerFactorX + realX4);
                        var362.y = -Std.int(realHei4 * bg4.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                var rawTileWidth3: Float;
                rawTileWidth3 = bg4.rawTile.width;
                var rawTileHeight3: Float;
                rawTileHeight3 = bg4.rawTile.height;
                var362 = new h2d.col.IPoint();
                var rtDustPivot = bg4.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var362.x = -Std.int(bg4.pivot.coordX);
                    var362.y = -Std.int(bg4.pivot.coordY);
                } else {
                    var rtDustPivot = bg4.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var362.x = -Std.int(rawTileWidth3 * bg4.pivot.centerFactorX);
                        var362.y = -Std.int(rawTileHeight3 * bg4.pivot.centerFactorY);
                    }
                }
            }
            bg4.rawTile.dx = var362.x;
            bg4.rawTile.dy = var362.y;
            var var433: Float = (bg4.rawTile.width:Float) + padding;
            var var437: Float = var341 + Math.random() * (var433 - var341);
            var var439: Float = -padding;
            var bg5: HSprite = this.bg;
            var var460: h2d.col.IPoint;
            if (!bg5.destroyed && bg5.lib != null && bg5.groupName != null && bg5.frameData != null) {
                var frameData5: FrameData;
                frameData5 = bg5.frameData;
                bg5.rawTile.setPosition(frameData5.x, frameData5.y);
                bg5.rawTile.setSize(frameData5.wid, frameData5.hei);
                var realX5: Float;
                realX5 = frameData5.realX;
                var realY5: Float;
                realY5 = frameData5.realY;
                var realWid5: Float;
                realWid5 = frameData5.realWid;
                var realHei5: Float;
                realHei5 = frameData5.realHei;
                var460 = new h2d.col.IPoint();
                var rtDustPivot = bg5.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var460.x = -Std.int(bg5.pivot.coordX + realX5);
                    var460.y = -Std.int(bg5.pivot.coordY + realY5);
                } else {
                    var rtDustPivot = bg5.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var460.x = -Std.int(realWid5 * bg5.pivot.centerFactorX + realX5);
                        var460.y = -Std.int(realHei5 * bg5.pivot.centerFactorY + realY5);
                    }
                }
            } else {
                var rawTileWidth4: Float;
                rawTileWidth4 = bg5.rawTile.width;
                var rawTileHeight4: Float;
                rawTileHeight4 = bg5.rawTile.height;
                var460 = new h2d.col.IPoint();
                var rtDustPivot = bg5.pivot;
                if (!rtDustPivot.isUndefined && !rtDustPivot.usingFactor) {
                    var460.x = -Std.int(bg5.pivot.coordX);
                    var460.y = -Std.int(bg5.pivot.coordY);
                } else {
                    var rtDustPivot = bg5.pivot;
                    if (!rtDustPivot.isUndefined && rtDustPivot.usingFactor) {
                        var460.x = -Std.int(rawTileWidth4 * bg5.pivot.centerFactorX);
                        var460.y = -Std.int(rawTileHeight4 * bg5.pivot.centerFactorY);
                    }
                }
            }
            bg5.rawTile.dx = var460.x;
            bg5.rawTile.dy = var460.y;
            var var531: Float = (bg5.rawTile.height:Float) + padding;
            var var535: Float = var439 + Math.random() * (var531 - var439);
            p = this.pool.alloc(this.fxSbNormal, new tool.FxTileCache.FxTile(null, Assets.fx.getTileRandom("fxParallaxDust", (null:Int->Int), null)), var437, var535, (null:{var __alloc:Int;}), null);
            var rtMix = 1.0;
            var rtWhitevar557 = 16777215;
            var var557: Float = (rtWhitevar557 >>> 16 : UInt);
            var var563: Float = var557 + ((((smallDustColor >>> 16 : UInt))) - var557) * rtMix;
            p.r = Std.int((var563 > 0.0 ? var563 + 0.5 : (var563 < 0.0 ? var563 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar578 = 16777215;
            var var578: Float = (rtWhitevar578 >>> 8 & 255 : UInt);
            var var586: Float = var578 + ((((smallDustColor >>> 8 & 255 : UInt))) - var578) * rtMix;
            p.g = Std.int((var586 > 0.0 ? var586 + 0.5 : (var586 < 0.0 ? var586 - 0.5 : 0.0))) / 255.0;
            var rtWhitevar599 = 16777215;
            var var599: Float = (rtWhitevar599 & 255 : UInt);
            var var605: Float = var599 + (((smallDustColor & 255 : UInt)) - var599) * rtMix;
            p.b = Std.int((var605 > 0.0 ? var605 + 0.5 : (var605 < 0.0 ? var605 - 0.5 : 0.0))) / 255.0;
            p.setFadeS((0.4 + Math.random() * 0.35) * (0.2 + 0.8 * (1.0 - z)) * smallDustAlpha, 0.9, 1.0);
            p.scaleX = p.scaleY = 0.2 + z * (0.2 + Math.random() * 0.2);
            p.dr = (0.01 + Math.random() * 0.04) * (Std.random(2) * 2 - 1);
            p.dx = (-0.04 + Math.random() * 0.44) * (0.3 + 0.7 * z);
            p.dy = (0.15 + Math.random() * 0.5499999999999999) * (0.3 + 0.7 * z);
            p.set_lifeS(1.0 + Math.random() * 2.0);
        }
    }



}
