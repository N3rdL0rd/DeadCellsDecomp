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
import libs.heaps.slib.AnimManager.SpriteLib;
class Castle extends BiomeDisp {
    public var biome: String;
    public var glowShader: GlowKey;
    public var bgGlowShader: GlowKey;
    public var sprGc: Array<h2d.Object<Dynamic>>;
    public var lightFxs: Array<HSpriteBE>;
    public var torchLights: Array<PointLight>;
    public var godRays: Array<{ var mask: h2d.Mask; var rays: Array<Dynamic>; var room: Room; }>;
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
        this.godRays = ([] : Array<{ var mask: h2d.Mask; var rays: Array<Dynamic>; var room: Room; }>);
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
            var k1: String;
            k1 = k.next();
            var frames: Array<FrameData> = cast (groups.get(k1) : LibGroup).frames;
            var indexOf2: Int;
            indexOf2 = k1.indexOf(this.getFloorJunkNames(), null);
            if (indexOf2 == 0 && k1.indexOf("_noblood", null) < 0) {
                var framesLength: Int = frames.length;
                for (i in 0...framesLength) {
                    if (frames[i] != null) {
                        tile = null;
                        var var107: Bool;
                        if (Main.ME != null && Main.ME.options.noBlood == false) {
                            var107 = false;
                        } else {
                            var levelSlib: SpriteLib;
                            levelSlib = this.level.slib;
                            var var22: String;
                            var22 = k1 + "_noblood";
                            if (var22 != null && i >= 0 && levelSlib.groups.exists(var22)) {
                                var get2: LibGroup;
                                get2 = levelSlib.groups.get(var22);
                                var107 = i < get2.frames.length && get2.frames[i] != null;
                            } else {
                                var107 = false;
                            }
                        }
                        if (var107) {
                            tile = this.level.slib.getTile(k1 + "_noblood", i, rx, ry, null);
                        } else {
                            tile = this.level.slib.getTile(k1, i, rx, ry, null);
                        }
                        this.floorJunkDeck.push({ tile: tile, name: k1, once: false, id: i });
                    }
                }
            } else {
                if (k1.indexOf(wallJunkNameOnce, null) == 0) {
                    var framesLength2: Int;
                    framesLength2 = frames.length;
                    for (i in 0...framesLength2) {
                        if (frames[i] != null) {
                            tile = null;
                            var var147: Bool;
                            if (Main.ME != null && Main.ME.options.noBlood == false) {
                                var147 = false;
                            } else {
                                var levelSlib2: SpriteLib;
                                levelSlib2 = this.level.slib;
                                var var144: String;
                                var144 = k1 + "_noblood";
                                if (var144 != null && i >= 0 && levelSlib2.groups.exists(var144)) {
                                    var get3: LibGroup;
                                    get3 = levelSlib2.groups.get(var144);
                                    var147 = i < get3.frames.length && get3.frames[i] != null;
                                } else {
                                    var147 = false;
                                }
                            }
                            if (var147) {
                                tile = this.level.slib.getTile(k1 + "_noblood", i, 0.5, 0.0, null);
                            } else {
                                tile = this.level.slib.getTile(k1, i, 0.5, 0.0, null);
                            }
                            this.wallJunkDeck.push({ tile: tile, name: k1, once: true, id: i });
                        }
                    }
                } else {
                    if (k1.indexOf(wallJunkNameCommon, null) == 0) {
                        var framesLength3: Int;
                        framesLength3 = frames.length;
                        for (i in 0...framesLength3) {
                            if (frames[i] != null) {
                                tile = null;
                                var var193: Bool;
                                if (Main.ME != null && Main.ME.options.noBlood == false) {
                                    var193 = false;
                                } else {
                                    var levelSlib3: SpriteLib;
                                    levelSlib3 = this.level.slib;
                                    var var190: String;
                                    var190 = k1 + "_noblood";
                                    if (var190 != null && i >= 0 && levelSlib3.groups.exists(var190)) {
                                        var get4: LibGroup;
                                        get4 = levelSlib3.groups.get(var190);
                                        var193 = i < get4.frames.length && get4.frames[i] != null;
                                    } else {
                                        var193 = false;
                                    }
                                }
                                if (var193) {
                                    tile = this.level.slib.getTile(k1 + "_noblood", i, 0.5, 0.0, null);
                                } else {
                                    tile = this.level.slib.getTile(k1, i, 0.5, 0.0, null);
                                }
                                this.wallJunkDeck.push({ tile: tile, name: k1, once: false, id: i });
                            }
                        }
                    }
                }
            }
        }
        this.wallJunkDeck.shuffle();
        this.floorJunkDeck.shuffle();
        var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        var var224: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var224[0] = cast { inner: 15554833, outer: 16756224, animationTextureMask: glowAnimationMask };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var224);
        this.glowShader = new GlowKey(colorsData);
        var var227: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var227[0] = cast { inner: 15554833, outer: 16756224, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
        colorsData = cast hl.types.ArrayObj.alloc(var227);
        this.bgGlowShader = new GlowKey(colorsData);
        this.groupBackWalls.addShader(this.glowShader);
        this.groupBackWallProps.addShader(this.glowShader);
        this.groupBackProps.addShader(this.glowShader);
        var var239: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var239[0] = cast { inner: 16740864, animationTextureMask: glowAnimationMask, animationSpeed: 0.049999999999999996, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
        colorsData = cast hl.types.ArrayObj.alloc(var239);
        var ladderGlowShader: GlowKey = new GlowKey(colorsData);
        this.groupGameplayProps.addShader(ladderGlowShader);
        this.sprGc = ([] : Array<h2d.Object<Dynamic>>);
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

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "Alcove") {
                var posX: Int;
                posX = (r.x + m.cx) * 24;
                var posY: Int;
                posY = (r.y + m.cy) * 24;
                super.addTile(this.groupBackWallProps, "alcoveEntrance", Std.int(posX / 24), Std.int(posY / 24), 0.0, 0.0, 0.0, 0.0, 262144, null, null, null, null, null);
                var var20: Float;
                if (fxLevelCandle != null) {
                    var sbAlcovesTorches2: HSpriteBatch;
                    sbAlcovesTorches2 = this.sbAlcovesTorches;
                    var tile2: h2d.Tile;
                    tile2 = sbAlcovesTorches2.tile;
                    var isDisposed2: Bool;
                    isDisposed2 = sbAlcovesTorches2.tile.isDisposed();
                    if (isDisposed2 && fxLevelCandle.pages.length == 1) {
                        sbAlcovesTorches2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                    }
                    var fx: HSpriteBE;
                    fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, "fxCandleAlcoveEntrance", 0);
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
                    fx._animManager.play("fxCandleAlcoveEntrance", 99999, null);
                    var fxPivot2: SpritePivot;
                    fxPivot2 = fx.pivot;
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
                    var var130: AnimManager;
                    var130 = fx._animManager;
                    if (!var130.destroyed && var130.stack.length > 0) {
                        var var18: Int;
                        var18 = var130.stack.length;
                        var18 = var130.stack.length - 1;
                        var130.stack[var18].speed = 0.25;
                    }
                    var20 = posX;
                    var var45: Float;
                    var45 = m.width;
                    var45 *= 0.5;
                    var45 *= 24.0;
                    var20 += var45;
                    var45 = posY + (m.height - 1) * 24;
                    super.addDecoLight(var20, var45, "CastleAlcoveLight");
                }
                var var143: Null<Float>;
                var143 = 0.0;
                var var144: Null<Float>;
                var144 = cast 0;
                if (var144 == null) {
                    var144 = 0.0;
                }
                if (var143 == null) {
                    var143 = 0.0;
                }
                var glow: HSprite;
                glow = new HSprite(this.level.slib, "alcoveEntranceGlow", 0, null);
                if (null != null) {
                    null.addChild(glow);
                }
                var glowPivot: SpritePivot;
                glowPivot = glow.pivot;
                glowPivot.centerFactorX = cast(var143, Float);
                glowPivot.centerFactorY = cast(var144, Float);
                glowPivot.usingFactor = true;
                glowPivot.isUndefined = false;
                if (null != null) {
                    glow.smooth = null;
                }
                glow.posChanged = true;
                glow.x = posX;
                glow.posChanged = true;
                glow.y = posY;
                glow.blendMode = h2d.BlendMode.Add;
                var20 = Math.random();
                var20 = (var20 > 0.5 ? 0.9 : 1.0);
                glow.alpha = var20;
                this.level.scroller.addChildAt(glow, Const.DP_ROOM_WALLS);
                this.alcoveGlows.push(glow);
            } else {
                if (m.customId == "Column") {
                    this.addColumn((r.x + m.cx) * 24, (r.y + m.cy + m.height) * 24, m.height * 24, 0.0);
                }
            }
        }
        var var176: Int = r.x + r.wid;
        var px: Float;
        for (cx in r.x...var176) {
            var var179: Int;
            var179 = r.y + r.hei;
            for (cy in r.y...var179) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var df: Int;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    df = lmap2.decoGrid[cx + cy * lmap2.wid];
                } else {
                    df = 0;
                }
                var var62: Int;
                var62 = 0;
                if (df & 512 != 0 && df & 2097152 == 0) {
                    px = 0.0;
                    var py1: Float;
                    py1 = 0.0;
                    var cancel: Bool;
                    cancel = false;
                    if (df & 49152 != 0) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        if (cx - 1 >= 0 && cx - 1 < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                            var62 = cx - 1 + cy * lmap3.wid;
                            var62 = lmap3.decoGrid[var62];
                        } else {
                            var62 = 0;
                        }
                        var62 = var62 & 512;
                        var hasLeftSpace: Bool;
                        if (var62 != 0) {
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            var var211: Int;
                            if (cx - 1 >= 0 && cx - 1 < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                                var211 = lmap4.decoGrid[cx - 1 + cy * lmap4.wid];
                            } else {
                                var211 = 0;
                            }
                            hasLeftSpace = var211 & 131072 == 0;
                        } else {
                            hasLeftSpace = false;
                        }
                        var lmap6: LevelMap;
                        lmap6 = this.lmap;
                        var var229: Int;
                        if (cx + 1 >= 0 && cx + 1 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                            var229 = lmap6.decoGrid[cx + 1 + cy * lmap6.wid];
                        } else {
                            var229 = 0;
                        }
                        var hasRightSpace: Bool;
                        if (var229 & 512 != 0) {
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            var var237: Int;
                            var237 = cx + 1;
                            var var240: Int;
                            if (var237 >= 0 && var237 < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                                var240 = lmap5.decoGrid[var237 + cy * lmap5.wid];
                            } else {
                                var240 = 0;
                            }
                            hasRightSpace = var240 & 131072 == 0;
                        } else {
                            hasRightSpace = false;
                        }
                        if (!hasLeftSpace && !hasRightSpace) {
                            cancel = true;
                        }
                        var var253: Int;
                        if (hasLeftSpace && hasRightSpace) {
                            var rng2: Rand;
                            rng2 = this.rng;
                            var var247: Float;
                            var247 = (rng2.seed * 16807.0) % 2147483647.0;
                            rng2.seed = var247;
                            var253 = ((Std.int(var247) & 1073741823) : Int) % 2 * 2 - 1;
                        } else {
                            var253 = (hasLeftSpace ? -1 : 1);
                        }
                        var px1: Float;
                        px1 = cx + var253 + 0.5;
                        px1 *= 24.0;
                        px = px1;
                        py1 = (cy + 1) * 24;
                    } else {
                        var lmap7: LevelMap;
                        lmap7 = this.lmap;
                        var var266: Int;
                        if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                            var266 = lmap7.decoGrid[cx + cy * lmap7.wid];
                        } else {
                            var266 = 0;
                        }
                        var var268: Int;
                        var268 = var266 & 131072;
                        var var276: Bool;
                        if (var268 == 0) {
                            var lmap8: LevelMap;
                            lmap8 = this.lmap;
                            var var273: Int;
                            if (cx >= 0 && cx < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                                var273 = lmap8.decoGrid[cx + cy * lmap8.wid];
                            } else {
                                var273 = 0;
                            }
                            var276 = var273 & 2 == 0;
                        } else {
                            var276 = false;
                        }
                        var var284: Bool;
                        if (var276) {
                            var lmap9: LevelMap;
                            lmap9 = this.lmap;
                            var var281: Int;
                            if (cx >= 0 && cx < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                                var281 = lmap9.decoGrid[cx + cy * lmap9.wid];
                            } else {
                                var281 = 0;
                            }
                            var284 = var281 & 262144 == 0;
                        } else {
                            var284 = false;
                        }
                        var var76: Bool;
                        if (var284) {
                            var lmap10: LevelMap;
                            lmap10 = this.lmap;
                            var var289: Int;
                            if (cx >= 0 && cx < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                                var289 = lmap10.decoGrid[cx + cy * lmap10.wid];
                            } else {
                                var289 = 0;
                            }
                            var76 = var289 & 32768 == 0;
                        } else {
                            var76 = false;
                        }
                        var var77: Bool;
                        if (var76) {
                            var lmap11: LevelMap;
                            lmap11 = this.lmap;
                            var var296: Int;
                            if (cx >= 0 && cx < lmap11.wid && cy >= 0 && cy < lmap11.hei) {
                                var296 = lmap11.decoGrid[cx + cy * lmap11.wid];
                            } else {
                                var296 = 0;
                            }
                            var77 = var296 & 524288 == 0;
                        } else {
                            var77 = false;
                        }
                        var var78: Bool;
                        if (var77) {
                            var lmap12: LevelMap;
                            lmap12 = this.lmap;
                            var var303: Int;
                            if (cx >= 0 && cx < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                                var303 = lmap12.decoGrid[cx + cy * lmap12.wid];
                            } else {
                                var303 = 0;
                            }
                            var78 = var303 & 16384 == 0;
                        } else {
                            var78 = false;
                        }
                        var var79: Bool;
                        if (var78) {
                            var rng3: Rand;
                            rng3 = this.rng;
                            var var311: Float;
                            var311 = (rng3.seed * 16807.0) % 2147483647.0;
                            rng3.seed = var311;
                            var79 = ((Std.int(var311) & 1073741823) : Int) % 10007 / 10007.0 < 0.25;
                        } else {
                            var79 = false;
                        }
                        if (var79) {
                            px = (cx + 0.5) * 24.0;
                            py1 = (cy + 1) * 24;
                        } else {
                            cancel = true;
                        }
                    }
                    if (!cancel) {
                        var mdist: Int;
                        mdist = 96;
                        mdist *= mdist;
                        var skip: Bool;
                        skip = false;
                        for (p in this.lightPoints) {
                            var pCx: Float;
                            pCx = p.cx;
                            var pCy: Float;
                            pCy = p.cy;
                            if ((pCx - px) * (pCx - px) + (pCy - py1) * (pCy - py1) < mdist) {
                                skip = true;
                                break;
                            }
                        }
                        if (skip) {
                            continue;
                        }
                        var lp: tool.CPoint;
                        lp = new tool.CPoint(Std.int(px), Std.int(py1));
                        super.addCandle(lp.cx, lp.cy);
                        this.lightPoints.push(lp);
                        var lmap13: LevelMap;
                        lmap13 = this.lmap;
                        var62 = cx + cy * lmap13.wid;
                        var decoGrid2: Array<Int>;
                        decoGrid2 = lmap13.decoGrid;
                        decoGrid2[var62] = decoGrid2[var62] | 524288;
                    }
                }
            }
        }
        var specificJunkName: String = this.getSpecificJunkName();
        var specificJunkGlowName: String = this.getSpecificJunkGlowName();
        if (specificJunkName != null && specificJunkName != "") {
            var var357: Int = r.x + r.wid;
            for (cx in r.x...var357) {
                var var361: Int;
                var361 = r.y + r.hei;
                for (cy in r.y...var361) {
                    var levelSlib: SpriteLib;
                    levelSlib = this.level.slib;
                    var rngRandom: ((Int) -> Int);
                    rngRandom = this.rng.random;
                    if (specificJunkName == null || 0 < 0 || !levelSlib.groups.exists(specificJunkName) || (levelSlib.groups.get(specificJunkName) : LibGroup).frames.length <= 0) {
                        throw "Unknown group " + specificJunkName;
                    }
                    var var371: LibGroup;
                    if (specificJunkName == null) {
                        var371 = levelSlib.currentGroup;
                    } else {
                        var371 = levelSlib.groups.get(specificJunkName);
                    }
                    var frame: Int;
                    frame = (rngRandom == null ? Std.random : rngRandom)(var371.frames.length);
                    var t: h2d.Tile;
                    t = this.level.slib.getTile(specificJunkName, frame, cast 0, cast 1, null);
                    var tWidth: Int;
                    tWidth = t.width;
                    var cWidth: Int;
                    cWidth = Math.ceil(t.width / 24.0);
                    if (!this.lmap.hasZoneDecoFlag(DecoFlag.OnGround, cx, cy, cWidth, 1, true)) {
                        if (!this.lmap.hasZoneDecoFlag(DecoFlag.OnOneWay, cx, cy, cWidth, 1, true)) {
                            continue;
                        }
                    }
                    if (!this.lmap.hasZoneDecoFlag(DecoFlag.Water, cx, cy, cWidth, 1) && Math.random() < 0.2) {
                        px = (cx + 0.5) * 24.0;
                        var py: Int;
                        py = (cy + 1) * 24;
                        t = super.addPixelTile(this.groupBackWallProps2, t, px, py, 524288, 966722, null, null, null, null);
                        if (t != null && specificJunkGlowName != null && specificJunkGlowName != "") {
                            var var411: Null<Int>;
                            var411 = frame;
                            var var413: Null<Float>;
                            var413 = cast 0;
                            var var415: Null<Float>;
                            var415 = cast 1;
                            if (var415 == null) {
                                var415 = 0.0;
                            }
                            if (var413 == null) {
                                var413 = 0.0;
                            }
                            if (var411 == null) {
                                var411 = 0;
                            }
                            var glow1: HSprite;
                            glow1 = new HSprite(this.level.slib, specificJunkGlowName, var411, null);
                            if (null != null) {
                                null.addChild(glow1);
                            }
                            var glow1Pivot: SpritePivot;
                            glow1Pivot = glow1.pivot;
                            glow1Pivot.centerFactorX = cast(var413, Float);
                            glow1Pivot.centerFactorY = cast(var415, Float);
                            glow1Pivot.usingFactor = true;
                            glow1Pivot.isUndefined = false;
                            if (null != null) {
                                glow1.smooth = null;
                            }
                            glow1.posChanged = true;
                            glow1.x = px;
                            glow1.posChanged = true;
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
        var sbAlcovesTorches2: HSpriteBatch;
        var tile2: h2d.Tile;
        var fx: HSpriteBE;
        var fxPivot: SpritePivot;
        var var63: AnimManager;
        var fxPivot2: SpritePivot;
        var var92: AnimManager;
        super.render();
        this.renderBackground();
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null && this.lmap.infos.group != 1) {
            for (e in (cast pr.Level.inlineL41(this.level.entitiesByClass, 20446) : Array<en.inter.exit.BgDoor>)) {
                sbAlcovesTorches2 = this.sbAlcovesTorches;
                tile2 = sbAlcovesTorches2.tile;
                if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                    sbAlcovesTorches2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                }
                fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, "fxExitDoor", 0);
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
                var63 = fx._animManager;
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
                var92 = fx._animManager;
                if (!var92.destroyed && var92.stack.length > 0) {
                    var92.stack[var92.stack.length - 1].speed = 0.25;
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
                var var49: Int;
                var49 = r.y + r.hei;
                for (cy in r.y...var49) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var var51: Int;
                    var51 = r.x - 1;
                    var var58: Int;
                    if (var51 >= 0 && var51 < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                        var58 = lmap5.decoGrid[var51 + cy * lmap5.wid];
                    } else {
                        var58 = 0;
                    }
                    if (var58 & 64 != 0) {
                        validLeft = false;
                    }
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var66: Int;
                    var66 = r.x + r.wid;
                    var var75: Int;
                    if (var66 >= 0 && var66 < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                        var75 = lmap2.decoGrid[var66 + cy * lmap2.wid];
                    } else {
                        var75 = 0;
                    }
                    if (var75 & 64 != 0) {
                        validRight = false;
                    }
                    if (!validLeft && !validRight) {
                        break;
                    }
                }
                for (i in 0...3) {
                    var lmap6: LevelMap;
                    lmap6 = this.lmap;
                    var var87: Int;
                    var87 = r.x + i;
                    var var90: Int;
                    var90 = r.y - 1;
                    var var100: Int;
                    if (var87 >= 0 && var87 < lmap6.wid && var90 >= 0 && var90 < lmap6.hei) {
                        var100 = lmap6.decoGrid[var87 + var90 * lmap6.wid];
                    } else {
                        var100 = 0;
                    }
                    if (var100 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var var110: Int;
                    var110 = r.x + i;
                    var var113: Int;
                    var113 = r.y + r.hei;
                    var var122: Int;
                    if (var110 >= 0 && var110 < lmap7.wid && var113 >= 0 && var113 < lmap7.hei) {
                        var122 = lmap7.decoGrid[var110 + var113 * lmap7.wid];
                    } else {
                        var122 = 0;
                    }
                    if (var122 & 128 != 0) {
                        validLeft = false;
                    }
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var135: Int;
                    var135 = r.x + r.wid - i - 1;
                    var var138: Int;
                    var138 = r.y - 1;
                    var var146: Int;
                    if (var135 >= 0 && var135 < lmap3.wid && var138 >= 0 && var138 < lmap3.hei) {
                        var146 = lmap3.decoGrid[var135 + var138 * lmap3.wid];
                    } else {
                        var146 = 0;
                    }
                    if (var146 & 128 != 0) {
                        validRight = false;
                    }
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var159: Int;
                    var159 = r.x + r.wid - i - 1;
                    var var162: Int;
                    var162 = r.y + r.hei;
                    var var170: Int;
                    if (var159 >= 0 && var159 < lmap4.wid && var162 >= 0 && var162 < lmap4.hei) {
                        var170 = lmap4.decoGrid[var159 + var162 * lmap4.wid];
                    } else {
                        var170 = 0;
                    }
                    if (var170 & 128 != 0) {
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
                    var var182: Float;
                    var182 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var182;
                    if (((Std.int(var182) & 1073741823) : Int) % 10007 / 10007.0 > 0.5) {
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
        var var51: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var51;
        var multiplier: Int = ((Std.int(var51) & 1073741823) : Int) % 2 * 2 - 1;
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
            var var40: Int = 0;
            while (height >= currentSize) {
                var frame: Int = 0;
                if (currentSize == 3) {
                    frame = (this.rng.rand() > 0.06 ? 0 : 1);
                }
                var levelSlib: SpriteLib = this.level.slib;
                var var91: String = "columnTile" + currentSize;
                var tile: h2d.Tile = levelSlib.getTile(var91, frame, pivotX, 1.0, null);
                t = tile;
                var var97: Float = px;
                var var98: Float = py;
                super.addPixelTile(this.groupBackWallProps, t, var97, var98, 262144, 2, null, null, null, null);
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
        var var14: Int;
        if (!this.shovelPaintPlaced && z.flags & 8 != 0 && z.flags & 3063890 == 0 && !this.level.game.user.itemMeta.hasRevealedItem("ShovelKnight") && !this.level.game.hero.hasBlueprint("ShovelKnight")) {
            var basePosX: Int = z.xmax - 2;
            var basePosY: Int = z.ymax - 2;
            (new en.ShovelPaint(this.level, basePosX, basePosY)).init();
            this.shovelPaintPlaced = true;
            var14 = basePosX + 2;
            for (tx in basePosX - 1...var14) {
                var var77: Int;
                var77 = basePosY + 1;
                for (ty in basePosY - 2...var77) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var wid2: Int;
                    wid2 = lmap2.wid;
                    var var19: Int;
                    var19 = tx + ty * lmap2.wid;
                    var decoGrid2: Array<Int>;
                    decoGrid2 = lmap2.decoGrid;
                    decoGrid2[var19] = decoGrid2[var19] | 262144;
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
            var zXmax: Int = z.xmax;
            for (cx in z.xmin...zXmax) {
                var tile: h2d.Tile;
                tile = null;
                var rng2: Rand;
                rng2 = this.rng;
                var seed2: Float;
                seed2 = rng2.seed;
                var var126: Float;
                var126 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var126;
                var14 = Std.int(var126);
                var14 = var14 & 1073741823;
                var14 = var14 % 10007;
                var r: Float;
                r = var14 / 10007.0;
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
                var var141: Float;
                var141 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var141;
                r = ((Std.int(var141) & 1073741823) : Int) % 10007 / 10007.0;
                var var151: Float;
                var151 = z.ymax - 1;
                var tileHeight: Int;
                tileHeight = tile.height;
                var top: Int;
                top = Std.int(var151 - tile.height / 24.0);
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
            var var43: Int;
            var43 = Std.int(statueX / 24);
            var zYmin: Int;
            zYmin = z.ymin;
            var var47: Int;
            var47 = Std.int(tile.width / 24.0);
            var var49: Float;
            var49 = tile.height / 24.0;
            if (!this.lmap.hasZoneDecoFlag(DecoFlag.WallUsed, var43, zYmin, var47, Std.int(var49))) {
                var var50: Float = statueX;
                super.addPixelTile(this.groupBackWallProps, tile, var50, floorY, 262144, null, null, null, null, null);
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
        var var25: Int;
        if (cx >= 0 && cx < lmap2.wid && cy + 2 >= 0 && cy + 2 < lmap2.hei) {
            var25 = lmap2.decoGrid[cx + (cy + 2) * lmap2.wid];
        } else {
            var25 = 0;
        }
        var var11: Bool;
        if (var25 & 512 == 0) {
            var lmap3: LevelMap = this.lmap;
            var var41: Int;
            if (cx >= 0 && cx < lmap3.wid && cy + 2 >= 0 && cy + 2 < lmap3.hei) {
                var41 = lmap3.decoGrid[cx + (cy + 2) * lmap3.wid];
            } else {
                var41 = 0;
            }
            var11 = var41 & 2048 == 0;
        } else {
            var11 = false;
        }
        if (var11) {
            return false;
        }
        var lmap7: LevelMap = this.lmap;
        var var59: Int;
        if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
            var59 = lmap7.decoGrid[cx + cy * lmap7.wid];
        } else {
            var59 = 0;
        }
        if (var59 & 262144 != 0) {
            return false;
        }
        var lmap4: LevelMap = this.lmap;
        var var75: Int;
        if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
            var75 = lmap4.decoGrid[cx + cy * lmap4.wid];
        } else {
            var75 = 0;
        }
        if (var75 & 16384 != 0) {
            return false;
        }
        var lmap5: LevelMap = this.lmap;
        var var91: Int;
        if (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
            var91 = lmap5.decoGrid[cx + cy * lmap5.wid];
        } else {
            var91 = 0;
        }
        if (var91 & 2 != 0) {
            return false;
        }
        var lmap6: LevelMap = this.lmap;
        var var107: Int;
        if (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
            var107 = lmap6.decoGrid[cx + cy * lmap6.wid];
        } else {
            var107 = 0;
        }
        if (var107 & 4194304 != 0) {
            return false;
        }
        var lmap8: LevelMap = this.lmap;
        var var127: Int;
        if (cx >= 0 && cx < lmap8.wid && cy - 1 >= 0 && cy - 1 < lmap8.hei) {
            var127 = lmap8.decoGrid[cx + (cy - 1) * lmap8.wid];
        } else {
            var127 = 0;
        }
        if (var127 & 262144 != 0) {
            return false;
        }
        var lmap9: LevelMap = this.lmap;
        var var147: Int;
        if (cx >= 0 && cx < lmap9.wid && cy - 1 >= 0 && cy - 1 < lmap9.hei) {
            var147 = lmap9.decoGrid[cx + (cy - 1) * lmap9.wid];
        } else {
            var147 = 0;
        }
        if (var147 & 16384 != 0) {
            return false;
        }
        var lmap10: LevelMap = this.lmap;
        var var167: Int;
        if (cx >= 0 && cx < lmap10.wid && cy - 1 >= 0 && cy - 1 < lmap10.hei) {
            var167 = lmap10.decoGrid[cx + (cy - 1) * lmap10.wid];
        } else {
            var167 = 0;
        }
        if (var167 & 2 != 0) {
            return false;
        }
        var lmap11: LevelMap = this.lmap;
        var var187: Int;
        if (cx >= 0 && cx < lmap11.wid && cy - 1 >= 0 && cy - 1 < lmap11.hei) {
            var187 = lmap11.decoGrid[cx + (cy - 1) * lmap11.wid];
        } else {
            var187 = 0;
        }
        if (var187 & 4194304 != 0) {
            return false;
        }
        var lmap12: LevelMap = this.lmap;
        var var207: Int;
        if (cx >= 0 && cx < lmap12.wid && cy - 2 >= 0 && cy - 2 < lmap12.hei) {
            var207 = lmap12.decoGrid[cx + (cy - 2) * lmap12.wid];
        } else {
            var207 = 0;
        }
        if (var207 & 262144 != 0) {
            return false;
        }
        var lmap13: LevelMap = this.lmap;
        var var227: Int;
        if (cx >= 0 && cx < lmap13.wid && cy - 2 >= 0 && cy - 2 < lmap13.hei) {
            var227 = lmap13.decoGrid[cx + (cy - 2) * lmap13.wid];
        } else {
            var227 = 0;
        }
        if (var227 & 16384 != 0) {
            return false;
        }
        var lmap14: LevelMap = this.lmap;
        var var247: Int;
        if (cx >= 0 && cx < lmap14.wid && cy - 2 >= 0 && cy - 2 < lmap14.hei) {
            var247 = lmap14.decoGrid[cx + (cy - 2) * lmap14.wid];
        } else {
            var247 = 0;
        }
        if (var247 & 2 != 0) {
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
            var var100: String = "alcove" + _postFix;
            var rngRandom: ((Int) -> Int) = this.rng.random;
            if (var100 == null || 0 < 0 || !levelSlib.groups.exists(var100) || (levelSlib.groups.get(var100) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + var100;
            }
            var var107: LibGroup;
            if (var100 == null) {
                var107 = levelSlib.currentGroup;
            } else {
                var107 = levelSlib.groups.get(var100);
            }
            var frame: Int = (rngRandom == null ? Std.random : rngRandom)(var107.frames.length);
            var px: Int = posX * 24;
            tile = this.level.slib.getTile("alcove" + _postFix, frame, 0.0, 1.0, null);
            var hasZoneDecoFlag2: Bool;
            hasZoneDecoFlag2 = this.lmap.hasZoneDecoFlag(DecoFlag.WallUsed, posX, zone.ymin, tWidth, tHeight);
            var var45: Int;
            if (!hasZoneDecoFlag2 && !this.lmap.hasZoneDecoFlag(DecoFlag.OnOneWay, posX, zone.ymin, tWidth, tHeight)) {
                var groupBackWallProps2: StaticGeometryGroup = this.groupBackWallProps;
                var45 = posX * 24;
                groupBackWallProps2.add(var45, floorY, tile);
                var lmap2: LevelMap = this.lmap;
                var var124: DecoFlag = DecoFlag.WallUsed;
                var45 = zone.ymin;
                for (var48 in 0...tHeight) {
                    for (var54 in 0...tWidth) {
                        var var56: Int;
                        var56 = var45 + var48;
                        var var126: Int;
                        var126 = posX + var54 + var56 * lmap2.wid;
                        var decoGrid2: Array<Int>;
                        decoGrid2 = lmap2.decoGrid;
                        var var129: Int;
                        var129 = 1 << Type.enumIndex(var124);
                        decoGrid2[var126] = decoGrid2[var126] | var129;
                    }
                }
                if (fxLevelCandle != null) {
                    var sbAlcovesTorches2: HSpriteBatch;
                    sbAlcovesTorches2 = this.sbAlcovesTorches;
                    var var139: String;
                    var139 = "fxCandleAlcoveSmall" + _postFix + "_";
                    var45 = frame;
                    var var140: hl.Ref<Int>;
                    var140 = new hl.Ref(var45);
                    var var141: hl.Bytes;
                    var141 = Native.n6267_itos(var45, var140);
                    var var143: String;
                    var143 = var139 + (@:privateAccess String.__alloc__(var141, var45));
                    if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                        var tile2: h2d.Tile;
                        tile2 = sbAlcovesTorches2.tile;
                        var fxLevelCandlePages: Array<h2d.Tile>;
                        fxLevelCandlePages = cast fxLevelCandle.pages;
                        var45 = 0;
                        var var64: h2d.Tile;
                        var64 = fxLevelCandlePages[var45];
                        tile2.setTexture(var64.innerTex);
                    }
                    var45 = 0;
                    var fx: HSpriteBE;
                    fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, var143, var45);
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
                    fx._animManager.play(var143, 99999, null);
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
                    var var176: AnimManager;
                    var176 = fx._animManager;
                    if (!var176.destroyed && var176.stack.length > 0) {
                        var stack2: Array<AnimInstance>;
                        stack2 = cast var176.stack;
                        var var46: Int;
                        var46 = var176.stack.length;
                        var46 = var176.stack.length - 1;
                        stack2[var46].speed = 0.25;
                    }
                    super.addDecoLight(px + tile.width * 0.5, floorY - 24, "CastleAlcoveLight");
                }
                var var193: Null<Int> = frame;
                var var80: Null<Float> = 0.0;
                var var81: Null<Float> = cast 1;
                if (var81 == null) {
                    var81 = 0.0;
                }
                if (var80 == null) {
                    var80 = 0.0;
                }
                if (var193 == null) {
                    var193 = 0;
                }
                var glow: HSprite = new HSprite(this.level.slib, "alcoveGlow" + _postFix, var193, null);
                if (null != null) {
                    null.addChild(glow);
                }
                var glowPivot: SpritePivot = glow.pivot;
                glowPivot.centerFactorX = cast(var80, Float);
                glowPivot.centerFactorY = cast(var81, Float);
                glowPivot.usingFactor = true;
                glowPivot.isUndefined = false;
                if (null != null) {
                    glow.smooth = null;
                }
                glow.posChanged = true;
                glow.x = px;
                glow.posChanged = true;
                glow.y = floorY;
                glow.blendMode = h2d.BlendMode.Add;
                glow.alpha = (Math.random() > 0.5 ? 0.9 : 1.0);
                this.level.scroller.addChildAt(glow, Const.DP_ROOM_WALLS);
                this.alcoveGlows.push(glow);
                var var221: Int = posX + tWidth;
                posX = var221;
                if (var221 + 0.5 < zone.xmax) {
                    var lightX: Float;
                    lightX = (posX + 0.5) * 24.0;
                    super.addTorch(lightX, lightY, this.torchBack);
                    posX++;
                }
            } else {
                var45 = posX + tWidth;
                posX = var45;
            }
        }
    }

    public override function createHoleGrid(r: Room, rGrid: Array<Bool>): Array<Bool> {
        for (y in 0...r.hei) {
            for (x in 0...r.wid) {
                var lmap2: LevelMap = this.lmap;
                var cx: Int = r.x + x;
                var cy: Int = r.y + y;
                rGrid[x + y * r.wid] = (((cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0) & 32) == 0;
            }
        }
        return rGrid;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var alcoveGlowsLength: Int = this.alcoveGlows.length;
        for (i in 0...alcoveGlowsLength) {
            if (Math.random() > 0.3) {
                var var14: Float;
                var14 = (Math.random() > 0.5 ? 0.85 : 1.0);
                this.alcoveGlows[i].alpha = var14;
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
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
        e.posChanged = true;
        e.y = -1.0;
        var pVwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleX = ((pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid) / e.tile.width;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        e.posChanged = true;
        e.scaleY = ((pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei) / e.tile.height;
        e.posChanged = true;
        e.scaleY *= 0.4;
        var eColor: h3d.Vector = e.color;
        eColor.x = 0.3254901960784314;
        eColor.y = 0.06274509803921569;
        eColor.z = 0.4;
        eColor.w = 1.0;
        e.alpha = 0.55;
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
        var pBounds3: h2d.col.Bounds = p.bounds;
        p.posChanged = true;
        p.x = 0.0;
        p.posChanged = true;
        p.y = pBounds3.yMax - pBounds3.yMin;
        var t: h2d.Tile = atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode));
        t.flipY();
        t.dx = -Std.int(0.0 * t.width);
        t.dy = -Std.int(1.0 * t.height);
        var e1: h2d.Bitmap = new h2d.Bitmap(t, p);
        var pVwid2: Float = p.vwid;
        var pBounds4: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleX = ((pBounds4.xMax - pBounds4.xMin - pVwid2) * p.scrollX + pVwid2) / e1.tile.width;
        var pVhei2: Float = p.vhei;
        var pBounds5: h2d.col.Bounds = p.bounds;
        e1.posChanged = true;
        e1.scaleY = ((pBounds5.yMax - pBounds5.yMin - pVhei2) * p.scrollY + pVhei2) / e1.tile.height;
        e1.posChanged = true;
        e1.scaleY *= 0.33;
        var e1Color: h3d.Vector = e1.color;
        e1Color.x = 0.9568627450980393;
        e1Color.y = 0.054901960784313725;
        e1Color.z = 0.30980392156862746;
        e1Color.w = 1.0;
        e1.alpha = 0.0;
    }
}
