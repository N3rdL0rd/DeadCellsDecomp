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
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import light.PointLight;
import shader.GlowKey;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.SpriteLib;

class Castle extends BiomeDisp {
    public var biome: String;
    public var glowShader: GlowKey;
    public var bgGlowShader: GlowKey;
    public var sprGc: Array<h2d.Object>;
    public var lightFxs: Array<HSpriteBE>;
    public var torchLights: Array<PointLight>;
    public var godRays: Array<{ var mask: h2d.Mask; var rays: Array<DynElem>; var room: Room; }>;
    public var sbAlcovesTorches: HSpriteBatch;
    public var alcoveGlows: Array<HSprite>;
    public var groundWallDecks: Array<SizedTileDeck>;
    public var groundWallDecksL: Array<SizedTileDeck>;
    public var groundWallDecksR: Array<SizedTileDeck>;
    public var landmarksActivated: Bool;
    public var torchBack: h2d.Tile;
    public var shovelPaintPlaced: Bool;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        this.shovelPaintPlaced = false;
        this.landmarksActivated = true;
        this.godRays = ([] : Array<{ var mask: h2d.Mask; var rays: Array<DynElem>; var room: Room; }>);
        super(p, m, null);
        this.biome = biome;
        var groups: haxe.ds.StringMap<LibGroup> = this.level.slib.groups;
        var rx: Float = 0.0;
        var ry: Float = 1.0;
        this.floorJunkDeck.clear();
        this.wallJunkDeck.clear();
        var wallJunkNameOnce: String = this.getWallJunkNames() + "Once/";
        var wallJunkNameCommon: String = this.getWallJunkNames() + "/";
        var k: { function hasNext(): Bool; function next(): String; } = groups.keys();
        var tile: h2d.Tile;
        while (k.hasNext()) {
            var k2: String;
            k2 = k.next();
            var frames: Array<FrameData> = (groups.get(k2) : LibGroup).frames;
            if ((k2.indexOf(this.getFloorJunkNames(), null)) == 0 && k2.indexOf("_noblood", null) < 0) {
                for (i in 0...frames.length) {
                    if (frames[i] != null) {
                        tile = null;
                        var flag: Bool;
                        if (!(Main.ME != null && Main.ME.options.noBlood == false)) {
                            var levelSlib: SpriteLib;
                            levelSlib = this.level.slib;
                            var str: String;
                            str = k2 + "_noblood";
                            if (str == null || i < 0 || !levelSlib.groups.exists(str)) {
                                flag = false;
                            } else {
                                var group: LibGroup;
                                group = levelSlib.groups.get(str);
                                flag = group.frames.length > i ? group.frames[i] != null : false;
                            }
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            tile = this.level.slib.getTile(k2 + "_noblood", i, rx, ry, null);
                        } else {
                            tile = this.level.slib.getTile(k2, i, rx, ry, null);
                        }
                        this.floorJunkDeck.push({ tile: tile, name: k2, once: false, id: i });
                    }
                }
            } else {
                if (k2.indexOf(wallJunkNameOnce, null) == 0) {
                    for (i in 0...frames.length) {
                        if (frames[i] != null) {
                            tile = null;
                            var flag2: Bool;
                            if (!(Main.ME != null && Main.ME.options.noBlood == false)) {
                                var levelSlib2: SpriteLib;
                                levelSlib2 = this.level.slib;
                                var str2: String;
                                str2 = k2 + "_noblood";
                                if (str2 == null || i < 0 || !levelSlib2.groups.exists(str2)) {
                                    flag2 = false;
                                } else {
                                    var group: LibGroup;
                                    group = levelSlib2.groups.get(str2);
                                    flag2 = group.frames.length > i ? group.frames[i] != null : false;
                                }
                            } else {
                                flag2 = false;
                            }
                            if (flag2) {
                                tile = this.level.slib.getTile(k2 + "_noblood", i, 0.5, 0.0, null);
                            } else {
                                tile = this.level.slib.getTile(k2, i, 0.5, 0.0, null);
                            }
                            this.wallJunkDeck.push({ tile: tile, name: k2, once: true, id: i });
                        }
                    }
                } else {
                    if (k2.indexOf(wallJunkNameCommon, null) == 0) {
                        for (i in 0...frames.length) {
                            if (frames[i] != null) {
                                tile = null;
                                var flag3: Bool;
                                if (!(Main.ME != null && Main.ME.options.noBlood == false)) {
                                    var levelSlib3: SpriteLib;
                                    levelSlib3 = this.level.slib;
                                    var str3: String;
                                    str3 = k2 + "_noblood";
                                    if (str3 == null || i < 0 || !levelSlib3.groups.exists(str3)) {
                                        flag3 = false;
                                    } else {
                                        var group: LibGroup;
                                        group = levelSlib3.groups.get(str3);
                                        flag3 = group.frames.length > i ? group.frames[i] != null : false;
                                    }
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    tile = this.level.slib.getTile(k2 + "_noblood", i, 0.5, 0.0, null);
                                } else {
                                    tile = this.level.slib.getTile(k2, i, 0.5, 0.0, null);
                                }
                                this.wallJunkDeck.push({ tile: tile, name: k2, once: false, id: i });
                            }
                        }
                    }
                }
            }
        }
        this.wallJunkDeck.shuffle();
        this.floorJunkDeck.shuffle();
        var glowAnimationMask: h3d.mat.Texture = hxd.Res.rgbCloud.toTexture();
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([{ inner: 15554833, outer: 16756224, animationTextureMask: glowAnimationMask }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.glowShader = new GlowKey(colorsData);
        colorsData = ([{ inner: 15554833, outer: 16756224, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        this.bgGlowShader = new GlowKey(colorsData);
        this.groupBackWalls.addShader(this.glowShader);
        this.groupBackWallProps.addShader(this.glowShader);
        this.groupBackProps.addShader(this.glowShader);
        colorsData = ([{ inner: 16740864, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) }] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        var ladderGlowShader: GlowKey = new GlowKey(colorsData);
        this.groupGameplayProps.addShader(ladderGlowShader);
        this.sprGc = ([] : Array<h2d.Object>);
        this.lightFxs = ([] : Array<HSpriteBE>);
        this.torchLights = ([] : Array<PointLight>);
        this.alcoveGlows = ([] : Array<HSprite>);
        this.groundWallDecks = SizedTileDecks.fromGroup(this.level.slib, "groundWall", 0.0, 1.0, null);
        this.groundWallDecksL = SizedTileDecks.fromGroup(this.level.slib, "groundWallLeft", 0.0, 1.0, null);
        this.groundWallDecksR = SizedTileDecks.fromGroup(this.level.slib, "groundWallRight", 0.0, 1.0, null);
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null) {
            if (fxLevelCandle.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbAlcovesTorches = new HSpriteBatch(fxLevelCandle.pages[0], null);
            this.sbAlcovesTorches.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.sbAlcovesTorches, Const.DP_ROOM_WALLS);
        }
        this.fxTorch = "fxTorchBlue";
        this.torchBack = this.level.slib.getTile("torchBack", 0, 0.5, 0.33, null);
    }

    public override function getStampWallThreshold(): Float {
        return 1.0;
    }

    public function getFloorJunkNames(): String {
        return "floorJunk";
    }

    public function getWallJunkNames(): String {
        return "wallJunk";
    }

    public override function getHighlightColor(): String {
        return "CastleHighlight";
    }

    public override function getOverWaterLight(): String {
        return "CastleWaterLight";
    }

    @:analyzer(ignore) public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "Alcove") {
                var posX: Int = (r.x + m.cx) * 24;
                var posY: Int = (r.y + m.cy) * 24;
                super.addTile(this.groupBackWallProps, "alcoveEntrance", Std.int(posX / 24), Std.int(posY / 24), 0.0, 0.0, 0.0, 0.0, 262144, null, null, null, null, null);
                if (fxLevelCandle != null) {
                    var sbAlcovesTorches: HSpriteBatch = this.sbAlcovesTorches;
                    var isDisposed: Bool = sbAlcovesTorches.tile.isDisposed();
                    if (isDisposed && fxLevelCandle.pages.length == 1) {
                        sbAlcovesTorches.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                    }
                    var fx: HSpriteBE = new HSpriteBE(sbAlcovesTorches, fxLevelCandle, "fxCandleAlcoveEntrance", 0);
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
                    fx._animManager.play("fxCandleAlcoveEntrance", 99999, null);
                    var fxPivot2: SpritePivot = fx.pivot;
                    fxPivot2.centerFactorX = 0.0;
                    fxPivot2.centerFactorY = 0.0;
                    fxPivot2.usingFactor = true;
                    fxPivot2.isUndefined = false;
                    fx.updateTile();
                    fx.x = posX;
                    fx.y = posY;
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
                        animManager.stack[animManager.stack.length - 1].speed = 0.25;
                    }
                    super.addDecoLight((posX : Float) + m.width * 0.5 * 24.0, posY + (m.height - 1) * 24, "CastleAlcoveLight");
                }
                var centerFactorX: Null<Float> = 0.0;
                var centerFactorY: Null<Float> = cast 0;
                var rpSmooth2: Null<Bool> = null;
                var rpParent2: h2d.Object = null;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                var glow: HSprite = new HSprite(this.level.slib, "alcoveEntranceGlow", 0, null);
                if (rpParent2 != null) {
                    rpParent2.addChild(glow);
                }
                var glowPivot: SpritePivot = glow.pivot;
                glowPivot.centerFactorX = cast(centerFactorX, Float);
                glowPivot.centerFactorY = cast(centerFactorY, Float);
                glowPivot.usingFactor = true;
                glowPivot.isUndefined = false;
                if (rpSmooth2 != null) {
                    glow.smooth = rpSmooth2;
                }
                glow.x = posX;
                glow.y = posY;
                glow.blendMode = h2d.BlendMode.Add;
                glow.alpha = Math.random() > 0.5 ? 0.9 : 1.0;
                this.level.scroller.addChildAt(glow, Const.DP_ROOM_WALLS);
                this.alcoveGlows.push(glow);
            } else {
                if (m.customId == "Column") {
                    this.addColumn((r.x + m.cx) * 24, (r.y + m.cy + m.height) * 24, m.height * 24, 0.0);
                }
            }
        }
        for (cx in r.x...(r.x + r.wid)) {
            for (cy in r.y...(r.y + r.hei)) {
                var lmap2: LevelMap = this.lmap;
                var df: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                if (df & 512 != 0 && df & 2097152 == 0) {
                    var px: Float = 0.0;
                    var py: Float = 0.0;
                    var cancel: Bool = false;
                    if (df & 49152 != 0) {
                        var lmap3: LevelMap = this.lmap;
                        var rpDx3 = cx - 1;
                        var hasLeftSpace: Bool;
                        if ((rpDx3 >= 0 && rpDx3 < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[rpDx3 + cy * lmap3.wid] : 0) & 512 != 0) {
                            var lmap4: LevelMap = this.lmap;
                        var rpDx4 = cx - 1;
                            var decoGrid3: Int = (rpDx4 >= 0 && rpDx4 < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[rpDx4 + cy * lmap4.wid] : 0);
                            hasLeftSpace = decoGrid3 & 131072 == 0;
                        } else {
                            hasLeftSpace = false;
                        }
                        var lmap6: LevelMap = this.lmap;
                        var rpDx6 = cx + 1;
                        rpDx6 = (rpDx6 >= 0 && rpDx6 < lmap6.wid && cy >= 0 && cy < lmap6.hei ? lmap6.decoGrid[rpDx6 + cy * lmap6.wid] : 0);
                        var hasRightSpace: Bool;
                        if (rpDx6 & 512 != 0) {
                            var lmap5: LevelMap = this.lmap;
                            var rightCx: Int = cx + 1;
                            var decoGrid4: Int = (rightCx >= 0 && rightCx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[rightCx + cy * lmap5.wid] : 0);
                            hasRightSpace = decoGrid4 & 131072 == 0;
                        } else {
                            hasRightSpace = false;
                        }
                        if (!hasLeftSpace && !hasRightSpace) {
                            cancel = true;
                        }
                        var n2: Int;
                        if (hasLeftSpace && hasRightSpace) {
                            var rng2: Rand = this.rng;
                            var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
                            rng2.seed = seed;
                            n2 = ((Std.int(seed) & 1073741823) : Int) % 2 * 2 - 1;
                        } else {
                            n2 = (hasLeftSpace ? -1 : 1);
                        }
                        var px2: Float = cx + n2 + 0.5;
                        px2 *= 24.0;
                        px = px2;
                        py = (cy + 1) * 24;
                    } else {
                        var lmap7: LevelMap = this.lmap;
                        var decoGrid5: Int = (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei ? lmap7.decoGrid[cx + cy * lmap7.wid] : 0);
                        var n3: Int = decoGrid5 & 131072;
                        var flag: Bool;
                        if (n3 == 0) {
                            var lmap8: LevelMap = this.lmap;
                            var decoGrid6: Int = (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei ? lmap8.decoGrid[cx + cy * lmap8.wid] : 0);
                            flag = decoGrid6 & 2 == 0;
                        } else {
                            flag = false;
                        }
                        var flag2: Bool;
                        if (flag) {
                            var lmap9: LevelMap = this.lmap;
                            var decoGrid7: Int = (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei ? lmap9.decoGrid[cx + cy * lmap9.wid] : 0);
                            flag2 = decoGrid7 & 262144 == 0;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var lmap10: LevelMap = this.lmap;
                            var decoGrid8: Int = (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.decoGrid[cx + cy * lmap10.wid] : 0);
                            flag3 = decoGrid8 & 32768 == 0;
                        } else {
                            flag3 = false;
                        }
                        var flag4: Bool;
                        if (flag3) {
                            var lmap11: LevelMap = this.lmap;
                            var decoGrid9: Int = (cx >= 0 && cx < lmap11.wid && cy >= 0 && cy < lmap11.hei ? lmap11.decoGrid[cx + cy * lmap11.wid] : 0);
                            flag4 = decoGrid9 & 524288 == 0;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var lmap12: LevelMap = this.lmap;
                            var decoGrid10: Int = (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei ? lmap12.decoGrid[cx + cy * lmap12.wid] : 0);
                            flag5 = decoGrid10 & 16384 == 0;
                        } else {
                            flag5 = false;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var rng3: Rand = this.rng;
                            var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = seed2;
                            flag6 = ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 < 0.25;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            px = (cx + 0.5) * 24.0;
                            py = (cy + 1) * 24;
                        } else {
                            cancel = true;
                        }
                    }
                    if (!cancel) {
                        var mdist: Int = 96;
                        mdist *= mdist;
                        var skip: Bool = false;
                        for (p in this.lightPoints) {
                            var pCx: Float = p.cx;
                            var pCy: Float = p.cy;
                            if ((pCx - px) * (pCx - px) + (pCy - py) * (pCy - py) < mdist) {
                                skip = true;
                                break;
                            }
                        }
                        if (skip) {
                            continue;
                        }
                        var lp: tool.CPoint = new tool.CPoint(Std.int(px), Std.int(py));
                        super.addCandle(lp.cx, lp.cy);
                        this.lightPoints.push(lp);
                        var lmap13: LevelMap = this.lmap;
                        var cellIdx = cx + cy * lmap13.wid;
                        var decoGrid: Array<Int> = lmap13.decoGrid;
                        decoGrid[cellIdx] = decoGrid[cellIdx] | 524288;
                    }
                }
            }
        }
        var specificJunkName: String = this.getSpecificJunkName();
        var specificJunkGlowName: String = this.getSpecificJunkGlowName();
        if (specificJunkName != null && specificJunkName != "") {
            for (cx in r.x...(r.x + r.wid)) {
                for (cy in r.y...(r.y + r.hei)) {
                    var levelSlib: SpriteLib = this.level.slib;
                    var rngRandom: ((Int) -> Int) = this.rng.random;
                    var rpFrame = 0;
                    if (specificJunkName == null || rpFrame < 0 || !levelSlib.groups.exists(specificJunkName) || (levelSlib.groups.get(specificJunkName) : LibGroup).frames.length <= rpFrame) {
                        throw "Unknown group " + specificJunkName;
                    }
                    var currentGroup: LibGroup = (specificJunkName == null ? levelSlib.currentGroup : levelSlib.groups.get(specificJunkName));
                    var frame: Int = (rngRandom == null ? Std.random : rngRandom)(currentGroup.frames.length);
                    var t: h2d.Tile = this.level.slib.getTile(specificJunkName, frame, cast 0, cast 1, null);
                    var cWidth: Int = Math.ceil(t.width / 24.0);
                    if ((this.lmap.hasZoneDecoFlag(DecoFlag.OnGround, cx, cy, cWidth, 1, true) || this.lmap.hasZoneDecoFlag(DecoFlag.OnOneWay, cx, cy, cWidth, 1, true)) && !this.lmap.hasZoneDecoFlag(DecoFlag.Water, cx, cy, cWidth, 1) && Math.random() < 0.2) {
                        var px = (cx + 0.5) * 24.0;
                        var py: Int = (cy + 1) * 24;
                        t = super.addPixelTile(this.groupBackWallProps2, t, px, py, 524288, 966722, null, null, null, null);
                        if (t != null && specificJunkGlowName != null && specificJunkGlowName != "") {
                            var frame2: Null<Int> = frame;
                            var centerFactorX2: Null<Float> = cast 0;
                            var centerFactorY2: Null<Float> = cast 1;
                            var rpSmooth: Null<Bool> = null;
                            var rpParent: h2d.Object = null;
                            if (centerFactorY2 == null) {
                                centerFactorY2 = 0.0;
                            }
                            if (centerFactorX2 == null) {
                                centerFactorX2 = 0.0;
                            }
                            if (frame2 == null) {
                                frame2 = 0;
                            }
                            var glow1: HSprite = new HSprite(this.level.slib, specificJunkGlowName, frame2, null);
                            if (rpParent != null) {
                                rpParent.addChild(glow1);
                            }
                            var glow1Pivot: SpritePivot = glow1.pivot;
                            glow1Pivot.centerFactorX = cast(centerFactorX2, Float);
                            glow1Pivot.centerFactorY = cast(centerFactorY2, Float);
                            glow1Pivot.usingFactor = true;
                            glow1Pivot.isUndefined = false;
                            if (rpSmooth != null) {
                                glow1.smooth = rpSmooth;
                            }
                            glow1.x = px;
                            glow1.y = py;
                            glow1.blendMode = h2d.BlendMode.Add;
                            this.level.scroller.addChildAt(glow1, Const.DP_ROOM_WALLS_FX);
                        }
                    }
                }
            }
        }
    }

    public function getSpecificJunkName(): String {
        return null;
    }

    public function getSpecificJunkGlowName(): String {
        return null;
    }

    public override function render(): Void {
        var sbAlcovesTorches: HSpriteBatch;
        var tile: h2d.Tile;
        var fx: HSpriteBE;
        var fxPivot: SpritePivot;
        var animManager: AnimManager;
        var fxPivot2: SpritePivot;
        var animManager2: AnimManager;
        super.render();
        this.renderBackground();
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null && this.lmap.infos.group != 1) {
            for (e in (cast this.level.entitiesByClass.get(20446) : Array<en.inter.exit.BgDoor>)) {
                sbAlcovesTorches = this.sbAlcovesTorches;
                tile = sbAlcovesTorches.tile;
                if (sbAlcovesTorches.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                    sbAlcovesTorches.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                }
                fx = new HSpriteBE(sbAlcovesTorches, fxLevelCandle, "fxExitDoor", 0);
                fxPivot = fx.pivot;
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
                animManager = fx._animManager;
                fx._animManager.play("fxExitDoor", 99999, null);
                fxPivot2 = fx.pivot;
                fxPivot2.centerFactorX = 0.5;
                fxPivot2.centerFactorY = 1.0;
                fxPivot2.usingFactor = true;
                fxPivot2.isUndefined = false;
                fx.updateTile();
                fx.x = (e.cx + e.xr) * 24.0;
                fx.y = (e.cy + e.yr) * 24.0;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                animManager2 = fx._animManager;
                if (!animManager2.destroyed && animManager2.stack.length > 0) {
                    animManager2.stack[animManager2.stack.length - 1].speed = 0.25;
                }
                super.addDecoLight((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - 24.0, "CastleDoorLight");
                if (e.destColor == null) {
                    (cast e.spr.addShader(this.glowShader) : GlowKey);
                }
            }
        }
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var ncolSelector: Selector = new Selector(0, 320, Compare.Equal, 64, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        for (r in rects) {
            if (r.wid >= 6 && r.hei >= 3) {
                var validLeft: Bool;
                validLeft = true;
                var validRight: Bool;
                validRight = true;
                var n: Int;
                n = r.y + r.hei;
                for (cy in r.y...n) {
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
                    var n3: Int;
                    n3 = r.x + r.wid;
                    var decoGrid2: Int = (n3 >= 0 && n3 < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[n3 + cy * lmap2.wid] : 0);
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
                    var n4: Int;
                    n4 = r.x + i;
                    var aboveRY: Int;
                    aboveRY = r.y - 1;
                    var decoGrid3: Int = (n4 >= 0 && n4 < lmap6.wid && aboveRY >= 0 && aboveRY < lmap6.hei ? lmap6.decoGrid[n4 + aboveRY * lmap6.wid] : 0);
                    if (decoGrid3 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var n6: Int;
                    n6 = r.x + i;
                    var n7: Int;
                    n7 = r.y + r.hei;
                    var decoGrid4: Int = (n6 >= 0 && n6 < lmap7.wid && n7 >= 0 && n7 < lmap7.hei ? lmap7.decoGrid[n6 + n7 * lmap7.wid] : 0);
                    if (decoGrid4 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var n8: Int;
                    n8 = r.x + r.wid - i - 1;
                    var aboveRY2: Int;
                    aboveRY2 = r.y - 1;
                    var decoGrid5: Int = (n8 >= 0 && n8 < lmap3.wid && aboveRY2 >= 0 && aboveRY2 < lmap3.hei ? lmap3.decoGrid[n8 + aboveRY2 * lmap3.wid] : 0);
                    if (decoGrid5 & 128 != 0) {
                        validRight = false;
                    }
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var n10: Int;
                    n10 = r.x + r.wid - i - 1;
                    var n11: Int;
                    n11 = r.y + r.hei;
                    var decoGrid6: Int = (n10 >= 0 && n10 < lmap4.wid && n11 >= 0 && n11 < lmap4.hei ? lmap4.decoGrid[n10 + n11 * lmap4.wid] : 0);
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

    public function addColumn(px: Int, py: Int, height: Int, pivotX: Float = 0.5): Void {
        if (height < 3) {
        }
        var t: h2d.Tile = this.level.slib.getTile("columnTileBase", 0, pivotX, 1.0, null);
        var addedTile: h2d.Tile = super.addPixelTile(this.groupBackWallProps, t, px, py, 262144, 262146, null, null, null, null);
        if (addedTile == null) {
            return;
        }
        var rng2: Rand = this.rng;
        var seed: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = seed;
        var multiplier: Int = ((Std.int(seed) & 1073741823) : Int) % 2 * 2 - 1;
        var cx: Int = Std.int(px / 24);
        var cy: Int = Std.int(py / 24) - 3;
        if (this.canAddTorch(Std.int(cx + (0.5 - pivotX) - multiplier * 1.5 + 0.5), cy)) {
            super.addTorch(px + (0.5 - pivotX - multiplier * 1.5 + 0.5) * 24.0, cy * 24, this.torchBack);
        } else {
            if (this.canAddTorch(Std.int(cx + (0.5 - pivotX) + multiplier * 1.5 + 0.5), cy)) {
                super.addTorch(px + (0.5 - pivotX + multiplier * 1.5 + 0.5) * 24.0, cy * 24, this.torchBack);
            }
        }
        height -= t.height;
        py -= t.height;
        var currentSize: Int = 3;
        while (height > 0) {
            while (height >= currentSize) {
                var frame: Int = 0;
                if (currentSize == 3) {
                    var rng3: Rand = this.rng;
                    var seed2: Float = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = seed2;
                    frame = ((((Std.int(seed2) & 1073741823) : Int) % 10007) / 10007.0 > 0.06 ? 0 : 1);
                }
                t = this.level.slib.getTile("columnTile" + currentSize, frame, pivotX, 1.0, null);
                super.addPixelTile(this.groupBackWallProps, t, px, py, 262144, 2, null, null, null, null);
                height -= t.height;
                py -= t.height;
            }
            currentSize--;
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        var n: Int;
        if (!this.shovelPaintPlaced && z.flags & 8 != 0 && z.flags & 3063890 == 0 && !this.level.game.user.itemMeta.hasRevealedItem("ShovelKnight") && !this.level.game.hero.hasBlueprint("ShovelKnight")) {
            var basePosX: Int = z.xmax - 2;
            var basePosY: Int = z.ymax - 2;
            (new en.ShovelPaint(this.level, basePosX, basePosY)).init();
            this.shovelPaintPlaced = true;
            n = basePosX + 2;
            for (tx in basePosX - 1...n) {
                var belowBasePosY: Int;
                belowBasePosY = basePosY + 1;
                for (ty in basePosY - 2...belowBasePosY) {
                    var lmap: LevelMap;
                    lmap = this.lmap;
                    var wid: Int;
                    wid = lmap.wid;
                    var cellIdx: Int;
                    cellIdx = tx + ty * lmap.wid;
                    var decoGrid: Array<Int>;
                    decoGrid = lmap.decoGrid;
                    var varrmw: Int;
                    varrmw = decoGrid[cellIdx];
                    decoGrid[cellIdx] = varrmw | 262144;
                }
            }
        }
        if (z.hasGround) {
            if (z.flags & 16 == 0) {
                var maxWidth: Int;
                maxWidth = 0;
                if (z.ymax - z.ymin >= 7 && z.xmax - z.xmin > 9) {
                    this.addAlcoves(z, 7, "Big", 1);
                } else {
                    if (z.ymax - z.ymin >= 5 && z.xmax - z.xmin >= 5) {
                        this.addAlcoves(z, 5, "", 500);
                    } else {
                        if (z.ymax - z.ymin >= 3 && z.xmax - z.xmin >= 8) {
                            this.addStatues(z);
                        }
                    }
                }
            }
            for (cx in z.xmin...z.xmax) {
                var tile: h2d.Tile;
                tile = null;
                var rng2: Rand;
                rng2 = this.rng;
                var seed2: Float;
                seed2 = rng2.seed;
                var seed: Float;
                seed = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = seed;
                n = Std.int(seed);
                n = n & 1073741823;
                n = n % 10007;
                var r: Float;
                r = n / 10007.0;
                var bSmallDoor: Bool;
                bSmallDoor = r < 0.15;
                if (bSmallDoor) {
                    tile = this.level.slib.getTile("smallDoor", 0, cast 0, cast 1, null);
                } else {
                    if (r >= 0.3) {
                        tile = this.level.slib.getTile("statue", 0, cast 0, 1.0, null);
                    }
                }
                if (tile == null) {
                    continue;
                }
                var rng3: Rand;
                rng3 = this.rng;
                var seed3: Float;
                seed3 = rng3.seed;
                var seed4: Float;
                seed4 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = seed4;
                r = ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0;
                var prevYmax: Float;
                prevYmax = z.ymax - 1;
                var tileHeight: Int;
                tileHeight = tile.height;
                var top: Int;
                top = Std.int(prevYmax - tile.height / 24.0);
                var tileWidth: Int;
                tileWidth = tile.width;
                var tWidth: Int;
                tWidth = Math.ceil(tile.width / 24.0);
                var tileHeight2: Int;
                tileHeight2 = tile.height;
                var tHeight: Int;
                tHeight = Math.ceil(tile.height / 24.0);
                if (bSmallDoor && this.lmap.hasZoneDecoFlag(DecoFlag.OnOneWay, cx, z.ymax - 1, tWidth, 1)) {
                    continue;
                }
                if (this.lmap.hasZoneDecoFlag(DecoFlag.OnGround, cx, z.ymax - 1, tWidth, 1, true) && !this.lmap.hasZoneAnyDecoFlag(2539586, cx, top, tWidth, tHeight)) {
                    var px: Int;
                    px = cx * 24;
                    var py: Int;
                    py = z.ymax * 24;
                    super.addPixelTile(this.groupBackWallProps, tile, px, py, 262144, null, null, null, null, null);
                }
            }
        }
    }

    public function addStatues(z: DecoZone): Void {
        var tile: h2d.Tile = this.level.slib.getTile("statue", 0, cast 0, 1.0, null);
        var margin: Int = 0;
        var floorY: Int = z.ymax * 24;
        var statueX: Int = z.xmin * 24;
        while (statueX + tile.width < z.xmax * 24) {
            var cellX: Int;
            cellX = Std.int(statueX / 24);
            var zYmin: Int;
            zYmin = z.ymin;
            var width: Int;
            width = Std.int(tile.width / 24.0);
            var value: Float;
            value = tile.height / 24.0;
            if (!this.lmap.hasZoneDecoFlag(DecoFlag.WallUsed, cellX, zYmin, width, Std.int(value))) {
                var statueX2: Float = statueX;
                super.addPixelTile(this.groupBackWallProps, tile, statueX2, floorY, 262144, null, null, null, null, null);
                statueX += Std.int(tile.width + margin);
            } else {
                statueX += 24;
            }
        }
    }

    public override function canStampOn(df: Int): Bool {
        return df & 8 != 0 && df & 8388608 == 0 && df & 2 == 0;
    }

    public function canAddTorch(cx: Int, cy: Int): Bool {
        var lmap2: LevelMap = this.lmap;
        var decoGrid: Int = (cx >= 0 && cx < lmap2.wid && cy + 2 >= 0 && cy + 2 < lmap2.hei ? lmap2.decoGrid[cx + (cy + 2) * lmap2.wid] : 0);
        var flag: Bool;
        if (decoGrid & 512 == 0) {
            var lmap3: LevelMap = this.lmap;
            var decoGrid2: Int = (cx >= 0 && cx < lmap3.wid && cy + 2 >= 0 && cy + 2 < lmap3.hei ? lmap3.decoGrid[cx + (cy + 2) * lmap3.wid] : 0);
            flag = decoGrid2 & 2048 == 0;
        } else {
            flag = false;
        }
        if (flag) {
            return false;
        }
        var lmap7: LevelMap = this.lmap;
        var decoGrid3: Int = (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei ? lmap7.decoGrid[cx + cy * lmap7.wid] : 0);
        if (decoGrid3 & 262144 != 0) {
            return false;
        }
        var lmap4: LevelMap = this.lmap;
        var decoGrid4: Int = (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei ? lmap4.decoGrid[cx + cy * lmap4.wid] : 0);
        if (decoGrid4 & 16384 != 0) {
            return false;
        }
        var lmap5: LevelMap = this.lmap;
        var decoGrid5: Int = (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0);
        if (decoGrid5 & 2 != 0) {
            return false;
        }
        var lmap6: LevelMap = this.lmap;
        var decoGrid6: Int = (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei ? lmap6.decoGrid[cx + cy * lmap6.wid] : 0);
        if (decoGrid6 & 4194304 != 0) {
            return false;
        }
        var lmap8: LevelMap = this.lmap;
        var decoGrid7: Int = (cx >= 0 && cx < lmap8.wid && cy - 1 >= 0 && cy - 1 < lmap8.hei ? lmap8.decoGrid[cx + (cy - 1) * lmap8.wid] : 0);
        if (decoGrid7 & 262144 != 0) {
            return false;
        }
        var lmap9: LevelMap = this.lmap;
        var decoGrid8: Int = (cx >= 0 && cx < lmap9.wid && cy - 1 >= 0 && cy - 1 < lmap9.hei ? lmap9.decoGrid[cx + (cy - 1) * lmap9.wid] : 0);
        if (decoGrid8 & 16384 != 0) {
            return false;
        }
        var lmap10: LevelMap = this.lmap;
        var decoGrid9: Int = (cx >= 0 && cx < lmap10.wid && cy - 1 >= 0 && cy - 1 < lmap10.hei ? lmap10.decoGrid[cx + (cy - 1) * lmap10.wid] : 0);
        if (decoGrid9 & 2 != 0) {
            return false;
        }
        var lmap11: LevelMap = this.lmap;
        var decoGrid10: Int = (cx >= 0 && cx < lmap11.wid && cy - 1 >= 0 && cy - 1 < lmap11.hei ? lmap11.decoGrid[cx + (cy - 1) * lmap11.wid] : 0);
        if (decoGrid10 & 4194304 != 0) {
            return false;
        }
        var lmap12: LevelMap = this.lmap;
        var decoGrid11: Int = (cx >= 0 && cx < lmap12.wid && cy - 2 >= 0 && cy - 2 < lmap12.hei ? lmap12.decoGrid[cx + (cy - 2) * lmap12.wid] : 0);
        if (decoGrid11 & 262144 != 0) {
            return false;
        }
        var lmap13: LevelMap = this.lmap;
        var decoGrid12: Int = (cx >= 0 && cx < lmap13.wid && cy - 2 >= 0 && cy - 2 < lmap13.hei ? lmap13.decoGrid[cx + (cy - 2) * lmap13.wid] : 0);
        if (decoGrid12 & 16384 != 0) {
            return false;
        }
        var lmap14: LevelMap = this.lmap;
        var decoGrid13: Int = (cx >= 0 && cx < lmap14.wid && cy - 2 >= 0 && cy - 2 < lmap14.hei ? lmap14.decoGrid[cx + (cy - 2) * lmap14.wid] : 0);
        if (decoGrid13 & 2 != 0) {
            return false;
        }
        return true;
    }

    public function addAlcoves(zone: DecoZone, _size: Int, _postFix: String, _maxCount: Int): Void {
        if (zone.xmax - zone.xmin < 6) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove" + _postFix, 0.0, 1.0, this.rng.random, null);
        var floorY: Int = zone.ymax * 24;
        var lightY: Int = floorY - 72;
        var posX: Int = zone.xmin;
        var tWidth: Int = Std.int(tile.width / 24.0);
        var tHeight: Int = Std.int(tile.height / 24.0);
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        while (zone.xmax >= posX + tWidth) {
            var levelSlib: SpriteLib = this.level.slib;
            var str: String = "alcove" + _postFix;
            var rngRandom: ((Int) -> Int) = this.rng.random;
            var zero: Int = 0;
            if (str == null || zero < 0 || !levelSlib.groups.exists(str) || (levelSlib.groups.get(str) : LibGroup).frames.length <= zero) {
                throw "Unknown group " + str;
            }
            var currentGroup: LibGroup = (str == null ? levelSlib.currentGroup : levelSlib.groups.get(str));
            var frame: Int = (rngRandom == null ? Std.random : rngRandom)(currentGroup.frames.length);
            var px: Int = posX * 24;
            var tile: h2d.Tile = this.level.slib.getTile("alcove" + _postFix, frame, 0.0, 1.0, null);
            if (this.lmap.hasZoneDecoFlag(DecoFlag.WallUsed, posX, zone.ymin, tWidth, tHeight) || this.lmap.hasZoneDecoFlag(DecoFlag.OnOneWay, posX, zone.ymin, tWidth, tHeight)) {
                posX += tWidth;
                continue;
            }
                var groupBackWallProps: StaticGeometryGroup = this.groupBackWallProps;
                groupBackWallProps.add(posX * 24, floorY, tile);
                {
                var lmap: LevelMap = this.lmap;
                var wallUsed: DecoFlag = DecoFlag.WallUsed;
                var y0: Int = zone.ymin;
                for (iy in 0...tHeight) {
                    for (ix in 0...tWidth) {
                        var cell: Int = posX + ix + (y0 + iy) * lmap.wid;
                        var grid: Array<Int> = lmap.decoGrid;
                        var bit: Int = 1 << Type.enumIndex(wallUsed);
                        var merged: Int = grid[cell] | bit;
                        grid[cell] = merged;
                    }
                }
                }
                if (fxLevelCandle != null) {
                    var sbAlcovesTorches: HSpriteBatch;
                    sbAlcovesTorches = this.sbAlcovesTorches;
                    var group: String = "fxCandleAlcoveSmall" + _postFix + "_" + frame;
                    if (sbAlcovesTorches.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                        sbAlcovesTorches.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                    }
                    var fx: HSpriteBE;
                    fx = new HSpriteBE(sbAlcovesTorches, fxLevelCandle, group, 0);
                    var fxPivot: SpritePivot;
                    fxPivot = fx.pivot;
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
                    fx._animManager.play(group, 99999, null);
                    var fxPivot2: SpritePivot;
                    fxPivot2 = fx.pivot;
                    fxPivot2.centerFactorX = 0.0;
                    fxPivot2.centerFactorY = 1.0;
                    fxPivot2.usingFactor = true;
                    fxPivot2.isUndefined = false;
                    fx.updateTile();
                    fx.x = px;
                    fx.y = floorY;
                    if (fx._animManager == null) {
                        fx._animManager = new AnimManager(fx);
                        if (fx.batch != null) {
                            fx.batch.hasUpdate = true;
                        }
                        if (fx.onAnimManAlloc != null) {
                            fx.onAnimManAlloc(fx._animManager);
                        }
                    }
                    var animManager: AnimManager;
                    animManager = fx._animManager;
                    if (!animManager.destroyed && animManager.stack.length > 0) {
                        animManager.stack[animManager.stack.length - 1].speed = 0.25;
                    }
                    super.addDecoLight(px + tile.width * 0.5, floorY - 24, "CastleAlcoveLight");
                }
                var frame2: Null<Int> = frame;
                var centerFactorX: Null<Float> = 0.0;
                var centerFactorY: Null<Float> = cast 1;
                var rtSpriteSmooth: Null<Bool> = null;
                var rtSpriteParent: h2d.Object = null;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (frame2 == null) {
                    frame2 = 0;
                }
                var glow: HSprite = new HSprite(this.level.slib, "alcoveGlow" + _postFix, frame2);
                if (rtSpriteParent != null) {
                    rtSpriteParent.addChild(glow);
                }
                var glowPivot: SpritePivot = glow.pivot;
                glowPivot.centerFactorX = cast(centerFactorX, Float);
                glowPivot.centerFactorY = cast(centerFactorY, Float);
                glowPivot.usingFactor = true;
                glowPivot.isUndefined = false;
                if (rtSpriteSmooth != null) {
                    glow.smooth = rtSpriteSmooth;
                }
                glow.x = px;
                glow.y = floorY;
                glow.blendMode = h2d.BlendMode.Add;
                glow.alpha = (Math.random() > 0.5 ? 0.9 : 1.0);
                this.level.scroller.addChildAt(glow, Const.DP_ROOM_WALLS);
                this.alcoveGlows.push(glow);
                posX += tWidth;
                if (posX + 0.5 < zone.xmax) {
                    var lightX: Float;
                    lightX = (posX + 0.5) * 24.0;
                    super.addTorch(lightX, lightY, this.torchBack);
                    posX++;
                }
        }
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        for (y in 0...r.hei) {
            for (x in 0...r.wid) {
                var lmap: LevelMap = this.lmap;
                var cx: Int = r.x + x;
                var cy: Int = r.y + y;
                rGrid[x + y * r.wid] = (((cx >= 0 && cx < lmap.wid && cy >= 0 && cy < lmap.hei) ? lmap.decoGrid[cx + cy * lmap.wid] : 0) & 32) == 0;
            }
        }
        return rGrid;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var alcoveGlowsLength: Int = this.alcoveGlows.length;
        for (i in 0...alcoveGlowsLength) {
            if (Math.random() > 0.3) {
                var alpha: Float;
                alpha = (Math.random() > 0.5 ? 0.85 : 1.0);
                this.alcoveGlows[i].alpha = alpha;
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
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
        for (spr in this.sprGc) {
            if (spr != null && spr.parent != null) {
                spr.parent.removeChild(spr);
            }
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }

    public function renderBackground(): Void {
        var atlas: SpriteLib = this.level.slib;
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var e: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode)), p);
        e.y = -1.0;
        var pVwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        e.scaleX = ((pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid) / e.tile.width;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.scaleY = ((pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei) / e.tile.height;
        e.scaleY *= 0.4;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.3254901960784314;
        eColor.y = 0.06274509803921569;
        eColor.z = 0.4;
        eColor.w = 1.0;
        e.alpha = 0.55;
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds3: h2d.col.Bounds = p.bounds;
        p.x = 0.0;
        p.y = pBounds3.yMax - pBounds3.yMin;
        var t: h2d.Tile = atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode));
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e2: h2d.Bitmap = new h2d.Bitmap(t, p);
        var pVwid2: Float = p.vwid;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e2.scaleX = ((pBounds4.xMax - pBounds4.xMin - pVwid2) * p.scrollX + pVwid2) / e2.tile.width;
        var pVhei2: Float = p.vhei;
        var pBounds5: h2d.col.Bounds = p.bounds;
        e2.scaleY = ((pBounds5.yMax - pBounds5.yMin - pVhei2) * p.scrollY + pVhei2) / e2.tile.height;
        e2.scaleY *= 0.33;
        var e1Color: h3d.Vector = e2.color;
        e1Color.x = 0.9568627450980393;
        e1Color.y = 0.054901960784313725;
        e1Color.z = 0.30980392156862746;
        e1Color.w = 1.0;
        e2.alpha = 0.0;
    }
}
