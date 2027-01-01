// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoFlags;
import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
import shader.NormalMap;

class BeholderPit extends BiomeDisp {
    public var biome: String;
    public var sbAlcovesTorches: HSpriteBatch;
    public var smallDoorTiles: Array<{ var space: Int; var tile: String; }>;
    public var sprites: Array<HSprite>;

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
        var nativeArray: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
        nativeArray[0] = cast { tile: "smallDoor", space: 3 };
        this.smallDoorTiles = cast hl.types.ArrayObj.alloc(nativeArray);
        this.sprites = ([] : Array<HSprite>);
    }

    public override function render(): Void {
        super.render();
        this.groupMainProps.invalidate();
    }

    public override function decorateRoom(r: Room): Void {
        var rpOwner = this;
        super.decorateRoom(r);
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: 1160175, outer: 63231, animationTextureMask: hxd.Res.rgbCloud.toTexture(), animationSpeed: 0.049999999999999996 }];
        var glowShader: GlowKey = new GlowKey(colorsData);
        var normalShader: NormalMap = new NormalMap(this.level.norm);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int = r.x + m.cx;
            var mcy: Int = r.y + m.cy;
            var mCustomId: String = m.customId;
            if (mCustomId != null) {
                switch (mCustomId) {
                    case "CemBuilding":
                        {
                        var dpRoomWallsBg: Int = Const.DP_ROOM_WALLS_BG;
                        var hSprite: HSprite = rpOwner.level.slib.h_get("buildingTop", 0.0, 1.0);
                        hSprite.blendMode = h2d.BlendMode.None;
                        hSprite.x = mcx * 24;
                        hSprite.y = mcy * 24;
                        var addShader2: hxsl.Shader = hSprite.addShader(normalShader);
                        (cast addShader2 : NormalMap);
                        var addShader3: hxsl.Shader = hSprite.addShader(glowShader);
                        (cast addShader3 : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(hSprite, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(hSprite, dpRoomWallsBg);
                        rpOwner.sprites.push(hSprite);
                        }
                        {
                        var dpRoomWallsBg2: Int = Const.DP_ROOM_WALLS_BG;
                        var hSprite2: HSprite = rpOwner.level.slib.h_get("buildingBot", 0.0, 0.0);
                        hSprite2.blendMode = h2d.BlendMode.None;
                        hSprite2.x = mcx * 24;
                        hSprite2.y = mcy * 24;
                        var addShader4: hxsl.Shader = hSprite2.addShader(normalShader);
                        (cast addShader4 : NormalMap);
                        var addShader5: hxsl.Shader = hSprite2.addShader(glowShader);
                        (cast addShader5 : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(hSprite2, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(hSprite2, dpRoomWallsBg2);
                        rpOwner.sprites.push(hSprite2);
                        }
                        var x: Int = Std.int((mcx + m.width - 14.5) * 24.0);
                        var dpRoomWallsBg3: Int = Const.DP_ROOM_WALLS_BG;
                        var e: HSprite = rpOwner.level.slib.h_get("buildingTop", 1.0, 1.0);
                        e.blendMode = h2d.BlendMode.None;
                        e.x = x;
                        e.y = mcy * 24;
                        var addShader6: hxsl.Shader = e.addShader(normalShader);
                        (cast addShader6 : NormalMap);
                        var addShader7: hxsl.Shader = e.addShader(glowShader);
                        (cast addShader7 : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(e, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(e, dpRoomWallsBg3);
                        rpOwner.sprites.push(e);
                        e.scaleX = -1.0;
                        (cast e.getShader(NormalMap) : NormalMap).scale.x = -1.0;
                    var x2 = Std.int(((mcx + m.width - 5) * 24 : Float));
                        var dpRoomWallsBg4: Int = Const.DP_ROOM_WALLS_BG;
                        e = rpOwner.level.slib.h_get("buildingBot", 1.0, 0.0);
                        e.blendMode = h2d.BlendMode.None;
                        e.x = x2;
                        e.y = mcy * 24;
                        var addShader8: hxsl.Shader = e.addShader(normalShader);
                        (cast addShader8 : NormalMap);
                        var addShader9: hxsl.Shader = e.addShader(glowShader);
                        (cast addShader9 : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(e, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(e, dpRoomWallsBg4);
                        rpOwner.sprites.push(e);
                        e.scaleX = -1.0;
                        (cast e.getShader(NormalMap) : NormalMap).scale.x = -1.0;
                        e = this.level.slib.h_get("buildingInterior", 0.5, 1.0);
                        e.blendMode = h2d.BlendMode.None;
                        var x3: Float = Std.int((mcx + m.width * 0.5) * 24.0);
                        e.x = x3;
                    e.y = (mcy + m.height) * 24;
                        var addShader10: hxsl.Shader = e.addShader(new NormalMap(this.level.norm));
                        (cast addShader10 : NormalMap);
                        this.level.lDisp.applyLayerConf(e, "MainBackWalls");
                        this.level.scroller.addChildAt(e, Const.DP_ROOM_WALLS);
                        this.sprites.push(e);
                    super.addCauldronBrasero(Std.int((mcx + m.width * 0.5 - 5.0) * 24.0), (mcy + m.height) * 24);
                    super.addCauldronBrasero(Std.int((mcx + m.width * 0.5 + 5.0) * 24.0), (mcy + m.height) * 24);
                    case "botLeft":
                        var dpRoomWalls: Int = Const.DP_ROOM_WALLS;
                        var hSprite3: HSprite = rpOwner.level.slib.h_get("botLeft", 0.0, 0.0);
                        hSprite3.blendMode = h2d.BlendMode.None;
                        hSprite3.x = mcx * 24;
                        hSprite3.y = mcy * 24;
                        (cast hSprite3.addShader(normalShader) : NormalMap);
                        (cast hSprite3.addShader(glowShader) : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(hSprite3, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(hSprite3, dpRoomWalls);
                        rpOwner.sprites.push(hSprite3);
                    case "botRight":
                        var dpRoomWalls2: Int = Const.DP_ROOM_WALLS;
                        var hSprite4: HSprite = rpOwner.level.slib.h_get("botRight", 0.0, 0.0);
                        hSprite4.blendMode = h2d.BlendMode.None;
                        hSprite4.x = mcx * 24;
                        hSprite4.y = mcy * 24;
                        (cast hSprite4.addShader(normalShader) : NormalMap);
                        (cast hSprite4.addShader(glowShader) : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(hSprite4, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(hSprite4, dpRoomWalls2);
                        rpOwner.sprites.push(hSprite4);
                    case "fluid":
                        var dpRoomMainBack: Int = Const.DP_ROOM_MAIN_BACK;
                        var hSprite5: HSprite = rpOwner.level.slib.h_get("fluid", 0.0, 0.0);
                        hSprite5.blendMode = h2d.BlendMode.None;
                        hSprite5.x = mcx * 24;
                        hSprite5.y = mcy * 24;
                        (cast hSprite5.addShader(normalShader) : NormalMap);
                        (cast hSprite5.addShader(glowShader) : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(hSprite5, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(hSprite5, dpRoomMainBack);
                        rpOwner.sprites.push(hSprite5);
                    case "mid":
                        var dpRoomWalls3: Int = Const.DP_ROOM_WALLS;
                        var hSprite6: HSprite = rpOwner.level.slib.h_get("mid", 0.0, 0.0);
                        hSprite6.blendMode = h2d.BlendMode.None;
                        hSprite6.x = mcx * 24;
                        hSprite6.y = mcy * 24;
                        (cast hSprite6.addShader(normalShader) : NormalMap);
                        (cast hSprite6.addShader(glowShader) : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(hSprite6, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(hSprite6, dpRoomWalls3);
                        rpOwner.sprites.push(hSprite6);
                    case "topLeft":
                        var dpRoomWalls4: Int = Const.DP_ROOM_WALLS;
                        var hSprite7: HSprite = rpOwner.level.slib.h_get("topLeft", 0.0, 0.0);
                        hSprite7.blendMode = h2d.BlendMode.None;
                        hSprite7.x = mcx * 24;
                        hSprite7.y = mcy * 24;
                        (cast hSprite7.addShader(normalShader) : NormalMap);
                        (cast hSprite7.addShader(glowShader) : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(hSprite7, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(hSprite7, dpRoomWalls4);
                        rpOwner.sprites.push(hSprite7);
                    case "topRight":
                        var dpRoomWalls5: Int = Const.DP_ROOM_WALLS;
                        var hSprite8: HSprite = rpOwner.level.slib.h_get("topRight", 0.0, 0.0);
                        hSprite8.blendMode = h2d.BlendMode.None;
                        hSprite8.x = mcx * 24;
                        hSprite8.y = mcy * 24;
                        (cast hSprite8.addShader(normalShader) : NormalMap);
                        (cast hSprite8.addShader(glowShader) : GlowKey);
                        rpOwner.level.lDisp.applyLayerConf(hSprite8, "MainBackWalls");
                        rpOwner.level.scroller.addChildAt(hSprite8, dpRoomWalls5);
                        rpOwner.sprites.push(hSprite8);
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (DecoFlags.has(z.gFlags, Collision) || !z.hasGround) {
            return;
        }
        if (DecoFlags.has(z.gFlags, BgWall) && !DecoFlags.has(z.flags, BgWallHole)) {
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
        var i: Int = 0;
        if (i < 0 || !levelSlib.groups.exists("pillar") || (levelSlib.groups.get("pillar") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "pillar";
        }
        var frame: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("pillar") : LibGroup).frames.length);
        var t: h2d.Tile = this.level.slib.getTile("pillar", frame, 0.5, 1.0, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        super.addPixelTile(this.groupBackWallProps, t, px, py, DecoFlags.mask(WallUsed, GroundUsed), null, null, null, null, null);
        if (fxLevelCandle != null && frame > 1) {
            var sbAlcovesTorches: HSpriteBatch = this.sbAlcovesTorches;
            var group: String = "fxCandlePillar_" + frame;
            var fx: HSpriteBE = fxLevelCandle.hbe_get(sbAlcovesTorches, group);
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
                animManager.stack[animManager.stack.length - 1].speed = 0.25;
            }
            super.addDecoLight(px, py - 24, "Lantern");
        }
    }

    public function addVault(z: DecoZone): Void {
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        if ((0:Int) < (0:Int) || !levelSlib.groups.exists("vault") || (levelSlib.groups.get("vault") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "vault";
        }
        var frame: Int = (rngRandom == null ? Std.random : rngRandom)((levelSlib.groups.get("vault") : LibGroup).frames.length);
        var t: h2d.Tile = this.level.slib.getTile("vault", frame, 0.5, 1.0, null);
        var px: Float = (z.xmax + z.xmin) * 0.5 * 24.0;
        var py: Int = z.ymax * 24;
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        super.addPixelTile(this.groupBackWallProps, t, px, py, DecoFlags.mask(WallUsed, GroundUsed), null, null, null, null, null);
        if (fxLevelCandle != null && frame == 0) {
            var sbAlcovesTorches: HSpriteBatch = this.sbAlcovesTorches;
            var fx: HSpriteBE = fxLevelCandle.hbe_get(sbAlcovesTorches, "fxCandleVault");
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
                animManager.stack[animManager.stack.length - 1].speed = 0.25;
            }
            super.addDecoLight(px, py - 24, "Lantern");
        }
    }

    public function addSmallDoors(z: DecoZone): Void {
        var d: { var space: Int; var tile: String; } = this.rng.arrayPick(cast this.smallDoorTiles);
        var ndoors: Int = Std.int((z.xmax - z.xmin) / d.space);
        if (ndoors == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile(d.tile, 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - ndoors * tile.width) / (ndoors + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 48;
        for (i in 0...ndoors) {
            var doorX: Int = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            if (i < ndoors - 1) {
                var lightX: Int = doorX + (Std.int(tile.width + margin) >> 1);
                super.addTorch(lightX, lightY, null);
            }
            super.addPixelTile(this.groupBackWallProps, tile, doorX, floorY, DecoFlags.mask(WallUsed), null, null, null, null, null);
        }
    }

    public function addAlcoves(z: DecoZone): Void {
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
            var levelSlib: SpriteLib = this.level.slib;
            var rngRandom: ((Int) -> Int) = this.rng.random;
            var zero: Int = 0;
            if (zero < 0 || !levelSlib.groups.exists("alcove") || (levelSlib.groups.get("alcove") : LibGroup).frames.length <= zero) {
                throw "Unknown group " + "alcove";
            }
            var rngRandom2: ((Int) -> Int) = (rngRandom == null ? Std.random : rngRandom);
            var frame: Int = rngRandom2((levelSlib.groups.get("alcove") : LibGroup).frames.length);
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            var px: Int = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            var t: h2d.Tile = super.addPixelTile(this.groupBackWallProps, tile, px, floorY, DecoFlags.mask(WallUsed, GroundUsed), null, null, null, null, null);
            if (t == null) {
                continue;
            }
            if (fxLevelCandle != null) {
                var sbAlcovesTorches: HSpriteBatch = this.sbAlcovesTorches;
                var fxName: String = "fxCandleAlcoveMedium_" + frame;
                if (sbAlcovesTorches.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                    sbAlcovesTorches.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                }
                var fx: HSpriteBE = new HSpriteBE(sbAlcovesTorches, fxLevelCandle, fxName, 0);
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
                fx._animManager.play(fxName, 99999, null);
                fxPivot = fx.pivot;
                fxPivot.centerFactorX = 0.5;
                fxPivot.centerFactorY = 1.0;
                fxPivot.usingFactor = true;
                fxPivot.isUndefined = false;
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
                var am: AnimManager = fx._animManager;
                if (!am.destroyed && am.stack.length > 0) {
                    am.stack[am.stack.length - 1].speed = 0.25;
                }
            }
            super.addDecoLight(px, floorY - 24, "Lantern");
        }
    }

    public function addCandleBones(z: DecoZone): Void {
        var n: Int = Std.int((z.xmax - z.xmin) / 4.0);
        if (n == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("candleBones", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - n * tile.width) / (n + 1);
        var floorY: Int = z.ymax * 24;
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        for (i in 0...n) {
            var candleX: Int = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            super.addPixelTile(this.groupMainProps, tile, candleX, floorY, DecoFlags.mask(WallUsed, GroundUsed), null, null, null, null, null);
            if (fxLevelCandle != null) {
                var sbAlcovesTorches: HSpriteBatch;
                sbAlcovesTorches = this.sbAlcovesTorches;
                var fx: HSpriteBE = fxLevelCandle.hbe_get(sbAlcovesTorches, "fxCandleBones");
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
                var fxPivot2: SpritePivot = fx.pivot;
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
                var animManager: AnimManager = fx._animManager;
                if (!animManager.destroyed && animManager.stack.length > 0) {
                    animManager.stack[animManager.stack.length - 1].speed = 0.25;
                }
                super.addDecoLight(candleX, floorY - 24, "Candle");
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.biomeCemetery(this.biomeFxColor, this.lmap.infos.id == Data.LevelKind.Cemetery);
    }

    public override function clear(): Void {
        super.clear();
        if (this.sbAlcovesTorches != null) {
            var sbAlcovesTorchesChildren: Array<h2d.Object> = cast this.sbAlcovesTorches.children;
            var length: Int = sbAlcovesTorchesChildren.length;
            for (i in 0...length) {
                var e: h2d.Object = sbAlcovesTorchesChildren[i];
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
        for (s in this.sprites) {
            if (s != null && s.parent != null) {
                s.parent.removeChild(s);
            }
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }
}
