// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DynamicBiomeDisp;
import level.LevelMap;
import level.Room;
import libs.heaps.Emitter;
import level.disp.WaterFall;
import libs.Rand;
import libs.StdUtils.ArrayStd;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.TileFlipMode;
import libs.misc.Color;
import libs.misc.Lib;
import libs.tilemap.Compare;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import light.PointLight;
import light.Scatterer;
import light.Visibility;
import shader.Foggy;
import shader.GlowKey;
import shader.GradientMap;
import shader.NormalMap;
import shader.RedirectToDisplace;
import shader.Reflected;

enum __ClosureCtx_9109 {
    Ctx(arg0: ((Float, Float, Int) -> Void), arg1: Float, arg2: Float);
}

class Shipwreck extends DynamicBiomeDisp {
    public var glowShader: GlowKey;
    public var horizonCY: Int;
    public var horizonY: Float;
    public var centerX: Float;
    public var fishSprite: HSprite;
    public var godrayInfos: Rows.LevelParallaxRow;
    public var behindWaterfallScrollers: Array<h2d.Bitmap>;
    public var frontOfWaterfallScrollers: Array<h2d.Bitmap>;
    public var maskScrollers: Array<h2d.Mask>;
    public var godRays: Array<{ var mask: h2d.Mask; var rays: Array<DynElem>; var room: Room; var sb: HSpriteBatch; }>;
    public var blorgSprites: Array<HSprite>;
    public var waterfallInfos: Rows.LevelParallaxRow;
    public var waterfallSprite: h2d.Object;
    public var waterfallDisplaceSb: HSpriteBatch;
    public var waterfallAddSb: HSpriteBatch;
    public var waterfalls: Array<WaterFall>;
    public var seaSprite: h2d.Object;
    public var seaSurfaceSb: HSpriteBatch;
    public var bubblesFxSb: HSpriteBatch;
    public var gradientMapShaderToUpdate: Array<GradientMap>;
    public var dioramaFog: h2d.Graphics;
    public var dioramaDarkness: h2d.Graphics;
    public var mainPropsGlowShader: GlowKey;
    public var ambiantChannel: hxd.snd.Channel;

