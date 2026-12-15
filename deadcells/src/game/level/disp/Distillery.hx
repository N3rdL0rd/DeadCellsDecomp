// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.LevelMap;
import level.Platform;
import level.Room;
import libs.Rand;
import libs.heaps.HParticle;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.tilemap.Compare;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import shader.GlowKey;
import shader.RedirectToDisplace;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_18513;
import libs.Cooldown.__ClosureCtx_18515;
import libs.Cooldown.__ClosureCtx_18525;
import libs.Cooldown.__ClosureCtx_18527;
import libs.Cooldown.__ClosureCtx_18536;
import libs.Cooldown.__ClosureCtx_9109;
import level.BiomeDisp;
import libs.heaps.Emitter;
class Distillery extends BiomeDisp {
    public var glowShader: GlowKey;
    public var bgGlowShader: GlowKey;
    public var pshhtMachines: Array<{ var r: Float; var x: Float; var y: Float; }>;
    public var sbDisplaceFx: HSpriteBatch;
    public var sbEmberFx: HSpriteBatch;
    public var sbLampFx: HSpriteBatch;
    public var groupArchesAdd: StaticGeometryGroup;
    public var groupMiddleAdd: StaticGeometryGroup;
    public var groupFrontAdd: StaticGeometryGroup;
    public var godRays: Array<{ var mask: h2d.Mask; var rays: Array<Dynamic>; var room: Room; }>;
    public var archInfo: Array<{ var frame: Int; var h: Float; var w: Float; }>;
    public var zones: Array<{ var h: Int; var w: Int; var x: Int; var y: Int; }>;
    public var archSetFlags: Int;
    public var archAbortFlags: Int;
    public var incrFront: Float;
    public var incrMiddle: Float;

