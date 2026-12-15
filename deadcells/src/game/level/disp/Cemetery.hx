// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoPlatform;
import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import light.Scatterer;
import shader.Foggy;
import shader.GlowKey;
import shader.GradientHiLo;
import shader.LScatContrib;
import shader.NormalMap;

enum __ClosureCtx_18419 {
    Ctx(arg0: Array<Dynamic>, arg1: Int, arg2: Cemetery);
}

class Cemetery extends BiomeDisp {
    public var biome: String;
    public var cloudGroups: Array<ParallaxGroup>;
    public var sbAlcovesTorches: HSpriteBatch;
    public var smallDoorTiles: Array<{ var space: Int; var tile: String; }>;
    public var sprites: Array<HSprite>;
    public var glowShader: GlowKey;
    public var normalShader: NormalMap;

    public function new(p: pr.Level, map: LevelMap, biome: String) {
        super(p, map, null);
        this.biome = biome;
        this.junkMode = JunkMode.InsideOutside;
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchBlue";
        this.fxBrasero = "fxTorchYellow";
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle != null) {
            if (fxLevelCandle.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbAlcovesTorches = new HSpriteBatch(fxLevelCandle.pages[0], null);
            this.sbAlcovesTorches.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.sbAlcovesTorches, Const.DP_ROOM_WALLS_FX);
        }
        var var46: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
        var46[0] = cast { tile: "smallDoor", space: 3 };
        this.smallDoorTiles = cast hl.types.ArrayObj.alloc(var46);
        var var53: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var53[0] = cast { inner: 1160175, outer: 63231, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var53);
        this.glowShader = new GlowKey(colorsData);
        this.normalShader = new NormalMap(this.level.norm);
        this.groupMainProps.addShader(this.glowShader);
        this.groupGameplayProps.addShader(this.glowShader);
        this.sprites = ([] : Array<HSprite>);
    }

    public override function render(): Void {
        super.render();
        this.renderBackground();
        this.groupMainProps.invalidate();
    }

    public override function decorateRoom(r: Room): Void {
        var mcx: Int;
        var mcy: Int;
        var var17: Null<Float>;
        var var18: Null<Float>;
        var hSprite: HSprite;
        var pivot2: SpritePivot;
        var var88: Null<Float>;
        var var90: Null<Float>;
        var hSprite2: HSprite;
        var pivot3: SpritePivot;
        var var137: Int;
        var var139: Null<Float>;
        var var141: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var addShader2: hxsl.Shader;
        var addShader3: hxsl.Shader;
        var shader2: hxsl.Shader;
        var var189: Int;
        var var190: Null<Float>;
        var var49: Null<Float>;
        var ePivot2: SpritePivot;
        var addShader4: hxsl.Shader;
        var addShader5: hxsl.Shader;
        var shader3: hxsl.Shader;
        var var233: Null<Float>;
        var var56: Null<Float>;
        var ePivot3: SpritePivot;
        var var256: Float;
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            mcx = r.x + m.cx;
            mcy = r.y + m.cy;
            if (m.customId != null && m.customId == "CemBuilding") {
                var17 = 0.0;
                var18 = 1.0;
                if (var18 == null) {
                    var18 = 0.0;
                }
                if (var17 == null) {
                    var17 = 0.0;
                }
                hSprite = new HSprite(this.level.slib, "buildingTop", 0, null);
                if (null != null) {
                    null.addChild(hSprite);
                }
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = cast(var17, Float);
                pivot2.centerFactorY = cast(var18, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (null != null) {
                    hSprite.smooth = null;
                }
                hSprite.blendMode = h2d.BlendMode.None;
                hSprite.posChanged = true;
                hSprite.x = mcx * 24;
                hSprite.posChanged = true;
                hSprite.y = mcy * 24;
                (cast hSprite.addShader(this.normalShader) : NormalMap);
                (cast hSprite.addShader(this.glowShader) : GlowKey);
                this.level.lDisp.applyLayerConf(hSprite, "MainBackWalls");
                this.level.scroller.addChildAt(hSprite, Const.DP_ROOM_WALLS_BG);
                this.sprites.push(hSprite);
                var88 = 0.0;
                var90 = 0.0;
                if (var90 == null) {
                    var90 = 0.0;
                }
                if (var88 == null) {
                    var88 = 0.0;
                }
                hSprite2 = new HSprite(this.level.slib, "buildingBot", 0, null);
                if (null != null) {
                    null.addChild(hSprite2);
                }
                pivot3 = hSprite2.pivot;
                pivot3.centerFactorX = cast(var88, Float);
                pivot3.centerFactorY = cast(var90, Float);
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (null != null) {
                    hSprite2.smooth = null;
                }
                hSprite2.blendMode = h2d.BlendMode.None;
                hSprite2.posChanged = true;
                hSprite2.x = mcx * 24;
                hSprite2.posChanged = true;
                hSprite2.y = mcy * 24;
                (cast hSprite2.addShader(this.normalShader) : NormalMap);
                (cast hSprite2.addShader(this.glowShader) : GlowKey);
                this.level.lDisp.applyLayerConf(hSprite2, "MainBackWalls");
                this.level.scroller.addChildAt(hSprite2, Const.DP_ROOM_WALLS_BG);
                this.sprites.push(hSprite2);
                var137 = Std.int((mcx + m.width - 14.5) * 24.0);
                var139 = 1.0;
                var141 = 1.0;
                if (var141 == null) {
                    var141 = 0.0;
                }
                if (var139 == null) {
                    var139 = 0.0;
                }
                e = new HSprite(this.level.slib, "buildingTop", 0, null);
                if (null != null) {
                    null.addChild(e);
                }
                ePivot = e.pivot;
                ePivot.centerFactorX = cast(var139, Float);
                ePivot.centerFactorY = cast(var141, Float);
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                if (null != null) {
                    e.smooth = null;
                }
                e.blendMode = h2d.BlendMode.None;
                e.posChanged = true;
                e.x = var137;
                e.posChanged = true;
                e.y = mcy * 24;
                addShader2 = e.addShader(this.normalShader);
                (cast addShader2 : NormalMap);
                addShader3 = e.addShader(this.glowShader);
                (cast addShader3 : GlowKey);
                this.level.lDisp.applyLayerConf(e, "MainBackWalls");
                this.level.scroller.addChildAt(e, Const.DP_ROOM_WALLS_BG);
                this.sprites.push(e);
                e.posChanged = true;
                e.scaleX = -1.0;
                shader2 = e.getShader(NormalMap);
                (cast shader2 : NormalMap).scale__.x = -1.0;
                var189 = Std.int((mcx + m.width - 5) * 24);
                var190 = 1.0;
                var49 = 0.0;
                if (var49 == null) {
                    var49 = 0.0;
                }
                if (var190 == null) {
                    var190 = 0.0;
                }
                e = new HSprite(this.level.slib, "buildingBot", 0, null);
                if (null != null) {
                    null.addChild(e);
                }
                ePivot2 = e.pivot;
                ePivot2.centerFactorX = cast(var190, Float);
                ePivot2.centerFactorY = cast(var49, Float);
                ePivot2.usingFactor = true;
                ePivot2.isUndefined = false;
                if (null != null) {
                    e.smooth = null;
                }
                e.blendMode = h2d.BlendMode.None;
                e.posChanged = true;
                e.x = var189;
                e.posChanged = true;
                e.y = mcy * 24;
                addShader4 = e.addShader(this.normalShader);
                (cast addShader4 : NormalMap);
                addShader5 = e.addShader(this.glowShader);
                (cast addShader5 : GlowKey);
                this.level.lDisp.applyLayerConf(e, "MainBackWalls");
                this.level.scroller.addChildAt(e, Const.DP_ROOM_WALLS_BG);
                this.sprites.push(e);
                e.posChanged = true;
                e.scaleX = -1.0;
                shader3 = e.getShader(NormalMap);
                (cast shader3 : NormalMap).scale__.x = -1.0;
                var233 = 0.5;
                var56 = 1.0;
                if (var56 == null) {
                    var56 = 0.0;
                }
                if (var233 == null) {
                    var233 = 0.0;
                }
                e = new HSprite(this.level.slib, "buildingInterior", 0, null);
                if (null != null) {
                    null.addChild(e);
                }
                ePivot3 = e.pivot;
                ePivot3.centerFactorX = cast(var233, Float);
                ePivot3.centerFactorY = cast(var56, Float);
                ePivot3.usingFactor = true;
                ePivot3.isUndefined = false;
                if (null != null) {
                    e.smooth = null;
                }
                e.blendMode = h2d.BlendMode.None;
                var256 = Std.int((mcx + m.width * 0.5) * 24.0);
                e.posChanged = true;
                e.x = var256;
                e.posChanged = true;
                e.y = (mcy + m.height) * 24;
                (cast e.addShader(new NormalMap(this.level.norm)) : NormalMap);
                this.level.lDisp.applyLayerConf(e, "MainBackWalls");
                this.level.scroller.addChildAt(e, Const.DP_ROOM_WALLS);
                this.sprites.push(e);
                super.addCauldronBrasero(Std.int((mcx + m.width * 0.5 - 5.0) * 24.0), (mcy + m.height) * 24, true, null);
                super.addCauldronBrasero(Std.int((mcx + m.width * 0.5 + 5.0) * 24.0), (mcy + m.height) * 24, true, null);
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0 || !z.hasGround) {
            return;
        }
        if (z.gFlags & 8 != 0 && z.flags & 16 == 0) {
            if (z.xmax - z.xmin >= 4 && z.ymax - z.ymin <= 3 && z.ymax - z.ymin >= 2) {
                this.addCandleBones(z);
            } else {
                if (z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5) {
                    this.addAlcoves(z);
                } else {
                    if (z.xmax - z.xmin >= 8 && z.ymax - z.ymin >= 3) {
                        this.addSmallDoors(z);
                    } else {
                        if (z.xmax - z.xmin >= 5 && z.ymax - z.ymin >= 3) {
                            this.addVault(z);
                        } else {
                            if (z.xmax - z.xmin >= 3 && z.ymax - z.ymin >= 4) {
                                this.addPillar(z);
                            } else {
                                if (z.ymax - z.ymin >= 4 && z.xmax - z.xmin >= 2) {
                                    super.addTorch((z.xmax + z.xmin) * 0.5 * 24.0, (z.ymax - 2) * 24, null);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    public function addPillar(z: DecoZone): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        if (0 < 0 || !levelSlib.groups.exists("pillar") || (levelSlib.groups.get("pillar") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "pillar";
        }
        var frame: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("pillar") : LibGroup).frames.length);
        var t: h2d.Tile = this.level.slib.getTile("pillar", frame, 0.5, 1.0, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        super.addPixelTile(this.groupBackWallProps, t, px, py, 786432, null, null, null, null, null);
        if (fxLevelCandle != null && frame > 1) {
            var sbAlcovesTorches2: HSpriteBatch = this.sbAlcovesTorches;
            var var75: String = "fxCandlePillar_" + frame;
            if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                sbAlcovesTorches2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
            }
            var fx: HSpriteBE = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, var75, 0);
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
            fx._animManager.play(var75, 99999, null);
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
            var var114: AnimManager = fx._animManager;
            if (!var114.destroyed && var114.stack.length > 0) {
                var114.stack[var114.stack.length - 1].speed = 0.25;
            }
            super.addDecoLight(px, py - 24, "Lantern");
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

    public function addSmallDoors(z: DecoZone): Void {
        var doorX: Int;
        var lightX: Int;
        var d: { var space: Int; var tile: String; } = this.rng.arrayPick((cast this.smallDoorTiles : Array<Dynamic>));
        var ndoors: Int = Std.int((z.xmax - z.xmin) / d.space);
        if (ndoors == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile(d.tile, 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - ndoors * tile.width) / (ndoors + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 48;
        for (i in 0...ndoors) {
            doorX = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            if (i < ndoors - 1) {
                lightX = doorX + (Std.int(tile.width + margin) >> 1);
                super.addTorch(lightX, lightY, null);
            }
            super.addPixelTile(this.groupBackWallProps, tile, doorX, floorY, 262144, null, null, null, null, null);
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var levelSlib: SpriteLib;
        var rngRandom: ((Int) -> Int);
        var var36: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<Dynamic>;
        var frame: Int;
        var zXmin: Int;
        var var41: Int;
        var var102: Int;
        var var39: Float;
        var tileWidth: Int;
        var var42: Float;
        var var104: Int;
        var var107: Float;
        var tileWidth2: Int;
        var var110: Float;
        var px: Int;
        var groupBackWallProps2: StaticGeometryGroup;
        var var45: Null<Int>;
        var t: h2d.Tile;
        var sbAlcovesTorches2: HSpriteBatch;
        var var116: hl.Ref<Int>;
        var var52: hl.Bytes;
        var var118: String;
        var tile2: h2d.Tile;
        var tile3: h2d.Tile;
        var fxLevelCandlePages: Array<h2d.Tile>;
        var var55: h2d.Tile;
        var fx: HSpriteBE;
        var fxPivot: SpritePivot;
        var var135: AnimManager;
        var fxPivot2: SpritePivot;
        var var156: AnimManager;
        var size: Int = 7;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        for (i in 0...nalcoves) {
            levelSlib = this.level.slib;
            rngRandom = this.rng.random;
            if (0 < 0 || !levelSlib.groups.exists("alcove") || (levelSlib.groups.get("alcove") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "alcove";
            }
            var36 = (rngRandom == null ? Std.random : rngRandom);
            groups2 = levelSlib.groups;
            get2 = levelSlib.groups.get("alcove");
            frames2 = get2.frames;
            frame = var36(get2.frames.length);
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            zXmin = z.xmin;
            var41 = 24;
            var102 = zXmin * var41;
            var39 = var102;
            tileWidth = tile.width;
            var42 = margin + tile.width;
            var41 = 1;
            var104 = i + var41;
            var107 = var39 + var42 * var104;
            tileWidth2 = tile.width;
            var41 = 1;
            var110 = tileWidth2 >> 1;
            px = Std.int(var107 - var110);
            groupBackWallProps2 = this.groupBackWallProps;
            var41 = 786432;
            var45 = var41;
            t = super.addPixelTile(groupBackWallProps2, tile, px, floorY, var45, null, null, null, null, null);
            if (t == null || fxLevelCandle == null) {
                continue;
            }
            sbAlcovesTorches2 = this.sbAlcovesTorches;
            var41 = frame;
            var116 = new hl.Ref(var41);
            var52 = Native.n6267_itos(var41, var116);
            var118 = "fxCandleAlcoveMedium_" + (@:privateAccess String.__alloc__(var52, var41));
            tile2 = sbAlcovesTorches2.tile;
            if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                tile3 = sbAlcovesTorches2.tile;
                fxLevelCandlePages = cast fxLevelCandle.pages;
                var41 = 0;
                var55 = fxLevelCandlePages[var41];
                tile3.setTexture(var55.innerTex);
            }
            var41 = 0;
            fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, var118, var41);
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
            var135 = fx._animManager;
            fx._animManager.play(var118, 99999, null);
            fxPivot2 = fx.pivot;
            fxPivot2.centerFactorX = 0.5;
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
            var156 = fx._animManager;
            if (!var156.destroyed && var156.stack.length > 0) {
                var156.stack[var156.stack.length - 1].speed = 0.25;
            }
            super.addDecoLight(px, floorY - 24, "Lantern");
        }
    }

    public function addCandleBones(z: DecoZone): Void {
        var candleX: Int;
        var sbAlcovesTorches2: HSpriteBatch;
        var fx: HSpriteBE;
        var fxPivot: SpritePivot;
        var fxPivot2: SpritePivot;
        var var124: AnimManager;
        var n: Int = Std.int((z.xmax - z.xmin) / 4.0);
        if (n == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("candleBones", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - n * tile.width) / (n + 1);
        var floorY: Int = z.ymax * 24;
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        for (i in 0...n) {
            candleX = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            super.addPixelTile(this.groupMainProps, tile, candleX, floorY, 786432, null, null, null, null, null);
            if (fxLevelCandle != null) {
                sbAlcovesTorches2 = this.sbAlcovesTorches;
                if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                    sbAlcovesTorches2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                }
                fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, "fxCandleBones", 0);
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
                fx._animManager.play("fxCandleBones", 99999, null);
                fxPivot2 = fx.pivot;
                fxPivot2.centerFactorX = 0.5;
                fxPivot2.centerFactorY = 1.0;
                fxPivot2.usingFactor = true;
                fxPivot2.isUndefined = false;
                fx.updateTile();
                fx.x = candleX;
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
                var124 = fx._animManager;
                if (!var124.destroyed && var124.stack.length > 0) {
                    var124.stack[var124.stack.length - 1].speed = 0.25;
                }
                super.addDecoLight(candleX, floorY - 24, "Candle");
            }
        }
    }

    public function renderBackground(): Void {
        var var19: Int;
        var lmap2: LevelMap;
        var collisions2: Array<Int>;
        var wid2: Int;
        var var21: Int;
        var c: Int;
        var e1: h2d.Bitmap;
        var var119: Int;
        this.cloudGroups = ([] : Array<ParallaxGroup>);
        var outPlats: Array<DecoPlatform> = this.lmap.listDecoPlatforms(6, 512, 10);
        var horizonY: Int = 0;
        var stack: Array<Int> = new Array<Int>();
        var lmapWid: Int = this.lmap.wid;
        for (cx in 0...lmapWid) {
            var19 = this.lmap.hei;
            for (cy in 1...var19) {
                lmap2 = this.lmap;
                collisions2 = lmap2.collisions;
                wid2 = lmap2.wid;
                var21 = cx + cy * wid2;
                if ((cx + cy * wid2 : UInt) >= (collisions2.length : UInt)) {
                    c = 0;
                } else {
                    c = collisions2[var21];
                }
                if (c & 2 != 0 && c & 8 == 0) {
                    stack.push(cy);
                    break;
                }
            }
        }
        stack.sort((a, b) -> a - b);
        horizonY = (stack[Std.int(stack.length * 0.75)] + 1) * 24;
        var addWillos: ((Float, Float, Float) -> Void) = (__anon_32797).bind(__ClosureCtx_18419.Ctx(outPlats, horizonY, this), _, _, _);
        var atlas: SpriteLib = this.level.slib;
        if (atlas.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var t: h2d.Tile = atlas.pages[0];
        var tfog: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tfog.set_wrap(h3d.mat.Wrap.Repeat);
        var cloudShader: Foggy = new Foggy(tfog);
        cloudShader.speed__ = 0.033;
        cloudShader.contrib__ = 0.75;
        cloudShader.constModified = true;
        cloudShader.mode__ = 2;
        cloudShader.alpha__ = 0.5;
        var p: Parallax = super.createParallax(Const.DP_BACKGROUND, 0.0, 1.0);
        var sky: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/sky", 0, cast 0, cast 0, null), p);
        var pVwid: Float = p.vwid;
        var pBounds: h2d.col.Bounds = p.bounds;
        var wid: Float = (pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid;
        var pVhei: Float = p.vhei;
        var pBounds2: h2d.col.Bounds = p.bounds;
        var hei: Float = (pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei;
        sky.posChanged = true;
        sky.scaleX = wid / sky.tile.width;
        sky.posChanged = true;
        sky.scaleY = hei / sky.tile.height;
        sky.blendMode = h2d.BlendMode.None;
        p = super.createParallax(Const.DP_BACKGROUND, 0.0, 1.0);
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        p.posChanged = true;
        p.x = (lmapBounds.xMax - lmapBounds.xMin) * 0.25;
        p.posChanged = true;
        p.y = horizonY - 312;
        var scat: Scatterer = new Scatterer(p);
        var moon: h2d.Bitmap = new h2d.Bitmap(atlas.getTile("bg/" + "moon", 0, 0.5, 0.5, null), scat);
        super.applyScatterConf(scat, this.lmap.biome.scatterConf);
        moon.blendMode = h2d.BlendMode.None;
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var p1: ParallaxBatch = super.createParallaxBatch(levelSlib.pages[0], Const.DP_BACKGROUND);
        (cast p1.addShader(new LScatContrib(0.25)) : LScatContrib);
        var l: ParallaxLayer = p1.createLayer(0, 0.02, 1.0);
        var e: ParallaxElement = l.alloc(atlas.getTile("bg/" + "moonClouds", 0, 0.5, 0.5, null));
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var var81: Float = (lmapBounds2.xMax - lmapBounds2.xMin) * 0.25;
        var19 = 312;
        e.setPosition(var81, horizonY - 312);
        l = p1.createLayer(1, 0.2, 1.0);
        var levelSlib2: SpriteLib = this.level.slib;
        var var185: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var18: Int = 0;
        var anim2: Array<Int> = (levelSlib2.groups.get("bg/cloudBg") : LibGroup).anim;
        while (var18 < anim2.length) {
            var length2: Int = anim2.length;
            if ((var18 : UInt) >= (length2 : UInt)) {
                var19 = 0;
            } else {
                var19 = anim2[var18];
            }
            var18++;
            var185.push(this.level.slib.getTile("bg/cloudBg", var19, 0.0, 0.5, null));
        }
        var19 = 264;
        l.hfill(var185, horizonY - 264, null, null, null, null, null);
        l = p1.createLayer(1, 0.25, 1.0);
        var levelSlib3: SpriteLib = this.level.slib;
        var var87: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var18 = 0;
        var anim3: Array<Int> = (levelSlib3.groups.get("bg/cloudBg") : LibGroup).anim;
        while (var18 < anim3.length) {
            if ((var18 : UInt) >= (anim3.length : UInt)) {
                var19 = 0;
            } else {
                var19 = anim3[var18];
            }
            var18++;
            var87.push(this.level.slib.getTile("bg/cloudBg", var19, 0.0, 0.5, null));
        }
        var19 = 336;
        l.hfill(var87, horizonY - 336, null, null, null, null, null);
        var p2: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.25, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p2, "BackgroundFar");
        var levelSlib4: SpriteLib = this.level.slib;
        var var233: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var19: Int = 0;
        for (var19_it in (levelSlib4.groups.get("bg/bgFarA") : LibGroup).anim) {
            var19 = var19_it;
            var233.push(this.level.slib.getTile("bg/bgFarA", var19, 0.0, 1.0, null));
        }
        p2.hfill(var233, horizonY, null, null, 1.0, this.rng.random, null);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.3, 1.0);
        p2.blendMode = h2d.BlendMode.Alpha;
        var p2Color: h3d.Vector = p2.color;
        var cloudColor2: h3d.Vector = this.cloudColor;
        p2Color.x = cloudColor2.x;
        p2Color.y = cloudColor2.y;
        p2Color.z = cloudColor2.z;
        p2Color.w = cloudColor2.w;
        (cast p2.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p2);
        var levelSlib5: SpriteLib = this.level.slib;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var19: Int = 0;
        for (var19_it in (levelSlib5.groups.get("bg/fog") : LibGroup).anim) {
            var19 = var19_it;
            tiles.push(this.level.slib.getTile("bg/fog", var19, 0.0, 1.1, null));
        }
        p2.hfill(tiles, horizonY, null, null, null, this.rng.random, null);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.7, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p2, "BackgroundNear");
        var levelSlib6: SpriteLib = this.level.slib;
        var botTiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        var var19: Int = 0;
        for (var19_it in (levelSlib6.groups.get("bg/bgNearC") : LibGroup).anim) {
            var19 = var19_it;
            botTiles.push(this.level.slib.getTile("bg/bgNearC", var19, 0.0, 1.0, null));
        }
        p2.hfill(botTiles, horizonY, null, null, 1.0, this.rng.random, null);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.75, 1.0);
        p2.blendMode = h2d.BlendMode.Alpha;
        var p2Color2: h3d.Vector = p2.color;
        var cloudColor3: h3d.Vector = this.cloudColor;
        p2Color2.x = cloudColor3.x;
        p2Color2.y = cloudColor3.y;
        p2Color2.z = cloudColor3.z;
        p2Color2.w = cloudColor3.w;
        (cast p2.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p2);
        var levelSlib7: SpriteLib = this.level.slib;
        tiles = ([] : Array<h2d.Tile>);
        var var19: Int = 0;
        for (var19_it in (levelSlib7.groups.get("bg/fog") : LibGroup).anim) {
            var19 = var19_it;
            tiles.push(this.level.slib.getTile("bg/fog", var19, 0.0, 0.85, null));
        }
        p2.hfill(tiles, horizonY, null, null, null, this.rng.random, null);
        var19 = 144;
        addWillos(0.8, 0.7, horizonY - 144);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.8, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p2, "BackgroundNear");
        var levelSlib8: SpriteLib = this.level.slib;
        botTiles = ([] : Array<h2d.Tile>);
        var var19: Int = 0;
        for (var19_it in (levelSlib8.groups.get("bg/bgNearB") : LibGroup).anim) {
            var19 = var19_it;
            botTiles.push(this.level.slib.getTile("bg/bgNearB", var19, 0.0, 1.0, null));
        }
        p2.hfill(botTiles, horizonY, null, null, 1.0, this.rng.random, null);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.85, 1.0);
        p2.blendMode = h2d.BlendMode.Alpha;
        var p2Color3: h3d.Vector = p2.color;
        var cloudColor4: h3d.Vector = this.cloudColor;
        p2Color3.x = cloudColor4.x;
        p2Color3.y = cloudColor4.y;
        p2Color3.z = cloudColor4.z;
        p2Color3.w = cloudColor4.w;
        (cast p2.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p2);
        var levelSlib9: SpriteLib = this.level.slib;
        tiles = ([] : Array<h2d.Tile>);
        for (var19 in (levelSlib9.groups.get("bg/fog") : LibGroup).anim) {
            tiles.push(this.level.slib.getTile("bg/fog", var19, 0.0, 0.7, null));
        }
        p2.hfill(tiles, horizonY, null, null, null, this.rng.random, null);
        if (this.lmap.infos.id == "Cemetery") {
            p = super.createParallax(Const.DP_BACKGROUND, 0.0, 0.0);
            e1 = new h2d.Bitmap(atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode)), p);
            e1.posChanged = true;
            e1.y = -1.0;
            var var114: Float = p.vwid;
            var pBounds3: h2d.col.Bounds = p.bounds;
            e1.posChanged = true;
            e1.scaleX = ((pBounds3.xMax - pBounds3.xMin - var114) * p.scrollX + var114) / e1.tile.width;
            var114 = p.vhei;
            var pBounds4: h2d.col.Bounds = p.bounds;
            e1.posChanged = true;
            e1.scaleY = ((pBounds4.yMax - pBounds4.yMin - var114) * p.scrollY + var114) / e1.tile.height;
            e1.posChanged = true;
            e1.scaleY *= 0.4;
            var e1Color: h3d.Vector = e1.color;
            e1Color.x = 0.0392156862745098;
            e1Color.y = 0.050980392156862744;
            e1Color.z = 0.1450980392156863;
            e1Color.w = 1.0;
            e1.alpha = 0.65;
        }
        addWillos(0.9, 0.8, horizonY - 84.0);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.9, 1.0);
        p2.blendMode = h2d.BlendMode.None;
        super.applyLayerConf(p2, "BackgroundNear");
        var levelSlib10: SpriteLib = this.level.slib;
        botTiles = ([] : Array<h2d.Tile>);
        var var119: Int = 0;
        for (var119_it in (levelSlib10.groups.get("bg/bgNearA") : LibGroup).anim) {
            var119 = var119_it;
            botTiles.push(this.level.slib.getTile("bg/bgNearA", var119, 0.0, 1.0, null));
        }
        p2.hfill(botTiles, horizonY, null, null, 1.0, this.rng.random, null);
        var tile2: h2d.Tile = atlas.getTile("bg/" + "bgBot", 0, cast 0, cast 0, null);
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var119 = Math.ceil(lmapBounds3.xMax - lmapBounds3.xMin);
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        var var123: Int = Math.ceil(lmapBounds4.yMax - lmapBounds4.yMin - horizonY);
        p2.parallaxAddScaleTo(0.0, horizonY, tile2, var119, var123);
        addWillos(1.0, 0.9, horizonY - 12.0);
        p2 = super.createParallaxGroup(t, Const.DP_BACKGROUND, 0.95, 1.0);
        p2.blendMode = h2d.BlendMode.Alpha;
        var p2Color4: h3d.Vector = p2.color;
        var cloudColor5: h3d.Vector = this.cloudColor;
        p2Color4.x = cloudColor5.x;
        p2Color4.y = cloudColor5.y;
        p2Color4.z = cloudColor5.z;
        p2Color4.w = cloudColor5.w;
        (cast p2.addShader(cloudShader) : Foggy);
        this.cloudGroups.push(p2);
        var levelSlib11: SpriteLib = this.level.slib;
        tiles = ([] : Array<h2d.Tile>);
        for (var509 in (levelSlib11.groups.get("bg/fog") : LibGroup).anim) {
            tiles.push(this.level.slib.getTile("bg/fog", var509, 0.0, 0.55, null));
        }
        p2.hfill(tiles, horizonY, null, null, null, this.rng.random, null);
        if (this.lmap.infos.id == "Cemetery") {
            p = super.createParallax(Const.DP_FOREGROUND, 0.0, 0.0);
            var pBounds5: h2d.col.Bounds = p.bounds;
            p.posChanged = true;
            p.x = 0.0;
            p.posChanged = true;
            p.y = pBounds5.yMax - pBounds5.yMin;
            t = atlas.getTile("bg/" + "linearGradientAlpha", 0, (null : libs.heaps.slib.TileFlipMode));
            t.flipY();
            t.dx = -Std.int(0.0 * t.width);
            t.dy = -Std.int(1.0 * t.height);
            e1 = new h2d.Bitmap(t, p);
            var pVwid2: Float = p.vwid;
            var pBounds6: h2d.col.Bounds = p.bounds;
            e1.posChanged = true;
            e1.scaleX = ((pBounds6.xMax - pBounds6.xMin - pVwid2) * p.scrollX + pVwid2) / e1.tile.width;
            var pVhei2: Float = p.vhei;
            var pBounds7: h2d.col.Bounds = p.bounds;
            e1.posChanged = true;
            e1.scaleY = ((pBounds7.yMax - pBounds7.yMin - pVhei2) * p.scrollY + pVhei2) / e1.tile.height;
            e1.posChanged = true;
            e1.scaleY *= 0.3;
            var e1Color2: h3d.Vector = e1.color;
            e1Color2.x = 0.9176470588235294;
            e1Color2.y = 0.07058823529411765;
            e1Color2.z = 0.30980392156862746;
            e1Color2.w = 1.0;
            e1.alpha = 0.12;
        }
    }

    public override function reloadRenderConf(): Void {
        var cbColor: h3d.Vector;
        var cloudColor2: h3d.Vector;
        var x2: Float;
        var y2: Float;
        var z2: Float;
        super.reloadRenderConf();
        if (this.cloudGroups != null) {
            for (cb in this.cloudGroups) {
                cbColor = cb.color;
                cloudColor2 = this.cloudColor;
                x2 = cloudColor2.x;
                cbColor.x = cloudColor2.x;
                y2 = cloudColor2.y;
                cbColor.y = cloudColor2.y;
                z2 = cloudColor2.z;
                cbColor.z = cloudColor2.z;
                cbColor.w = cloudColor2.w;
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.biomeCemetery(this.biomeFxColor, this.lmap.infos.id == "Cemetery");
    }

    public override function clear(): Void {
        var e: h2d.Object<Dynamic>;
        super.clear();
        if (this.sbAlcovesTorches != null) {
            var sbAlcovesTorchesChildren: Array<h2d.Object<Dynamic>> = cast this.sbAlcovesTorches.children;
            var length2: Int = sbAlcovesTorchesChildren.length;
            for (var6 in 0...length2) {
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
        for (s in this.sprites) {
            if (s != null && s.parent != null) {
                s.parent.removeChild(s);
            }
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelFire);
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }

    public static function __anon_32797(outPlats: __ClosureCtx_18419, horizonY: Float, this_: Float, fromDepth: Float): Void {
        var highest: Int = (switch (outPlats) { case __ClosureCtx_18419.Ctx(_, __param, _): __param; }) - 192;
        var fxLevelFire: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
        var var50: Int = 0;
        while (true) {
            var length2: Int = (switch (outPlats) { case __ClosureCtx_18419.Ctx(__param, _, _): __param; }).length;
            if (var50 >= length2) {
                break;
            }
            var plat: DecoPlatform = (switch (outPlats) { case __ClosureCtx_18419.Ctx(__param, _, _): __param; })[var50];
            var50++;
            var var9: Int = plat.cy;
            if (plat.cy * 24 < highest) {
                continue;
            }
            var rng2: Rand = (switch (outPlats) { case __ClosureCtx_18419.Ctx(_, _, __param): __param; }).rng;
            var seed2: Float = rng2.seed;
            var var56: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var56;
            var9 = Std.int(var56);
            var9 = var9 & 1073741823;
            var9 = var9 % 10007;
            var scrollX: Float = (this_ - horizonY) * (var9 / 10007.0) + horizonY;
            var p: Parallax = (switch (outPlats) { case __ClosureCtx_18419.Ctx(_, _, __param): __param; }).createParallax(Const.DP_BACKGROUND, scrollX, 1.0);
            var rng3: Rand = (switch (outPlats) { case __ClosureCtx_18419.Ctx(_, _, __param): __param; }).rng;
            var platCx: Float = plat.cx;
            var9 = plat.cx;
            var var67: Float = plat.cx + plat.wid;
            var seed3: Float = rng3.seed;
            var var70: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var70;
            var9 = Std.int(var70);
            var9 = var9 & 1073741823;
            var9 = var9 % 10007;
            var var78: Float = (platCx + var9 / 10007.0 * (var67 - platCx)) * 24.0;
            var9 = plat.cy;
            var9 = plat.cy + 1;
            var9 *= 24;
            var min2: Float = Math.min(var9, fromDepth);
            var rng4: Rand = (switch (outPlats) { case __ClosureCtx_18419.Ctx(_, _, __param): __param; }).rng;
            var seed4: Float = rng4.seed;
            var var87: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var87;
            var9 = Std.int(var87);
            var9 = var9 & 1073741823;
            var9 = var9 % 10007;
            var var90: Float = var9 / 10007.0;
            p.posChanged = true;
            p.x = var78;
            p.posChanged = true;
            p.y = min2 - (2.0 + var90 * 6.0) * 24.0 * (1.0 - scrollX * scrollX);
            if (fxLevelFire != null) {
                var e: HSprite = new HSprite(fxLevelFire, "fxWillo/fxWillo", 0, null);
                if (p != null) {
                    p.addChild(e);
                }
                var ePivot: SpritePivot = e.pivot;
                ePivot.centerFactorX = 0.0;
                ePivot.centerFactorY = 0.0;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                if (null != null) {
                    e.smooth = null;
                }
                e.get_anim().play("fxWillo/fxWillo", 99999, null);
                var ePivot2: SpritePivot = e.pivot;
                ePivot2.centerFactorX = 0.5;
                ePivot2.centerFactorY = 1.0;
                ePivot2.usingFactor = true;
                ePivot2.isUndefined = false;
                var var115: Float = scrollX * scrollX * scrollX;
                e.posChanged = true;
                e.scaleX = var115;
                e.posChanged = true;
                e.scaleY = var115;
                e.get_anim().unsync();
                var anim: AnimManager = e.get_anim();
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = 0.5;
                }
                (cast e.addShader(new GradientHiLo(58845, 16777215, null)) : GradientHiLo);
            }
        }
    }
}