    public function new(p: pr.Level, m: LevelMap, biome1: String, biome2: String) {
        this.godRays = ([] : Array<{ var mask: h2d.Mask; var rays: Array<DynElem>; var room: Room; var sb: HSpriteBatch; }>);
        var blendConf: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; } = { blendLights: true, blendCamDust: true, blendCamFog: true, blendAmbientFog: true, blendAmbient: true, blendGroundSmoke: true, blendShadows: false };
        this.gradientMapShaderToUpdate = ([] : Array<GradientMap>);
        super(p, m, biome1, biome2, blendConf, (cast Data.level.byId.get("Shipwreck") : Rows.LevelRow2).parallax);
        var colorsData1: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 4438814, outer: 2509740 }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.glowShader = new GlowKey(colorsData1);
        this.groupFrontWalls.addShader(this.glowShader);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: cast(m.infos.props.propsInnerGlow, Int), outer: m.infos.props.propsOuterGlow }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.mainPropsGlowShader = new GlowKey(colorsData);
        this.groupMainProps.addShader(this.glowShader);
        this.waterfallSprite = new h2d.Object(null);
        this.level.scroller.addChildAt(this.waterfallSprite, Const.DP_BACKGROUND);
        var assetsFxDisplace: SpriteLib = Assets.fxDisplace;
        if (assetsFxDisplace.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.waterfallDisplaceSb = new HSpriteBatch(assetsFxDisplace.pages[0], this.waterfallSprite);
        this.waterfallDisplaceSb.hasRotationScale = true;
        this.waterfallDisplaceSb.smooth = true;
        (cast this.waterfallDisplaceSb.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.waterfallAddSb = new HSpriteBatch(assetsFx.pages[0], this.waterfallSprite);
        this.waterfallAddSb.blendMode = h2d.BlendMode.Add;
        this.waterfallAddSb.hasRotationScale = true;
        this.seaSprite = new h2d.Object(null);
        this.level.scroller.addChildAt(this.seaSprite, Const.DP_BACKGROUND);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.seaSurfaceSb = new HSpriteBatch(assetsFx2.pages[0], this.seaSprite);
        this.seaSurfaceSb.blendMode = h2d.BlendMode.Add;
        this.seaSurfaceSb.hasRotationScale = true;
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.bubblesFxSb = new HSpriteBatch(assetsFx3.pages[0], this.seaSprite);
        this.bubblesFxSb.blendMode = h2d.BlendMode.Add;
        this.bubblesFxSb.hasRotationScale = true;
        this.behindWaterfallScrollers = ([] : Array<h2d.Bitmap>);
        this.frontOfWaterfallScrollers = ([] : Array<h2d.Bitmap>);
        this.maskScrollers = ([] : Array<h2d.Mask>);
        this.blorgSprites = ([] : Array<HSprite>);
        this.waterfalls = ([] : Array<WaterFall>);
        this.computeHorizonY();
        this.godrayInfos = this.findParallaxInfoByName("SH_GodRayScrollers");
        this.waterfallInfos = this.findParallaxInfoByName("SH_WaterfallScrollers");
        this.floorJunkTileGroup = this.groupMainProps;
        this.cullingBounds = new h2d.col.Bounds();
    }

    public function findParallaxInfoByName(name: String): Rows.LevelParallaxRow {
        var parallaxInfo = this.parallaxInfo;
        var i: Int = 0;
        while (i < parallaxInfo.length) {
            var parallax_ = parallaxInfo[i++];
            if (parallax_.name == name) {
                return parallax_;
            }
        }
        return null;
    }

    public function computeHorizonY(): Void {
        this.horizonCY = Math.floor(this.lmap.hei * cast(this.lmap.infos.props.horizon, Float));
        this.centerX = this.lmap.wid / 2.0;
        this.horizonY = this.horizonCY * 24;
        this.centerX *= 24.0;
    }

    public override function addTorch(px: Float, py: Float, back: h2d.Tile, checkWallUsed: Bool = true): Void {
        var lmap2: LevelMap = this.lmap;
        var n: Int = Std.int(px / 24.0);
        var n2: Int = Std.int(py / 24.0) - 1;
        var decoGrid3: Int = (n >= 0 && n < lmap2.wid && n2 >= 0 && n2 < lmap2.hei ? lmap2.decoGrid[n + n2 * lmap2.wid] : 0);
        if (decoGrid3 & 262144 != 0 && checkWallUsed) {
            return;
        }
        var lmap3: LevelMap = this.lmap;
        var n3: Int = Std.int(px / 24.0);
        var n4: Int = Std.int(py / 24.0) - 1;
        var decoGrid4: Int = (n3 >= 0 && n3 < lmap3.wid && n4 >= 0 && n4 < lmap3.hei ? lmap3.decoGrid[n3 + n4 * lmap3.wid] : 0);
        if (decoGrid4 & 64 != 0) {
            return;
        }
        var lmap4: LevelMap = this.lmap;
        var n5: Int = Std.int(px / 24.0);
        var n6: Int = Std.int(py / 24.0) - 1;
        var decoGrid5: Int = (n5 >= 0 && n5 < lmap4.wid && n6 >= 0 && n6 < lmap4.hei ? lmap4.decoGrid[n5 + n6 * lmap4.wid] : 0);
        if (decoGrid5 & 16384 != 0) {
            return;
        }
        var px1: Int = Std.int(px);
        var py1: Int = Std.int(py);
        if (back != null) {
            super.addPixelTile(this.groupBackWallProps, back, px1, py1, 262144, null, null, null, null, null);
        }
        var t: h2d.Tile = Assets.common.getTile("torch", 0, 0.5, 0.0, null);
        super.addPixelTile(this.groupBackWallProps, t, px1, py1, 262144, null, null, null, null, null);
        this.lightPoints.push(new tool.CPoint(px1, py1));
        var light_: HSpriteBE = (this.horizonY < py1 ? super.addLightFX("fxTorchTurquoise") : super.addLightFX("fxTorchYellow"));
        var light_Pivot: SpritePivot = light_.pivot;
        light_Pivot.centerFactorX = 0.5;
        light_Pivot.centerFactorY = 0.5;
        light_Pivot.usingFactor = true;
        light_Pivot.isUndefined = false;
        light_.updateTile();
        light_.x = px1;
        light_.y = py1;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        var animManager: AnimManager = light_._animManager;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = 0.5;
        }
        light_.a = 0.5;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        light_._animManager.unsync();
        super.addDecoLight(px1, py1, "Torch");
        var fx: Fx = this.level.fx;
        var ex: Null<Float> = null;
        var ey: Null<Float> = null;
        var tickS: Null<Float> = null;
        var e: Emitter = new Emitter("torch", 60);
        if (ex != null) {
            e.x = ex;
        }
        if (ey != null) {
            e.y = ey;
        }
        if (tickS != null) {
            e.tickS = tickS;
        }
        e.padding = 100;
        fx.emitters.push(e);
        e.activeCond = () -> {
        var viewport: Viewport = fx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) {
            return false;
        }
        return true;
    };
        var w: Null<Float> = null;
        var h: Null<Float> = null;
        e.x = px1;
        e.y = py1 - 2;
        if (w != null) {
            e.wid = w;
        }
        if (h != null) {
            e.hei = h;
        }
        if (h == null && w != null) {
            e.hei = w;
        }
        e.padding = 50;
        e.tickS = 0.3;
        var __cap0: ((Float, Float, Int) -> Void) = fx.torchFlame;
        var __cap1: Float = e.x;
        var __cap2: Float = e.y;
        e.onUpdate = (function(): Void {
            __cap0(__cap1, __cap2, 16731392);
        });
        var lmap5: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var n7: Int = Std.int(px1 / 24);
        var n8: Int = Std.int(py1 / 24) - 1;
        for (i in 0...(cast 2 : Int)) {
            for (i2 in 0...(cast 1 : Int)) {
                var n9: Int = n7 + i2 + (n8 + i) * lmap5.wid;
                var decoGrid: Array<Int> = lmap5.decoGrid;
                var n10: Int = 1 << Type.enumIndex(wallUsed);
                decoGrid[n9] = (decoGrid[n9] : Int) | n10;
            }
        }
        this.level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/torch_loop1.wav", hxd.res.Sound); }) : hxd.res.Sound), px1, py1, 0.1);
    }

    public override function render(): Void {
        super.render();
        if (this.level.map.infos.props.droneMusic != null) {
            this.ambiantChannel = this.level.lAudio.addAmbientLoop(tool.MusicManager.get(this.level.map.infos.props.droneMusic, null), 1.0);
        }
    }

    public override function renderGroundSmoke(): Void {
        var tile: h2d.Tile = Assets.common.getTile("smokeS", 0, 0.0, 1.0, null);
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var start: Int;
            start = -1;
            var xmin: Int;
            xmin = start;
            var n: Int;
            n = 0;
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            while (n < lmapWid) {
                var cx: Int;
                cx = n;
                var xmax: Int;
                xmax = cx;
                xmax = cx;
                n++;
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var decoGrid: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                var flag: Bool;
                if (decoGrid & 512 != 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var decoGrid2: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                    flag = decoGrid2 & 131072 == 0;
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var decoGrid3: Int = (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[cx + cy * lmap4.wid] : 0);
                    flag2 = decoGrid3 & 134217728 == 0;
                } else {
                    flag2 = false;
                }
                var isValid: Bool;
                isValid = flag2 && cx < this.lmap.wid;
                if (start < 0 && isValid) {
                    start = cx;
                } else {
                    if (start > 0 && !isValid) {
                        var width: Int;
                        width = cx - start;
                        if (width < 4) {
                            start = -1;
                        } else {
                            var tgSmoke: h2d.TileGroup;
                            tgSmoke = this.tgSmoke;
                            tgSmoke.content.addTransform(start * 24, (cy + 1) * 24, width * 24 / tile.width, 1.0, 0.0, tgSmoke.curColor, tile);
                            start = -1;
                        }
                    }
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var waterfallDisplaceSb: HSpriteBatch = this.waterfallDisplaceSb;
        if (waterfallDisplaceSb != null && waterfallDisplaceSb.parent != null) {
            waterfallDisplaceSb.parent.removeChild(waterfallDisplaceSb);
        }
        var waterfallAddSb: HSpriteBatch = this.waterfallAddSb;
        if (waterfallAddSb != null && waterfallAddSb.parent != null) {
            waterfallAddSb.parent.removeChild(waterfallAddSb);
        }
        var waterfallSprite: h2d.Object = this.waterfallSprite;
        if (waterfallSprite != null && waterfallSprite.parent != null) {
            waterfallSprite.parent.removeChild(waterfallSprite);
        }
        var seaSurfaceSb: HSpriteBatch = this.seaSurfaceSb;
        if (seaSurfaceSb != null && seaSurfaceSb.parent != null) {
            seaSurfaceSb.parent.removeChild(seaSurfaceSb);
        }
        var bubblesFxSb: HSpriteBatch = this.bubblesFxSb;
        if (bubblesFxSb != null && bubblesFxSb.parent != null) {
            bubblesFxSb.parent.removeChild(bubblesFxSb);
        }
        var seaSprite: h2d.Object = this.seaSprite;
        if (seaSprite != null && seaSprite.parent != null) {
            seaSprite.parent.removeChild(seaSprite);
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        this.renderAlcoves();
        this.renderBoatOutline();
        this.renderWindows();
        this.renderPatchs();
        this.renderTorches();
        this.renderBlorgs();
    }

    public function renderTorches(): Void {
        var ncolSelector: Selector = new Selector(8, 9175194, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var rectangles: Array<Rectangle> = ([] : Array<Rectangle>);
        for (rect in rects) {
            if (rect.wid >= 3 && rect.hei >= 3) {
                rectangles.push(rect);
            }
        }
        rects = rectangles;
        for (r in rects) {
            if (Math.random() < (cast 0)) {
                var lmap: LevelMap;
                lmap = this.lmap;
                var rX: Int;
                rX = r.x;
                var rY: Int;
                rY = r.y;
                var decoGrid: Int = (rX >= 0 && rX < lmap.wid && rY >= 0 && rY < lmap.hei ? lmap.decoGrid[rX + rY * lmap.wid] : 0);
                if (decoGrid & 4194304 != 0 && r.hei <= 3) {
                    continue;
                }
                this.addTorch((r.x + r.wid * 0.5) * 24.0, (r.y + r.hei - 2) * 24, null);
            }
        }
    }

    public function renderWindows(): Void {
        var ncolSelector: Selector = new Selector(8, 262170, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var windowSpriteSizes: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSize("window/window");
        if (windowSpriteSizes.length != 0) {
            var smallestTile: { var frames: Array<Int>; var height: Int; var width: Int; } = windowSpriteSizes[0];
            var rectangles: Array<Rectangle> = ([] : Array<Rectangle>);
            for (rect in rects) {
                if (rect.hei >= smallestTile.height && rect.wid >= smallestTile.width) {
                    rectangles.push(rect);
                }
            }
            rects = rectangles;
            windowSpriteSizes.reverse();
            var flipMode: TileFlipMode = TileFlipMode.None;
            for (r in rects) {
                if (this.horizonCY >= r.y && r.y + r.hei >= this.horizonCY) {
                    continue;
                }
                if (Math.random() < 0.7) {
                    var tileData: { var frames: Array<Int>; var height: Int; var width: Int; };
                    tileData = this.getBiggestSpriteSizeThatFit(r.wid, r.hei, windowSpriteSizes);
                    var frame: Int;
                    frame = tileData.frames[Std.random(tileData.frames.length - 1 + 1)];
                    if (Math.random() > 0.5) {
                        flipMode = TileFlipMode.FlipX;
                    }
                    super.addTileAtFrame(this.groupBackWalls, "window/window", r.x, r.y, frame, 0.0, 0.0, 0.0, 0.0, 786448, 262144, null, flipMode, null, null);
                }
                flipMode = TileFlipMode.None;
            }
        }
    }

    public function renderAlcoves(): Void {
        var ncolSelector: Selector = new Selector(520, 262682, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var alcoveSpriteSize: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSize("alcove/alcove");
        var length: Int;
        if (alcoveSpriteSize.length != 0) {
            var smallestTile: { var frames: Array<Int>; var height: Int; var width: Int; } = alcoveSpriteSize[0];
            alcoveSpriteSize.reverse();
            for (rect in rects) {
                var cxSpot: Int;
                cxSpot = 0;
                var cxBiggestSpot: Int;
                cxBiggestSpot = 0;
                var longestLength: Int;
                longestLength = 0;
                length = 0;
                var n2: Int;
                n2 = rect.x + rect.wid - 1;
                var cx: Int;
                for (cx in rect.x...n2) {
                    if (rect.y - this.lmap.getCeilY(cx, rect.y, null, null) >= smallestTile.height) {
                        if (length > 0) {
                            length++;
                        } else {
                            cxSpot = cx;
                            length++;
                        }
                    } else {
                        if (length > 0 && longestLength < length) {
                            cxBiggestSpot = cxSpot;
                            longestLength = length;
                            length = 0;
                        }
                    }
                }
                if (smallestTile.width < longestLength) {
                    var cy: Int;
                    cy = rect.y - smallestTile.height + 1;
                    var n: Int;
                    n = Std.int(longestLength / smallestTile.width);
                    var offset: Int;
                    offset = Std.random(longestLength % (smallestTile.width : Int) + 1);
                    for (i in 0...n) {
                        cx = cxBiggestSpot + offset + i * smallestTile.width;
                        super.addTileAtFrame(this.groupBackWallProps, "alcove/alcove", cx, cy, smallestTile.frames[Std.random(smallestTile.frames.length - 1 + 1)], 0.0, 0.0, 0.0, 0.0, 786448, 786432, null, null, null, null);
                    }
                }
            }
        }
    }

    public function renderPatchs(): Void {
        var ncolSelector: Selector = new Selector(8, 24, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var patchSpriteSizes: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSize("patch/patch");
        if (patchSpriteSizes.length != 0) {
            var smallestTile: { var frames: Array<Int>; var height: Int; var width: Int; } = patchSpriteSizes[0];
            var rectangles: Array<Rectangle> = ([] : Array<Rectangle>);
            for (rect2 in rects) {
                if (rect2.hei >= smallestTile.height && rect2.wid >= smallestTile.width) {
                    rectangles.push(rect2);
                }
            }
            rects = rectangles;
            patchSpriteSizes.reverse();
            for (rect in rects) {
                var tileData: { var frames: Array<Int>; var height: Int; var width: Int; };
                tileData = this.getBiggestSpriteSizeThatFit(rect.wid, rect.hei, patchSpriteSizes);
                var tileDataFrames: Array<Int>;
                tileDataFrames = tileData.frames;
                var frame: Int;
                frame = tileData.frames[Std.random(tileData.frames.length - 1 + 1)];
                var tileDataWidth: Int;
                tileDataWidth = tileData.width;
                var cx: Int;
                cx = rect.x + Std.random(rect.wid - tileData.width + 1);
                var tileDataHeight: Int;
                tileDataHeight = tileData.height;
                var cy: Int;
                cy = rect.y + Std.random(rect.hei - tileData.height + 1);
                super.addTileAtFrame(this.groupBackWallProps, "patch/patch", cx, cy, frame, 0.0, 0.0, 0.0, 0.0, null, null, null, null, null, null);
            }
        }
    }

    public function renderBlorgs(): Void {
        var ncolSelector: Selector = new Selector(8, 287578, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var blorgSpriteSizes: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSize("blorg/blorg");
        var blorgGlowSpriteSizes: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSize("blorg/blorgGlow");
        if (blorgSpriteSizes.length != 0) {
            var smallestTile: { var frames: Array<Int>; var height: Int; var width: Int; } = blorgSpriteSizes[0];
            var rectangles: Array<Rectangle> = ([] : Array<Rectangle>);
            for (rect in rects) {
                if (rect.hei >= smallestTile.height && rect.wid >= smallestTile.width) {
                    rectangles.push(rect);
                }
            }
            rects = rectangles;
            blorgSpriteSizes.reverse();
            blorgGlowSpriteSizes.reverse();
            for (r in rects) {
                if (Math.random() < 0.6) {
                    var withGlow: Bool = Math.random() > 0.5;
                    var cx: Int = r.x;
                    var cy: Int = r.y;
                    var rWid: Int = r.wid;
                    var rHei: Int = r.hei;
                    var blorgGlowSpriteSizes2: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = (withGlow ? blorgGlowSpriteSizes : blorgSpriteSizes);
                    var tileData: { var frames: Array<Int>; var height: Int; var width: Int; };
                    tileData = this.getBiggestSpriteSizeThatFit(rWid, rHei, blorgGlowSpriteSizes2);
                    cx = r.x + Std.random(r.wid - tileData.width + 1);
                    cy = r.y + Std.random(r.hei - tileData.height + 1);
                    var frame: Int = tileData.frames[Std.random(tileData.frames.length - 1 + 1)];
                    this.placeBlorg(frame, cx, cy, withGlow);
                    var levelFx: Fx = this.level.fx;
                    var e: Emitter = new Emitter("blorg", 60);
                    var omitted2126: Null<Int> = null;
                    if (omitted2126 != null) {
                        e.x = cast(null, Float);
                    }
                    var omitted2299: Null<Int> = null;
                    if (omitted2299 != null) {
                        e.y = cast(null, Float);
                    }
                    var omitted2472: Entity = null;
                    if (omitted2472 != null) {
                        e.tickS = cast(null, Float);
                    }
                    e.padding = 100;
                    levelFx.emitters.push(e);
                    e.activeCond = () -> {
        var viewport: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
        if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) {
            return false;
        }
        if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) {
            return false;
        }
        return true;
    };
                    e.x = cx * 24;
                    e.y = cy * 24;
                    var omitted3627: Null<Int> = null;
                    if (omitted3627 != null) {
                        e.wid = cast(null, Float);
                    }
                    var omitted3802: Entity = null;
                    if (omitted3802 != null) {
                        e.hei = cast(null, Float);
                    }
                    if (null == null && null != null) {
                        e.hei = cast(null, Float);
                    }
                    e.padding = 50;
                    e.tickS = 0.5;
                    e.onUpdate = this.level.fx.blorgDisplace.bind(cx * 24, cy * 24, 1.0, frame, withGlow);
                }
            }
        }
    }

    public function renderBoatOutline(): Void {
        this.renderBigBoatOutline("outline/outlineBoatBack");
        this.renderJunkBoatOutline("outline/outlineJunkBack");
        this.renderBigBoatOutline("outline/outlineBoatFront");
        this.renderJunkBoatOutline("outline/outlineJunkFront");
        this.renderCornerBoatOutline("outline/outlineBoatCornerFront");
        this.renderCornerExt();
    }

    public function renderJunkBoatOutline(spriteName: String): Void {
        var ncolSelector: Selector = new Selector(65792, 65800, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        {
            ncolSelector = new Selector(768, 776, Compare.Equal, 0, null);
            var iterator2: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
            while (iterator2.hasNext()) {
                var sequenceValue = iterator2.next();
                rects.push(sequenceValue);
            }
        }
        {
            ncolSelector = new Selector(4194560, 4194568, Compare.Equal, 0, null);
            var iterator3: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
            while (iterator3.hasNext()) {
                var sequenceValue = iterator3.next();
                rects.push(sequenceValue);
            }
        }
        var frontJunkSpriteSizes: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSizeByHeight(spriteName);
        var maxWidth: Int = this.getMaxWidth(frontJunkSpriteSizes);
        var minWidth: Int = this.getMinWidth(frontJunkSpriteSizes);
        var samples: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = ([] : Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>);
        for (rect in rects) {
            if (rect.x != 0 && rect.x != this.lmap.wid - 1) {
                if (rect.wid > 1 && rect.hei > 1) {
                    var min: Float = Math.min(rect.wid, rect.hei);
                    if (min == rect.wid && rect.wid == 2) {
                        rect.wid = 1;
                        rects.push(new Rectangle(rect.x + 1, rect.y, 1, rect.hei));
                    } else if (min == rect.hei && rect.hei == 2) {
                        rect.hei = 1;
                        rects.push(new Rectangle(rect.x, rect.y + 1, rect.wid, 1));
                    } else {
                        continue;
                    }
                }
                var cx: Int = rect.x;
                var cy: Int = rect.y;
                var flipMode: TileFlipMode;
                var widthThreshold: Int;
                var frame: Int;
                if (rect.wid == 1 && rect.hei > 1) {
                    flipMode = TileFlipMode.None;
                    if (cx < this.lmap.wid && this.lmap.getRoomAt(cx + 1, cy) != null) {
                        if (this.lmap.getRoomAt(cx - 1, cy) != null) {
                            var rectCY: Int = 1;
                            while (rectCY < rect.hei) {
                                if (this.lmap.getRoomAt(cx - 1, cy + rectCY) == null) {
                                    flipMode = TileFlipMode.FlipX;
                                    break;
                                }
                                rectCY++;
                            }
                        } else {
                            flipMode = TileFlipMode.FlipX;
                        }
                    }
                    widthThreshold = maxWidth;
                    for (i in minWidth...maxWidth) {
                        if (this.lmap.getRoomAt(cx, (flipMode == TileFlipMode.FlipX ? cx - i + 1 : cx + i)) != null) {
                            widthThreshold = i;
                            break;
                        }
                    }
                    samples = this.divideRectIntoSprites(rect.hei, frontJunkSpriteSizes, widthThreshold);
                    for (sample in samples) {
                        frame = sample.frames[0];
                        if (flipMode == TileFlipMode.FlipX) {
                            super.addTileAtFrame(this.groupFrontWalls, spriteName, cx - this.getWidthForFrame(spriteName, frame, frontJunkSpriteSizes) + 1, cy, frame, cast 0, cast 0, cast 0, cast 0, 2, null, null, flipMode, null, null);
                        } else {
                            super.addTileAtFrame(this.groupFrontWalls, spriteName, cx, cy, frame, cast 0, cast 0, cast 0, cast 0, 2, null, null, flipMode, null, null);
                        }
                        cy += sample.height;
                    }
                } else {
                    flipMode = TileFlipMode.None;
                    if (cy < this.lmap.hei && this.lmap.getRoomAt(cx, cy - 1) != null) {
                        if (this.lmap.getRoomAt(cx, cy + 1) != null) {
                            var rectCX: Int = 1;
                            while (rectCX < rect.wid) {
                                if (this.lmap.getRoomAt(cx + rectCX, cy + 1) == null) {
                                    flipMode = TileFlipMode.FlipX;
                                    break;
                                }
                                rectCX++;
                            }
                        } else {
                            flipMode = TileFlipMode.FlipX;
                        }
                    }
                    widthThreshold = maxWidth;
                    for (i in minWidth...maxWidth) {
                        if (this.lmap.getRoomAt(cx, (flipMode == TileFlipMode.FlipX ? cy + i : cy - i + 1)) != null) {
                            widthThreshold = i;
                            break;
                        }
                    }
                    samples = this.divideRectIntoSprites(rect.wid, frontJunkSpriteSizes, widthThreshold);
                    for (sample in samples) {
                        frame = sample.frames[0];
                        if (flipMode == TileFlipMode.FlipX) {
                            super.addRotatedTileAtFrame(this.groupFrontWalls, spriteName, cx, cy + this.getWidthForFrame(spriteName, frame, frontJunkSpriteSizes), frame, cast 0, cast 0, cast 0, cast 0, 2, 0, flipMode, -Math.PI / 2.0, null);
                        } else {
                            super.addRotatedTileAtFrame(this.groupFrontWalls, spriteName, cx, cy + 1, frame, cast 0, cast 0, cast 0, cast 0, 2, 0, flipMode, -Math.PI / 2.0, null);
                        }
                        cx += sample.height;
                    }
                }
            }
        }
    }

    public function renderBigBoatOutline(spriteName: String): Void {
        var ncolSelector: Selector = new Selector(65792, 65800, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        ncolSelector = new Selector(768, 776, Compare.Equal, 0, null);
        var iterator2: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
        while (iterator2.hasNext()) {
            var sequenceValue: Rectangle = iterator2.next();
            rects.push(sequenceValue);
        }
        var ncolSelector1: Selector = new Selector(4194560, 4194568, Compare.Equal, 0, null);
        var iterator3: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
        while (iterator3.hasNext()) {
            var sequenceValue: Rectangle = iterator3.next();
            rects.push(sequenceValue);
        }
        var outlineBoatSpriteSizes: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSizeByHeight(spriteName);
        var maxWidth: Int = this.getMaxWidth(outlineBoatSpriteSizes);
        var minWidth: Int = this.getMinWidth(outlineBoatSpriteSizes);
        if (outlineBoatSpriteSizes.length != 0) {
            outlineBoatSpriteSizes.reverse();
            for (rect in rects) {
                if (rect.x != 0 && rect.x != this.lmap.wid - 1) {
                    var flipMode: TileFlipMode;
                    var minSpace: Int;
                    var id: Int;
                    var frame: Int;
                    var offsetY: Int;
                    var offsetX: Int;
                    if (rect.wid == 1 && rect.hei > 1) {
                        if (rect.hei < outlineBoatSpriteSizes[outlineBoatSpriteSizes.length - 1].height) {
                            continue;
                        }
                        flipMode = TileFlipMode.None;
                        if (rect.x < this.lmap.wid && this.lmap.getRoomAt(rect.x + 1, rect.y) != null) {
                            flipMode = TileFlipMode.FlipX;
                        }
                        if (flipMode == TileFlipMode.None) {
                            minSpace = this.getMinWidthSpaceInLevelMap(rect, maxWidth);
                            if (minWidth < minSpace) {
                                id = this.getRandomSpriteThatFit(rect.hei, outlineBoatSpriteSizes);
                                var last: Int = outlineBoatSpriteSizes[id].frames.length - 1;
                                frame = outlineBoatSpriteSizes[id].frames[Std.random(last + 1)];
                                offsetY = Std.random(Std.int(Math.max(0.0, rect.hei - this.getHeightForFrame(spriteName, frame, outlineBoatSpriteSizes))) + 1);
                                super.addTileAtFrame(this.groupFrontWalls, spriteName, rect.x, rect.y + offsetY, frame, cast 0, cast 0, cast 0, cast 0, 2, 0, null, flipMode, null, null);
                            }
                        } else {
                            minSpace = this.getMinWidthSpaceInLevelMap(rect, maxWidth, true);
                            if (minWidth < minSpace) {
                                id = this.getRandomSpriteThatFit(rect.hei, outlineBoatSpriteSizes);
                                var last: Int = outlineBoatSpriteSizes[id].frames.length - 1;
                                frame = outlineBoatSpriteSizes[id].frames[Std.random(last + 1)];
                                offsetX = 1 - this.getWidthForFrame(spriteName, frame, outlineBoatSpriteSizes);
                                offsetY = Std.random(Std.int(Math.max(0.0, rect.hei - this.getHeightForFrame(spriteName, frame, outlineBoatSpriteSizes))) + 1);
                                super.addTileAtFrame(this.groupFrontWalls, spriteName, rect.x + offsetX, rect.y + offsetY, frame, cast 0, cast 0, cast 0, cast 0, 2, 0, null, flipMode, null, null);
                            }
                        }
                    } else {
                        if (rect.hei == 1 && rect.wid > 1) {
                            if (rect.wid < outlineBoatSpriteSizes[outlineBoatSpriteSizes.length - 1].height) {
                                continue;
                            }
                            flipMode = TileFlipMode.None;
                            if (rect.y < this.lmap.hei && this.lmap.getRoomAt(rect.x, rect.y - 1) != null) {
                                flipMode = TileFlipMode.FlipX;
                            }
                            if (flipMode == TileFlipMode.None) {
                                minSpace = this.getMinHeightSpaceInLevelMap(rect, maxWidth);
                                if (minWidth < minSpace) {
                                    id = this.getRandomSpriteThatFit(rect.wid, outlineBoatSpriteSizes);
                                    var last: Int = outlineBoatSpriteSizes[id].frames.length - 1;
                                    frame = outlineBoatSpriteSizes[id].frames[Std.random(last + 1)];
                                    offsetX = Std.random(Std.int(Math.max(0.0, rect.wid - this.getHeightForFrame(spriteName, frame, outlineBoatSpriteSizes))) + 1);
                                    super.addRotatedTileAtFrame(this.groupFrontWalls, spriteName, rect.x + offsetX, rect.y + 1, frame, cast 0, cast 0, cast 0, cast 0, 2, 0, flipMode, -Math.PI / 2.0, null);
                                }
                            } else {
                                minSpace = this.getMinHeightSpaceInLevelMap(rect, maxWidth, true);
                                if (minWidth < minSpace) {
                                    id = this.getRandomSpriteThatFit(rect.wid, outlineBoatSpriteSizes);
                                    var last: Int = outlineBoatSpriteSizes[id].frames.length - 1;
                                    frame = outlineBoatSpriteSizes[id].frames[Std.random(last + 1)];
                                    offsetX = Std.random(Std.int(Math.max(0.0, rect.wid - this.getHeightForFrame(spriteName, frame, outlineBoatSpriteSizes))) + 1);
                                    offsetY = this.getWidthForFrame(spriteName, frame, outlineBoatSpriteSizes);
                                    super.addRotatedTileAtFrame(this.groupFrontWalls, spriteName, rect.x + offsetX, rect.y + offsetY, frame, cast 0, cast 0, cast 0, cast 0, 2, 0, flipMode, -Math.PI / 2.0, null);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function renderCornerBoatOutline(spriteName: String): Void {
        var ncolSelector: Selector = new Selector(65792, 65800, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        ncolSelector = new Selector(768, 776, Compare.Equal, 0, null);
        {
            var iterator2: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
            while (iterator2.hasNext()) {
                var r: Rectangle = iterator2.next();
                rects.push(r);
            }
        }
        var ncolSelector1: Selector = new Selector(4194560, 4194568, Compare.Equal, 0, null);
        {
            var iterator3: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
            while (iterator3.hasNext()) {
                var r: Rectangle = iterator3.next();
                rects.push(r);
            }
        }
        var cornerSpriteName: String = "outline/outlineBoatCornerFront";
        var outlineBoatSpriteSizes: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSize(cornerSpriteName);
        var maxWidth: Int = this.getMaxWidth(outlineBoatSpriteSizes);
        var maxHeight: Int = this.getMaxHeight(outlineBoatSpriteSizes);
        var maxSideLength: Float = Math.max(maxWidth, maxHeight);
        if (outlineBoatSpriteSizes.length != 0) {
            outlineBoatSpriteSizes.reverse();
            var cornerPoints: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
            for (rect in rects) {
                if (rect.x == 0 || rect.x == this.lmap.wid - 1 || rect.y == 0 || rect.y == this.lmap.hei - 1) {
                    continue;
                }
                cornerPoints.push(new tool.CPoint(rect.x, rect.y));
                if (rect.wid > 1) {
                    cornerPoints.push(new tool.CPoint(rect.x + rect.wid - 1, rect.y));
                } else {
                    if (rect.hei > 1) {
                        cornerPoints.push(new tool.CPoint(rect.x, rect.y + rect.hei - 1));
                    }
                }
            }
            var flipMode: TileFlipMode = TileFlipMode.None;
            var cx: Int;
            var cy: Int;
            for (point in cornerPoints) {
                cx = point.cx;
                cy = point.cy;
                var type: CornerType;
                if (this.lmap.hasCollEq(cx - 1, cy, 225, 1) && this.lmap.hasCollEq(cx, cy - 1, 225, 1)) {
                    type = CornerType.TopLeft;
                } else if (this.lmap.hasCollEq(cx + 1, cy, 225, 1) && this.lmap.hasCollEq(cx, cy - 1, 225, 1)) {
                    type = CornerType.TopRight;
                } else if (this.lmap.hasCollEq(cx - 1, cy, 225, 1) && this.lmap.hasCollEq(cx, cy + 1, 225, 1)) {
                    type = CornerType.BotLeft;
                } else if (this.lmap.hasCollEq(cx + 1, cy, 225, 1) && this.lmap.hasCollEq(cx, cy + 1, 225, 1)) {
                    type = CornerType.BotRight;
                } else {
                    continue;
                }
                var dx: Int = 0;
                var dy: Int = 0;
                switch (type) {
                    case TopLeft:
                        dx = 1;
                        dy = 1;
                    case TopRight:
                        dx = -1;
                        dy = 1;
                    case BotRight:
                        dx = -1;
                        dy = -1;
                    case BotLeft:
                        dx = 1;
                        dy = -1;
                }
                var wid: Int = 0;
                var valid: Bool = true;
                while (valid && maxSideLength >= wid) {
                    wid++;
                    var tx: Int = cx + wid * dx;
                    valid = !this.lmap.hasCollEq(tx, cy, 225, 1) && this.lmap.hasCollEq(tx, cy - dy, 225, 1);
                }
                var hei: Int = 0;
                var valid2: Bool = true;
                while (valid2 && maxSideLength >= hei) {
                    hei++;
                    var ty: Int = cy + hei * dy;
                    valid2 = !this.lmap.hasCollEq(cx, ty, 225, 1) && this.lmap.hasCollEq(cx - dx, ty, 225, 1);
                }
                switch (type) {
                    case TopLeft:
                    case TopRight:
                        cx = cx - wid + 1;
                    case BotRight:
                        cx = cx - wid + 1;
                        cy = cy - hei + 1;
                    case BotLeft:
                        cy = cy - hei + 1;
                }
                var tileData: { var frames: Array<Int>; var height: Int; var width: Int; } = this.getBiggestSpriteSizeThatFit(wid, hei, outlineBoatSpriteSizes);
                switch (type) {
                    case TopLeft:
                        flipMode = TileFlipMode.FlipY;
                    case TopRight:
                        flipMode = TileFlipMode.FlipXY;
                    case BotRight:
                        flipMode = TileFlipMode.FlipX;
                    case BotLeft:
                        flipMode = TileFlipMode.None;
                }
                switch (type) {
                    case TopLeft:
                    case TopRight:
                        cx += wid - tileData.width;
                    case BotRight:
                        cx += wid - tileData.width;
                        cy += hei - tileData.height;
                    case BotLeft:
                        cy += hei - tileData.height;
                }
                var frame: Int = tileData.frames[Std.random(tileData.frames.length - 1 + 1)];
                super.addTileAtFrame(this.groupFrontWalls, cornerSpriteName, cx, cy, frame, cast 0, cast 0, cast 0, cast 0, 2, 0, null, flipMode, null, null);
            }
        }
    }

    public function renderCornerExt(): Void {
        var flipMode: TileFlipMode = TileFlipMode.None;
        var shouldDisplay: Bool;
        var n: Int = this.level.map.wid - 1;
        for (cx in 1...n) {
            var levelMap: LevelMap;
            levelMap = this.level.map;
            var hei: Int;
            hei = levelMap.hei;
            var n2: Int;
            n2 = levelMap.hei - 1;
            for (cy in 1...n2) {
                if (this.level.map.getRoomAt(cx, cy) == null && this.level.map.getRoomAt(cx + 1, cy) == null && this.level.map.getRoomAt(cx - 1, cy) == null && this.level.map.getRoomAt(cx, cy + 1) == null && this.level.map.getRoomAt(cx, cy - 1) == null) {
                    shouldDisplay = false;
                    if (this.level.map.getRoomAt(cx + 1, cy + 1) != null) {
                        flipMode = TileFlipMode.FlipX;
                        shouldDisplay = true;
                    } else {
                        if (this.level.map.getRoomAt(cx - 1, cy + 1) != null) {
                            flipMode = TileFlipMode.None;
                            shouldDisplay = true;
                        } else {
                            if (this.level.map.getRoomAt(cx + 1, cy - 1) != null) {
                                flipMode = TileFlipMode.FlipXY;
                                shouldDisplay = true;
                            } else {
                                if (this.level.map.getRoomAt(cx - 1, cy - 1) != null) {
                                    flipMode = TileFlipMode.FlipY;
                                    shouldDisplay = true;
                                }
                            }
                        }
                    }
                    if (shouldDisplay) {
                        super.addTileAtFrame(this.groupFrontWalls, "outlineBoatCornerFront", cx, cy, 6, cast 0, cast 0, cast 0, cast 0, 2, 0, null, flipMode, null, null);
                    }
                }
            }
        }
    }

    public function getMaxWidth(tileDeck: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>): Int {
        var max: Int = tileDeck[0].width;
        var tileDeckLength: Int = tileDeck.length;
        for (i in 1...tileDeckLength) {
            if (max < tileDeck[i].width) {
                max = tileDeck[i].width;
            }
        }
        return max;
    }

    public function getMaxHeight(tileDeck: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>): Int {
        var max: Int = tileDeck[0].height;
        var tileDeckLength: Int = tileDeck.length;
        for (i in 1...tileDeckLength) {
            if (max < tileDeck[i].height) {
                max = tileDeck[i].height;
            }
        }
        return max;
    }

    public function getMinWidth(tileDeck: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>): Int {
        var min: Int = tileDeck[0].width;
        var tileDeckLength: Int = tileDeck.length;
        for (i in 1...tileDeckLength) {
            if (tileDeck[i].width < min) {
                min = tileDeck[i].width;
            }
        }
        return min;
    }

    public function getMinWidthSpaceInLevelMap(rect: Rectangle, maxLimit: Int, towardLeft: Bool = false): Int {
        var cx: Int = rect.x + (towardLeft ? -1 : 1);
        var min: Int = this.lmap.wid;
        var currentWidth: Int = 1;
        var n: Int = rect.y + rect.hei;
        for (cy in rect.y...n) {
            while (cx > 0) {
                if (cx >= this.lmap.wid || this.lmap.getRoomAt(cx, cy) != null || currentWidth >= maxLimit) {
                    break;
                }
                var n2: Int;
                n2 = cx + (towardLeft ? -1 : 1);
                cx = n2;
                currentWidth = (n2 - rect.x) * (towardLeft ? -1 : 1);
            }
            if (currentWidth < min) {
                min = currentWidth;
            }
            cx = rect.x + (towardLeft ? -1 : 1);
            currentWidth = 1;
        }
        return min;
    }

    public function getMinHeightSpaceInLevelMap(rect: Rectangle, maxLimit: Int, towardUp: Bool = false): Int {
        var cy: Int = rect.y + (towardUp ? 1 : -1);
        var min: Int = this.lmap.hei;
        var currentHeight: Int = 1;
        var n: Int = rect.x + rect.wid;
        for (cx in rect.x...n) {
            while (cy > 0) {
                if (cy >= this.lmap.hei || this.lmap.getRoomAt(cx, cy) != null || currentHeight >= maxLimit) {
                    break;
                }
                var n2: Int;
                n2 = cy + (towardUp ? 1 : -1);
                cy = n2;
                currentHeight = (n2 - rect.y) * (towardUp ? 1 : -1);
            }
            if (currentHeight < min) {
                min = currentHeight;
            }
            cy = rect.y + (towardUp ? 1 : -1);
            currentHeight = 1;
        }
        return min;
    }

    public function getRandomSpriteThatFit(size: Int, tileDeck: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>): Int {
        var tileDeckLength: Int = tileDeck.length;
        for (i in 0...tileDeckLength) {
            var tile: { var frames: Array<Int>; var height: Int; var width: Int; };
            tile = tileDeck[i];
            if (size >= tile.height) {
                return i;
            }
        }
        return 0;
    }

    public function getWidthForFrame(spriteName: String, frame: Int, tileDeck: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>): Int {
        return Math.ceil(this.level.slib.getTileSize(spriteName, frame).cx * 0.041666666666666664);
    }

    public function getHeightForFrame(spriteName: String, frame: Int, tileDeck: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>): Int {
        return Math.ceil(this.level.slib.getTileSize(spriteName, frame).cy * 0.041666666666666664);
    }

    public function divideRectIntoSprites(sizeToComplete: Int, _sizeOfSpritesDeck: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>, widthThreshold: Int): Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> {
        var sizeOfSpritesDeck: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = cast _sizeOfSpritesDeck.copy();
        var spritesArray: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = ([] : Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>);
        var lastPickedInteger: Int = 0;
        while (sizeToComplete > 0) {
            if (sizeOfSpritesDeck.length <= 0) {
                break;
            }
            while (sizeOfSpritesDeck.length > 0) {
                if (sizeToComplete >= sizeOfSpritesDeck[sizeOfSpritesDeck.length - 1].height) {
                    break;
                }
                sizeOfSpritesDeck.resize(sizeOfSpritesDeck.length - 1);
            }
            var list: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = ([] : Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>);
            for (item in sizeOfSpritesDeck) {
                if (widthThreshold >= item.width) {
                    list.push(item);
                }
            }
            sizeOfSpritesDeck = list;
            if (sizeOfSpritesDeck.length == 0) {
                break;
            }
            var randomSprite: { var frames: Array<Int>; var height: Int; var width: Int; } = ArrayStd.getRandom((cast list : Array<Dynamic>), null);
            spritesArray.push(randomSprite);
            sizeToComplete -= randomSprite.height;
        }
        return spritesArray;
    }

    public function placeBlorg(frame: Int, cx: Int, cy: Int, withGlow: Bool): Void {
        var spriteName: String = "blorg/blorg";
        if (withGlow) {
            spriteName = spriteName + "Glow";
        }
        var hSprite: HSprite = new HSprite(this.level.slib, spriteName, frame);
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        var blorg: HSprite = hSprite;
        this.blorgSprites.push(blorg);
        this.level.scroller.addChildAt(blorg, Const.DP_ROOM_WALLS);
        this.applyLayerConf(blorg, "MainBackWalls");
        var shaderNorm: NormalMap = new NormalMap(this.level.norm);
        (cast blorg.addShader(shaderNorm) : NormalMap);
        if (withGlow) {
            var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            nativeArray[0] = cast { inner: 5247770, animationTextureMask: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture() };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
            var glow: GlowKey = new GlowKey(colorsData);
            (cast hSprite.addShader(glow) : GlowKey);
        }
        blorg.x = cx * 24;
        blorg.y = cy * 24;
        var tileSize: tool.CPoint = this.level.slib.getTileSize(spriteName, frame);
        var lmap: LevelMap = this.lmap;
        var wallUsed: DecoFlag = DecoFlag.WallUsed;
        var n: Int = Math.ceil(tileSize.cx * 0.041666666666666664);
        var n2: Int = Math.ceil(tileSize.cy * 0.041666666666666664);
        for (i in 0...n2) {
            for (i2 in 0...n) {
                var n3: Int = cx + i2 + (cy + i) * lmap.wid;
                var decoGrid: Array<Int> = lmap.decoGrid;
                var n4: Int = 1 << Type.enumIndex(wallUsed);
                var varrmw: Int = decoGrid[n3];
                decoGrid[n3] = varrmw | n4;
            }
        }
        if (withGlow) {
            this.addLightOnBlorg(blorg.x, blorg.y, frame);
        }
    }

    public function addLightOnBlorg(px: Float, py: Float, frame: Int): Void {
        var offsetX: Float = 0.0;
        var offsetY: Float = 0.0;
        if (frame < 5 && frame >= 0) {
            var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle == null ? null : Data.truelle.byId.get("ShipwreckBlorgLightOffset");
            var values: Array<Float> = info == null ? null : info.value0;
            offsetX = values[frame];
            var info2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle == null ? null : Data.truelle.byId.get("ShipwreckBlorgLightOffset");
            var values2: Array<Float> = info2 == null ? null : info2.value1;
            offsetY = values2[frame];
        }
        var info3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle == null ? null : Data.truelle.byId.get("ShipwreckBlorgLightRadius");
        super.addDecoLight(px + offsetX, py + offsetY, "Torch", (info3 == null ? null : info3.value0)[frame]);
    }

    public override function applyLightConf(light_: PointLight, lightKind: String, radius: Float = -1.0): Void {
        super.applyLightConf(light_, lightKind, radius);
        if (radius > 0.0) {
            light_.set_range(radius);
        }
        this.lightConfs.set(light_, lightKind);
    }

    public function getBiggestSpriteSizeThatFit(width: Int, height: Int, sortedDeck: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>): { var frames: Array<Int>; var height: Int; var width: Int; } {
        var sortedDeck1: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = ([] : Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>);
        for (item in sortedDeck) {
            if (width >= item.width && height >= item.height) {
                sortedDeck1.push(item);
            }
        }
        return cast sortedDeck1[0];
    }

    public function getSortedDeckOfTileSize(k: String): Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> {
        var width: Int;
        var height: Int;
        var result: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = ([] : Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>);
        var frameSizeArray: Array<tool.CPoint> = this.level.slib.getAllFramesSize(k);
        var isNewSize: Bool = true;
        var frameSizeArrayLength: Int = frameSizeArray.length;
        for (i in 0...frameSizeArrayLength) {
            var frameSizeArray2: tool.CPoint;
            frameSizeArray2 = frameSizeArray[i];
            var point: tool.CPoint;
            point = frameSizeArray2;
            if (point == null) {
                continue;
            }
            width = Math.ceil(frameSizeArray2.cx * 0.041666666666666664);
            height = Math.ceil(frameSizeArray2.cy * 0.041666666666666664);
            var tileData: { var frames: Array<Int>; var height: Int; var width: Int; };
            var tileData: { var frames: Array<Int>; var height: Int; var width: Int; } = null;
            for (tileData_it in result) {
                tileData = tileData_it;
                if (width == tileData.width && height == tileData.height) {
                    tileData.frames.push(i);
                    isNewSize = false;
                }
            }
            if (isNewSize) {
                tileData = { width: Math.ceil(point.cx * 0.041666666666666664), height: Math.ceil(point.cy * 0.041666666666666664), frames: cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0) };
                tileData.frames.push(i);
                result.push(tileData);
            }
            isNewSize = true;
        }
        var fn: ((Dynamic, Dynamic) -> Int) = function(a: { var frames: Array<Int>; var height: Int; var width: Int; }, b: { var frames: Array<Int>; var height: Int; var width: Int; }): Int {
            var diff: Int = a.width * a.height - b.width * b.height;
            return (diff > 0 ? 1 : -1);
        };
        result.sort(fn);
        return result;
    }

    public function getSortedDeckOfTileSizeByHeight(k: String): Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> {
        var result: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = ([] : Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>);
        var frameSizeArray: Array<tool.CPoint> = this.level.slib.getAllFramesSize(k);
        var frameSizeArrayLength: Int = frameSizeArray.length;
        for (i in 0...frameSizeArrayLength) {
            var point: tool.CPoint;
            point = frameSizeArray[i];
            if (point == null) {
                continue;
            }
            var tileData: { var frames: Array<Int>; var height: Int; var width: Int; };
            tileData = { width: Math.ceil(point.cx * 0.041666666666666664), height: Math.ceil(point.cy * 0.041666666666666664), frames: ([] : Array<Int>) };
            var tileDataFrames: Array<Int>;
            tileDataFrames = tileData.frames;
            tileData.frames.push(i);
            result.push(tileData);
        }
        var fn: ((Dynamic, Dynamic) -> Int) = function(a: { var frames: Array<Int>; var height: Int; var width: Int; }, b: { var frames: Array<Int>; var height: Int; var width: Int; }): Int {
            var diff: Int = a.height - b.height;
            return (diff > 0 ? 1 : -1);
        };
        result.sort(fn);
        return result;
    }

    public function addFish(inner: Int, outer: Int): Void {
        this.fishSprite = new HSprite(Assets.gameElements, "AnchorWeapon");
        this.level.scroller.addChildAt(this.fishSprite, Const.DP_BACKGROUND);
        var fishSpritePivot: SpritePivot = this.fishSprite.pivot;
        fishSpritePivot.centerFactorX = 0.5;
        fishSpritePivot.centerFactorY = 0.5;
        fishSpritePivot.usingFactor = true;
        fishSpritePivot.isUndefined = false;
        var fishSprite: HSprite = this.fishSprite;
        fishSprite.x = 48.0;
        fishSprite.y = (this.horizonCY + 2) * 24;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: inner, outer: (outer:Dynamic) }];
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.fishSprite.addShader(glowShader) : GlowKey);
    }

    public function renderWaterInBackground(cx: Int, cy: Int, width: Int, height: Int, waterColor: Int, waterColorLight: Int): Void {
        var padding: Int = 5;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var waterTile: h2d.Tile = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("textures/water.png", hxd.res.Image); }) : hxd.res.Image).toTile();
        var x: Int = cx * 24;
        var y: Int = cy * 24;
        var b: h2d.Bitmap;
        var bArray: Array<{ var b: h2d.Bitmap; var dx: Float; }> = ([] : Array<{ var b: h2d.Bitmap; var dx: Float; }>);
        var n: Int = 2;
        var value: Float;
        for (i in 0...n) {
            b = new h2d.Bitmap(waterTile.clone(), null);
            this.level.scroller.addChildAt(b, Const.DP_BACKGROUND);
            b.x = x;
            b.y = y;
            var bTile2: h2d.Tile = b.tile;
            var value2: Float = width * 24 + padding * 2;
            var n2: Int;
            if (value2 > 0.0) {
                var n3: Int = Std.int(value2 + 0.5);
                n2 = (n3 < value2 ? n3 + 1 : n3);
            } else {
                if (value2 < 0.0) {
                    var n4: Int = Std.int(value2 - 0.5);
                    n2 = (n4 < value2 ? n4 + 1 : n4);
                } else {
                    n2 = 0;
                }
            }
            value = height * 24 + padding;
            var n5: Int;
            if (value > 0.0) {
                var n6: Int = Std.int(value + 0.5);
                n5 = (n6 < value ? n6 + 1 : n6);
            } else {
                if (value < 0.0) {
                    var n7: Int = Std.int(value - 0.5);
                    n5 = (n7 < value ? n7 + 1 : n7);
                } else {
                    n5 = 0;
                }
            }
            bTile2.setSize(n2, n5);
            b.set_tileWrap(true);
            var bColor: h3d.Vector = b.color;
            var rpAlpha = 255.0;
            var n8: Int = Std.int(rpAlpha) << 24 | waterColor;
            bColor.x = (n8 >> 16 & 255) / 255.0;
            bColor.y = (n8 >> 8 & 255) / 255.0;
            bColor.z = (n8 & 255) / 255.0;
            bColor.w = (n8 >>> 24) / 255.0;
            b.alpha = 0.6;
            bArray.push({ b: b, dx: i * 24 });
        }
        this.waterPools.push(bArray);
        var b1: h2d.Bitmap = new h2d.Bitmap(h2d.Tile.fromColor(waterColorLight, null, null, null, null), null);
        this.level.scroller.addChildAt(b1, Const.DP_BACKGROUND);
        b1.x = x;
        b1.y = y;
        b1.alpha = 0.1;
        b1.scaleX = width * 24;
        var levelFx: Fx = this.level.fx;
        var rtxe: Null<Float> = null;
        var rtye: Null<Float> = null;
        var rttickSe: Null<Float> = null;
        var e: Emitter = new Emitter("waterTexture", 60);
        if (rtxe != null) e.x = rtxe;
        if (rtye != null) e.y = rtye;
        if (rttickSe != null) e.tickS = rttickSe;
        e.padding = 100;
        levelFx.emitters.push(e);
        e.activeCond = () -> {
            var viewport = levelFx.viewport;
            var x2 = e.x;
            var y2 = e.y;
            var padding2 = e.padding;
            if (viewport.x + (viewport.wid >> 1) + padding2 < x2) return false;
            if (viewport.x - (viewport.wid >> 1) - padding2 > x2 + e.wid) return false;
            if (viewport.y + (viewport.hei >> 1) + padding2 < y2) return false;
            if (viewport.y - (viewport.hei >> 1) - padding2 > y2 + e.hei) return false;
            return true;
        };
        var wid: Null<Float> = (width * 24 : Float);
        var hei: Null<Float> = (height * 24 : Float);
        e.x = x;
        e.y = y;
        if (wid != null) {
            e.wid = cast(wid, Float);
        }
        if (hei != null) {
            e.hei = cast(hei, Float);
        }
        if (hei == null && wid != null) {
            e.hei = cast(wid, Float);
        }
        e.tickS = 0.03;
        e.onActivate = () -> {
        b1.set_visible(true);
        var n9: Int = 0;
        while (true) {
            var length: Int = bArray.length;
            if (n9 >= length) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[n9];
            n9++;
            e.b.set_visible(true);
        }
        return;
    };
        e.onDeactivate = () -> {
        b1.set_visible(false);
        var n9: Int = 0;
        while (true) {
            var length: Int = bArray.length;
            if (n9 >= length) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[n9];
            n9++;
            e.b.set_visible(false);
        }
        return;
    };
        var t: Int = 0;
        e.onUpdate = () -> {
        var length: Int;
        var e: { var b: h2d.Bitmap; var dx: Float; };
        var levelFx2: Float;
        if ((hxd.Timer.frameCount : Int) % 2 == 0) {
            var i: Int = 0;
            var n13: Int = 0;
            while (true) {
                length = bArray.length;
                if (n13 >= length) {
                    break;
                }
                e = bArray[n13];
                n13++;
                var bTile: h2d.Tile = e.b.tile;
                var value12: Float = e.dx + i * 30;
                var value13: Float = Math.cos(t * 0.02 + i);
                var n14: Int = Std.int(value12 + value13 * 4.0);
                levelFx2 = Math.cos(i * 1.5 + t * 0.06);
                bTile.setPosition(n14, Std.int(4.0 + levelFx2 * 4.0));
                e.dx -= 0.15;
                i++;
            }
            t++;
        }
        return;
    };
        var levelFx2: Fx = this.level.fx;
        var rtxe1: Null<Float> = null;
        var rtye1: Null<Float> = null;
        var rttickSe1: Null<Float> = null;
        var e1: Emitter = new Emitter("waterPool", 60);
        if (rtxe1 != null) e1.x = rtxe1;
        if (rtye1 != null) e1.y = rtye1;
        if (rttickSe1 != null) e1.tickS = rttickSe1;
        e1.padding = 100;
        levelFx2.emitters.push(e1);
        e1.activeCond = () -> {
            var viewport = levelFx2.viewport;
            var x2 = e1.x;
            var y2 = e1.y;
            var padding2 = e1.padding;
            if (viewport.x + (viewport.wid >> 1) + padding2 < x2) return false;
            if (viewport.x - (viewport.wid >> 1) - padding2 > x2 + e1.wid) return false;
            if (viewport.y + (viewport.hei >> 1) + padding2 < y2) return false;
            if (viewport.y - (viewport.hei >> 1) - padding2 > y2 + e1.hei) return false;
            return true;
        };
        var wid2: Null<Float> = (width * 24 : Float);
        var hei2: Null<Float> = (height * 24 : Float);
        e1.x = x;
        e1.y = y;
        if (wid2 != null) {
            e1.wid = cast(wid2, Float);
        }
        if (hei2 != null) {
            e1.hei = cast(hei2, Float);
        }
        if (hei2 == null && wid2 != null) {
            e1.hei = cast(wid2, Float);
        }
        e1.tickS = 0.5;
        e1.onUpdate = () -> {
        var pixelX: Float = e1.x + rnd(6.0, e1.wid - 6.0);
        var pixelY: Float = e1.y + rnd(3.0, e1.hei - 6.0);
        var levelViewport: Viewport = this.level.viewport;
                var rpPad = 100;
        var value3: Float = pixelX - levelViewport.x;
        var flag: Bool;
        var rpAbsvar43 = value3 < 0.0 ? -value3 : value3;
                if (((levelViewport.wid >> 1) + rpPad : Float) >= rpAbsvar43) {
            var value4: Float = pixelY - levelViewport.y;
            flag = (value4 < 0.0 ? -value4 : value4) <= ((levelViewport.hei >> 1) + rpPad : Float);
        } else {
            flag = false;
        }
        if (flag) {
            this.level.fx.waterPoolDisp(pixelX, pixelY);
        }
        pixelX = e1.x + rnd(6.0, e1.wid - 6.0);
        pixelY = e1.y + rnd(3.0, e1.hei - 6.0);
        var levelViewport3: Viewport = this.level.viewport;
                var rpPad3 = 100;
        var value5: Float = pixelX - levelViewport3.x;
        var rpAbsvar87 = value5 < 0.0 ? -value5 : value5;
                if (((levelViewport3.wid >> 1) + rpPad3 : Float) >= rpAbsvar87) {
            var value: Float = pixelY - levelViewport3.y;
            flag = (value < 0.0 ? -value : value) <= ((levelViewport3.hei >> 1) + rpPad3 : Float);
        } else {
            flag = false;
        }
        if (flag) {
            this.level.fx.waterPoolDisp(pixelX, pixelY);
        }
        pixelX = e1.x + rnd(2.0, e1.wid - 2.0);
        pixelY = e1.y + rnd(3.0, e1.hei);
        var levelViewport4: Viewport = this.level.viewport;
                var rpPad4 = 100;
        var value6: Float = pixelX - levelViewport4.x;
        var rpAbsvar132 = value6 < 0.0 ? -value6 : value6;
                if (((levelViewport4.wid >> 1) + rpPad4 : Float) >= rpAbsvar132) {
            var value7: Float = pixelY - levelViewport4.y;
            flag = (value7 < 0.0 ? -value7 : value7) <= ((levelViewport4.hei >> 1) + rpPad4 : Float);
        } else {
            flag = false;
        }
        if (flag) {
            this.level.fx.waterDirt(pixelX, pixelY, e1.y + 3.0);
        }
        var i: Int = 0;
        var value8: Float = 0.3 * e1.wid / 24.0;
        var n10: Int;
        if (value8 > 0.0) {
            var n11: Int = Std.int(value8 + 0.5);
            n10 = (n11 < value8 ? n11 + 1 : n11);
        } else {
            if (value8 < 0.0) {
                var n12: Int = Std.int(value8 - 0.5);
                n10 = (n12 < value8 ? n12 + 1 : n12);
            } else {
                n10 = 0;
            }
        }
        while (i < n10) {
            i++;
            pixelX = e1.x + rnd(14.0, e1.wid - 14.0);
                    pixelY = e1.y + rnd(0.0, 1.0, true);
                    var levelViewport2: Viewport = this.level.viewport;
                var rpPad2 = 100;
                    var value9: Float = pixelX - levelViewport2.x;
            var value10: Float = (value9 < 0.0 ? -value9 : value9);

            var flag2: Bool;
            if ((levelViewport2.wid >> 1) + rpPad2 >= value10) {
                var value11: Float = pixelY - levelViewport2.y;
                flag2 = (value11 < 0.0 ? -value11 : value11) <= ((levelViewport2.hei >> 1) + rpPad2 : Float);
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.level.fx.waterPoolSurfaceWithSpriteBatch(pixelX, pixelY, this.seaSurfaceSb);
            }
        }
        return;
    };
        var bubblesEmitterSize: Int = 120;
        var bubblesEmitterX: Int = x;
        var bubblesEmitterY: Int = y;
        while (bubblesEmitterX < x + width * 24) {
            while (bubblesEmitterY < y + height * 24) {
                var levelFx3: Fx = this.level.fx;
                var rtxbubblesEmitter: Null<Float> = null;
                var rtybubblesEmitter: Null<Float> = null;
                var rttickSbubblesEmitter: Null<Float> = null;
                var bubblesEmitter: Emitter = new Emitter("waterBubbles", 60);
                if (rtxbubblesEmitter != null) bubblesEmitter.x = rtxbubblesEmitter;
                if (rtybubblesEmitter != null) bubblesEmitter.y = rtybubblesEmitter;
                if (rttickSbubblesEmitter != null) bubblesEmitter.tickS = rttickSbubblesEmitter;
                bubblesEmitter.padding = 100;
                levelFx3.emitters.push(bubblesEmitter);
                bubblesEmitter.activeCond = () -> {
                    var viewport = levelFx3.viewport;
                    var x2 = bubblesEmitter.x;
                    var y2 = bubblesEmitter.y;
                    var padding2 = bubblesEmitter.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding2 < x2) return false;
                    if (viewport.x - (viewport.wid >> 1) - padding2 > x2 + bubblesEmitter.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding2 < y2) return false;
                    if (viewport.y - (viewport.hei >> 1) - padding2 > y2 + bubblesEmitter.hei) return false;
                    return true;
                };
                bubblesEmitter.x = bubblesEmitterX;
                bubblesEmitter.y = bubblesEmitterY;
                bubblesEmitter.setSize(bubblesEmitterSize, bubblesEmitterSize);
                bubblesEmitter.tickS = 1.5;
                bubblesEmitter.onUpdate = function(): Void { this.level.fx.shipwreckSeaBubbles(bubblesEmitter.x, bubblesEmitter.y, bubblesEmitter.wid, bubblesEmitter.hei, this.bubblesFxSb); };
                bubblesEmitterY += bubblesEmitterSize;
            }
            bubblesEmitterX += bubblesEmitterSize;
            bubblesEmitterY = y;
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
        var flag: Bool;
        if (wid > 4 && hei > 3) {
            var lmap: LevelMap = this.lmap;
            var decoGrid: Int = (cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei ? lmap.decoGrid[cx + cy * lmap.wid] : 0);
            flag = decoGrid & 8 != 0;
        } else {
            flag = false;
        }
        if (flag) {
            var room: Room;
            switch (type) {
                case BotRight:
                    room = this.level.map.getRoomAt(cx - 1, cy - 1);
                    if (room.rType != "Entrance" && room.rType != "Exit") {
                        super.addRandomPixelTile(this.groupBackProps, "bottomCorner_right", (cx + 1) * 24, (cy + 1) * 24, 1.0, 1.0, 524288, 524288, null, null, null, null, null);
                    }
                case BotLeft:
                    room = this.level.map.getRoomAt(cx + 1, cy - 1);
                    if (room.rType != "Entrance" && room.rType != "Exit") {
                        super.addRandomPixelTile(this.groupBackProps, "bottomCorner_left", (cx - 0.5) * 24.0, (cy + 1) * 24, 0.0, 1.0, 524288, 524288, null, null, null, null, null);
                    }
                default:
                    return;
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        var doHoles: Bool = ++this.holeCpt % 2 != 0 || (r.flags.toInt() & 32) != 0;
        if (r.y + r.hei <= this.horizonCY) {
            super.createHoles(r, true, false, false);
        } else {
            if (r.y < this.horizonCY && this.horizonCY < r.y + r.hei) {
                if (this.horizonCY - r.y > 8) {
                    this.createHolesWithBounds(r, new Rectangle(r.x, r.y, r.wid, this.horizonCY - r.y), true, false, false);
                }
                this.addHoleBackground(r, r.x, r.x + r.wid, this.horizonCY, r.y + r.hei);
            } else {
                if (doHoles) {
                    super.createHoles(r, true, false, false);
                    this.addWaterfallsInScroller(r.x, r.x + r.wid, r.y, r.y + r.hei);
                }
                this.addHoleBackground(r, r.x, r.x + r.wid, r.y, r.y + r.hei);
            }
        }
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "SW_Diorama") {
                var posX: Int = (r.x + m.cx) * 24;
                var posY: Int = (r.y + m.cy) * 24;
                var wid: Int = m.width * 24;
                var hei: Int = m.height * 24;
                this.dioramaFog = new h2d.Graphics(null);
                this.dioramaFog.blendMode = h2d.BlendMode.Alpha;
                this.dioramaFog.beginFill(this.lmap.infos.props.fogColor, 1.0);
                this.dioramaFog.drawRect(posX, posY, wid, hei);
                this.dioramaFog.endFill();
                this.level.scroller.addChildAt(this.dioramaFog, Const.DP_ROOM_SMOKE);
                var tex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                tex.set_wrap(h3d.mat.Data.Wrap.Repeat);
                var fogShader: Foggy = new Foggy(tex);
                fogShader.speed = 0.015;
                fogShader.contrib = 1.0;
                fogShader.mode = 2;
                fogShader.alpha = 1.0;
                (cast this.dioramaFog.addShader(fogShader) : Foggy);
                this.dioramaDarkness = new h2d.Graphics(null);
                this.dioramaDarkness.blendMode = h2d.BlendMode.Alpha;
                this.dioramaDarkness.beginFill(0, 0.5);
                this.dioramaDarkness.drawRect(posX, posY, wid, hei);
                this.dioramaDarkness.endFill();
                this.level.scroller.addChildAt(this.dioramaDarkness, Const.DP_FOREGROUND_BG);
            }
        }
    }

    public function addWaterfallsInScroller(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        if (this.waterfallInfos != null && this.waterfallInfos.visible) {
            var i: Int = xmin + 5;
            while (i < xmax - 9) {
                var waterFall: WaterFall;
                waterFall = new WaterFall(this, i, ymin, ymax, Const.DP_BACKGROUND, this.waterfallDisplaceSb, this.waterfallAddSb, false, this.waterfallInfos.props.alpha, cast(this.waterfallInfos.scaling.scaleX, Float) + Math.random() * 0.1 * (Std.random(2) * 2 - 1));
                this.waterfalls.push(waterFall);
                var rng: Rand;
                rng = this.rng;
                var propsCount: Int;
                propsCount = cast(this.waterfallInfos.props.count, Int);
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                var dx: Int;
                dx = 1 + ((Std.int(seed) & 1073741823) : Int) % ((propsCount - 1 + 1) : Int);
                i += dx;
                waterFall.speedPara = this.waterfallInfos.scrollX;
                waterFall.setColor(cast(this.waterfallInfos.color, Int));
            }
        }
    }

    public function createHolesWithBounds(r: Room, rect: Rectangle, stamps: Bool, forcesHoles: Bool = false, addBackground: Bool = true): Void {
        if (!forcesHoles && r.rType != "Combat") {
            return;
        }
        var n: Int = rect.wid * rect.hei;
        var list: Array<Bool> = [];
        if (n > 0) {
            list[n - 1] = cast(null, Bool);
        }
        var rgrid: Array<Bool> = list;
        var rectHei: Int = rect.hei;
        for (y in 0...rectHei) {
            var rectWid: Int;
            rectWid = rect.wid;
            for (x in 0...rectWid) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var n2: Int;
                n2 = r.x + x;
                var n3: Int;
                n3 = r.y + y;
                var decoGrid3: Int = (n2 >= 0 && n2 < lmap2.wid && n3 >= 0 && n3 < lmap2.hei ? lmap2.decoGrid[n2 + n3 * lmap2.wid] : 0);
                var flag: Bool;
                if (decoGrid3 & 2 == 0) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var n4: Int;
                    n4 = r.x + x;
                    var n5: Int;
                    n5 = r.y + y;
                    var decoGrid4: Int = (n4 >= 0 && n4 < lmap3.wid && n5 >= 0 && n5 < lmap3.hei ? lmap3.decoGrid[n4 + n5 * lmap3.wid] : 0);
                    flag = decoGrid4 & 32 == 0;
                } else {
                    flag = false;
                }
                var n6: Int;
                n6 = x + y * r.wid;
                rgrid[n6] = flag;
            }
        }
        var holeGrid: Array<Bool> = this.createHoleGridWithBounds(r, rect, rgrid);
        var b: Bool = false;
        for (p in rgrid) {
            if (p) {
                b = true;
            }
        }
        if (!b) {
            return;
        }
        var xmin: Int = 99999;
        var xmax: Int = 0;
        var ymin: Int = 99999;
        var ymax: Int = 0;
        var n7: Int = r.y + rect.hei;
        for (cy in r.y...n7) {
            var n8: Int;
            n8 = r.x + rect.wid;
            for (cx in r.x...n8) {
                if (!super.isHole(r, cx, cy, holeGrid)) {
                    continue;
                }
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var wid: Int;
                wid = lmap4.wid;
                var n9: Int;
                n9 = cx + cy * lmap4.wid;
                var decoGrid: Array<Int>;
                decoGrid = lmap4.decoGrid;
                var varrmw: Int;
                varrmw = decoGrid[n9];
                decoGrid[n9] = varrmw | 16;
                if (cx < xmin) {
                    xmin = cx;
                } else {
                    if (xmax < cx + 1) {
                        xmax = cx + 1;
                    }
                }
                if (cy < ymin) {
                    ymin = cy;
                } else {
                    if (ymax < cy + 1) {
                        ymax = cy + 1;
                    }
                }
            }
        }
        if (addBackground) {
            this.addHoleBackground(r, xmin, xmax, ymin, ymax);
        }
        if (stamps) {
            super.drawHoleStamps(r, holeGrid);
        }
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        var nholes: Int = 5;
        return this.holeGen.build(r.wid, r.hei, (r.flags.toInt() & 32 != 0 ? 0.01 : 0.02), nholes, this.level.map.seed + r.id, rGrid);
    }

    public function createHoleGridWithBounds(r: Room, rect: Rectangle, rGrid: Array<Bool>): Array<Bool> {
        var nholes: Int = 5;
        return this.holeGen.build(rect.wid, rect.hei, (r.flags.toInt() & 32 != 0 ? 0.01 : 0.02), nholes, this.level.map.seed + r.id, rGrid);
    }

    public override function addHoleBackground(r: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.addHoleBackground(r, xmin, xmax, ymin, ymax);
        var scroller1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/shipwreck/prisonScrollerA.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.5, null, true, null, null);
        this.behindWaterfallScrollers.push(scroller1);
        var fog2: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/shipwreck/prisonScrollerB_Fog2.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.5, null, true, null, h2d.BlendMode.Alpha);
        this.behindWaterfallScrollers.push(fog2);
        var scroller2: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/shipwreck/prisonScrollerB.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.6, null, true, null, null);
        this.frontOfWaterfallScrollers.push(scroller2);
        var fog1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("scroller/shipwreck/prisonScrollerB_Fog1.png", hxd.res.Image); }) : hxd.res.Image).toTile(), 0.6, null, true, null, h2d.BlendMode.Alpha);
        this.frontOfWaterfallScrollers.push(fog1);
        this.addGodRays(xmin, xmax, ymin, ymax);
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        var ratio: Float = super.getViewportBlendRatio();
        if (this.horizonY < this.level.viewport.y) {
            this.level.fx.biomeShipwreck(ratio);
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
            var n2: Int = n | Std.int(x2_2 * 255.0 + 0.499) << 16;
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
            var n3: Int = n2 | Std.int(y2_2 * 255.0 + 0.499) << 8;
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
            levelFx.waterDropOnViewport((n3 | Std.int(z2_2 * 255.0 + 0.499) & 16777215), cast(((this.lmap.biome.waterLight == null ? Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25) : this.lmap.biome.waterLight) : Null<Int>), Int), false);
        }
        for (shader_ in this.gradientMapShaderToUpdate) {
            var tmp: Float;
            tmp = super.getViewportBlendRatio();
            shader_.ratio = tmp;
        }
    }

    public function addGodRays(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        if (this.godrayInfos != null && this.godrayInfos.visible) {
            var bgAddMask: h2d.Mask = new h2d.Mask((xmax - xmin) * 24, (ymax - ymin) * 24, null);
            var x: Float;
            bgAddMask.x = xmin * 24;
            var y: Float;
            bgAddMask.y = ymin * 24;
            var assetsFx: SpriteLib = Assets.fx;
            if (assetsFx.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx.pages[0], bgAddMask);
            hSpriteBatch.hasRotationScale = true;
            hSpriteBatch.blendMode = h2d.BlendMode.Add;
            hSpriteBatch.x = -xmin * 24;
            hSpriteBatch.y = -ymin * 24;
            this.level.scroller.addChildAt(bgAddMask, Const.DP_BACKGROUND);
            this.maskScrollers.push(bgAddMask);
            var addColor: Null<Int> = this.godrayInfos.color;
            var assetsFx2: SpriteLib = Assets.fx;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (hSpriteBatch.tile.isDisposed() && assetsFx2.pages.length == 1) {
                hSpriteBatch.tile.setTexture(assetsFx2.pages[0].innerTex);
            }
            var be: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx2, "fxRadial", 0);
            var bePivot: SpritePivot = be.pivot;
            bePivot.centerFactorX = cast(centerFactorX, Float);
            bePivot.centerFactorY = cast(centerFactorY, Float);
            bePivot.usingFactor = true;
            bePivot.isUndefined = false;
            be.updateTile();
            be.x = (xmin + xmax) * 24 * 0.5;
            be.y = ymin * 24;
            be.scaleX = (xmax - xmin) * 24 / be.t.width;
            be.scaleY = (ymax - ymin) * 24 / be.t.height * 1.5;
            var addColor2: Int = cast(addColor, Int);
            var rtChannelWeight47: Float = 1.0;
            var value: Float = (((16777215 : UInt) >>> 16) : UInt);
            be.r = libs.MLib.round(value + (((addColor2 >>> 16) : UInt) - value) * rtChannelWeight47) / 255.0;
            var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            be.g = libs.MLib.round(value2 + (((addColor2 >>> 8 & 255) : UInt) - value2) * rtChannelWeight47) / 255.0;
            var value3: Float = (((16777215 : UInt) & 255) : UInt);
            be.b = libs.MLib.round(value3 + (((addColor2 & 255) : UInt) - value3) * rtChannelWeight47) / 255.0;
            be.a = cast(this.godrayInfos.props.alpha, Float);
            var z: Float;
            var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }> = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>);
            for (i in 0...10) {
                var assetsFx3: SpriteLib;
                assetsFx3 = Assets.fx;
                var centerFactorX2: Null<Float>;
                centerFactorX2 = 0.5;
                var centerFactorY2: Null<Float>;
                centerFactorY2 = 0.0;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX2 == null) {
                    centerFactorX2 = 0.0;
                }
                if (hSpriteBatch.tile.isDisposed() && assetsFx3.pages.length == 1) {
                    hSpriteBatch.tile.setTexture(assetsFx3.pages[0].innerTex);
                }
                be = new HSpriteBE(hSpriteBatch, assetsFx3, "fxGodray", 0);
                var bePivot2: SpritePivot;
                bePivot2 = be.pivot;
                bePivot2.centerFactorX = cast(centerFactorX2, Float);
                bePivot2.centerFactorY = cast(centerFactorY2, Float);
                bePivot2.usingFactor = true;
                bePivot2.isUndefined = false;
                be.updateTile();
                x = (xmin : Float) + this.rng.rand() * ((xmax : Float) - (xmin : Float));
                z = 0.65 + this.rng.rand() * 0.25;
                y = ymin - (ymax - ymin) * (1.0 - z);
                be.x = x * 24.0;
                be.y = y * 24.0;
                be.rotation = cast(this.godrayInfos.props.angle, Float);
                be.scaleX = (z + 0.1) * (0.5 + this.rng.rand() * 0.5);
                var rng5: Rand;
                rng5 = this.rng;
                var seed: Float;
                seed = (rng5.seed * 16807.0) % 2147483647.0;
                rng5.seed = seed;
                var value4: Float;
                value4 = (ymax - y) * 24.0;
                be.scaleY = value4 / be.t.height * (0.5 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.75);
                var addColor3: Int;
                addColor3 = cast(addColor, Int);
                var value5: Float;
                var rtChannelWeight132: Float = 1.0;
                value5 = (((16777215 : UInt) >>> 16) : UInt);
                var value6: Float;
                value6 = ((addColor3 >>> 16) : UInt);
                be.r = libs.MLib.round(value5 + (value6 - value5) * rtChannelWeight132) / 255.0;
                var value7: Float;
                value7 = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var value8: Float;
                value8 = ((addColor3 >>> 8 & 255) : UInt);
                be.g = libs.MLib.round(value7 + (value8 - value7) * rtChannelWeight132) / 255.0;
                var value9: Float;
                value9 = (((16777215 : UInt) & 255) : UInt);
                var value10: Float;
                value10 = ((addColor3 & 255) : UInt);
                be.b = libs.MLib.round(value9 + (value10 - value9) * rtChannelWeight132) / 255.0;
                var rand: Float;
                rand = this.rng.rand();
                var rng7: Rand;
                rng7 = this.rng;
                var seed2: Float;
                seed2 = (rng7.seed * 16807.0) % 2147483647.0;
                rng7.seed = seed2;
                rays.push({ be: be, t: rand * 6.28, x: be.x, y: be.y, z: z, speed: 1.0 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 });
            }
            this.godRays.push(cast { room: this.level.map.getRoomAt(xmin + 1, ymin + 1), mask: bgAddMask, sb: hSpriteBatch, rays: rays });
        }
    }

    public override function createLightWalls(): Void {
        var self = this;
        var vl: Visibility = this.level.scroller.lightVisibility;
        for (p in this.lmap.getCollisionPolygons()) {
            for (s in p.getEdges()) {
                vl.addStaticWall(s.a.x * 24, s.a.y * 24, s.b.x * 24, s.b.y * 24);
            }
        }
        var opaque: Bool = this.lmap.biome.oneWayOpaque;
        var mask: Int = -3;
        for (cy in 0...this.lmap.hei) {
            var py: Float;
            py = (cy + this.oneWayLightWallOffset) * 24.0;
            for (cx in 0...this.lmap.wid) {
                var lmap4: LevelMap = this.lmap;
                var flag: Bool = cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei && (lmap4.collisions[cx + cy * lmap4.wid] & 8 != 0 && (!lmap4.hasColl(cx, cy + 1) || ({
                    var n: Int = cy - 1;
                    cx >= 0 && cx < lmap4.wid && n >= 0 && n < lmap4.hei && lmap4.collisions[cx + n * lmap4.wid] & 512 != 0;
                })));
                if (!flag) {
                    continue;
                }
                var lmap2: LevelMap = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei && lmap2.collisions[cx + cy * lmap2.wid] & 32 != 0) {
                    continue;
                }
                var lmap3: LevelMap = this.lmap;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei && lmap3.collisions[cx + cy * lmap3.wid] & 128 != 0) {
                    continue;
                }
                if (opaque) {
                    vl.addStaticWall(cx * 24, py, (cx + 1) * 24, py, mask);
                } else {
                    vl.addStaticWall((cx + 0.0 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, (cx + 0.16666666666666666 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, mask);
                    vl.addStaticWall((cx + 0.3333333333333333 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, (cx + 0.5 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, mask);
                    vl.addStaticWall((cx + 0.6666666666666666 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, (cx + 0.8333333333333334 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, mask);
                }
            }
        }
    }

    public override function generateParallax(inf: Rows.LevelParallaxRow): Parallax {
        var none: h2d.BlendMode;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
        limitBounds.xMin = lmapBounds.xMin;
        limitBounds.yMin = lmapBounds.yMin;
        limitBounds.xMax = lmapBounds.xMax;
        limitBounds.yMax = lmapBounds.yMax;
        var tile: h2d.Tile = this.level.slib.getTileRandom(inf.tileName, inf.pivotX, inf.pivotY, this.rng.random, null);
        if (inf.props.aboveSurface == true) {
            limitBounds.yMax = limitBounds.yMin + (this.horizonY - tile.height * (1.0 - inf.pivotY));
        } else {
            if (inf.props.aboveSurface == false) {
                limitBounds.yMin = this.horizonY;
            }
        }
        var p: Parallax = super.createBoundedParallax(super.getDepthFromInfos(inf), limitBounds, inf.scrollX, inf.scrollY);
        p.x = ((limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int)) + (cast(inf.props.customCentered, Bool) ? this.centerX : 0.0);
        p.y = (limitBounds.yMax - limitBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int) + limitBounds.yMin;
        var bitmap2: h2d.Bitmap;
        var bitmap: h2d.Bitmap;
        if (inf.scatter) {
            var scatterer: Scatterer = new Scatterer(p);
            bitmap2 = new h2d.Bitmap(tile, scatterer);
            bitmap = bitmap2;
            super.applyScatterConf(scatterer, this.lmap.biome.scatterConf);
        } else {
            bitmap2 = new h2d.Bitmap(tile, p);
            bitmap = bitmap2;
        }
        if (inf.scaling.type != 0) {
            if (inf.scaling.type == 1) {
                var pVwid: Float;
                pVwid = p.vwid;
                bitmap2.scaleX = ((limitBounds.xMax - limitBounds.xMin - pVwid) * p.scrollX + pVwid) / tile.width;
                var pVhei: Float;
                pVhei = p.vhei;
                bitmap2.scaleY = ((limitBounds.yMax - limitBounds.yMin - pVhei) * p.scrollY + pVhei) / tile.height;
            }
            bitmap2.scaleX *= cast((cast(inf.scaling.scaleX, Float) > 0.0 ? inf.scaling.scaleX : cast 1), Float);
            bitmap2.scaleY *= cast((cast(inf.scaling.scaleY, Float) > 0.0 ? inf.scaling.scaleY : cast 1), Float);
        }
        if (inf.props.flipY == true) {
            tile.flipY();
        }
        if (inf.props.flipX == true) {
            tile.flipX();
        }
        var infBlendMode: Int = inf.blendMode;
        switch ((infBlendMode : SwitchCases.BlendModeCase)) {
            case 0:
                none = h2d.BlendMode.None;
            case 1:
                none = h2d.BlendMode.Alpha;
            case 2:
                none = h2d.BlendMode.Add;
            case 3:
                none = h2d.BlendMode.AlphaAdd;
            case 4:
                none = h2d.BlendMode.SoftAdd;
            case 5:
                none = h2d.BlendMode.Multiply;
            case 6:
                none = h2d.BlendMode.Erase;
            case 7:
                none = h2d.BlendMode.Screen;
            case 8:
                none = h2d.BlendMode.Sub;
            case 9:
                none = h2d.BlendMode.Max;
            case 10:
                none = h2d.BlendMode.Min;
        }
        bitmap2.blendMode = none;
        if (inf.color != null) {
            var color2: h3d.Vector = bitmap2.color;
            var n: Int = -16777216 | cast(inf.color, Int);
            color2.x = (n >> 16 & 255) / 255.0;
            color2.y = (n >> 8 & 255) / 255.0;
            color2.z = (n & 255) / 255.0;
            color2.w = (n >>> 24) / 255.0;
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            bitmap2.alpha = cast(propsAlpha, Float);
        }
        if (inf.reflected) {
            var reflected: Reflected = new Reflected(this.level.scroller.reflectFarY);
            (cast bitmap2.addShader(reflected) : Reflected);
        }
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                super.initCloudShader();
            }
            var color3: h3d.Vector = bitmap2.color;
            var cloudColor: h3d.Vector = this.cloudColor;
            color3.x = cloudColor.x;
            color3.y = cloudColor.y;
            color3.z = cloudColor.z;
            color3.w = cloudColor.w;
            (cast bitmap2.addShader(this.cloudShader) : Foggy);
        }
        if (inf.innerGlow != null && inf.outerGlow != null) {
            var colorData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = cast { inner: cast(inf.innerGlow, Int), outer: inf.outerGlow };
            var glowShader: GlowKey = null;
            for (shader_ in this.parallaxGlowShaders) {
                if (shader_.hasColorData(colorData)) {
                    glowShader = shader_;
                    break;
                }
            }
            if (glowShader == null) {
                glowShader = new GlowKey([colorData]);
                this.groupBackWallProps.addShader(glowShader);
                this.parallaxGlowShaders.push(glowShader);
            }
            (cast bitmap.addShader(glowShader) : GlowKey);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            this.applyLayerConf(bitmap, (inf : Data.Level_parallax).layer.id);
        }
        return p;
    }

    public override function generateParallaxGroup(inf: Rows.LevelParallaxRow): ParallaxGroup {
        var self = this;
        var none: h2d.BlendMode;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var limitBounds: h2d.col.Bounds = new h2d.col.Bounds();
        limitBounds.xMin = lmapBounds.xMin;
        limitBounds.yMin = lmapBounds.yMin;
        limitBounds.xMax = lmapBounds.xMax;
        limitBounds.yMax = lmapBounds.yMax;
        if (inf.props.aboveSurface == true) {
            limitBounds.yMax = limitBounds.yMin + this.horizonY;
        } else {
            if (inf.props.aboveSurface == false) {
                limitBounds.yMin = this.horizonY;
            }
        }
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var p: ParallaxGroup = super.createBoundedParallaxGroup(levelSlib.pages[0], super.getDepthFromInfos(inf), limitBounds, null, inf.scrollX, inf.scrollY, null, null);
        p.x = (limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        p.y = (limitBounds.yMax - limitBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int) + limitBounds.yMin;
        var infBlendMode: Int = inf.blendMode;
        switch ((infBlendMode : SwitchCases.BlendModeCase)) {
            case 0:
                none = h2d.BlendMode.None;
            case 1:
                none = h2d.BlendMode.Alpha;
            case 2:
                none = h2d.BlendMode.Add;
            case 3:
                none = h2d.BlendMode.AlphaAdd;
            case 4:
                none = h2d.BlendMode.SoftAdd;
            case 5:
                none = h2d.BlendMode.Multiply;
            case 6:
                none = h2d.BlendMode.Erase;
            case 7:
                none = h2d.BlendMode.Screen;
            case 8:
                none = h2d.BlendMode.Sub;
            case 9:
                none = h2d.BlendMode.Max;
            case 10:
                none = h2d.BlendMode.Min;
        }
        p.blendMode = none;
        if (inf.color != null) {
            var pColor: h3d.Vector = p.color;
            var infColor: Int = cast(inf.color, Int);
            pColor.x = (infColor >> 16 & 255) / 255.0;
            pColor.y = (infColor >> 8 & 255) / 255.0;
            pColor.z = (infColor & 255) / 255.0;
            pColor.w = (infColor >>> 24) / 255.0;
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            p.alpha = cast(propsAlpha, Float);
        }
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                super.initCloudShader();
            }
            var pColor2: h3d.Vector = p.color;
            var cloudColor: h3d.Vector = this.cloudColor;
            pColor2.x = cloudColor.x;
            pColor2.y = cloudColor.y;
            pColor2.z = cloudColor.z;
            pColor2.w = cloudColor.w;
            (cast p.addShader(this.cloudShader) : Foggy);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            this.applyLayerConf(p, (inf : Data.Level_parallax).layer.id);
        }
        var levelSlib2: SpriteLib = this.level.slib;
        var infTileName: String = inf.tileName;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in ((infTileName == null ? levelSlib2.currentGroup : levelSlib2.groups.get(infTileName))).anim) {
            var tile: h2d.Tile = self.level.slib.getTile(inf.tileName, item, inf.pivotX, inf.pivotY, null);
            if (inf.props.flipY == true) {
                tile.flipY();
            }
            if (inf.props.flipX == true) {
                tile.flipX();
            }
            tiles.push(tile);
        }
        if (inf.fill.hfill != 0) {
            var onAdd: ((Float, Float, Int) -> Void) = null;
            if (inf.fill.vfill != 0) {
                var parallaxOnAddCallback: ((Float, Null<Float>, Int) -> Void) = super.getParallaxOnAddCallback(p, tiles, inf);
                var parallaxOnAddCallback2: ((Float, Float, Int) -> Void) = parallaxOnAddCallback;
                onAdd = parallaxOnAddCallback2;
            }
            if (inf.fill.hfill == 1) {
                var density: Null<Float> = (cast(inf.fill.densityX, Float) > 0.0 ? inf.fill.densityX : 1.0);
                p.hfill(tiles, cast(inf.fill.offsetY, Float), null, null, density, this.rng.random, onAdd);
            } else {
                if (inf.fill.hfill == 2) {
                    p.hfillRand(tiles, cast(inf.fill.offsetY, Float), null, null, cast(inf.fill.minSpaceX, Int), cast(inf.fill.maxSpaceX, Int), this.rng.random, onAdd, (null : h2d.Tile));
                }
            }
        } else {
            if (inf.fill.vfill != 0) {
                super.parallaxVFill(p, tiles, inf, this.rng.random, null);
            }
        }
        return p;
    }

    public override function renderParallax(infos: Rows.LevelParallaxRow, parallaxName: String): Void {
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        if (infos.name == "SH_Water" && infos.visible) {
            this.addFish(cast(infos.innerGlow, Int), cast(infos.outerGlow, Int));
            this.renderWaterInBackground(0, this.horizonCY, this.lmap.wid, this.lmap.hei - this.horizonCY, cast(infos.color, Int), cast(infos.innerGlow, Int));
            var scroller: h2d.Bitmap = null;
            for (scroller_it in this.behindWaterfallScrollers) {
                scroller = scroller_it;
                this.level.scroller.over(scroller);
            }
            this.level.scroller.over(this.waterfallSprite);
            for (waterfall in this.waterfalls) {
                this.level.scroller.over(waterfall.water);
            }
            for (scroller in this.frontOfWaterfallScrollers) {
                this.level.scroller.over(scroller);
            }
            for (scroller1 in this.maskScrollers) {
                this.level.scroller.over(scroller1);
            }
            this.level.scroller.over(this.seaSprite);
        } else {
            if (infos.name == "SH_GodRayScrollers" || infos.name == "SH_WaterfallScrollers") {
                return;
            }
            if (this.lmap != null) {
                if (this.lmap.rooms[0] != null) {
                    if (!this.lmap.rooms[0].isInZBranch() || !cast(infos.props.disableInZDoor, Bool)) {
                        super.renderParallax(infos, parallaxName);
                    }
                } else {
                    super.renderParallax(infos, parallaxName);
                }
            } else {
                super.renderParallax(infos, parallaxName);
            }
        }
    }

    public override function applyLayerConf(obj: h2d.Drawable, layer: String, allowAlpha: Bool = false, ratio: Float = 0.5): Void {
        super.applyLayerConf(obj, layer, allowAlpha, ratio);
        if (layer == "MainFrontWalls") {
            var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = super.getLayerConf(layer);
            if (cfg == null) {
                return;
            }
            if (!Std.is(obj, HSpriteBatch) && !Std.is(obj, h2d.TileGroup) && !Std.is(obj, HSprite)) {
                throw "Some assets are not impacted by the custom gradient layer blending in Shipwreck";
            }
            if (cfg.gradientName != null) {
                var gradientShader: GradientMap;
                gradientShader = (cast obj.getShader(GradientMap) : GradientMap);
                this.gradientMapShaderToUpdate.push(gradientShader);
            }
        }
    }

    public override function getBlendRatioAt(_arg: Float, py: Float): Float {
        if (this.lmap != null) {
            if (this.lmap.rooms[0] != null) {
                if (this.lmap.rooms[0].isInZBranch()) {
                    return 0.5;
                }
            }
        }
        var bufferZone: Float = cast(this.mainBiome.camEffects.ambianceChangeBufferSize, Float) * 24.0;
        var ratio: Float = (py - this.horizonY + bufferZone / 2.0) / bufferZone;
        if (ratio < 0.0) {
            return 0.0;
        }
        return (ratio > 1.0 ? 1.0 : ratio);
    }

    public function heroLightUpdate(): Void {
        pr.Game.ME.hero.selfLight.setConf("Hero");
    }

    public override function postUpdate(): Void {
        if (pr.Game.ME.hero != null && pr.Game.ME.hero.selfLight.onUpdate != this.heroLightUpdate) {
            pr.Game.ME.hero.selfLight.onUpdate = this.heroLightUpdate;
        }
        super.postUpdate();
        super.updateAmbianceBlends();
        this.updateGodRaysInScrollers();
        this.updateBlorgs();
        this.updateBackgroundScrollers();
        this.updateDiorama();
    }

    public function updateGodRaysInScrollers(): Void {
        var vp: Viewport = this.level.viewport;
        for (gr in this.godRays) {
            var maskX: Float;
            maskX = gr.mask.x;
            var maskY: Float;
            maskY = gr.mask.y;
            gr.mask.set_visible(!(vp.x + (vp.wid >> 1) + (cast 100) < maskX) && !(maskX + gr.mask.width < vp.x - (vp.wid >> 1) - (cast 100)) && !(vp.y + (vp.hei >> 1) + (cast 100) < maskY) && !(maskY + gr.mask.height < vp.y - (vp.hei >> 1) - (cast 100)));
            gr.sb.set_visible(gr.mask.visible);
            if (gr.mask.visible && gr.room != null) {
                var ymin: Int = (gr.room.y < this.horizonCY ? this.horizonCY : gr.room.y);
                var grRoom: Room;
                grRoom = gr.room;
                var xmid: Float;
                xmid = (gr.room.x + grRoom.x + grRoom.wid) * 24 * 0.5;
                var grRoom2: Room;
                grRoom2 = gr.room;
                var ymid: Float;
                ymid = (ymin + grRoom2.y + grRoom2.hei) * 24 * 0.5;
                for (ray in (cast gr.rays : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>)) {
                    var value: Float;
                    value = Math.cos(ray.t + this.ftime / 60.0 * ray.speed);
                    ray.be.a = (value + 1.0) * 0.5 * 0.1;
                    var dx: Float;
                    dx = (vp.x - xmid) * (1.0 - ray.z);
                    var dy: Float;
                    dy = (vp.y - ymid) * (1.0 - ray.z);
                    ray.be.x = ray.x + dx;
                    ray.be.y = ray.y + dy;
                }
            }
        }
    }

    public function updateBlorgs(): Void {
        for (blorgSprite in this.blorgSprites) {
            var levelViewport: Viewport;
            levelViewport = this.level.viewport;
            var bounds: h2d.col.Bounds;
            bounds = blorgSprite.getBounds(blorgSprite.parent, this.cullingBounds);
            var flag: Bool;
            if (bounds == null) {
                flag = false;
            } else {
                var xMin: Float;
                xMin = bounds.xMin;
                var yMin: Float;
                yMin = bounds.yMin;
                flag = !(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < xMin) && !(xMin + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < yMin) && !(yMin + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - (cast 100));
            }
            blorgSprite.set_visible(flag);
        }
    }

    public function updateBackgroundScrollers(): Void {
        var bmp: h2d.Bitmap = null;
        for (bmp_it in this.behindWaterfallScrollers) {
            bmp = bmp_it;
            var levelViewport: Viewport;
            levelViewport = this.level.viewport;
            var bounds: h2d.col.Bounds;
            bounds = bmp.getBounds(bmp.parent, this.cullingBounds);
            var flag: Bool;
            if (bounds == null) {
                flag = false;
            } else {
                var xMin2: Float;
                xMin2 = bounds.xMin;
                var yMin2: Float;
                yMin2 = bounds.yMin;
                flag = !(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < xMin2) && !(xMin2 + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < yMin2) && !(yMin2 + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - (cast 100));
            }
            bmp.set_visible(flag);
        }
        for (bmp in this.frontOfWaterfallScrollers) {
            var levelViewport2: Viewport;
            levelViewport2 = this.level.viewport;
            var bounds2: h2d.col.Bounds;
            bounds2 = bmp.getBounds(bmp.parent, this.cullingBounds);
            var flag2: Bool;
            if (bounds2 == null) {
                flag2 = false;
            } else {
                var xMin3: Float;
                xMin3 = bounds2.xMin;
                var yMin3: Float;
                yMin3 = bounds2.yMin;
                flag2 = !(levelViewport2.x + (levelViewport2.wid >> 1) + (cast 100) < xMin3) && !(xMin3 + (bounds2.xMax - bounds2.xMin) < levelViewport2.x - (levelViewport2.wid >> 1) - (cast 100)) && !(levelViewport2.y + (levelViewport2.hei >> 1) + (cast 100) < yMin3) && !(yMin3 + (bounds2.yMax - bounds2.yMin) < levelViewport2.y - (levelViewport2.hei >> 1) - (cast 100));
            }
            bmp.set_visible(flag2);
        }
    }

    public function updateDiorama(): Void {
        if (this.dioramaFog != null) {
            var dioramaFog: h2d.Graphics = this.dioramaFog;
            var levelViewport: Viewport = this.level.viewport;
            var bounds: h2d.col.Bounds = this.dioramaFog.getBounds(this.dioramaFog.parent, this.cullingBounds);
            var flag: Bool;
            if (bounds == null) {
                flag = false;
            } else {
                var xMin2: Float;
                xMin2 = bounds.xMin;
                var yMin2: Float;
                yMin2 = bounds.yMin;
                flag = !(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < xMin2) && !(xMin2 + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < yMin2) && !(yMin2 + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - (cast 100));
            }
            dioramaFog.set_visible(flag);
        }
        if (this.dioramaDarkness != null) {
            var dioramaDarkness: h2d.Graphics = this.dioramaDarkness;
            var levelViewport2: Viewport = this.level.viewport;
            var bounds2: h2d.col.Bounds = this.dioramaDarkness.getBounds(this.dioramaDarkness.parent, this.cullingBounds);
            var flag2: Bool;
            if (bounds2 == null) {
                flag2 = false;
            } else {
                var xMin3: Float;
                xMin3 = bounds2.xMin;
                var yMin3: Float;
                yMin3 = bounds2.yMin;
                flag2 = !(levelViewport2.x + (levelViewport2.wid >> 1) + (cast 100) < xMin3) && !(xMin3 + (bounds2.xMax - bounds2.xMin) < levelViewport2.x - (levelViewport2.wid >> 1) - (cast 100)) && !(levelViewport2.y + (levelViewport2.hei >> 1) + (cast 100) < yMin3) && !(yMin3 + (bounds2.yMax - bounds2.yMin) < levelViewport2.y - (levelViewport2.hei >> 1) - (cast 100));
            }
            dioramaDarkness.set_visible(flag2);
        }
    }
}