    public function new(p: pr.Level, m: LevelMap) {
        this.incrMiddle = Math.PI * 0.5;
        this.incrFront = 0.0;
        this.archAbortFlags = 262160;
        this.archSetFlags = 786448;
        this.godRays = ([] : Array<{ var mask: h2d.Mask; var rays: Array<Dynamic>; var room: Room; }>);
        super(p, m, null);
        var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        var var61: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var61[0] = cast { inner: 15554833, outer: 16756224, animationTextureMask: glowAnimationMask };
        var colorsData1: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var61);
        this.glowShader = new GlowKey(colorsData1);
        var var67: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var67[0] = cast { inner: 15554833, outer: 16756224, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var67);
        this.bgGlowShader = new GlowKey(colorsData);
        this.groupBackWalls.addShader(this.glowShader);
        this.groupBackProps.addShader(this.glowShader);
        this.groupBackWallProps.addShader(this.glowShader);
        var var83: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var83[0] = cast { inner: 16740864, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
        colorsData = cast hl.types.ArrayObj.alloc(var83);
        var ladderGlowShader: GlowKey = new GlowKey(colorsData);
        this.groupGameplayProps.addShader(ladderGlowShader);
        this.fxTorch = "fxTorchBlue";
        this.junkDecoFlags = 262144;
        this.pshhtMachines = ([] : Array<{ var r: Float; var x: Float; var y: Float; }>);
        var ctx: h2d.Object<Dynamic> = new h2d.Object<Dynamic>(null);
        this.level.scroller.addChildAt(ctx, Const.DP_ROOM_WALLS_BG);
        var assetsFxDisplace: SpriteLib = Assets.fxDisplace;
        if (assetsFxDisplace.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbDisplaceFx = new HSpriteBatch(assetsFxDisplace.pages[0], ctx);
        this.sbDisplaceFx.hasRotationScale = true;
        this.sbDisplaceFx.smooth = true;
        (cast this.sbDisplaceFx.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbEmberFx = new HSpriteBatch(assetsFx.pages[0], ctx);
        this.sbEmberFx.hasRotationScale = true;
        this.sbEmberFx.smooth = true;
        this.sbEmberFx.blendMode = h2d.BlendMode.Add;
        ctx = new h2d.Object<Dynamic>(null);
        this.level.scroller.addChildAt(ctx, Const.DP_ROOM_BACK_FX);
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null) {
            if (fxLevelCandle.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbLampFx = new HSpriteBatch(fxLevelCandle.pages[0], ctx);
            this.sbLampFx.hasRotationScale = true;
            this.sbLampFx.smooth = true;
            this.sbLampFx.blendMode = h2d.BlendMode.Add;
        }
        this.groupArchesAdd = new StaticGeometryGroup([this.level.slib], null);
        this.groupArchesAdd.setBlendMode(h2d.BlendMode.Add);
        super.addGroupToScroller(this.groupArchesAdd, Const.DP_ROOM_WALLS_FX);
        this.groupFrontAdd = new StaticGeometryGroup([this.level.slib], null);
        this.groupFrontAdd.setBlendMode(h2d.BlendMode.Add);
        super.addGroupToScroller(this.groupFrontAdd, Const.DP_FOREGROUND_FX);
        this.groupMiddleAdd = new StaticGeometryGroup([this.level.slib], null);
        this.groupMiddleAdd.setBlendMode(h2d.BlendMode.Add);
        super.addGroupToScroller(this.groupMiddleAdd, Const.DP_ROOM_BACK_FX);
        this.floorWallJunkDeck.clear();
        this.floorWallJunkDeck = this.floorJunkDeck;
    }

    public override function getStampWallThreshold(): Float {
        return 0.5;
    }

    public override function decorateRoom(r: Room): Void {
        var xmin: Int;
        var xmax: Int;
        var var310: Int;
        var lmap2: LevelMap;
        var df: Int;
        var px: Float;
        var py: Float;
        var cancel: Bool;
        var lmap3: LevelMap;
        var var342: Int;
        var lmap4: LevelMap;
        var var360: Int;
        var hasLeftSpace: Bool;
        var lmap6: LevelMap;
        var var380: Int;
        var lmap5: LevelMap;
        var var398: Int;
        var hasRightSpace: Bool;
        var rng2: Rand;
        var var411: Float;
        var var421: Int;
        var mdist: Int;
        var skip: Bool;
        var pCx: Float;
        var pCy: Float;
        var lp: tool.CPoint;
        var lmap7: LevelMap;
        var var461: Int;
        var decoGrid2: Array<Int>;
        super.decorateRoom(r);
        if (r.rTemplate == "DistLongCorridor") {
            var x: Float = (r.x + 1) * 24;
            var y: Int = (r.y + 10) * 24;
            var startTile: h2d.Tile = this.level.slib.getTile("corridorArches_1", 2, 0.0, 1.0, null);
            var middleTile: h2d.Tile = this.level.slib.getTile("corridorArches_1", 0, 0.0, 1.0, null);
            var endTile: h2d.Tile = this.level.slib.getTile("corridorArches_1", 1, 0.0, 1.0, null);
            var startLight: h2d.Tile = this.level.slib.getTile("corridorArches_0", 2, 0.0, 1.0, null);
            var middleLight: h2d.Tile = this.level.slib.getTile("corridorArches_0", 0, 0.0, 1.0, null);
            var endLight: h2d.Tile = this.level.slib.getTile("corridorArches_0", 1, 0.0, 1.0, null);
            var usableLength: Int = (r.wid - 2) * 24 - startTile.width - endTile.width;
            var middleCount: Int = Math.floor(usableLength / middleTile.width);
            var shiftX: Float = (usableLength - middleCount * middleTile.width) * 0.5;
            x += shiftX;
            var ymin: Int = r.y + 2;
            var ymax: Int = r.y + 10;
            var subFrames: Array<Int> = [1, 2, 2, 1, 2];
            var frontFrame: Array<Int> = [-1];
            var addScroller: ((Int, Int) -> Void) = (__anon_32900).bind(__ClosureCtx_18513.Ctx(ymin, ymax, subFrames, frontFrame, this), _, _);
            var setFlags: Int = 262160;
            super.addPixelTile(this.groupBackWallProps, startTile, x, y, setFlags, null, null, null, null, null);
            super.addPixelTile(this.groupArchesAdd, startLight, x, y, null, null, null, null, null, null);
            x += startTile.width;
            var i: Int = 0;
            while (i < middleCount) {
                i++;
                super.addPixelTile(this.groupBackWallProps, middleTile, x, y, setFlags, null, null, null, null, null);
                super.addPixelTile(this.groupArchesAdd, middleLight, x, y, null, null, null, null, null, null);
                xmin = Std.int((x - middleTile.width * 0.5) / 24.0);
                xmax = Std.int((x + middleTile.width * 0.5) / 24.0);
                addScroller(xmin, xmax);
                x += middleTile.width;
            }
            var xmin1: Int = Std.int((x - middleTile.width * 0.5) / 24.0);
            var xmax1: Int = Std.int((x + middleTile.width * 0.5) / 24.0);
            addScroller(xmin1, xmax1);
            super.addPixelTile(this.groupBackWallProps, endTile, x, y, setFlags, null, null, null, null, null);
            super.addPixelTile(this.groupArchesAdd, endLight, x, y, null, null, null, null, null, null);
            var flameY: Int = y + 115 - startTile.height;
            x = (r.x + 1) * 24 + shiftX;
            var var269: Int = middleCount + 2;
            for (i in 0...var269) {
                this.addLamp(x + 49.0 + i * 264, flameY, true);
            }
            var levelFx: Fx = this.level.fx;
            var e: Emitter = new Emitter("arche", 60);
            if (null != null) {
                e.x = cast(null, Float);
            }
            if (null != null) {
                e.y = cast(null, Float);
            }
            if (null != null) {
                e.tickS = cast(null, Float);
            }
            e.padding = 100;
            levelFx.emitters.push(e);
            e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
            var end: Float = x + startTile.width + middleCount * middleTile.width + endTile.width;
            var width: Float = end - x;
            e.x = x;
            e.y = y;
            if (null != null) {
                e.wid = cast(null, Float);
            }
            if (null != null) {
                e.hei = cast(null, Float);
            }
            if (null == null && null != null) {
                e.hei = cast(null, Float);
            }
            e.padding = Std.int(width + 50.0);
            e.tickS = 0.2;
            e.onUpdate = (__anon_32902).bind(__ClosureCtx_18515.Ctx(this.level.fx.distilleryArche, this.sbDisplaceFx, this.sbEmberFx, e.x, e.y, width, startTile.height));
            return;
        }
        var var306: Int = r.x + r.wid;
        for (cx in r.x...var306) {
            var310 = r.y + r.hei;
            for (cy in r.y...var310) {
                lmap2 = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    df = lmap2.decoGrid[cx + cy * lmap2.wid];
                } else {
                    df = 0;
                }
                if (df & 512 != 0 && df & 2097152 == 0) {
                    px = 0.0;
                    py = 0.0;
                    cancel = false;
                    if (df & 49152 != 0) {
                        lmap3 = this.lmap;
                        if (cx - 1 >= 0 && cx - 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                            var342 = lmap3.decoGrid[cx - 1 + cy * lmap3.wid];
                        } else {
                            var342 = 0;
                        }
                        if (var342 & 512 != 0) {
                            lmap4 = this.lmap;
                            if (cx - 1 >= 0 && cx - 1 < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                                var360 = lmap4.decoGrid[cx - 1 + cy * lmap4.wid];
                            } else {
                                var360 = 0;
                            }
                            hasLeftSpace = var360 & 131072 == 0;
                        } else {
                            hasLeftSpace = false;
                        }
                        lmap6 = this.lmap;
                        if (cx + 1 >= 0 && cx + 1 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                            var380 = lmap6.decoGrid[cx + 1 + cy * lmap6.wid];
                        } else {
                            var380 = 0;
                        }
                        if (var380 & 512 != 0) {
                            lmap5 = this.lmap;
                            if (cx + 1 >= 0 && cx + 1 < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                                var398 = lmap5.decoGrid[cx + 1 + cy * lmap5.wid];
                            } else {
                                var398 = 0;
                            }
                            hasRightSpace = var398 & 131072 == 0;
                        } else {
                            hasRightSpace = false;
                        }
                        if (!hasLeftSpace && !hasRightSpace) {
                            cancel = true;
                        }
                        if (hasLeftSpace && hasRightSpace) {
                            rng2 = this.rng;
                            var411 = (rng2.seed * 16807.0) % 2147483647.0;
                            rng2.seed = var411;
                            var421 = ((Std.int(var411) & 1073741823) : Int) % 2 * 2 - 1;
                        } else {
                            var421 = (hasLeftSpace ? -1 : 1);
                        }
                        px = (cx + var421 + 0.5) * 24.0;
                        py = (cy + 1) * 24;
                    } else {
                        cancel = true;
                    }
                    if (!cancel) {
                        mdist = 96;
                        mdist *= mdist;
                        skip = false;
                        for (p in this.lightPoints) {
                            pCx = p.cx;
                            pCy = p.cy;
                            if ((pCx - px) * (pCx - px) + (pCy - py) * (pCy - py) < mdist) {
                                skip = true;
                                break;
                            }
                        }
                        if (skip) {
                            continue;
                        }
                        lp = new tool.CPoint(Std.int(px), Std.int(py));
                        super.addCandle(lp.cx, lp.cy);
                        this.lightPoints.push(lp);
                        lmap7 = this.lmap;
                        var461 = cx + cy * lmap7.wid;
                        decoGrid2 = lmap7.decoGrid;
                        decoGrid2[var461] = decoGrid2[var461] | 524288;
                    }
                }
            }
        }
    }

    public override function decorateLevel(): Void {
        var i: Int;
        var tile: h2d.Tile;
        var var88: Float;
        var info: { var frame: Int; var h: Float; var w: Float; };
        var var34: ((Dynamic, Dynamic) -> Int);
        var var112: ((Dynamic, Dynamic) -> Int);
        var hasRoof: Bool;
        var rectWid: Int;
        var lmap2: LevelMap;
        var var144: Int;
        var var146: Int;
        var var63: Bool;
        var perlin: hxd.Perlin;
        var threshold: Float;
        var addBottles: ((Bool) -> Void);
        var var54: Rectangle;
        var var262: Float;
        var py: Array<Int>;
        var placeTile: ((String) -> Int);
        var count: Int;
        var diff: Int;
        super.decorateLevel();
        this.archInfo = ([] : Array<{ var frame: Int; var h: Float; var w: Float; }>);
        var levelSlib: SpriteLib = this.level.slib;
        if (0 < 0 || !levelSlib.groups.exists("arche") || (levelSlib.groups.get("arche") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "arche";
        }
        var archCount: Int = (levelSlib.groups.get("arche") : LibGroup).frames.length;
        var minWidth: Float = Math.POSITIVE_INFINITY;
        var minHeight: Float = Math.POSITIVE_INFINITY;
        for (i in 0...archCount) {
            tile = this.level.slib.getTile("arche", i, (null : libs.heaps.slib.TileFlipMode));
            var88 = tile.width / 24.0;
            info = { w: var88, h: tile.height / 24.0, frame: i };
            this.archInfo.push(info);
            if (info.w < minWidth) {
                minWidth = info.w;
            }
            if (info.h < minHeight) {
                minHeight = info.h;
            }
        }
        var archInfo2: Array<{ var frame: Int; var h: Float; var w: Float; }> = cast this.archInfo;
        if (__anon_32903 == null) {
            var34 = null;
        } else {
            var34 = __anon_32903;
        }
        archInfo2.sort(var34);
        this.zones = ([] : Array<{ var h: Int; var w: Int; var x: Int; var y: Int; }>);
        for (dp in this.lmap.listDecoPlatforms(Math.floor(minWidth), 512, 6422528)) {
            this.parsePlatform(dp.cx, dp.cy, dp.wid, Std.int(minWidth), Std.int(minHeight));
        }
        var zones2: Array<{ var h: Int; var w: Int; var x: Int; var y: Int; }> = cast this.zones;
        if (__anon_32905 == null) {
            var112 = null;
        } else {
            var112 = __anon_32905;
        }
        zones2.sort(var112);
        for (zone in this.zones) {
            this.drawArches(zone.x, zone.y, zone.w, zone.h);
        }
        this.addFloorWallJunks();
        var selector: Selector = new Selector(8, 262282, Compare.Equal, null, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Vertical);
        for (rect in rects) {
            if (rect.hei >= 7 && rect.wid >= 2 && this.lmap.getRoomAt(rect.x, rect.y).rType != "Shop") {
                hasRoof = true;
                rectWid = rect.wid;
                for (i in 0...rectWid) {
                    if (hasRoof) {
                        lmap2 = this.lmap;
                        var144 = rect.x + i;
                        var146 = rect.y - 1;
                        if (var144 >= 0 && var144 < lmap2.wid && var146 >= 0 && var146 < lmap2.hei) {
                            if (var144 < 0 || var144 >= lmap2.wid || var146 < 0 || var146 >= lmap2.hei || lmap2.collisions[var144 + var146 * lmap2.wid] & 225 == 1) {
                                if (var144 >= 0 && var144 < lmap2.wid && var146 >= 0 && var146 < lmap2.hei) {
                                    if (lmap2.collisions[var144 + var146 * lmap2.wid] & 8 != 0) {
                                        if (var144 < 0 || var144 >= lmap2.wid || var146 + 1 < 0 || var146 + 1 >= lmap2.hei || lmap2.collisions[var144 + (var146 + 1) * lmap2.wid] & 1 != 0) {
                                            var63 = var144 >= 0 && var144 < lmap2.wid && var146 - 1 >= 0 && var146 - 1 < lmap2.hei && lmap2.collisions[var144 + (var146 - 1) * lmap2.wid] & 512 != 0;
                                        } else {
                                            var63 = true;
                                        }
                                    } else {
                                        var63 = false;
                                    }
                                } else {
                                    var63 = false;
                                }
                                hasRoof = !var63;
                            } else {
                                hasRoof = false;
                            }
                        } else {
                            hasRoof = false;
                        }
                    } else {
                        hasRoof = false;
                    }
                    if (!hasRoof) {
                        break;
                    }
                }
                if (!hasRoof) {
                    continue;
                }
                perlin = new hxd.Perlin();
                threshold = 0.65;
                addBottles = (__anon_32907).bind(__ClosureCtx_18525.Ctx(rect, perlin, threshold, this), _);
                addBottles(true);
                addBottles(false);
            }
        }
        selector = new Selector(8, 278554, Compare.Equal, null, null);
        rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Vertical);
        var var228: Int = 0;
        while (var228 < rects.length) {
            if ((var228 : UInt) >= (rects.length : UInt)) {
                var rect1: Rectangle = null;
                var54 = null;
            } else {
                var rect2: Rectangle = rects[var228];
                var54 = rect2;
            }
            var228++;
            if (var54.hei >= 5 && var54.hei <= 15 && var54.wid >= 3) {
                var hasCeiling: Bool = this.lmap.hasZoneDecoFlag(DecoFlag.Ceiling, var54.x, var54.y, var54.wid, 1, true);
                var hasGround: Bool = this.lmap.hasZoneDecoFlag(DecoFlag.OnGround, var54.x, var54.y + var54.hei - 1, var54.wid, 1, true);
                if (hasCeiling && hasGround) {
                    var262 = var54.x + var54.wid * 0.5;
                    py = [var54.y * 24];
                    placeTile = (__anon_32908).bind(__ClosureCtx_18527.Ctx(this, var262 * 24.0, py), _);
                    count = Math.floor((var54.hei - 2) / 3.0);
                    diff = var54.hei - 2 - count * 3;
                    placeTile("columnTileTop");
                    if (diff > 0) {
                        placeTile("columnTile1");
                    }
                    i = 0;
                    while (i < count) {
                        i++;
                        placeTile("columnTile3");
                    }
                    if (diff > 1) {
                        placeTile("columnTile1");
                    }
                    placeTile("columnTileBase");
                }
            }
        }
    }

    public function addFloorWallJunks(): Void {
        var framesLength: Int;
        var tile: h2d.Tile;
        var var88: Float;
        var tileWidth: Int;
        var dx: Float;
        var var97: Float;
        var rng2: Rand;
        var var48: Null<Bool>;
        var seed2: Float;
        var var106: Float;
        var var113: Float;
        var var119: Float;
        var var128: Int;
        var px: Float;
        var py: Int;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var minWidth: Int = 99999;
        var minHeight: Int = 99999;
        var group: { function hasNext(): Bool; function next(): String; } = groups.keys();
        while (group.hasNext()) {
            var group1: String = group.next();
            if (group1.indexOf("floorWallJunk/", null) < 0) {
                continue;
            }
            var frames: Array<Dynamic> = (groups.get(group1) : LibGroup).frames;
            var framesLength2: Int = frames.length;
            for (i in 0...framesLength2) {
                framesLength = frames.length;
                if (frames[i] != null) {
                    tile = this.level.slib.getTile(group1, i, 0.5, cast 1, null);
                    tiles.push(tile);
                    if (tile.width < minWidth) {
                        minWidth = tile.width;
                    }
                    if (tile.height < minHeight) {
                        minHeight = tile.height;
                    }
                }
            }
        }
        this.zones = ([] : Array<{ var h: Int; var w: Int; var x: Int; var y: Int; }>);
        for (dp in this.lmap.listDecoPlatforms(Math.floor(minWidth), 512, 2228226)) {
            this.parsePlatform(dp.cx, dp.cy, dp.wid, Std.int(minWidth / 24), Std.int(minHeight / 24));
        }
        for (zone in this.zones) {
            tile = this.getRandomFittingTile(zone.w, zone.h, tiles);
            if (tile == null) {
                return;
            }
            var88 = (zone.w : Int) * 24 * 0.5;
            tileWidth = tile.width;
            dx = var88 - tile.width * 0.5;
            var97 = zone.x + zone.w * 0.5;
            rng2 = this.rng;
            var48 = true;
            if (var48 == null) {
                var48 = false;
            }
            seed2 = rng2.seed;
            var106 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var106;
            var113 = ((Std.int(var106) & 1073741823) : Int) % 10007 / 10007.0;
            if (cast(var48, Bool)) {
                var119 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var119;
                var128 = ((Std.int(var119) & 1073741823) : Int) % 2 * 2 - 1;
            } else {
                var128 = 1;
            }
            px = var97 * 24.0 + var113 * dx * var128;
            py = (zone.y + 1) * 24;
            super.addPixelTile(this.groupBackProps, tile, px, py, 262144, null, null, null, null, null);
        }
    }

    public function getRandomFittingTile(width: Int, height: Int, tiles: Array<h2d.Tile>): h2d.Tile {
        var fittingTiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (var11 in tiles) {
            if (width * 24 >= var11.width && height * 24 >= var11.height) {
                fittingTiles.push(var11);
            }
        }
        if (fittingTiles.length == 0) {
            return null;
        }
        return this.rng.arrayPick((cast fittingTiles : Array<Dynamic>));
    }

    public function parsePlatform(cx: Int, cy: Int, width: Int, minWidth: Int, minHeight: Int): Void {
        var height: Int;
        var heights: Array<Int> = ([] : Array<Int>);
        var highest: Int = 0;
        for (i in 0...width) {
            height = cy - this.lmap.getCeilY(cx + i, cy, true, null);
            heights[i] = height;
            if (highest < height) {
                highest = height;
            }
        }
        while (highest >= minHeight) {
            var i1: Int = 0;
            while (i1 < heights.length) {
                if (heights[i1] < highest) {
                    i1++;
                } else {
                    var subWidth: Int = 1;
                    while (i1 + subWidth < width) {
                        if (heights[i1 + subWidth] < highest) {
                            break;
                        }
                        subWidth++;
                    }
                    if (subWidth >= minWidth) {
                        this.zones.push(cast { x: cx + i1, y: cy, w: subWidth, h: highest });
                        if (i1 > 0) {
                            this.parsePlatform(cx, cy, i1, minWidth, minHeight);
                        }
                        if (i1 + subWidth < width) {
                            this.parsePlatform(cx + i1 + subWidth, cy, width - (i1 + subWidth), minWidth, minHeight);
                        }
                        return;
                    }
                    i1 += subWidth;
                }
            }
            highest--;
        }
    }

    public function selectArch(w: Int, h: Int): { var frame: Int; var h: Float; var w: Float; } {
        for (arch in this.archInfo) {
            if (w >= arch.w && h >= arch.h) {
                return arch;
            }
        }
        return null;
    }

    public function drawArches(cx: Int, cy: Int, width: Int, height: Int): Void {
        var var19: Float;
        var var21: Float;
        var x: Int;
        var y: Int;
        var tile: h2d.Tile;
        var glow: h2d.Tile;
        var xOffset: Int;
        var flameY: Int;
        var lmap3: LevelMap;
        var var119: Int;
        var var51: Int;
        var lmap4: LevelMap;
        var var139: Int;
        var var145: Int;
        var var160: Bool;
        var levelFx: Fx;
        var e: Emitter;
        var lmap2: LevelMap = this.lmap;
        var pf: Platform = lmap2.platformGrid[cx + (cy + 1) * lmap2.wid];
        if (pf == null || pf.hasRoomType("Shop")) {
            return;
        }
        var info: { var frame: Int; var h: Float; var w: Float; } = this.selectArch(width, height);
        var count: Int = Math.floor(width / info.w);
        var rng2: Rand = this.rng;
        var var86: Int = Math.floor((width - count * info.w) / 2.0);
        var var89: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var89;
        var padding: Int = ((Std.int(var89) & 1073741823) : Int) % ((var86 + 1) : Int);
        var var93: Int = 0;
        var var94: Int = count;
        for (i in 0...count) {
            var19 = cx + padding;
            var21 = i;
            var21 *= info.w;
            var19 += var21;
            x = Math.floor(var19) * 24;
            y = (cy + 1) * 24;
            tile = this.level.slib.getTile("arche", info.frame, 0.0, 1.0, null);
            if (super.addPixelTile(this.groupBackWallProps, tile, x, y, this.archSetFlags, this.archAbortFlags, null, this.archParallaxCallback, null, null) != null) {
                glow = this.level.slib.getTile("archeGlow", info.frame, 0.0, 1.0, null);
                super.addPixelTile(this.groupArchesAdd, glow, x, y, null, null, null, null, null, null);
                xOffset = 49;
                while (xOffset < tile.width) {
                    flameY = y + 115 - tile.height;
                    lmap3 = this.lmap;
                    var119 = Math.floor((x + xOffset) / 24.0);
                    var51 = Math.floor(flameY / 24.0);
                    if (!(var119 < 0 || var119 >= lmap3.wid || var51 < 0 || var51 >= lmap3.hei || lmap3.collisions[var119 + var51 * lmap3.wid] & 1 != 0)) {
                        lmap4 = this.lmap;
                        var139 = Math.floor((x + xOffset) / 24.0);
                        var145 = Math.floor((flameY + 1) / 24.0);
                        var160 = !(var139 < 0 || var139 >= lmap4.wid || var145 < 0 || var145 >= lmap4.hei || lmap4.collisions[var139 + var145 * lmap4.wid] & 1 != 0);
                    } else {
                        var160 = false;
                    }
                    if (var160 && !pf.hasRoomType("Lore")) {
                        this.addLamp(x + xOffset, flameY, true);
                    }
                    xOffset += 264;
                }
                levelFx = this.level.fx;
                e = new Emitter("arche", 60);
                if (null != null) {
                    e.x = cast(null, Float);
                }
                if (null != null) {
                    e.y = cast(null, Float);
                }
                if (null != null) {
                    e.tickS = cast(null, Float);
                }
                e.padding = 100;
                levelFx.emitters.push(e);
                e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                e.x = x;
                e.y = y;
                if (null != null) {
                    e.wid = cast(null, Float);
                }
                if (null != null) {
                    e.hei = cast(null, Float);
                }
                if (null == null && null != null) {
                    e.hei = cast(null, Float);
                }
                e.padding = tile.width + 50;
                e.tickS = 0.2;
                e.onUpdate = (__anon_32910).bind(__ClosureCtx_18515.Ctx(this.level.fx.distilleryArche, this.sbDisplaceFx, this.sbEmberFx, e.x, e.y, tile.width, tile.height));
            }
        }
    }

    public override function canStampOn(df: Int): Bool {
        return df & 8 != 0 && df & 8388608 == 0 && df & 2 == 0 && df & 16 == 0;
    }

    public override function renderBackWalls(): Void {
        var rng2: Rand;
        var var35: Float;
        var px: Float;
        var rng3: Rand;
        var var55: Float;
        var py: Float;
        var selector: Selector = new Selector(8, 278618, Compare.Equal, null, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Vertical);
        for (rect in rects) {
            if (rect.hei >= 6 && rect.wid >= 3) {
                rng2 = this.rng;
                var35 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var35;
                px = (rect.x + rect.wid * (0.34 + ((Std.int(var35) & 1073741823) : Int) % 10007 / 10007.0 * 0.33)) * 24.0;
                rng3 = this.rng;
                var55 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var55;
                py = (rect.y + rect.hei * (0.34 + ((Std.int(var55) & 1073741823) : Int) % 10007 / 10007.0 * 0.33)) * 24.0;
                this.addLamp(px, py);
            }
        }
        super.renderBackWalls();
    }

    public function addLamp(px: Float, py: Float, flamesOnly: Bool = false): Void {
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null) {
            var sbLampFx2: HSpriteBatch = this.sbLampFx;
            if (sbLampFx2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                sbLampFx2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
            }
            var light_: HSpriteBE = new HSpriteBE(sbLampFx2, fxLevelCandle, "fxDistilleryTorches", 0);
            var light_Pivot: SpritePivot = light_.pivot;
            light_Pivot.centerFactorX = 0.0;
            light_Pivot.centerFactorY = 0.0;
            light_Pivot.usingFactor = true;
            light_Pivot.isUndefined = false;
            light_.updateTile();
            if (light_._animManager == null) {
                light_._animManager = new AnimManager(light_);
                if (light_.batch != null) {
                    light_.batch.hasUpdate = true;
                }
                if (light_.onAnimManAlloc != null) {
                    light_.onAnimManAlloc(light_._animManager);
                }
            }
            light_._animManager.play("fxDistilleryTorches", 99999, null);
            this.lightFX.push(light_);
            var light_Pivot2: SpritePivot = light_.pivot;
            light_Pivot2.centerFactorX = 0.5;
            light_Pivot2.centerFactorY = 1.0;
            light_Pivot2.usingFactor = true;
            light_Pivot2.isUndefined = false;
            light_.updateTile();
            light_.x = px;
            light_.y = py + 48.0 - 2.0;
            if (light_._animManager == null) {
                light_._animManager = new AnimManager(light_);
                if (light_.batch != null) {
                    light_.batch.hasUpdate = true;
                }
                if (light_.onAnimManAlloc != null) {
                    light_.onAnimManAlloc(light_._animManager);
                }
            }
            var var92: AnimManager = light_._animManager;
            if (!var92.destroyed && var92.stack.length > 0) {
                var92.stack[var92.stack.length - 1].speed = 0.5;
            }
            light_.a = 0.75;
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
        }
        super.addDecoLight(px, py, "DistilleryLamp");
        var fx: Fx = this.level.fx;
        var e: Emitter = new Emitter("lamp", 60);
        if (null != null) {
            e.x = cast(null, Float);
        }
        if (null != null) {
            e.y = cast(null, Float);
        }
        if (null != null) {
            e.tickS = cast(null, Float);
        }
        e.padding = 100;
        fx.emitters.push(e);
        e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        e.x = px;
        e.y = py;
        if (null != null) {
            e.wid = cast(null, Float);
        }
        if (null != null) {
            e.hei = cast(null, Float);
        }
        if (null == null && null != null) {
            e.hei = cast(null, Float);
        }
        e.padding = 20;
        e.tickS = 0.5;
        e.onUpdate = (__anon_32912).bind(__ClosureCtx_9109.Ctx(fx.torchFlame, e.x, e.y));
        this.lightPoints.push(new tool.CPoint(Std.int(px), Std.int(py)));
        if (!flamesOnly) {
            var tile: h2d.Tile = this.level.slib.getTile("lamp1", 0, 0.5, 0.77, null);
            super.addPixelTile(this.groupBackWallProps, tile, px, py, 262144, null, null, null, null, null);
        }
    }

