// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.JunkMode;
import level.LevelMap;
import level.Room;
import level.BiomeDisp;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var var34: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
        var34[0] = cast { tile: "smallDoor", space: 3 };
        this.smallDoorTiles = cast hl.types.ArrayObj.alloc(var34);
        this.sprites = ([] : Array<HSprite>);
    }

    public override function render(): Void {
        super.render();
        this.groupMainProps.invalidate();
    }

    public override function decorateRoom(r: Room): Void {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        super.decorateRoom(r);
        var var5: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var5[0] = cast { inner: 1160175, outer: 63231, animationTextureMask: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture(), animationSpeed: 0.049999999999999996 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var5);
        var glowShader: GlowKey = new GlowKey(colorsData);
        var normalShader: NormalMap = new NormalMap(this.level.norm);
        for (m in r.getMarkersOfType("CustomDeco")) {
            var mcx: Int;
            mcx = r.x + m.cx;
            var mcy: Int;
            mcy = r.y + m.cy;
            var mCustomId: String;
            mCustomId = m.customId;
            if (mCustomId != null) {
                var var118: Int;
                var var120: Null<Float>;
                var var34: Null<Float>;
                var hSprite: HSprite;
                var pivot2: SpritePivot;
                var addShader2: hxsl.Shader;
                var addShader3: hxsl.Shader;
                var var138: Int;
                var var140: Null<Float>;
                var var142: Null<Float>;
                var hSprite2: HSprite;
                var pivot3: SpritePivot;
                var addShader4: hxsl.Shader;
                var addShader5: hxsl.Shader;
                var var182: Int;
                var var47: Int;
                var var185: Null<Float>;
                var var187: Null<Float>;
                var e: HSprite;
                var ePivot: SpritePivot;
                var addShader6: hxsl.Shader;
                var addShader7: hxsl.Shader;
                var shader2: hxsl.Shader;
                var var224: NormalMap;
                var scale__2: h3d.Vector;
                var var57: Int;
                var var226: Float;
                var var58: Int;
                var var228: Null<Float>;
                var var63: Null<Float>;
                var ePivot2: SpritePivot;
                var addShader8: hxsl.Shader;
                var addShader9: hxsl.Shader;
                var shader3: hxsl.Shader;
                var var264: NormalMap;
                var scale__3: h3d.Vector;
                var var268: Null<Float>;
                var var71: Null<Float>;
                var ePivot3: SpritePivot;
                var var289: Float;
                var var69: Int;
                var addShader10: hxsl.Shader;
                var var76: Int;
                var var329: Int;
                var var331: Null<Float>;
                var var333: Null<Float>;
                var hSprite3: HSprite;
                var pivot4: SpritePivot;
                var var369: Int;
                var var371: Null<Float>;
                var var373: Null<Float>;
                var hSprite4: HSprite;
                var pivot5: SpritePivot;
                var var409: Int;
                var var411: Null<Float>;
                var var413: Null<Float>;
                var hSprite5: HSprite;
                var pivot6: SpritePivot;
                var var449: Int;
                var var451: Null<Float>;
                var var453: Null<Float>;
                var hSprite6: HSprite;
                var pivot7: SpritePivot;
                var var489: Int;
                var var491: Null<Float>;
                var var493: Null<Float>;
                var hSprite7: HSprite;
                var pivot8: SpritePivot;
                var var530: Int;
                var var532: Null<Float>;
                var var534: Null<Float>;
                var hSprite8: HSprite;
                var pivot9: SpritePivot;
                switch (mCustomId) {
                    case "CemBuilding":
                        var118 = Const.DP_ROOM_WALLS_BG;
                        var120 = 0.0;
                        var34 = 1.0;
                        if (var34 == null) {
                            var34 = 0.0;
                        }
                        if (var120 == null) {
                            var120 = 0.0;
                        }
                        hSprite = new HSprite(this.level.slib, "buildingTop", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(hSprite);
                        }
                        pivot2 = hSprite.pivot;
                        pivot2.centerFactorX = cast(var120, Float);
                        pivot2.centerFactorY = cast(var34, Float);
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                        if (__dcNs != null) {
                            hSprite.smooth = __dcNs;
                        }
                        hSprite.blendMode = h2d.BlendMode.None;
                        hSprite.posChanged = true;
                        hSprite.x = mcx * 24;
                        hSprite.posChanged = true;
                        hSprite.y = mcy * 24;
                        addShader2 = hSprite.addShader(normalShader);
                        (cast addShader2 : NormalMap);
                        addShader3 = hSprite.addShader(glowShader);
                        (cast addShader3 : GlowKey);
                        this.level.lDisp.applyLayerConf(hSprite, "MainBackWalls");
                        this.level.scroller.addChildAt(hSprite, var118);
                        this.sprites.push(hSprite);
                        var138 = Const.DP_ROOM_WALLS_BG;
                        var140 = 0.0;
                        var142 = 0.0;
                        if (var142 == null) {
                            var142 = 0.0;
                        }
                        if (var140 == null) {
                            var140 = 0.0;
                        }
                        hSprite2 = new HSprite(this.level.slib, "buildingBot", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(hSprite2);
                        }
                        pivot3 = hSprite2.pivot;
                        pivot3.centerFactorX = cast(var140, Float);
                        pivot3.centerFactorY = cast(var142, Float);
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                        if (__dcNs != null) {
                            hSprite2.smooth = __dcNs;
                        }
                        hSprite2.blendMode = h2d.BlendMode.None;
                        hSprite2.posChanged = true;
                        hSprite2.x = mcx * 24;
                        hSprite2.posChanged = true;
                        hSprite2.y = mcy * 24;
                        addShader4 = hSprite2.addShader(normalShader);
                        (cast addShader4 : NormalMap);
                        addShader5 = hSprite2.addShader(glowShader);
                        (cast addShader5 : GlowKey);
                        this.level.lDisp.applyLayerConf(hSprite2, "MainBackWalls");
                        this.level.scroller.addChildAt(hSprite2, var138);
                        this.sprites.push(hSprite2);
                        var182 = Std.int((mcx + m.width - 14.5) * 24.0);
                        var47 = Const.DP_ROOM_WALLS_BG;
                        var185 = 1.0;
                        var187 = 1.0;
                        if (var187 == null) {
                            var187 = 0.0;
                        }
                        if (var185 == null) {
                            var185 = 0.0;
                        }
                        e = new HSprite(this.level.slib, "buildingTop", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(e);
                        }
                        ePivot = e.pivot;
                        ePivot.centerFactorX = cast(var185, Float);
                        ePivot.centerFactorY = cast(var187, Float);
                        ePivot.usingFactor = true;
                        ePivot.isUndefined = false;
                        if (__dcNs != null) {
                            e.smooth = __dcNs;
                        }
                        e.blendMode = h2d.BlendMode.None;
                        e.posChanged = true;
                        e.x = var182;
                        e.posChanged = true;
                        e.y = mcy * 24;
                        addShader6 = e.addShader(normalShader);
                        (cast addShader6 : NormalMap);
                        addShader7 = e.addShader(glowShader);
                        (cast addShader7 : GlowKey);
                        this.level.lDisp.applyLayerConf(e, "MainBackWalls");
                        this.level.scroller.addChildAt(e, var47);
                        this.sprites.push(e);
                        e.posChanged = true;
                        e.scaleX = -1.0;
                        shader2 = e.getShader(NormalMap);
                        var224 = (cast shader2 : NormalMap);
                        scale__2 = var224.scale__;
                        var224.scale__.x = -1.0;
                        var57 = mcx + m.width;
                        var57 -= 5;
                        var57 *= 24;
                        var226 = var57;
                        var57 = Std.int(var226);
                        var58 = Const.DP_ROOM_WALLS_BG;
                        var228 = 1.0;
                        var63 = 0.0;
                        if (var63 == null) {
                            var63 = 0.0;
                        }
                        if (var228 == null) {
                            var228 = 0.0;
                        }
                        e = new HSprite(this.level.slib, "buildingBot", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(e);
                        }
                        ePivot2 = e.pivot;
                        ePivot2.centerFactorX = cast(var228, Float);
                        ePivot2.centerFactorY = cast(var63, Float);
                        ePivot2.usingFactor = true;
                        ePivot2.isUndefined = false;
                        if (__dcNs != null) {
                            e.smooth = __dcNs;
                        }
                        e.blendMode = h2d.BlendMode.None;
                        e.posChanged = true;
                        e.x = var57;
                        e.posChanged = true;
                        e.y = mcy * 24;
                        addShader8 = e.addShader(normalShader);
                        (cast addShader8 : NormalMap);
                        addShader9 = e.addShader(glowShader);
                        (cast addShader9 : GlowKey);
                        this.level.lDisp.applyLayerConf(e, "MainBackWalls");
                        this.level.scroller.addChildAt(e, var58);
                        this.sprites.push(e);
                        e.posChanged = true;
                        e.scaleX = -1.0;
                        shader3 = e.getShader(NormalMap);
                        var264 = (cast shader3 : NormalMap);
                        scale__3 = var264.scale__;
                        var264.scale__.x = -1.0;
                        var268 = 0.5;
                        var71 = 1.0;
                        if (var71 == null) {
                            var71 = 0.0;
                        }
                        if (var268 == null) {
                            var268 = 0.0;
                        }
                        e = new HSprite(this.level.slib, "buildingInterior", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(e);
                        }
                        ePivot3 = e.pivot;
                        ePivot3.centerFactorX = cast(var268, Float);
                        ePivot3.centerFactorY = cast(var71, Float);
                        ePivot3.usingFactor = true;
                        ePivot3.isUndefined = false;
                        if (__dcNs != null) {
                            e.smooth = __dcNs;
                        }
                        e.blendMode = h2d.BlendMode.None;
                        var289 = Std.int((mcx + m.width * 0.5) * 24.0);
                        e.posChanged = true;
                        e.x = var289;
                        e.posChanged = true;
                        var69 = mcy + m.height;
                        var69 *= 24;
                        e.y = var69;
                        addShader10 = e.addShader(new NormalMap(this.level.norm));
                        (cast addShader10 : NormalMap);
                        this.level.lDisp.applyLayerConf(e, "MainBackWalls");
                        this.level.scroller.addChildAt(e, Const.DP_ROOM_WALLS);
                        this.sprites.push(e);
                        var69 = Std.int((mcx + m.width * 0.5 - 5.0) * 24.0);
                        var76 = mcy + m.height;
                        var76 *= 24;
                        super.addCauldronBrasero(var69, var76, true, null);
                        var69 = Std.int((mcx + m.width * 0.5 + 5.0) * 24.0);
                        var76 = mcy + m.height;
                        var76 *= 24;
                        super.addCauldronBrasero(var69, var76, true, null);
                    case "botLeft":
                        var329 = Const.DP_ROOM_WALLS;
                        var331 = 0.0;
                        var333 = 0.0;
                        if (var333 == null) {
                            var333 = 0.0;
                        }
                        if (var331 == null) {
                            var331 = 0.0;
                        }
                        hSprite3 = new HSprite(this.level.slib, "botLeft", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(hSprite3);
                        }
                        pivot4 = hSprite3.pivot;
                        pivot4.centerFactorX = cast(var331, Float);
                        pivot4.centerFactorY = cast(var333, Float);
                        pivot4.usingFactor = true;
                        pivot4.isUndefined = false;
                        if (__dcNs != null) {
                            hSprite3.smooth = __dcNs;
                        }
                        hSprite3.blendMode = h2d.BlendMode.None;
                        hSprite3.posChanged = true;
                        hSprite3.x = mcx * 24;
                        hSprite3.posChanged = true;
                        hSprite3.y = mcy * 24;
                        (cast hSprite3.addShader(normalShader) : NormalMap);
                        (cast hSprite3.addShader(glowShader) : GlowKey);
                        this.level.lDisp.applyLayerConf(hSprite3, "MainBackWalls");
                        this.level.scroller.addChildAt(hSprite3, var329);
                        this.sprites.push(hSprite3);
                    case "botRight":
                        var369 = Const.DP_ROOM_WALLS;
                        var371 = 0.0;
                        var373 = 0.0;
                        if (var373 == null) {
                            var373 = 0.0;
                        }
                        if (var371 == null) {
                            var371 = 0.0;
                        }
                        hSprite4 = new HSprite(this.level.slib, "botRight", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(hSprite4);
                        }
                        pivot5 = hSprite4.pivot;
                        pivot5.centerFactorX = cast(var371, Float);
                        pivot5.centerFactorY = cast(var373, Float);
                        pivot5.usingFactor = true;
                        pivot5.isUndefined = false;
                        if (__dcNs != null) {
                            hSprite4.smooth = __dcNs;
                        }
                        hSprite4.blendMode = h2d.BlendMode.None;
                        hSprite4.posChanged = true;
                        hSprite4.x = mcx * 24;
                        hSprite4.posChanged = true;
                        hSprite4.y = mcy * 24;
                        (cast hSprite4.addShader(normalShader) : NormalMap);
                        (cast hSprite4.addShader(glowShader) : GlowKey);
                        this.level.lDisp.applyLayerConf(hSprite4, "MainBackWalls");
                        this.level.scroller.addChildAt(hSprite4, var369);
                        this.sprites.push(hSprite4);
                    case "fluid":
                        var409 = Const.DP_ROOM_MAIN_BACK;
                        var411 = 0.0;
                        var413 = 0.0;
                        if (var413 == null) {
                            var413 = 0.0;
                        }
                        if (var411 == null) {
                            var411 = 0.0;
                        }
                        hSprite5 = new HSprite(this.level.slib, "fluid", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(hSprite5);
                        }
                        pivot6 = hSprite5.pivot;
                        pivot6.centerFactorX = cast(var411, Float);
                        pivot6.centerFactorY = cast(var413, Float);
                        pivot6.usingFactor = true;
                        pivot6.isUndefined = false;
                        if (__dcNs != null) {
                            hSprite5.smooth = __dcNs;
                        }
                        hSprite5.blendMode = h2d.BlendMode.None;
                        hSprite5.posChanged = true;
                        hSprite5.x = mcx * 24;
                        hSprite5.posChanged = true;
                        hSprite5.y = mcy * 24;
                        (cast hSprite5.addShader(normalShader) : NormalMap);
                        (cast hSprite5.addShader(glowShader) : GlowKey);
                        this.level.lDisp.applyLayerConf(hSprite5, "MainBackWalls");
                        this.level.scroller.addChildAt(hSprite5, var409);
                        this.sprites.push(hSprite5);
                    case "mid":
                        var449 = Const.DP_ROOM_WALLS;
                        var451 = 0.0;
                        var453 = 0.0;
                        if (var453 == null) {
                            var453 = 0.0;
                        }
                        if (var451 == null) {
                            var451 = 0.0;
                        }
                        hSprite6 = new HSprite(this.level.slib, "mid", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(hSprite6);
                        }
                        pivot7 = hSprite6.pivot;
                        pivot7.centerFactorX = cast(var451, Float);
                        pivot7.centerFactorY = cast(var453, Float);
                        pivot7.usingFactor = true;
                        pivot7.isUndefined = false;
                        if (__dcNs != null) {
                            hSprite6.smooth = __dcNs;
                        }
                        hSprite6.blendMode = h2d.BlendMode.None;
                        hSprite6.posChanged = true;
                        hSprite6.x = mcx * 24;
                        hSprite6.posChanged = true;
                        hSprite6.y = mcy * 24;
                        (cast hSprite6.addShader(normalShader) : NormalMap);
                        (cast hSprite6.addShader(glowShader) : GlowKey);
                        this.level.lDisp.applyLayerConf(hSprite6, "MainBackWalls");
                        this.level.scroller.addChildAt(hSprite6, var449);
                        this.sprites.push(hSprite6);
                    case "topLeft":
                        var489 = Const.DP_ROOM_WALLS;
                        var491 = 0.0;
                        var493 = 0.0;
                        if (var493 == null) {
                            var493 = 0.0;
                        }
                        if (var491 == null) {
                            var491 = 0.0;
                        }
                        hSprite7 = new HSprite(this.level.slib, "topLeft", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(hSprite7);
                        }
                        pivot8 = hSprite7.pivot;
                        pivot8.centerFactorX = cast(var491, Float);
                        pivot8.centerFactorY = cast(var493, Float);
                        pivot8.usingFactor = true;
                        pivot8.isUndefined = false;
                        if (__dcNs != null) {
                            hSprite7.smooth = __dcNs;
                        }
                        hSprite7.blendMode = h2d.BlendMode.None;
                        hSprite7.posChanged = true;
                        hSprite7.x = mcx * 24;
                        hSprite7.posChanged = true;
                        hSprite7.y = mcy * 24;
                        (cast hSprite7.addShader(normalShader) : NormalMap);
                        (cast hSprite7.addShader(glowShader) : GlowKey);
                        this.level.lDisp.applyLayerConf(hSprite7, "MainBackWalls");
                        this.level.scroller.addChildAt(hSprite7, var489);
                        this.sprites.push(hSprite7);
                    case "topRight":
                        var530 = Const.DP_ROOM_WALLS;
                        var532 = 0.0;
                        var534 = 0.0;
                        if (var534 == null) {
                            var534 = 0.0;
                        }
                        if (var532 == null) {
                            var532 = 0.0;
                        }
                        hSprite8 = new HSprite(this.level.slib, "topRight", 0, null);
                        if (__dcNp != null) {
                            __dcNp.addChild(hSprite8);
                        }
                        pivot9 = hSprite8.pivot;
                        pivot9.centerFactorX = cast(var532, Float);
                        pivot9.centerFactorY = cast(var534, Float);
                        pivot9.usingFactor = true;
                        pivot9.isUndefined = false;
                        if (__dcNs != null) {
                            hSprite8.smooth = __dcNs;
                        }
                        hSprite8.blendMode = h2d.BlendMode.None;
                        hSprite8.posChanged = true;
                        hSprite8.x = mcx * 24;
                        hSprite8.posChanged = true;
                        hSprite8.y = mcy * 24;
                        (cast hSprite8.addShader(normalShader) : NormalMap);
                        (cast hSprite8.addShader(glowShader) : GlowKey);
                        this.level.lDisp.applyLayerConf(hSprite8, "MainBackWalls");
                        this.level.scroller.addChildAt(hSprite8, var530);
                        this.sprites.push(hSprite8);
                    default:
                        continue;
                }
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
            var doorX: Int;
            doorX = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            if (i < ndoors - 1) {
                var lightX: Int;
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
        var fxLevelCandlePages: Array<h2d.Tile>;
        var var55: h2d.Tile;
        var fx: HSpriteBE;
        var fxPivot: SpritePivot;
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
            if (t == null) {
                continue;
            }
            if (fxLevelCandle != null) {
                sbAlcovesTorches2 = this.sbAlcovesTorches;
                var41 = frame;
                var116 = new hl.Ref(var41);
                var52 = Native.n6267_itos(var41, var116);
                var118 = "fxCandleAlcoveMedium_" + (@:privateAccess String.__alloc__(var52, var41));
                if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                    tile2 = sbAlcovesTorches2.tile;
                    fxLevelCandlePages = cast fxLevelCandle.pages;
                    var41 = 0;
                    var55 = fxLevelCandlePages[var41];
                    tile2.setTexture(var55.innerTex);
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
            var candleX: Int;
            candleX = Std.int(z.xmin * 24 + (margin + tile.width) * (i + 1) - (tile.width >> 1));
            super.addPixelTile(this.groupMainProps, tile, candleX, floorY, 786432, null, null, null, null, null);
            if (fxLevelCandle != null) {
                var sbAlcovesTorches2: HSpriteBatch;
                sbAlcovesTorches2 = this.sbAlcovesTorches;
                if (sbAlcovesTorches2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                    sbAlcovesTorches2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                }
                var fx: HSpriteBE;
                fx = new HSpriteBE(sbAlcovesTorches2, fxLevelCandle, "fxCandleBones", 0);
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
                fx._animManager.play("fxCandleBones", 99999, null);
                var fxPivot2: SpritePivot;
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
                var var124: AnimManager;
                var124 = fx._animManager;
                if (!var124.destroyed && var124.stack.length > 0) {
                    var124.stack[var124.stack.length - 1].speed = 0.25;
                }
                super.addDecoLight(candleX, floorY - 24, "Candle");
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        this.level.fx.biomeCemetery(this.biomeFxColor, this.lmap.infos.id == "Cemetery");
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
        for (s in this.sprites) {
            if (s != null && s.parent != null) {
                s.parent.removeChild(s);
            }
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }
}