    public function archParallaxCallback(xmin: Int, xmax: Int, ymin: Int, ymax: Int, pxmin: Float, pxmax: Float, pymin: Float, pymax: Float): Void {
        var addToScroller: ((String, Int, Float, ?Null<Int>) -> h2d.Bitmap) = (__anon_32913).bind(__ClosureCtx_18536.Ctx(xmin, xmax, ymin, ymax, this), _, _, _, _);
        var addFogToScroller: ((Int, Float) -> h2d.Bitmap) = (index, speedX) -> addToScroller("scroller/distillery/fog", index, speedX);
        var addArchToScroller: ((Int, Float, ?Null<Int>) -> h2d.Bitmap) = function(index: Int, speedX: Float, frame: Int = -1): h2d.Bitmap {
        var var7: Int = frame;
        var var3: hl.Ref<Int> = new hl.Ref(var7);
        return addToScroller("scroller/distillery/arche", index, speedX, var7);
    };
        var bg5: h2d.Bitmap = addArchToScroller(5, 0.6);
        var fog3: h2d.Bitmap = addFogToScroller(3, 0.7);
        var bg4: h2d.Bitmap = addArchToScroller(4, 0.6);
        var fog2: h2d.Bitmap = addFogToScroller(2, 0.8);
        var bg3: h2d.Bitmap = addArchToScroller(3, 0.65);
        var fog1: h2d.Bitmap = addFogToScroller(1, 0.1);
        var rng2: Rand = this.rng;
        var var49: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var49;
        var var26: Int = Std.int(var49);
        var26 = var26 & 1073741823;
        var26 = var26 % 3;
        var var53: hl.Ref<Int> = new hl.Ref(var26);
        var bg2: h2d.Bitmap = addArchToScroller(2, 0.75, var26);
        var fog0: h2d.Bitmap = addFogToScroller(0, 0.1);
        var bg1: h2d.Bitmap = addArchToScroller(1, 0.85);
        var bg0: h2d.Bitmap = addArchToScroller(0, 0.95);
        bg0.blendMode = h2d.BlendMode.Alpha;
        bg1.blendMode = fog0.blendMode = fog1.blendMode = fog2.blendMode = fog3.blendMode = h2d.BlendMode.Add;
        fog0.alpha = fog1.alpha = fog2.alpha = fog3.alpha = 0.5;
        (cast bg2.addShader(this.glowShader) : GlowKey);
        (cast bg3.addShader(this.glowShader) : GlowKey);
        (cast bg4.addShader(this.glowShader) : GlowKey);
        (cast bg5.addShader(this.glowShader) : GlowKey);
        this.addGodRays(xmin, xmax, ymin, ymax);
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        var suffix: String = "";
        var t: h2d.Tile = cast null;
        var rng2: Rand = this.rng;
        var var41: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var41;
        if (((Std.int(var41) & 1073741823) : Int) % 10007 / 10007.0 > 0.75) {
            return;
        }
        switch (type) {
            case TopLeft:
                suffix = "TR";
            case TopRight:
                suffix = "TL";
            case BotRight:
                suffix = "BL";
            case BotLeft:
                suffix = "BR";
        }
        var size: String = (wid >= 2 && hei >= 2 ? "Big" : (wid >= 2 && hei >= 1 ? "Medium" : "Small"));
        var name: String = 'web$size$suffix';
        switch (type) {
            case TopLeft:
                t = this.level.slib.getTile(name, 0, (null : libs.heaps.slib.TileFlipMode));
            case TopRight:
                t = this.level.slib.getTile(name, 0, 1.0, 0.0, null);
                cx++;
            case BotRight:
                t = this.level.slib.getTile(name, 0, 1.0, 1.0, null);
                cx++;
                cy++;
            case BotLeft:
                t = this.level.slib.getTile(name, 0, 0.0, 1.0, null);
                cy++;
        }
        super.addPixelTile(this.groupBackWallProps, t, cx * 24, cy * 24, null, null, null, null, null, null);
    }

    public function addFXLight(group: String, frame: Int, x: Float, y: Float, pivotX: Float, pivotY: Float, front: Bool = false): Void {
        var var25: StaticGeometryGroup;
        var lightTile: h2d.Tile = null;
        try {
            lightTile = this.level.slib.getTile(group, frame, pivotX, pivotY, null);
        } catch (var11:Dynamic) {
            var check: Bool = Std.is(var11, String);
            if (check) {
                var11;
                return;
            }
            throw var11;
        }
        if (front) {
            var25 = this.groupFrontAdd;
        } else {
            var25 = this.groupMiddleAdd;
        }
        super.addPixelTile(var25, lightTile, x, y, null, null, null, null, null, null);
        super.addDecoLight(x, y, "DistilleryLamp");
    }

    public override function onAddFloorJunk(junk: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, x: Float, y: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.onAddFloorJunk(junk, x, y, xmin, xmax, ymin, ymax);
        if (junk.id == 6 || junk.id == 10) {
            this.addFXLight("fxFloorjunk", junk.id, x, y, 0.0, 1.0);
        }
    }

    public override function onAddWallJunk(junk: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, x: Float, y: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.onAddWallJunk(junk, x, y, xmin, xmax, ymin, ymax);
        if (junk.once) {
            return;
        }
        if (junk.id > 0 && junk.id < 5) {
            var junkId: Int = junk.id;
            switch (junkId) {
                case 1:
                    this.pshhtMachines.push(cast { x: x - 58.0, y: y + 48.0, r: -0.75 });
                    this.pshhtMachines.push(cast { x: x + 43.0, y: y + 102.0, r: cast 0 });
                    this.pshhtMachines.push(cast { x: x + 30.0, y: y + 205.0, r: 0.25 });
                case 2:
                    this.pshhtMachines.push(cast { x: x + 37.0, y: y + 33.0, r: -0.25 });
                    this.pshhtMachines.push(cast { x: x - 23.0, y: y + 70.0, r: 0.5 });
                case 3:
                    this.pshhtMachines.push(cast { x: x - 34.0, y: y + 56.0, r: -0.75 });
                    this.pshhtMachines.push(cast { x: x + 12.0, y: y + 88.0, r: 0.25 });
                case 4:
                    this.pshhtMachines.push(cast { x: x + 95.0, y: y + 65.0, r: 0.25 });
                    this.pshhtMachines.push(cast { x: x - 2.0, y: y + 73.0, r: 0.5 });
            }
            this.addFXLight("fxWallJunk", junk.id, x, y, 0.5, 0.0);
        }
    }

    public override function updateBiomeFx(): Void {
        var levelViewport: Viewport;
        var x2: Float;
        var var56: Float;
        var var57: Float;
        var wid2: Int;
        var var64: Float;
        var var20: Bool;
        var var94: Bool;
        var var98: Float;
        var var30: CdInst;
        var var118: CdInst;
        var var130: Bool;
        super.updateBiomeFx();
        var onScreen: Array<{ var r: Float; var x: Float; var y: Float; }> = ([] : Array<{ var r: Float; var x: Float; var y: Float; }>);
        for (var11 in this.pshhtMachines) {
            levelViewport = this.level.viewport;
            x2 = levelViewport.x;
            var56 = var11.x - levelViewport.x;
            var57 = (var56 < 0.0 ? -var56 : var56);
            wid2 = levelViewport.wid;
            if ((levelViewport.wid >> 1) + 100 >= var57) {
                var64 = var11.y - levelViewport.y;
                var20 = (var64 < 0.0 ? -var64 : var64) <= ((levelViewport.hei >> 1) + 100 : Float);
            } else {
                var20 = false;
            }
            if (var20) {
                onScreen.push(var11);
            }
        }
        if (onScreen.length > 0) {
            var cd2: Cooldown = this.cd;
            var cd3: Cooldown = this.cd;
            var rng2: Rand = this.rng;
            var var78: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var78;
            var var92: Float = (1.0 + ((Std.int(var78) & 1073741823) : Int) % 10007 / 10007.0 * 2.0) * cd3.baseFps;
            if (cd2.fastCheck.exists(448790528)) {
                var94 = true;
            } else {
                var98 = Math.ffloor(var92 * 1000.0) / 1000.0;
                var30 = cd2._getCdObject(448790528);
                if (var30 == null || var98 >= var30.frames || !false) {
                    if (var98 <= 0.0) {
                        if (var30 != null) {
                            cd2.cdList.remove(var30);
                            var30.frames = 0.0;
                            var30.cb = null;
                            cd2.fastCheck.remove(var30.k);
                        }
                    } else {
                        cd2.fastCheck.set(448790528, true);
                        if (var30 != null) {
                            var30.frames = var98;
                        } else {
                            cd2.cdList.push(new CdInst(448790528, var98));
                        }
                    }
                    if (null != null) {
                        if (var98 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var118 = cd2._getCdObject(448790528);
                            if (var118 == null) {
                                throw 'cannot bind onComplete(${448790528}): cooldown ${448790528} isn\'t running';
                            }
                            var118.cb = null;
                        }
                    }
                }
                var94 = false;
            }
            var130 = !var94;
        } else {
            var130 = false;
        }
        if (var130) {
            var point: { var r: Float; var x: Float; var y: Float; } = this.rng.arrayPick((cast onScreen : Array<Dynamic>));
            var name: String = "fxDistillerySmoke";
            var rng5: Rand = this.rng;
            var var139: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var139;
            if (((Std.int(var139) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
                name = name + "2";
            }
            var levelFx: Fx = this.level.fx;
            var pointX: Float = point.x;
            var pointY: Float = point.y;
            var rng3: Rand = this.rng;
            var var157: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var157;
            var var167: Float = 0.48 + ((Std.int(var157) & 1073741823) : Int) % 10007 / 10007.0 * 0.16000000000000003;
            var rng4: Rand = this.rng;
            var var172: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var172;
            var p: HParticle = levelFx.playAnimOld(name, pointX, pointY, 1, var167, 0.7 + ((Std.int(var172) & 1073741823) : Int) % 10007 / 10007.0 * 0.30000000000000004, true);
            p.rotation = Math.PI * point.r;
            p.a = 0.2;
        }
    }

    public function addSuspendedBottle(px: Int, py: Int, phei: Int, broken: Bool = false): Void {
        var ymax: Int = py + phei;
        var chain: String = (broken ? "bottleBehindChain" : "bottleChain");
        var bottle: String = (broken ? "bottleBehind" : "bottle");
        var level2: pr.Level = this.level;
        var rng2: Rand = this.rng;
        var var37: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var37;
        var var46: Float = px + (-12.0 + ((Std.int(var37) & 1073741823) : Int) % 10007 / 10007.0 * 24.0);
        var var21: String = chain;
        var var22: String = bottle;
        var rng3: Rand = this.rng;
        var var51: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var51;
        var var59: Float = ((Std.int(var51) & 1073741823) : Int) % 10007 / 10007.0;
        if (bottle == null) {
            var22 = "chainBot";
        }
        if (chain == null) {
            var21 = "chainTile";
        }
        (new en.deco.SuspendedCage(level2, var46, ymax, var21, var22, var59 >= 0.5, null)).init();
        var lmap2: LevelMap = this.lmap;
        var var66: Int = Math.floor(px / 24.0);
        var var70: Int = Math.floor(ymax / 24.0);
        lmap2.decoGrid[var66 + var70 * lmap2.wid] = lmap2.decoGrid[var66 + var70 * lmap2.wid] | 262144;
    }

    public override function render(): Void {
        var rectWid: Int;
        var rectHei: Int;
        var p: Float;
        var px: Int;
        var py: Int;
        var rng2: Rand;
        var levelSlib: SpriteLib;
        var var93: Int;
        var var96: Float;
        var frame: Int;
        var t: h2d.Tile;
        var pipe: h2d.Tile;
        var rng3: Rand;
        var var114: Float;
        super.render();
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.5;
        var threshold: Float = 0.15;
        var selector: Selector = new Selector(64, 285475008, Compare.Equal, null, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
        for (rect in rects) {
            rectWid = rect.wid;
            for (x in 0...rectWid) {
                rectHei = rect.hei;
                for (y in 0...rectHei) {
                    p = (perlin.perlin(this.level.map.seed, x * scale, y * scale, 4) + 1.0) * 0.5;
                    if (p < threshold) {
                        px = (rect.x + x) * 24;
                        py = (rect.y + y) * 24;
                        rng2 = this.rng;
                        levelSlib = this.level.slib;
                        if (0 < 0 || !levelSlib.groups.exists("bigPipe") || (levelSlib.groups.get("bigPipe") : LibGroup).frames.length <= 0) {
                            throw "Unknown group " + "bigPipe";
                        }
                        var93 = (levelSlib.groups.get("bigPipe") : LibGroup).frames.length - 1;
                        var96 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var96;
                        frame = ((Std.int(var96) & 1073741823) : Int) % ((var93 + 1) : Int);
                        t = this.level.slib.getTile("bigPipe", frame, cast 0, cast 0, null);
                        pipe = super.addPixelTile(this.groupFrontWallProps, t, px, py, 262144, 17039368, 64, null, null, null);
                        rng3 = this.rng;
                        var114 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var114;
                        if (((Std.int(var114) & 1073741823) : Int) % 10007 / 10007.0 < 0.3 && pipe != null) {
                            this.addFXLight("fxBigPipe", frame, px, py, 0.0, 0.0, true);
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var63: Float;
        var var68: Float;
        var grRoom: Room;
        var xmid: Float;
        var grRoom2: Room;
        var ymid: Float;
        var var143: Float;
        var dx: Float;
        super.postUpdate();
        this.incrFront += 0.01;
        if (this.incrFront >= Math.PI) {
            this.incrFront -= Math.PI;
        }
        this.incrMiddle += 0.01;
        if (this.incrMiddle >= Math.PI) {
            this.incrMiddle -= Math.PI;
        }
        this.groupFrontAdd.setAlpha(0.1 + Math.sin(this.incrFront) * 0.4);
        this.groupMiddleAdd.setAlpha(0.1 + Math.sin(this.incrMiddle) * 0.4);
        var vp: Viewport = this.level.viewport;
        for (gr in this.godRays) {
            var63 = (gr.room.x : Int) * 24;
            var68 = (gr.room.y : Int) * 24;
            gr.mask.set_visible(!(vp.x + (vp.wid >> 1) + (cast 100) < var63) && !(var63 + (gr.room.wid : Int) * 24 < vp.x - (vp.wid >> 1) - (cast 100)) && !(vp.y + (vp.hei >> 1) + (cast 100) < var68) && !(var68 + (gr.room.hei : Int) * 24 < vp.y - (vp.hei >> 1) - (cast 100)));
            if (gr.mask.visible) {
                grRoom = gr.room;
                xmid = (gr.room.x + grRoom.x + grRoom.wid) * 24 * 0.5;
                grRoom2 = gr.room;
                ymid = (gr.room.y + grRoom2.y + grRoom2.hei) * 24 * 0.5;
                for (e in (cast gr.rays : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>)) {
                    var143 = Math.cos(e.t + this.ftime / 60.0 * e.speed);
                    e.be.a = (var143 + 1.0) * 0.5 * 0.1;
                    dx = (vp.x - xmid) * (1.0 - e.z);
                    e.be.x = e.x + dx;
                }
            }
        }
    }

    public function addGodRays(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        var width: Int = xmax - xmin;
        var height: Int = ymax - ymin;
        var px: Int = xmin * 24;
        var py: Int = ymin * 24;
        var pwidth: Int = width * 24;
        var pheight: Int = height * 24;
        var bgAddMask: h2d.Mask = new h2d.Mask(pwidth, pheight, null);
        bgAddMask.posChanged = true;
        bgAddMask.x = px;
        bgAddMask.posChanged = true;
        bgAddMask.y = py;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx.pages[0], bgAddMask);
        hSpriteBatch.hasRotationScale = true;
        hSpriteBatch.blendMode = h2d.BlendMode.Add;
        hSpriteBatch.posChanged = true;
        hSpriteBatch.x = -px;
        hSpriteBatch.posChanged = true;
        hSpriteBatch.y = -py;
        this.level.scroller.addChildAt(bgAddMask, Const.DP_BACKGROUND);
        var addColor: Int = -15033612;
        var assetsFx2: SpriteLib = Assets.fx;
        var var31: Null<Float> = 0.5;
        var var32: Null<Float> = 0.5;
        if (var32 == null) {
            var32 = 0.0;
        }
        if (var31 == null) {
            var31 = 0.0;
        }
        if (hSpriteBatch.tile.isDisposed() && assetsFx2.pages.length == 1) {
            hSpriteBatch.tile.setTexture(assetsFx2.pages[0].innerTex);
        }
        var be: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx2, "fxRadial", 0);
        var bePivot: SpritePivot = be.pivot;
        bePivot.centerFactorX = cast(var31, Float);
        bePivot.centerFactorY = cast(var32, Float);
        bePivot.usingFactor = true;
        bePivot.isUndefined = false;
        be.updateTile();
        be.x = px + pwidth * 0.5;
        be.y = py;
        be.scaleX = pwidth / be.t.width;
        be.scaleY = pheight / be.t.height * 1.5;
        var var131: Float = 16777215 >>> 16;
        var var136: Float = var131 + ((addColor >>> 16) - var131) * 1.0;
        be.r = Std.int((var136 > 0.0 ? var136 + 0.5 : (var136 < 0.0 ? var136 - 0.5 : 0.0))) / 255.0;
        var var150: Float = 16777215 >>> 8 & 255;
        var var157: Float = var150 + ((addColor >>> 8 & 255) - var150) * 1.0;
        be.g = Std.int((var157 > 0.0 ? var157 + 0.5 : (var157 < 0.0 ? var157 - 0.5 : 0.0))) / 255.0;
        var var169: Float = 16777215 & 255;
        var var174: Float = var169 + ((addColor & 255) - var169) * 1.0;
        be.b = Std.int((var174 > 0.0 ? var174 + 0.5 : (var174 < 0.0 ? var174 - 0.5 : 0.0))) / 255.0;
        var nrays: Int = width * 4;
        var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }> = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>);
        var i: Int = 0;
        while (i < nrays) {
            i++;
            var assetsFx3: SpriteLib = Assets.fx;
            var var188: Null<Float> = 0.5;
            var var54: Null<Float> = 0.0;
            if (var54 == null) {
                var54 = 0.0;
            }
            if (var188 == null) {
                var188 = 0.0;
            }
            if (hSpriteBatch.tile.isDisposed() && assetsFx3.pages.length == 1) {
                hSpriteBatch.tile.setTexture(assetsFx3.pages[0].innerTex);
            }
            be = new HSpriteBE(hSpriteBatch, assetsFx3, "fxGodray", 0);
            var bePivot2: SpritePivot = be.pivot;
            bePivot2.centerFactorX = cast(var188, Float);
            bePivot2.centerFactorY = cast(var54, Float);
            bePivot2.usingFactor = true;
            bePivot2.isUndefined = false;
            be.updateTile();
            var rng2: Rand = this.rng;
            var seed2: Float = rng2.seed;
            var var215: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var215;
            var x: Float = px + ((Std.int(var215) & 1073741823) : Int) % 10007 / 10007.0 * pwidth;
            var rng3: Rand = this.rng;
            var seed3: Float = rng3.seed;
            var var230: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var230;
            var z: Float = 0.85 + ((Std.int(var230) & 1073741823) : Int) % 10007 / 10007.0 * 0.050000000000000044;
            var y: Float = py - pheight * (0.9 - z);
            be.x = x;
            be.y = y;
            var rng4: Rand = this.rng;
            var seed4: Float = rng4.seed;
            var var251: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var251;
            be.scaleX = (z + 0.1) * (0.5 + ((Std.int(var251) & 1073741823) : Int) % 10007 / 10007.0 * 0.5);
            var rng5: Rand = this.rng;
            var seed5: Float = rng5.seed;
            var var270: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var270;
            var beT: h2d.Tile = be.t;
            be.scaleY = pheight / be.t.height * (0.5 + ((Std.int(var270) & 1073741823) : Int) % 10007 / 10007.0 * 0.25);
            var var292: Float = 16777215 >>> 16;
            var var297: Float = ((addColor >>> 16) - var292) * 1.0;
            var var298: Float = var292 + var297;
            be.r = Std.int((var292 + var297 > 0.0 ? var298 + 0.5 : (var298 < 0.0 ? var298 - 0.5 : 0.0))) / 255.0;
            var var312: Float = 16777215 >>> 8 & 255;
            var var319: Float = var312 + ((addColor >>> 8 & 255) - var312) * 1.0;
            be.g = Std.int((var319 > 0.0 ? var319 + 0.5 : (var319 < 0.0 ? var319 - 0.5 : 0.0))) / 255.0;
            var var331: Float = 16777215 & 255;
            var var335: Float = ((addColor & 255) - var331) * 1.0;
            var var336: Float = var331 + var335;
            be.b = Std.int((var331 + var335 > 0.0 ? var336 + 0.5 : (var336 < 0.0 ? var336 - 0.5 : 0.0))) / 255.0;
            var rng6: Rand = this.rng;
            var seed6: Float = rng6.seed;
            var var349: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var349;
            var var357: Float = ((Std.int(var349) & 1073741823) : Int) % 10007 / 10007.0;
            var rng7: Rand = this.rng;
            var seed7: Float = rng7.seed;
            var var364: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = var364;
            var var72: { var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; } = cast {};
            var72.be = be;
            var72.t = var357 * 6.28;
            var beX: Float = be.x;
            var72.x = be.x;
            var beY: Float = be.y;
            var72.y = be.y;
            var72.z = z;
            var72.speed = 1.0 + ((Std.int(var364) & 1073741823) : Int) % 10007 / 10007.0;
            rays.push(var72);
        }
        this.godRays.push(cast { room: this.level.map.getRoomAt(xmin, ymin), mask: bgAddMask, rays: rays });
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }

    public static function __anon_32900(ymin: __ClosureCtx_18513, ymax: Int, subFrames: Int): Void {
        var subFrame: Int;
        var var43: Array<Int>;
        var rng2: Rand;
        var var51: Float;
        var frame: Int;
        var xSpeed: Float;
        var tile: h2d.Tile;
        var bg: h2d.Bitmap;
        for (i in 0...5) {
            if (i == 4) {
                subFrame = (((switch (ymin) { case __ClosureCtx_18513.Ctx(_, _, _, __param, _): __param; })[0] + 1) : Int) % ((switch (ymin) { case __ClosureCtx_18513.Ctx(_, _, __param, _, _): __param; })[i] : Int);
                var43 = (switch (ymin) { case __ClosureCtx_18513.Ctx(_, _, _, __param, _): __param; });
                var43[0] = subFrame;
            } else {
                rng2 = (switch (ymin) { case __ClosureCtx_18513.Ctx(_, _, _, _, __param): __param; }).rng;
                var51 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var51;
                subFrame = ((Std.int(var51) & 1073741823) : Int) % (((switch (ymin) { case __ClosureCtx_18513.Ctx(_, _, __param, _, _): __param; })[i] - 1 + 1) : Int);
            }
            frame = 6 - i;
            xSpeed = 0.6 + 0.35 * (i / 4.0);
            tile = hxd.Res.load('scroller/distillery/corridorArches_${frame}_$subFrame.png').toImage().toTile();
            bg = (switch (ymin) { case __ClosureCtx_18513.Ctx(_, _, _, _, __param): __param; }).addBgScroller(ymax, subFrames, (switch (ymin) { case __ClosureCtx_18513.Ctx(__param, _, _, _, _): __param; }), (switch (ymin) { case __ClosureCtx_18513.Ctx(_, __param, _, _, _): __param; }), tile, xSpeed, 1.0, true, null, null);
            bg.blendMode = h2d.BlendMode.Alpha;
        }
    }

    public static function __anon_32902(f: __ClosureCtx_18515): Void {
        (switch (f) { case __ClosureCtx_18515.Ctx(__param, _, _, _, _, _, _): __param; })((switch (f) { case __ClosureCtx_18515.Ctx(_, __param, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, __param, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, _, __param, _, _, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, _, _, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, _, _, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, _, _, _, _, __param): __param; }));
    }

    public static function __anon_32903(a: { var frame: Int; var h: Float; var w: Float; }, b: { var frame: Int; var h: Float; var w: Float; }): Int {
        var dh: Int = Std.int(b.h - a.h);
        if (dh == 0) {
            return Std.int(b.w - a.w);
        }
        return dh;
    }

    public static function __anon_32905(z1: { var h: Int; var w: Int; var x: Int; var y: Int; }, z2: { var h: Int; var w: Int; var x: Int; var y: Int; }): Int {
        var h: Int = z2.h - z1.h;
        if (h == 0) {
            return z2.w - z1.w;
        }
        return h;
    }

    public static function __anon_32907(rect: __ClosureCtx_18525, perlin: Bool): Void {
        var var10: hxd.Perlin;
        var var13: Distillery;
        var level2: pr.Level;
        var mapSeed: Int;
        var var33: Rectangle;
        var x2: Int;
        var p: Float;
        var x3: Int;
        var rng2: Rand;
        var seed2: Float;
        var var53: Float;
        var px: Int;
        var var68: Rectangle;
        var y2: Int;
        var py: Int;
        var rng3: Rand;
        var var71: Rectangle;
        var hei2: Int;
        var var74: Float;
        var seed3: Float;
        var var81: Float;
        var height: Int;
        var var32: Int = Math.floor((switch (rect) { case __ClosureCtx_18525.Ctx(__param, _, _, _): __param; }).wid / 2.0);
        for (dx in 0...var32) {
            var10 = (switch (rect) { case __ClosureCtx_18525.Ctx(_, __param, _, _): __param; });
            var13 = (switch (rect) { case __ClosureCtx_18525.Ctx(_, _, _, __param): __param; });
            level2 = var13.level;
            mapSeed = var13.level.map.seed;
            var33 = (switch (rect) { case __ClosureCtx_18525.Ctx(__param, _, _, _): __param; });
            x2 = var33.x;
            p = (var10.perlin(mapSeed, (var33.x + dx) * 0.3, 0.0, 4) + 1.0) * 0.5;
            if (p >= (switch (rect) { case __ClosureCtx_18525.Ctx(_, _, __param, _): __param; })) {
                continue;
            }
            x3 = (switch (rect) { case __ClosureCtx_18525.Ctx(__param, _, _, _): __param; }).x;
            rng2 = (switch (rect) { case __ClosureCtx_18525.Ctx(_, _, _, __param): __param; }).rng;
            seed2 = rng2.seed;
            var53 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var53;
            px = Std.int((x3 + dx * 2 + 2.0 * (0.2 + ((Std.int(var53) & 1073741823) : Int) % 10007 / 10007.0 * 0.6000000000000001)) * 24.0);
            var68 = (switch (rect) { case __ClosureCtx_18525.Ctx(__param, _, _, _): __param; });
            y2 = var68.y;
            py = var68.y * 24;
            rng3 = (switch (rect) { case __ClosureCtx_18525.Ctx(_, _, _, __param): __param; }).rng;
            var71 = (switch (rect) { case __ClosureCtx_18525.Ctx(__param, _, _, _): __param; });
            hei2 = var71.hei;
            var74 = var71.hei * 24;
            seed3 = rng3.seed;
            var81 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var81;
            height = Std.int(48.0 + ((Std.int(var81) & 1073741823) : Int) % 10007 / 10007.0 * (var74 * 0.5 - 48.0));
            (switch (rect) { case __ClosureCtx_18525.Ctx(_, _, _, __param): __param; }).addSuspendedBottle(px, py, height, perlin);
        }
    }

    public static function __anon_32908(arg0: __ClosureCtx_18527, px: String): Int {
        var levelSlib: SpriteLib = (switch (arg0) { case __ClosureCtx_18527.Ctx(__param, _, _): __param; }).level.slib;
        var rngRandom: ((Int) -> Int) = (switch (arg0) { case __ClosureCtx_18527.Ctx(__param, _, _): __param; }).rng.random;
        var t: h2d.Tile = levelSlib.getTileRandom(px, 0.5, cast 0, rngRandom, null);
        (switch (arg0) { case __ClosureCtx_18527.Ctx(__param, _, _): __param; }).addPixelTile((switch (arg0) { case __ClosureCtx_18527.Ctx(__param, _, _): __param; }).groupBackWallProps, t, (switch (arg0) { case __ClosureCtx_18527.Ctx(_, __param, _): __param; }), (switch (arg0) { case __ClosureCtx_18527.Ctx(_, _, __param): __param; })[0], 262144, null, null, null, null, null);
        var var39: Array<Int> = (switch (arg0) { case __ClosureCtx_18527.Ctx(_, _, __param): __param; });
        var39[0] = var39[0] + t.height;
        return var39[0];
    }

    public static function __anon_32910(f: __ClosureCtx_18515): Void {
        (switch (f) { case __ClosureCtx_18515.Ctx(__param, _, _, _, _, _, _): __param; })((switch (f) { case __ClosureCtx_18515.Ctx(_, __param, _, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, __param, _, _, _, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, _, __param, _, _, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, _, _, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, _, _, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_18515.Ctx(_, _, _, _, _, _, __param): __param; }));
    }

    public static function __anon_32912(f: __ClosureCtx_9109): Void {
        (switch (f) { case __ClosureCtx_9109.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_9109.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_9109.Ctx(_, _, __param): __param; }), 255);
    }

    public static function __anon_32913(xmin: __ClosureCtx_18536, xmax: String, ymin: Int, ymax: Float, this_: Int = -1): h2d.Bitmap {
        var archHeight: Int = ((switch (xmin) { case __ClosureCtx_18536.Ctx(_, _, _, __param, _): __param; }) - (switch (xmin) { case __ClosureCtx_18536.Ctx(_, _, __param, _, _): __param; })) * 24;
        var delta: Int = Std.int(((512 - archHeight) : Int) / 2);
        var filename: String = xmax + ymin + "_" + delta;
        if (this_ >= 0) {
            filename = filename + "_" + this_;
        }
        var tile: h2d.Tile = hxd.Res.load(filename + ".png").toImage().toTile();
        return (switch (xmin) { case __ClosureCtx_18536.Ctx(_, _, _, _, __param): __param; }).addBgScroller((switch (xmin) { case __ClosureCtx_18536.Ctx(__param, _, _, _, _): __param; }), (switch (xmin) { case __ClosureCtx_18536.Ctx(_, __param, _, _, _): __param; }), (switch (xmin) { case __ClosureCtx_18536.Ctx(_, _, __param, _, _): __param; }), (switch (xmin) { case __ClosureCtx_18536.Ctx(_, _, _, __param, _): __param; }), tile, ymax, 1.0, true, null, null);
    }
}
