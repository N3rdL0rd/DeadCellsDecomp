// This file has been completely decompiled.
package level.disp;

import level.JunkMode;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.ScrollerMovementDirection;
import level.disp.DirtExtRectangleType;
import level.BiomeDisp;
import libs.heaps.Emitter;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.TileFlipMode;
import libs.misc.Color;
import libs.misc.Lib;
import libs.tilemap.Compare;
import libs.tilemap.CornerType;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import shader.Foggy;
import shader.GlowKey;

enum __ClosureCtx_18943 {
    Ctx(arg0: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, arg1: ParallaxEmitter, arg2: Float, arg3: Tumulus);
}

class Tumulus extends BiomeDisp {
    public var biome: String;
    public var glowShader: GlowKey;
    public var groupAlpha: StaticGeometryGroup;
    public var groupOutsideBackWalls: StaticGeometryGroup;
    public var cloudGroups: Array<ParallaxGroup>;
    public var godrayLayer: h2d.Object<Dynamic>;
    public var godrayLayerSb: HSpriteBatch;
    public var rainLayer: h2d.Object<Dynamic>;
    public var rainLayerSb: HSpriteBatch;
    public var windLayer: h2d.Object<Dynamic>;
    public var windLayerSb: HSpriteBatch;
    public var sbNormalProps: HSpriteBatch;
    public var startingRectTopOutlineTumulus: Array<Rectangle>;

    public function new(p: pr.Level, m: LevelMap, biome: String) {
        this.startingRectTopOutlineTumulus = ([] : Array<Rectangle>);
        super(p, m, (cast Data.level.byId.get("Tumulus") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        this.biome = biome;
        this.junkMode = JunkMode.InsideOutside;
        this.groupOutsideBackWalls = new StaticGeometryGroup([this.level.slib], null);
        super.applyGroupLayerConf(this.groupOutsideBackWalls, "MainBackWalls");
        super.addGroupToScroller(this.groupOutsideBackWalls, Const.DP_ROOM_WALLS_BG);
        this.groupAlpha = new StaticGeometryGroup([this.level.slib], null);
        this.groupAlpha.setBlendMode(h2d.BlendMode.Alpha);
        super.addGroupToScroller(this.groupAlpha, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupAlpha, ScrollerMovementDirection.Under);
        super.moveGroupInScroller(this.groupBackProps, ScrollerMovementDirection.Under);
        this.fxTorch = "fxTorchGreen";
        this.fxCauldron = "fxTorchBlue";
        this.fxBrasero = "fxTorchYellow";
        var var88: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var88[0] = cast { inner: cast(this.lmap.infos.props.propsInnerGlow, Int), outer: this.lmap.infos.props.propsOuterGlow };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var88);
        this.glowShader = new GlowKey(colorsData);
        this.groupBackWallProps.addShader(this.glowShader);
        this.godrayLayer = new h2d.Object<Dynamic>(null);
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.godrayLayerSb = new HSpriteBatch(assetsFx3.pages[0], this.godrayLayer);
        this.godrayLayerSb.blendMode = h2d.BlendMode.Add;
        this.godrayLayerSb.hasRotationScale = true;
        this.rainLayer = new h2d.Object<Dynamic>(null);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.rainLayerSb = new HSpriteBatch(assetsFx.pages[0], this.rainLayer);
        this.rainLayerSb.blendMode = h2d.BlendMode.Add;
        this.rainLayerSb.hasRotationScale = true;
        this.level.scroller.addChildAt(this.rainLayer, Const.DP_ROOM_WALLS_BG);
        var fxLevelWind: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelWind);
        this.windLayer = new h2d.Object<Dynamic>(null);
        if (fxLevelWind.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.windLayerSb = new HSpriteBatch(fxLevelWind.pages[0], this.windLayer);
        this.windLayerSb.blendMode = h2d.BlendMode.Add;
        this.windLayerSb.hasRotationScale = true;
        this.level.scroller.addChildAt(this.windLayer, Const.DP_BACKGROUND);
        this.level.scroller.over(this.windLayer);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbNormalProps = new HSpriteBatch(assetsFx2.pages[0], null);
        this.sbNormalProps.hasRotationScale = true;
        this.sbNormalProps.blendMode = h2d.BlendMode.None;
        this.level.scroller.addChildAt(this.sbNormalProps, Const.DP_ROOM_BACK_FX);
        this.bigFrontCornerMinHei = 15;
        if (this.lmap.id == "Tumulus") {
            var rainSound: hxd.res.Sound;
            var var215: Array<Room>;
            var startRoom: Room;
            var var232: Array<Room>;
            var endRoom: Room;
            var cxMin: Int;
            var cxMax: Int;
            var cyMin: Int;
            if (this.lmap != null) {
                if (this.lmap.rooms[0] != null) {
                    if (this.lmap.rooms[0].genData.specificBiome != null) {
                        if (this.lmap.rooms[0].genData.specificBiome != "TumulusInt") {
                            rainSound = tool.MusicManager.get("tumulus_rain", null);
                            var215 = ([] : Array<Room>);
                            for (var219 in this.lmap.rooms) {
                                if (var219.rTemplate == "TU_BasicEntrance") {
                                    var215.push(var219);
                                }
                            }
                            startRoom = var215[0];
                            var232 = ([] : Array<Room>);
                            for (var48 in this.lmap.rooms) {
                                if (var48.rTemplate == "TU_LastTeleport") {
                                    var232.push(var48);
                                }
                            }
                            endRoom = var232[0];
                            if (startRoom != null) {
                                cxMin = startRoom.x + startRoom.wid - 20;
                            } else {
                                cxMin = 0;
                            }
                            if (endRoom != null) {
                                cxMax = endRoom.x + endRoom.wid;
                            } else {
                                cxMax = this.lmap.wid;
                            }
                            cyMin = 0;
                            this.level.lAudio.addAmbientZone(rainSound, cxMin, cyMin, cxMax, this.lmap.hei, null);
                        }
                    } else {
                        rainSound = tool.MusicManager.get("tumulus_rain", null);
                        var215 = ([] : Array<Room>);
                        for (var219 in this.lmap.rooms) {
                            if (var219.rTemplate == "TU_BasicEntrance") {
                                var215.push(var219);
                            }
                        }
                        startRoom = var215[0];
                        var232 = ([] : Array<Room>);
                        for (var48 in this.lmap.rooms) {
                            if (var48.rTemplate == "TU_LastTeleport") {
                                var232.push(var48);
                            }
                        }
                        endRoom = var232[0];
                        if (startRoom != null) {
                            cxMin = startRoom.x + startRoom.wid - 20;
                        } else {
                            cxMin = 0;
                        }
                        if (endRoom != null) {
                            cxMax = endRoom.x + endRoom.wid;
                        } else {
                            cxMax = this.lmap.wid;
                        }
                        cyMin = 0;
                        this.level.lAudio.addAmbientZone(rainSound, cxMin, cyMin, cxMax, this.lmap.hei, null);
                    }
                } else {
                    rainSound = tool.MusicManager.get("tumulus_rain", null);
                    var215 = ([] : Array<Room>);
                    for (var219 in this.lmap.rooms) {
                        if (var219.rTemplate == "TU_BasicEntrance") {
                            var215.push(var219);
                        }
                    }
                    startRoom = var215[0];
                    var232 = ([] : Array<Room>);
                    for (var48 in this.lmap.rooms) {
                        if (var48.rTemplate == "TU_LastTeleport") {
                            var232.push(var48);
                        }
                    }
                    endRoom = var232[0];
                    if (startRoom != null) {
                        cxMin = startRoom.x + startRoom.wid - 20;
                    } else {
                        cxMin = 0;
                    }
                    if (endRoom != null) {
                        cxMax = endRoom.x + endRoom.wid;
                    } else {
                        cxMax = this.lmap.wid;
                    }
                    cyMin = 0;
                    this.level.lAudio.addAmbientZone(rainSound, cxMin, cyMin, cxMax, this.lmap.hei, null);
                }
            } else {
                rainSound = tool.MusicManager.get("tumulus_rain", null);
                var215 = ([] : Array<Room>);
                for (var219 in this.lmap.rooms) {
                    if (var219.rTemplate == "TU_BasicEntrance") {
                        var215.push(var219);
                    }
                }
                startRoom = var215[0];
                var232 = ([] : Array<Room>);
                for (var48 in this.lmap.rooms) {
                    if (var48.rTemplate == "TU_LastTeleport") {
                        var232.push(var48);
                    }
                }
                endRoom = var232[0];
                if (startRoom != null) {
                    cxMin = startRoom.x + startRoom.wid - 20;
                } else {
                    cxMin = 0;
                }
                if (endRoom != null) {
                    cxMax = endRoom.x + endRoom.wid;
                } else {
                    cxMax = this.lmap.wid;
                }
                cyMin = 0;
                this.level.lAudio.addAmbientZone(rainSound, cxMin, cyMin, cxMax, this.lmap.hei, null);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.groupAlpha.dispose();
        this.groupOutsideBackWalls.dispose();
        var godrayLayer2: h2d.Object<Dynamic> = this.godrayLayer;
        if (godrayLayer2 != null && godrayLayer2.parent != null) {
            godrayLayer2.parent.removeChild(godrayLayer2);
        }
        var rainLayer2: h2d.Object<Dynamic> = this.rainLayer;
        if (rainLayer2 != null && rainLayer2.parent != null) {
            rainLayer2.parent.removeChild(rainLayer2);
        }
        var sbNormalPropsChildren: Array<h2d.Object<Dynamic>> = cast this.sbNormalProps.children;
        var length2: Int = sbNormalPropsChildren.length;
        for (var9 in 0...length2) {
            var e: h2d.Object<Dynamic>;
            e = sbNormalPropsChildren[var9];
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        var sbNormalProps2: HSpriteBatch = this.sbNormalProps;
        if (sbNormalProps2 != null && sbNormalProps2.parent != null) {
            sbNormalProps2.parent.removeChild(sbNormalProps2);
        }
    }

    public override function render(): Void {
        super.render();
        if (this.lmap != null) {
            if (this.lmap.rooms[0] != null) {
                if (this.lmap.rooms[0].genData.specificBiome != null) {
                    if (this.lmap.rooms[0].genData.specificBiome == "TumulusInt") {
                        return;
                    }
                }
            }
        }
        this.cloudGroups = ([] : Array<ParallaxGroup>);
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
        cloudShader.alpha__ = 1.0;
        var p: ParallaxGroup = super.createParallaxGroup(t, Const.DP_BACKGROUND, 1.0, 1.0);
        p.blendMode = h2d.BlendMode.Add;
        var pColor: h3d.Vector = p.color;
        var cloudColor2: h3d.Vector = this.cloudColor;
        pColor.x = cloudColor2.x;
        pColor.y = cloudColor2.y;
        pColor.z = cloudColor2.z;
        pColor.w = cloudColor2.w;
        (cast p.addShader(cloudShader) : Foggy);
        var fog3: h2d.Tile = this.level.slib.getTile("bg/fog3", 0, 0.5, 0.75, null);
        var fog5: h2d.Tile = this.level.slib.getTile("bg/fog5", 0, 0.5, 0.75, null);
        var fog10: h2d.Tile = this.level.slib.getTile("bg/fog10", 0, 0.5, 0.75, null);
        var ncolSelector: Selector = new Selector(512, 520, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
        for (rect in rects) {
            if (rect.y < this.lmap.hei / 2.0) {
                if (rect.wid <= 3) {
                    p.parallaxAdd((rect.x + rect.wid / 2.0) * 24.0, (rect.y + rect.hei) * 24, fog3);
                } else {
                    if (rect.wid <= 5) {
                        p.parallaxAdd((rect.x + rect.wid / 2.0) * 24.0, (rect.y + rect.hei) * 24, fog5);
                    } else {
                        p.parallaxAdd((rect.x + rect.wid / 2.0) * 24.0, (rect.y + rect.hei) * 24, fog10);
                    }
                }
            }
        }
        this.level.scroller.over(this.windLayer);
    }

    public function addGodRays(x: Float, y: Float, wid: Float, hei: Float, infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): ParallaxEmitter {
        var levelFx: Fx = this.level.fx;
        var infosScrollX: Null<Float> = infos.scrollX;
        var infosScrollY: Null<Float> = infos.scrollY;
        var tick: Null<Float> = null;
        var e: ParallaxEmitter = new ParallaxEmitter("Sun", 60, levelFx.level.viewport, levelFx.level.map.bounds);
        if (infosScrollX != null) {
            e.scrollX = cast(infosScrollX, Float);
        }
        if (infosScrollY != null) {
            e.scrollY = cast(infosScrollY, Float);
        }
        if (tick != null) {
            e.tickS = cast(tick, Float);
        }
        levelFx.emitters.push(e);
        e.absX = x;
        e.absY = y;
        e.setSize(wid, hei);
        e.tickS = 0.5;
        var maxAlpha: Float = 0.2;
        if (infos.props.alpha != null) {
            maxAlpha = cast(infos.props.alpha, Float);
        }
        e.onUpdate = (function(): Void { __anon_33419(infos, e, maxAlpha, this); });
        return e;
    }

    public override function decorateLevel(): Void {
        super.decorateLevel();
        var var2: Int = 0;
        var startingRectTopOutlineTumulus2: Array<Rectangle> = cast this.startingRectTopOutlineTumulus;
        var var5: Int;
        var var13: Int;
        var var20: Int;
        var var25: Int;
        var flipMode: TileFlipMode;
        while (var2 < startingRectTopOutlineTumulus2.length) {
            var5 = startingRectTopOutlineTumulus2.length;
            var start: Rectangle;
            if ((var2 : UInt) >= (var5 : UInt)) {
                start = null;
            } else {
                var array2: hl.NativeArray<Dynamic> = (@:privateAccess (cast startingRectTopOutlineTumulus2 : hl.types.ArrayObj<Dynamic>).array);
                start = startingRectTopOutlineTumulus2[var2];
            }
            var2++;
            var endX: Int = start.x;
            while (true) {
                var lmap2: LevelMap = this.lmap;
                var5 = start.y;
                if (endX >= 0 && endX < lmap2.wid && var5 >= 0 && var5 < lmap2.hei) {
                    var wid2: Int = lmap2.wid;
                    var13 = endX + var5 * lmap2.wid;
                    var13 = lmap2.decoGrid[var13];
                } else {
                    var13 = 0;
                }
                var13 = var13 & 2;
                if (var13 != 0) {
                    break;
                }
                endX++;
            }
            var integerDeck: Array<Int> = [1, 2, 4, 5, 8];
            var13 = start.x;
            var widthToComplete: Int = endX - var13;
            var13 = 0;
            var sampleArray: Array<Int> = ([] : Array<Int>);
            var lastPickedInteger: Int = 0;
            var var22: Float;
            while (widthToComplete > 0) {
                while (integerDeck.length > 0) {
                    var integerDeckLength: Int = integerDeck.length;
                    var20 = 1;
                    var var106: Int = integerDeckLength - var20;
                    var20 = integerDeck.length;
                    var var107: Int;
                    if ((var106 : UInt) >= (var20 : UInt)) {
                        var107 = 0;
                    } else {
                        var20 = 2;
                        var20 = var106 << 2;
                        var107 = integerDeck[var106];
                    }
                    if (widthToComplete >= var107) {
                        break;
                    }
                    var integerDeckLength2: Int = integerDeck.length;
                    integerDeck.resize(integerDeck.length - 1);
                }
                var rng2: Rand = this.rng;
                var integerDeckLength3: Int = integerDeck.length;
                var var114: Int = integerDeck.length - 1;
                var22 = rng2.seed;
                var22 = rng2.seed * 16807.0;
                var22 %= 2147483647.0;
                rng2.seed = var22;
                var var115: Int = Std.int(var22);
                var20 = 1073741823;
                var var116: Int = var115 & var20;
                var20 = var114 + 1;
                var var117: Int = var116 % var20;
                var20 = integerDeck.length;
                var var118: Int;
                if ((var117 : UInt) >= (var20 : UInt)) {
                    var118 = 0;
                } else {
                    var20 = 2;
                    var20 = var117 << 2;
                    var118 = integerDeck[var117];
                }
                lastPickedInteger = var118;
                sampleArray.push(lastPickedInteger);
                widthToComplete -= lastPickedInteger;
            }
            var cxOrigin: Int = start.x;
            var cyOrigin: Int = start.y;
            var20 = 0;
            while (true) {
                var25 = sampleArray.length;
                if (var20 >= var25) {
                    break;
                }
                var25 = sampleArray.length;
                var sample: Int;
                if ((var20 : UInt) >= (var25 : UInt)) {
                    sample = 0;
                } else {
                    var25 = 2;
                    var25 = var20 << 2;
                    sample = sampleArray[var20];
                }
                var20++;
                var rng3: Rand = this.rng;
                var22 = rng3.seed;
                var22 = rng3.seed * 16807.0;
                var22 %= 2147483647.0;
                rng3.seed = var22;
                var25 = Std.int(var22);
                var25 = var25 & 1073741823;
                var25 = var25 % 10007;
                var var23: Float = var25;
                var23 /= 10007.0;
                if (var23 > 0.5) {
                    flipMode = TileFlipMode.FlipX;
                } else {
                    flipMode = TileFlipMode.None;
                }
                var groupOutsideBackWalls2: StaticGeometryGroup = this.groupOutsideBackWalls;
                var25 = sample;
                var var33: hl.Ref<Int> = new hl.Ref(var25);
                var var126: hl.Bytes = Native.n6267_itos(var25, var33);
                var var127: String = "dirtExtTopHorizontal" + (@:privateAccess String.__alloc__(var126, var25));
                super.addTile(groupOutsideBackWalls2, var127, cxOrigin, cyOrigin, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                var25 = cxOrigin + sample;
                cxOrigin = var25;
            }
        }
        var ncolSelector: Selector = new Selector(512, 2105864, Compare.Equal, 0, null);
        var rects1: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
        var rect: Rectangle;
        var rect: Rectangle = null;
        for (rect_it in rects1) {
            rect = rect_it;
            this.createRainDropEmitter(rect, true);
        }
        ncolSelector = new Selector(65536, 274792456, Compare.Equal, 0, null);
        var rects2: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var rect: Rectangle = null;
        var var4: Int;
        for (rect_it in rects2) {
            rect = rect_it;
            var lmap4: LevelMap;
            lmap4 = this.lmap;
            var4 = rect.x;
            var4 = rect.x + 1;
            var5 = rect.y;
            if (var4 >= 0 && var4 < lmap4.wid && var5 >= 0 && var5 < lmap4.hei) {
                var wid3: Int;
                wid3 = lmap4.wid;
                var13 = var4 + var5 * lmap4.wid;
                var13 = lmap4.decoGrid[var13];
            } else {
                var13 = 0;
            }
            var13 = var13 & 128;
            var var53: Bool;
            if (var13 == 0) {
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var13 = rect.x;
                var13 = rect.x - 1;
                var rectY: Int;
                rectY = rect.y;
                var20 = 0;
                var var165: Int;
                if (var13 >= var20 && var13 < lmap3.wid && rectY >= 0 && rectY < lmap3.hei) {
                    var decoGrid2: Array<Int>;
                    decoGrid2 = lmap3.decoGrid;
                    var wid4: Int;
                    wid4 = lmap3.wid;
                    var20 = rectY * lmap3.wid;
                    var var164: Int;
                    var164 = var13 + var20;
                    var20 = decoGrid2.length;
                    if ((var164 : UInt) >= (var20 : UInt)) {
                        var165 = 0;
                    } else {
                        var20 = 2;
                        var20 = var164 << 2;
                        var165 = decoGrid2[var164];
                    }
                } else {
                    var165 = 0;
                }
                var20 = 128;
                var var167: Int;
                var167 = var165 & var20;
                var20 = 0;
                var53 = var167 == var20;
            } else {
                var53 = false;
            }
            var var54: Bool;
            if (var53) {
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var13 = rect.x;
                var13 = rect.x - 1;
                var rectY2: Int;
                rectY2 = rect.y;
                var20 = 0;
                var var174: Int;
                if (var13 >= var20 && var13 < lmap5.wid && rectY2 >= 0 && rectY2 < lmap5.hei) {
                    var decoGrid3: Array<Int>;
                    decoGrid3 = lmap5.decoGrid;
                    var wid5: Int;
                    wid5 = lmap5.wid;
                    var20 = rectY2 * lmap5.wid;
                    var var173: Int;
                    var173 = var13 + var20;
                    var20 = decoGrid3.length;
                    if ((var173 : UInt) >= (var20 : UInt)) {
                        var174 = 0;
                    } else {
                        var20 = 2;
                        var20 = var173 << 2;
                        var174 = decoGrid3[var173];
                    }
                } else {
                    var174 = 0;
                }
                var20 = 64;
                var var176: Int;
                var176 = var174 & var20;
                var20 = 0;
                var54 = var176 == var20;
            } else {
                var54 = false;
            }
            if (var54) {
                this.createRainDropEmitter(rect, false);
            }
        }
        ncolSelector = new Selector(8192, 532488, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Horizontal);
        var rect: Rectangle = null;
        for (rect_it in rects) {
            rect = rect_it;
            this.createRainDropEmitter(rect, true, 0.25);
            var4 = rect.x;
            var4 = rect.x - 1;
            var5 = rect.y;
            var5 = rect.y + 1;
            this.createRainDropEmitter(new Rectangle(var4, var5, 1, 1), false, 0.2);
        }
        this.displayLittleTumulus();
        var var197: Compare = Compare.Equal;
        var20 = 0;
        var var198: Null<Int> = var20;
        var ncolSelector1: Selector = new Selector(512, 2099722, var197, var198, (v) -> (v & 64 == 64) == (v & 128 == 128));
        rects1 = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Horizontal);
        var horizontalOffset: Int = 0;
        flipMode = TileFlipMode.None;
        var rect: Rectangle = null;
        for (rect_it in rects1) {
            rect = rect_it;
            var20 = rect.wid;
            var cutValueInSmallParts2: Array<Int>;
            cutValueInSmallParts2 = this.cutValueInSmallParts(var20, 3);
            var grassDistribution: Array<Int>;
            grassDistribution = cutValueInSmallParts2;
            var20 = 0;
            while (true) {
                var25 = grassDistribution.length;
                if (var20 >= var25) {
                    break;
                }
                var25 = grassDistribution.length;
                var value: Int;
                if ((var20 : UInt) >= (var25 : UInt)) {
                    value = 0;
                } else {
                    var25 = 2;
                    var25 = var20 << 2;
                    value = grassDistribution[var20];
                }
                var20++;
                var rng4: Rand;
                rng4 = this.rng;
                var seed2: Float;
                seed2 = rng4.seed;
                var var214: Float;
                var214 = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = var214;
                var25 = Std.int(var214);
                var25 = var25 & 1073741823;
                var25 = var25 % 10007;
                var var217: Float;
                var217 = var25;
                if (var217 / 10007.0 > 0.5) {
                    flipMode = TileFlipMode.FlipX;
                } else {
                    flipMode = TileFlipMode.None;
                }
                var groupOutsideBackWalls3: StaticGeometryGroup;
                groupOutsideBackWalls3 = this.groupOutsideBackWalls;
                var25 = value;
                var var222: hl.Ref<Int>;
                var222 = new hl.Ref(var25);
                var var223: hl.Bytes;
                var223 = Native.n6267_itos(var25, var222);
                var var225: String;
                var225 = "grass" + (@:privateAccess String.__alloc__(var223, var25));
                var25 = rect.x;
                var25 += horizontalOffset;
                super.addTile(groupOutsideBackWalls3, var225, var25, rect.y, 0.0, 1.0, 0.0, 1.0, 0, 0, null, flipMode, null, null);
                var25 = horizontalOffset + value;
                horizontalOffset = var25;
            }
            var20 = 0;
            horizontalOffset = var20;
        }
        var var245: Compare = Compare.Equal;
        var20 = 0;
        var var246: Null<Int> = var20;
        var ncolSelector11: Selector = new Selector(4194304, 272650250, var245, var246, (v) -> (v & 64 == 64) == (v & 128 == 128));
        rects1 = this.lmap.parser.getCoveringRectangles(ncolSelector11, SplitMode.Horizontal);
        var var6: Array<Rectangle> = ([] : Array<Rectangle>);
        var var253: Int = 0;
        while (true) {
            var20 = rects1.length;
            if (var253 >= var20) {
                break;
            }
            var20 = rects1.length;
            var var7: Rectangle;
            if ((var253 : UInt) >= (var20 : UInt)) {
                var7 = null;
            } else {
                var rects1Array: hl.NativeArray<Dynamic> = (@:privateAccess (cast rects1 : hl.types.ArrayObj<Dynamic>).array);
                var7 = rects1[var253];
            }
            var253++;
            var wid6: Int;
            wid6 = var7.wid;
            var20 = 4;
            if (var20 < wid6) {
                var6.push(var7);
            }
        }
        rects = var6;
        var var258: Int = 0;
        while (true) {
            var20 = rects.length;
            if (var258 >= var20) {
                break;
            }
            var20 = rects.length;
            if ((var258 : UInt) >= (var20 : UInt)) {
                rect = null;
            } else {
                var rectsArray: hl.NativeArray<Dynamic> = (@:privateAccess (cast rects : hl.types.ArrayObj<Dynamic>).array);
                rect = rects[var258];
            }
            var258++;
            var lmap6: LevelMap = this.lmap;
            var rectX: Int = rect.x;
            var20 = rect.y;
            var20 -= 2;
            var25 = 0;
            var var270: Bool;
            if (rectX >= var25 && rectX < lmap6.wid && var20 >= 0 && var20 < lmap6.hei) {
                var collisions2: Array<Int> = lmap6.collisions;
                var wid7: Int = lmap6.wid;
                var25 = var20 * lmap6.wid;
                var var266: Int = rectX + var25;
                var25 = collisions2.length;
                var var267: Int;
                if ((var266 : UInt) >= (var25 : UInt)) {
                    var267 = 0;
                } else {
                    var25 = 2;
                    var25 = var266 << 2;
                    var267 = collisions2[var266];
                }
                var25 = 1;
                var var269: Int = var267 & var25;
                var25 = 0;
                var270 = var269 != var25;
            } else {
                var270 = true;
            }
            if (var270) {
                continue;
            }
            this.displayPlatformBottom(rect);
        }
        var var273: Compare = Compare.Equal;
        var20 = 0;
        var var274: Null<Int> = var20;
        ncolSelector = new Selector(8, 26, var273, var274, (v) -> (v & 64 == 64) == (v & 128 == 128));
        rects1 = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects);
        var var282: Array<Rectangle> = ([] : Array<Rectangle>);
        var var283: Int = 0;
        while (true) {
            var20 = rects1.length;
            if (var283 >= var20) {
                break;
            }
            var20 = rects1.length;
            var var285: Rectangle;
            if ((var283 : UInt) >= (var20 : UInt)) {
                var285 = null;
            } else {
                var rects1Array2: hl.NativeArray<Dynamic> = (@:privateAccess (cast rects1 : hl.types.ArrayObj<Dynamic>).array);
                var285 = rects1[var283];
            }
            var283++;
            var wid8: Int;
            wid8 = var285.wid;
            var20 = 9;
            if (var20 < wid8 && var285.hei > 4) {
                var282.push(var285);
            }
        }
        var bigRects: Array<Rectangle> = var282;
        var midRects: Array<Rectangle> = ([] : Array<Rectangle>);
        var var294: Int = 0;
        while (true) {
            var20 = rects1.length;
            if (var294 >= var20) {
                break;
            }
            var20 = rects1.length;
            var var295: Rectangle;
            if ((var294 : UInt) >= (var20 : UInt)) {
                var295 = null;
            } else {
                var rects1Array3: hl.NativeArray<Dynamic> = (@:privateAccess (cast rects1 : hl.types.ArrayObj<Dynamic>).array);
                var295 = rects1[var294];
            }
            var294++;
            var wid9: Int;
            wid9 = var295.wid;
            var20 = 4;
            if (var20 < wid9 && var295.hei > 4) {
                midRects.push(var295);
            }
        }
        var var63: Array<Rectangle> = ([] : Array<Rectangle>);
        var var304: Int = 0;
        while (true) {
            var20 = midRects.length;
            if (var304 >= var20) {
                break;
            }
            var20 = midRects.length;
            var var305: Rectangle;
            if ((var304 : UInt) >= (var20 : UInt)) {
                var305 = null;
            } else {
                var midRectsArray: hl.NativeArray<Dynamic> = (@:privateAccess (cast midRects : hl.types.ArrayObj<Dynamic>).array);
                var305 = midRects[var304];
            }
            var304++;
            var wid10: Int;
            wid10 = var305.wid;
            var20 = 10;
            if (wid10 < var20) {
                var63.push(var305);
            }
        }
        midRects = var63;
        var smallRects: Array<Rectangle> = ([] : Array<Rectangle>);
        var var313: Int = 0;
        while (true) {
            var20 = rects1.length;
            if (var313 >= var20) {
                break;
            }
            var20 = rects1.length;
            var var314: Rectangle;
            if ((var313 : UInt) >= (var20 : UInt)) {
                var314 = null;
            } else {
                var rects1Array4: hl.NativeArray<Dynamic> = (@:privateAccess (cast rects1 : hl.types.ArrayObj<Dynamic>).array);
                var314 = rects1[var313];
            }
            var313++;
            var wid11: Int;
            wid11 = var314.wid;
            var20 = 2;
            if (var20 < wid11 && var314.hei > 4) {
                smallRects.push(var314);
            }
        }
        smallRects = ([] : Array<Rectangle>);
        var var323: Int = 0;
        while (true) {
            var20 = smallRects.length;
            if (var323 >= var20) {
                break;
            }
            var20 = smallRects.length;
            var var324: Rectangle;
            if ((var323 : UInt) >= (var20 : UInt)) {
                var324 = null;
            } else {
                var smallRectsArray: hl.NativeArray<Dynamic> = (@:privateAccess (cast smallRects : hl.types.ArrayObj<Dynamic>).array);
                var324 = smallRects[var323];
            }
            var323++;
            var wid12: Int;
            wid12 = var324.wid;
            var20 = 5;
            if (wid12 < var20) {
                smallRects.push(var324);
            }
        }
        this.disposeAlcove(bigRects, "alcove10", 10);
        this.disposeAlcove(midRects, "alcove5", 5);
        this.disposeAlcove(smallRects, "alcove3", 3);
        var var335: Int = 0;
        var lmapRooms: Array<Room> = cast this.lmap.rooms;
        while (true) {
            var20 = lmapRooms.length;
            if (var335 >= var20) {
                break;
            }
            var20 = lmapRooms.length;
            var r1001: Room;
            if ((var335 : UInt) >= (var20 : UInt)) {
                r1001 = null;
            } else {
                var array3: hl.NativeArray<Dynamic> = (@:privateAccess (cast lmapRooms : hl.types.ArrayObj<Dynamic>).array);
                r1001 = lmapRooms[var335];
            }
            var335++;
            var ms: Array<Marker> = r1001.getMarkersOfType("CustomDeco");
            for (m in ms) {
                if (m.customId == "column") {
                    var r1001X: Int;
                    r1001X = r1001.x;
                    var cx: Int;
                    var25 = m.cx;
                    var var349: Int;
                    var349 = r1001X + var25;
                    cx = var349;
                    var25 = r1001.y;
                    var mCy: Int;
                    var cy: Int;
                    mCy = m.cy;
                    var25 += m.cy;
                    cy = var25;
                    var25 = m.height;
                    var25 -= 4;
                    var var352: Float;
                    var352 = var25;
                    var numberOfMid: Int;
                    numberOfMid = Std.int(var352 / 2.0);
                    var groupBackWallProps2: StaticGeometryGroup;
                    groupBackWallProps2 = this.groupBackWallProps;
                    var var358: Null<Float>;
                    var358 = 0.0;
                    var var360: Null<Float>;
                    var360 = 0.0;
                    var var362: Null<Float>;
                    var362 = 0.0;
                    var var364: Null<Float>;
                    var364 = 0.0;
                    var var365: Null<Int>;
                    var365 = 262144;
                    var var367: Null<Int>;
                    var367 = 0;
                    var var26: TileFlipMode;
                    var26 = TileFlipMode.None;
                    super.addTile(groupBackWallProps2, "colonneTop", cx, cy, var358, var360, var362, var364, var365, var367, null, var26, null, null);
                    var var373: Int;
                    var373 = numberOfMid;
                    for (i in 0...numberOfMid) {
                        var spriteName: String;
                        spriteName = (i % 2 == 0 && i < numberOfMid - 1 ? "colonneMidSnake" : "colonneMid");
                        var groupBackWallProps3: StaticGeometryGroup;
                        groupBackWallProps3 = this.groupBackWallProps;
                        var var382: Null<Float>;
                        var382 = 0.0;
                        var var384: Null<Float>;
                        var384 = 0.0;
                        var var386: Null<Float>;
                        var386 = 0.0;
                        var var388: Null<Float>;
                        var388 = 0.0;
                        var var390: Null<Int>;
                        var390 = 262144;
                        var var392: Null<Int>;
                        var392 = 0;
                        var var394: TileFlipMode;
                        var394 = TileFlipMode.None;
                        super.addTile(groupBackWallProps3, spriteName, cx, cy + (i + 1) * 2, var382, var384, var386, var388, var390, var392, null, var394, null, null);
                    }
                    var groupBackWallProps4: StaticGeometryGroup;
                    groupBackWallProps4 = this.groupBackWallProps;
                    var mHeight: Int;
                    mHeight = m.height;
                    var var400: Int;
                    var400 = cy + m.height;
                    var var404: Null<Float>;
                    var404 = 0.0;
                    var var406: Null<Float>;
                    var406 = 0.0;
                    var var408: Null<Float>;
                    var408 = 0.0;
                    var var410: Null<Float>;
                    var410 = 0.0;
                    var var412: Null<Int>;
                    var412 = 262144;
                    var var414: Null<Int>;
                    var414 = 0;
                    var var416: TileFlipMode;
                    var416 = TileFlipMode.None;
                    super.addTile(groupBackWallProps4, "colonneBot", cx, var400 - 3, var404, var406, var408, var410, var412, var414, null, var416, null, null);
                }
            }
        }
        var var447: Compare;
        var var448: Null<Int>;
        var var456: Array<Rectangle>;
        var var457: Int;
        var var459: Rectangle;
        var var462: Int;
        var var465: Int;
        var var468: Rand;
        var var469: Float;
        var var471: Float;
        var var473: Float;
        var var474: Int;
        var var475: Int;
        var var476: Int;
        var var479: StaticGeometryGroup;
        var var481: hl.Ref<Int>;
        var var482: hl.Bytes;
        var var484: String;
        var var485: Int;
        var var487: Null<Float>;
        var var489: Null<Float>;
        var var491: Null<Float>;
        var var493: Null<Float>;
        var var494: Null<Int>;
        var var495: Null<Int>;
        var var499: h2d.Tile;
        var var501: hl.Ref<Int>;
        var var502: hl.Bytes;
        var var504: String;
        var var505: Int;
        var beGlow: HSpriteBE;
        var var509: Float;
        var var511: Float;
        var var514: hl.Ref<Int>;
        var var515: hl.Bytes;
        var var517: String;
        var var518: Int;
        var beRay: HSpriteBE;
        var var522: Float;
        var var524: Float;
        var var526: Float;
        var var531: Float;
        if (this.lmap != null) {
            var r: Rectangle;
            if (this.lmap.rooms[0] != null) {
                if (this.lmap.rooms[0].genData.specificBiome != null) {
                    if (this.lmap.rooms[0].genData.specificBiome != "TumulusInt") {
                        var447 = Compare.Equal;
                        var20 = 0;
                        var448 = var20;
                        ncolSelector1 = new Selector(8, 268697626, var447, var448, (v) -> (v & 64 == 64) == (v & 128 == 128));
                        rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Horizontal);
                        var456 = ([] : Array<Rectangle>);
                        var457 = 0;
                        while (true) {
                            var20 = rects.length;
                            if (var457 >= var20) {
                                break;
                            }
                            var20 = rects.length;
                            if ((var457 : UInt) >= (var20 : UInt)) {
                                var459 = null;
                            } else {
                                var459 = rects[var457];
                            }
                            var457++;
                            var462 = var459.hei;
                            var20 = 3;
                            if (var20 < var462 && var459.wid > 3) {
                                var456.push(var459);
                            }
                        }
                        rects = var456;
                        flipMode = TileFlipMode.None;
                        var465 = 0;
                        while (true) {
                            var20 = rects.length;
                            if (var465 >= var20) {
                                break;
                            }
                            var20 = rects.length;
                            if ((var465 : UInt) >= (var20 : UInt)) {
                                r = null;
                            } else {
                                r = rects[var465];
                            }
                            var465++;
                            var468 = this.rng;
                            var469 = var468.seed;
                            var471 = var468.seed * 16807.0;
                            var473 = var471 % 2147483647.0;
                            var468.seed = var473;
                            var474 = Std.int(var473);
                            var20 = 1073741823;
                            var475 = var474 & var20;
                            var20 = 4;
                            var476 = var475 % var20;
                            var20 = r.wid;
                            if (var20 > 5 && r.hei > 5) {
                                var479 = this.groupBackWalls;
                                var20 = var476;
                                var481 = new hl.Ref(var20);
                                var482 = Native.n6267_itos(var20, var481);
                                var484 = "ouverture" + (@:privateAccess String.__alloc__(var482, var20));
                                var20 = r.x;
                                var485 = r.y;
                                var487 = 0.0;
                                var489 = 0.0;
                                var491 = 0.0;
                                var493 = 0.0;
                                var25 = 786448;
                                var494 = var25;
                                var25 = 262144;
                                var495 = var25;
                                var499 = super.addTile(var479, var484, var20, var485, var487, var489, var491, var493, var494, var495, null, flipMode, null, null);
                                if (var499 != null) {
                                    var20 = var476;
                                    var501 = new hl.Ref(var20);
                                    var502 = Native.n6267_itos(var20, var501);
                                    var504 = "tmOuvertureGlow" + (@:privateAccess String.__alloc__(var502, var20));
                                    var20 = r.x;
                                    var505 = r.y;
                                    beGlow = super.addFX(var504, var20, var505, 0.0, 0.0);
                                    var20 = r.x;
                                    var20 *= 24;
                                    var509 = var20;
                                    beGlow.x = var509;
                                    var20 = r.y;
                                    var20 *= 24;
                                    var511 = var20;
                                    beGlow.y = var511;
                                    beGlow.a = 0.25;
                                    var20 = var476;
                                    var514 = new hl.Ref(var20);
                                    var515 = Native.n6267_itos(var20, var514);
                                    var517 = "tmOuvertureRay" + (@:privateAccess String.__alloc__(var515, var20));
                                    var20 = r.x;
                                    var518 = r.x;
                                    beRay = super.addFX(var517, var20, var518, 0.0, 0.0);
                                    var20 = r.x;
                                    var20 *= 24;
                                    var522 = var20;
                                    beRay.x = var522;
                                    var20 = r.y;
                                    var20 *= 24;
                                    var524 = var20;
                                    beRay.y = var524;
                                    beRay.a = 0.15;
                                    var20 = r.x;
                                    var526 = var20;
                                    var20 = r.y;
                                    var531 = var20;
                                    super.addDecoLight((var526 + 5.5) * 24.0, (var531 + 5.5) * 24.0, "TumulusCandle");
                                }
                            }
                        }
                    }
                } else {
                    var447 = Compare.Equal;
                    var20 = 0;
                    var448 = var20;
                    ncolSelector1 = new Selector(8, 268697626, var447, var448, (v) -> (v & 64 == 64) == (v & 128 == 128));
                    rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Horizontal);
                    var456 = ([] : Array<Rectangle>);
                    var457 = 0;
                    while (true) {
                        var20 = rects.length;
                        if (var457 >= var20) {
                            break;
                        }
                        var20 = rects.length;
                        if ((var457 : UInt) >= (var20 : UInt)) {
                            var459 = null;
                        } else {
                            var459 = rects[var457];
                        }
                        var457++;
                        var462 = var459.hei;
                        var20 = 3;
                        if (var20 < var462 && var459.wid > 3) {
                            var456.push(var459);
                        }
                    }
                    rects = var456;
                    flipMode = TileFlipMode.None;
                    var465 = 0;
                    while (true) {
                        var20 = rects.length;
                        if (var465 >= var20) {
                            break;
                        }
                        var20 = rects.length;
                        if ((var465 : UInt) >= (var20 : UInt)) {
                            r = null;
                        } else {
                            r = rects[var465];
                        }
                        var465++;
                        var468 = this.rng;
                        var469 = var468.seed;
                        var471 = var468.seed * 16807.0;
                        var473 = var471 % 2147483647.0;
                        var468.seed = var473;
                        var474 = Std.int(var473);
                        var20 = 1073741823;
                        var475 = var474 & var20;
                        var20 = 4;
                        var476 = var475 % var20;
                        var20 = r.wid;
                        if (var20 > 5 && r.hei > 5) {
                            var479 = this.groupBackWalls;
                            var20 = var476;
                            var481 = new hl.Ref(var20);
                            var482 = Native.n6267_itos(var20, var481);
                            var484 = "ouverture" + (@:privateAccess String.__alloc__(var482, var20));
                            var20 = r.x;
                            var485 = r.y;
                            var487 = 0.0;
                            var489 = 0.0;
                            var491 = 0.0;
                            var493 = 0.0;
                            var25 = 786448;
                            var494 = var25;
                            var25 = 262144;
                            var495 = var25;
                            var499 = super.addTile(var479, var484, var20, var485, var487, var489, var491, var493, var494, var495, null, flipMode, null, null);
                            if (var499 != null) {
                                var20 = var476;
                                var501 = new hl.Ref(var20);
                                var502 = Native.n6267_itos(var20, var501);
                                var504 = "tmOuvertureGlow" + (@:privateAccess String.__alloc__(var502, var20));
                                var20 = r.x;
                                var505 = r.y;
                                beGlow = super.addFX(var504, var20, var505, 0.0, 0.0);
                                var20 = r.x;
                                var20 *= 24;
                                var509 = var20;
                                beGlow.x = var509;
                                var20 = r.y;
                                var20 *= 24;
                                var511 = var20;
                                beGlow.y = var511;
                                beGlow.a = 0.25;
                                var20 = var476;
                                var514 = new hl.Ref(var20);
                                var515 = Native.n6267_itos(var20, var514);
                                var517 = "tmOuvertureRay" + (@:privateAccess String.__alloc__(var515, var20));
                                var20 = r.x;
                                var518 = r.x;
                                beRay = super.addFX(var517, var20, var518, 0.0, 0.0);
                                var20 = r.x;
                                var20 *= 24;
                                var522 = var20;
                                beRay.x = var522;
                                var20 = r.y;
                                var20 *= 24;
                                var524 = var20;
                                beRay.y = var524;
                                beRay.a = 0.15;
                                var20 = r.x;
                                var526 = var20;
                                var20 = r.y;
                                var531 = var20;
                                super.addDecoLight((var526 + 5.5) * 24.0, (var531 + 5.5) * 24.0, "TumulusCandle");
                            }
                        }
                    }
                }
            } else {
                var447 = Compare.Equal;
                var20 = 0;
                var448 = var20;
                ncolSelector1 = new Selector(8, 268697626, var447, var448, (v) -> (v & 64 == 64) == (v & 128 == 128));
                rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Horizontal);
                var456 = ([] : Array<Rectangle>);
                var457 = 0;
                while (true) {
                    var20 = rects.length;
                    if (var457 >= var20) {
                        break;
                    }
                    var20 = rects.length;
                    if ((var457 : UInt) >= (var20 : UInt)) {
                        var459 = null;
                    } else {
                        var459 = rects[var457];
                    }
                    var457++;
                    var462 = var459.hei;
                    var20 = 3;
                    if (var20 < var462 && var459.wid > 3) {
                        var456.push(var459);
                    }
                }
                rects = var456;
                flipMode = TileFlipMode.None;
                var465 = 0;
                while (true) {
                    var20 = rects.length;
                    if (var465 >= var20) {
                        break;
                    }
                    var20 = rects.length;
                    if ((var465 : UInt) >= (var20 : UInt)) {
                        r = null;
                    } else {
                        r = rects[var465];
                    }
                    var465++;
                    var468 = this.rng;
                    var469 = var468.seed;
                    var471 = var468.seed * 16807.0;
                    var473 = var471 % 2147483647.0;
                    var468.seed = var473;
                    var474 = Std.int(var473);
                    var20 = 1073741823;
                    var475 = var474 & var20;
                    var20 = 4;
                    var476 = var475 % var20;
                    var20 = r.wid;
                    if (var20 > 5 && r.hei > 5) {
                        var479 = this.groupBackWalls;
                        var20 = var476;
                        var481 = new hl.Ref(var20);
                        var482 = Native.n6267_itos(var20, var481);
                        var484 = "ouverture" + (@:privateAccess String.__alloc__(var482, var20));
                        var20 = r.x;
                        var485 = r.y;
                        var487 = 0.0;
                        var489 = 0.0;
                        var491 = 0.0;
                        var493 = 0.0;
                        var25 = 786448;
                        var494 = var25;
                        var25 = 262144;
                        var495 = var25;
                        var499 = super.addTile(var479, var484, var20, var485, var487, var489, var491, var493, var494, var495, null, flipMode, null, null);
                        if (var499 != null) {
                            var20 = var476;
                            var501 = new hl.Ref(var20);
                            var502 = Native.n6267_itos(var20, var501);
                            var504 = "tmOuvertureGlow" + (@:privateAccess String.__alloc__(var502, var20));
                            var20 = r.x;
                            var505 = r.y;
                            beGlow = super.addFX(var504, var20, var505, 0.0, 0.0);
                            var20 = r.x;
                            var20 *= 24;
                            var509 = var20;
                            beGlow.x = var509;
                            var20 = r.y;
                            var20 *= 24;
                            var511 = var20;
                            beGlow.y = var511;
                            beGlow.a = 0.25;
                            var20 = var476;
                            var514 = new hl.Ref(var20);
                            var515 = Native.n6267_itos(var20, var514);
                            var517 = "tmOuvertureRay" + (@:privateAccess String.__alloc__(var515, var20));
                            var20 = r.x;
                            var518 = r.x;
                            beRay = super.addFX(var517, var20, var518, 0.0, 0.0);
                            var20 = r.x;
                            var20 *= 24;
                            var522 = var20;
                            beRay.x = var522;
                            var20 = r.y;
                            var20 *= 24;
                            var524 = var20;
                            beRay.y = var524;
                            beRay.a = 0.15;
                            var20 = r.x;
                            var526 = var20;
                            var20 = r.y;
                            var531 = var20;
                            super.addDecoLight((var526 + 5.5) * 24.0, (var531 + 5.5) * 24.0, "TumulusCandle");
                        }
                    }
                }
            }
        } else {
            var447 = Compare.Equal;
            var20 = 0;
            var448 = var20;
            ncolSelector1 = new Selector(8, 268697626, var447, var448, (v) -> (v & 64 == 64) == (v & 128 == 128));
            rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Horizontal);
            var456 = ([] : Array<Rectangle>);
            var457 = 0;
            while (true) {
                var20 = rects.length;
                if (var457 >= var20) {
                    break;
                }
                var20 = rects.length;
                if ((var457 : UInt) >= (var20 : UInt)) {
                    var459 = null;
                } else {
                    var rectsArray2: hl.NativeArray<Dynamic>;
                    rectsArray2 = (@:privateAccess (cast rects : hl.types.ArrayObj<Dynamic>).array);
                    var459 = rects[var457];
                }
                var457++;
                var462 = var459.hei;
                var20 = 3;
                if (var20 < var462 && var459.wid > 3) {
                    var456.push(var459);
                }
            }
            rects = var456;
            flipMode = TileFlipMode.None;
            var465 = 0;
            while (true) {
                var20 = rects.length;
                if (var465 >= var20) {
                    break;
                }
                var20 = rects.length;
                var r1: Rectangle;
                if ((var465 : UInt) >= (var20 : UInt)) {
                    r1 = null;
                } else {
                    var rectsArray3: hl.NativeArray<Dynamic>;
                    rectsArray3 = (@:privateAccess (cast rects : hl.types.ArrayObj<Dynamic>).array);
                    r1 = rects[var465];
                }
                var465++;
                var468 = this.rng;
                var469 = var468.seed;
                var471 = var468.seed * 16807.0;
                var473 = var471 % 2147483647.0;
                var468.seed = var473;
                var474 = Std.int(var473);
                var20 = 1073741823;
                var475 = var474 & var20;
                var20 = 4;
                var476 = var475 % var20;
                var20 = r1.wid;
                if (var20 > 5 && r1.hei > 5) {
                    var479 = this.groupBackWalls;
                    var20 = var476;
                    var481 = new hl.Ref(var20);
                    var482 = Native.n6267_itos(var20, var481);
                    var484 = "ouverture" + (@:privateAccess String.__alloc__(var482, var20));
                    var20 = r1.x;
                    var485 = r1.y;
                    var487 = 0.0;
                    var489 = 0.0;
                    var491 = 0.0;
                    var493 = 0.0;
                    var25 = 786448;
                    var494 = var25;
                    var25 = 262144;
                    var495 = var25;
                    var499 = super.addTile(var479, var484, var20, var485, var487, var489, var491, var493, var494, var495, null, flipMode, null, null);
                    if (var499 != null) {
                        var20 = var476;
                        var501 = new hl.Ref(var20);
                        var502 = Native.n6267_itos(var20, var501);
                        var504 = "tmOuvertureGlow" + (@:privateAccess String.__alloc__(var502, var20));
                        var20 = r1.x;
                        var505 = r1.y;
                        beGlow = super.addFX(var504, var20, var505, 0.0, 0.0);
                        var20 = r1.x;
                        var20 *= 24;
                        var509 = var20;
                        beGlow.x = var509;
                        var20 = r1.y;
                        var20 *= 24;
                        var511 = var20;
                        beGlow.y = var511;
                        beGlow.a = 0.25;
                        var20 = var476;
                        var514 = new hl.Ref(var20);
                        var515 = Native.n6267_itos(var20, var514);
                        var517 = "tmOuvertureRay" + (@:privateAccess String.__alloc__(var515, var20));
                        var20 = r1.x;
                        var518 = r1.x;
                        beRay = super.addFX(var517, var20, var518, 0.0, 0.0);
                        var20 = r1.x;
                        var20 *= 24;
                        var522 = var20;
                        beRay.x = var522;
                        var20 = r1.y;
                        var20 *= 24;
                        var524 = var20;
                        beRay.y = var524;
                        beRay.a = 0.15;
                        var20 = r1.x;
                        var526 = var20;
                        var20 = r1.y;
                        var531 = var20;
                        super.addDecoLight((var526 + 5.5) * 24.0, (var531 + 5.5) * 24.0, "TumulusCandle");
                    }
                }
            }
        }
        var var539: Compare = Compare.Equal;
        var20 = 0;
        var var540: Null<Int> = var20;
        ncolSelector1 = new Selector(4194304, 272650250, var539, var540, (v) -> (v & 64 == 64) == (v & 128 == 128));
        rects = this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.Horizontal);
        var var545: Int = 0;
        while (true) {
            var20 = rects.length;
            if (var545 >= var20) {
                break;
            }
            var20 = rects.length;
            if ((var545 : UInt) >= (var20 : UInt)) {
                rect = null;
            } else {
                var rectsArray4: hl.NativeArray<Dynamic> = (@:privateAccess (cast rects : hl.types.ArrayObj<Dynamic>).array);
                rect = rects[var545];
            }
            var545++;
            var20 = rect.wid;
            for (i in 0...var20) {
                var rng5: Rand;
                rng5 = this.rng;
                var seed3: Float;
                seed3 = rng5.seed;
                var var554: Float;
                var554 = (rng5.seed * 16807.0) % 2147483647.0;
                rng5.seed = var554;
                var25 = Std.int(var554);
                var25 = var25 & 1073741823;
                var25 = var25 % 10007;
                var var557: Float;
                var557 = var25;
                if (var557 / 10007.0 > 0.9) {
                    var25 = rect.y;
                    var rectX2: Int;
                    rectX2 = rect.x;
                    var groundY: Int;
                    groundY = this.lmap.getGroundY(rect.x + i, var25);
                    var var565: Int;
                    var565 = groundY - var25;
                    if (var565 < 4) {
                        continue;
                    }
                    var rectX3: Int;
                    rectX3 = rect.x;
                    var var568: Int;
                    var568 = rect.x + i;
                    var rectY3: Int;
                    rectY3 = rect.y;
                    this.addHangedDeadBody(var568, rect.y + 2);
                }
            }
        }
    }

    public function displayPlatformBottom(rect: Rectangle): Void {
        var integerDeck: Array<Int> = [3, 5, 6, 11];
        var innerWidth: Int = rect.wid;
        while (integerDeck.length > 0) {
            if (innerWidth >= integerDeck[integerDeck.length - 1]) {
                break;
            }
            integerDeck.resize(integerDeck.length - 1);
        }
        var sampleArray: Array<Int> = ([] : Array<Int>);
        var lastPickedInteger: Int = 0;
        while (innerWidth > 2) {
            if (integerDeck.length <= 0) {
                break;
            }
            var rng2: Rand = this.rng;
            var var71: Int = integerDeck.length - 1;
            var var74: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var74;
            lastPickedInteger = integerDeck[((Std.int(var74) & 1073741823) : Int) % ((var71 + 1) : Int)];
            sampleArray.push(lastPickedInteger);
            innerWidth -= lastPickedInteger;
            while (integerDeck.length > 0) {
                if (innerWidth >= integerDeck[integerDeck.length - 1]) {
                    break;
                }
                integerDeck.resize(integerDeck.length - 1);
            }
        }
        Lib.shuffleArray((cast sampleArray : Array<Dynamic>), this.rng.random);
        var cxOrigin: Int = rect.x - 1;
        var cyOrigin: Int = rect.y - 1;
        for (sample in sampleArray) {
            super.addTile(this.groupFrontWalls, "platformBottom" + sample, cxOrigin, cyOrigin + 1, 0.0, 0.0, 0.0, 0.0, 2, null, null, null, null, null);
            cxOrigin += sample;
        }
        if (innerWidth > 0) {
            super.addTile(this.groupFrontWalls, "platformBottom" + innerWidth, cxOrigin, cyOrigin + 1, 0.0, 0.0, 0.0, 0.0, 2, null, null, null, null, null);
        }
    }

    public function cutValueInSmallParts(value: Int, maxPart: Int): Array<Int> {
        var result: Array<Int> = ([] : Array<Int>);
        while (value > 0) {
            if (value < maxPart) {
                maxPart = value;
            }
            var rng2: Rand = this.rng;
            var var17: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var17;
            var currentPart: Int = 1 + ((Std.int(var17) & 1073741823) : Int) % ((maxPart - 1 + 1) : Int);
            value -= currentPart;
            result.push(currentPart);
        }
        return result;
    }

    public function createRainDropEmitter(rect: Rectangle, isHorizontal: Bool, tick: Float = 2.0): Void {
        var levelFx: Fx = this.level.fx;
        var e: Emitter = new Emitter("rainDrop", 60);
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
        var var37: Int = rect.x * 24;
        e.x = var37;
        var var41: Int = rect.y * 24;
        e.y = var41;
        if (null != null) {
            e.wid = cast(null, Float);
        }
        if (null != null) {
            e.hei = cast(null, Float);
        }
        if (null == null && null != null) {
            e.hei = cast(null, Float);
        }
        var var48: Int = rect.wid * 24;
        e.wid = var48;
        var var52: Int = rect.hei * 24;
        e.hei = var52;
        e.padding = 50;
        var var56: Float;
        if (isHorizontal) {
            var56 = tick / rect.wid;
        } else {
            var56 = tick / rect.hei;
        }
        e.tickS = var56;
        e.tickS += 0.3 * (e.y / (this.lmap.hei * 24));
        var fxWaterRainDrop: ((Emitter, Int, Bool) -> Void) = this.level.fx.waterRainDrop;
        var var75: Null<Int>;
        if (this.lmap.biome.waterLight == null) {
            var75 = Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25);
        } else {
            var75 = this.lmap.biome.waterLight;
        }
        e.onUpdate = fxWaterRainDrop.bind(e, cast(var75, Int), isHorizontal);
    }

    public function disposeAlcove(rects: Array<Rectangle>, spriteName: String, spriteWidth: Int): Void {
        var onGroundFlag: Int = 512;
        for (r in rects) {
            var isOnGround: Bool;
            isOnGround = true;
            var rWid: Int;
            rWid = r.wid;
            for (cx in 0...rWid) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var40: Int;
                var40 = r.x + cx;
                var var43: Int;
                var43 = r.y + r.hei - 1;
                var var50: Int;
                if (var40 >= 0 && var40 < lmap2.wid && var43 >= 0 && var43 < lmap2.hei) {
                    var50 = lmap2.decoGrid[var40 + var43 * lmap2.wid];
                } else {
                    var50 = 0;
                }
                if (var50 & 512 == 0) {
                    isOnGround = false;
                    break;
                }
            }
            if (isOnGround) {
                var spriteOffset: Int;
                spriteOffset = 0;
                if (spriteWidth < r.wid) {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var59: Int;
                    var59 = r.wid - spriteWidth;
                    var var62: Float;
                    var62 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var62;
                    spriteOffset = ((Std.int(var62) & 1073741823) : Int) % ((var59 + 1) : Int);
                }
                super.addTile(this.groupBackWallProps, spriteName, r.x + spriteOffset, r.y + r.hei, 0.0, cast 1, 0.0, cast 1, 262152, null, null, null, null, null);
            }
        }
    }

    public function addTumulusCandle(px: Float, py: Float, variant: String): Void {
        if (variant == null) {
            var variants: Array<String> = ["A", "B"];
            var rng2: Rand = this.rng;
            var variantsLength: Int = variants.length;
            var var12: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var12;
            variant = variants[((Std.int(var12) & 1073741823) : Int) % variantsLength];
        }
        var t: h2d.Tile = this.level.slib.getTile("candle" + variant, 0, 0.5, 1.0, null);
        this.groupMainProps.add(Std.int(px), Std.int(py), t);
        var fx: HSpriteBE = super.addLightFX("fxCandle" + variant);
        var fxPivot: SpritePivot = fx.pivot;
        fxPivot.centerFactorX = 0.5;
        fxPivot.centerFactorY = 1.0;
        fxPivot.usingFactor = true;
        fxPivot.isUndefined = false;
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
        var var56: AnimManager = fx._animManager;
        if (!var56.destroyed && var56.stack.length > 0) {
            var56.stack[var56.stack.length - 1].speed = 0.25;
        }
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        fx._animManager.unsync();
        super.addDecoLight(px, py - t.height, "TumulusCandle");
    }

    public override function onAddFloorJunk(deckEntry: { var id: Int; var name: String; var once: Bool; var tile: h2d.Tile; }, px: Float, py: Float, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.onAddFloorJunk(deckEntry, px, py, xmin, xmax, ymin, ymax);
        var deckEntryName: String = deckEntry.name;
        var fx: HSpriteBE;
        switch (deckEntryName) {
            case "floorJunk/candleA":
                fx = super.addLightFX("fxCandleA");
                var fxPivot: SpritePivot = fx.pivot;
                fxPivot.centerFactorX = 0.0;
                fxPivot.centerFactorY = 1.0;
                fxPivot.usingFactor = true;
                fxPivot.isUndefined = false;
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
                var var63: AnimManager = fx._animManager;
                if (!var63.destroyed && var63.stack.length > 0) {
                    var63.stack[var63.stack.length - 1].speed = 0.25;
                }
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                fx._animManager.unsync();
                super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height, "TumulusCandle");
            case "floorJunk/candleB":
                fx = super.addLightFX("fxCandleB");
                var fxPivot2: SpritePivot = fx.pivot;
                fxPivot2.centerFactorX = 0.0;
                fxPivot2.centerFactorY = 1.0;
                fxPivot2.usingFactor = true;
                fxPivot2.isUndefined = false;
                fx.updateTile();
                fx.x = px + 1.0;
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
                var var109: AnimManager = fx._animManager;
                if (!var109.destroyed && var109.stack.length > 0) {
                    var109.stack[var109.stack.length - 1].speed = 0.25;
                }
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                fx._animManager.unsync();
                super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height, "TumulusCandle");
            case "floorJunk/pillar":
                if (deckEntry.id > 1) {
                    fx = super.addLightFX("fxCandlePillar_" + deckEntry.id);
                    var fxPivot3: SpritePivot;
                    fxPivot3 = fx.pivot;
                    fxPivot3.centerFactorX = 0.0;
                    fxPivot3.centerFactorY = 1.0;
                    fxPivot3.usingFactor = true;
                    fxPivot3.isUndefined = false;
                    fx.updateTile();
                    fx.x = px + 1.0;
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
                    var var170: AnimManager;
                    var170 = fx._animManager;
                    if (!var170.destroyed && var170.stack.length > 0) {
                        var170.stack[var170.stack.length - 1].speed = 0.25;
                    }
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height, "TumulusCandle");
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height / 3.0, "TumulusCandle");
                }
            case "floorJunk/vault":
                if (deckEntry.id == 0) {
                    fx = super.addLightFX("fxCandleVault");
                    var fxPivot4: SpritePivot;
                    fxPivot4 = fx.pivot;
                    fxPivot4.centerFactorX = 0.0;
                    fxPivot4.centerFactorY = 1.0;
                    fxPivot4.usingFactor = true;
                    fxPivot4.isUndefined = false;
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
                    var var229: AnimManager;
                    var229 = fx._animManager;
                    if (!var229.destroyed && var229.stack.length > 0) {
                        var229.stack[var229.stack.length - 1].speed = 0.25;
                    }
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height, "TumulusCandle");
                    super.addDecoLight(px + deckEntry.tile.width / 2.0, py - deckEntry.tile.height / 2.0, "TumulusCandle");
                }
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
    }

    public override function renderParallax(infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
        if (infos.name != "TU_Godrays" && parallaxName != "TU_Godrays") {
            if (infos.name != "TU_FrontClouds" && parallaxName != "TU_FrontClouds") {
                if (this.lmap != null) {
                    if (this.lmap.rooms[0] != null) {
                        if (this.lmap.rooms[0].genData.specificBiome != null) {
                            if (this.lmap.rooms[0].genData.specificBiome != "TumulusInt" || !cast(infos.props.disableInZDoor, Bool)) {
                                super.renderParallax(infos, parallaxName);
                            }
                        } else {
                            super.renderParallax(infos, parallaxName);
                        }
                    } else {
                        super.renderParallax(infos, parallaxName);
                    }
                } else {
                    super.renderParallax(infos, parallaxName);
                }
            } else {
                if (infos.visible) {
                    var atlas: SpriteLib;
                    atlas = this.level.slib;
                    if (atlas.pages.length > 1) {
                        throw "Cannot access tile when there is multiple pages";
                    }
                    var t: h2d.Tile;
                    t = atlas.pages[0];
                    var p: ParallaxGroup;
                    p = super.createParallaxGroup(t, Const.DP_FOREGROUND, infos.scrollX, infos.scrollY);
                    p.blendMode = h2d.BlendMode.Add;
                    if (infos.color != null) {
                        var pColor: h3d.Vector;
                        pColor = p.color;
                        var var79: Int;
                        var79 = -16777216 | cast(infos.color, Int);
                        pColor.x = (var79 >> 16 & 255) / 255.0;
                        pColor.y = (var79 >> 8 & 255) / 255.0;
                        pColor.z = (var79 & 255) / 255.0;
                        pColor.w = (var79 >>> 24) / 255.0;
                    }
                    if (infos.props.alpha != null) {
                        var propsAlpha: Null<Float>;
                        propsAlpha = infos.props.alpha;
                        p.alpha = cast(propsAlpha, Float);
                    }
                    var cloudTile: h2d.Tile;
                    cloudTile = this.level.slib.getTile("bg/cloud0", 0, 0.5, 0.5, null);
                    var lmapBounds: h2d.col.Bounds;
                    var bounds: h2d.col.Bounds;
                    lmapBounds = this.lmap.bounds;
                    var var98: Float;
                    var98 = lmapBounds.xMax - lmapBounds.xMin;
                    var lmapBounds2: h2d.col.Bounds;
                    lmapBounds2 = this.lmap.bounds;
                    var var101: Float;
                    var101 = lmapBounds2.yMax - lmapBounds2.yMin;
                    bounds = new h2d.col.Bounds();
                    bounds.xMin = 0.0;
                    bounds.yMin = 0.0;
                    bounds.xMax = var98;
                    bounds.yMax = var101;
                    var highDensity: Float;
                    highDensity = cast(infos.props.topDensity, Float) / 10.0;
                    var midDensity: Float;
                    midDensity = cast(infos.props.midDensity, Float) / 10.0;
                    var highNClouds: Int;
                    highNClouds = Std.int((bounds.xMax - bounds.xMin) / 24.0 * ((bounds.yMax - bounds.yMin) / 24.0) / 3.0 * highDensity);
                    var midNClouds: Int;
                    midNClouds = Std.int((bounds.xMax - bounds.xMin) / 24.0 * ((bounds.yMax - bounds.yMin) / 24.0) / 3.0 * midDensity);
                    var highPoints: Array<h2d.col.Point>;
                    highPoints = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, 0.0, 0.0, bounds.xMax - bounds.xMin, (bounds.yMax - bounds.yMin) / 3.0, highNClouds);
                    var highDiag: h2d.col.Voronoi.Diagram;
                    highDiag = this.voronoi.compute(highPoints, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    highDiag = tool.VoronoiExt.relax(this.voronoi, highDiag, bounds);
                    var lowPoints: Array<h2d.col.Point>;
                    lowPoints = cast tool.VoronoiExt.genPoints(this.rng, Const.VORONOI_EPSILON, 0.0, (bounds.yMax - bounds.yMin) / 3.0, bounds.xMax - bounds.xMin, 2.0 * (bounds.yMax - bounds.yMin) / 3.0, midNClouds);
                    var lowDiag: h2d.col.Voronoi.Diagram;
                    lowDiag = this.voronoi.compute(lowPoints, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    lowDiag = tool.VoronoiExt.relax(this.voronoi, lowDiag, bounds);
                    var point: h2d.col.Point = null;
                    for (point_it in highPoints) {
                        point = point_it;
                        p.parallaxAdd(point.x, point.y, cloudTile);
                    }
                    for (point in lowPoints) {
                        p.parallaxAdd(point.x, point.y, cloudTile);
                    }
                }
            }
        } else {
            if (infos.visible) {
                this.level.scroller.addChildAt(this.godrayLayer, Const.DP_BACKGROUND);
                this.addGodRays(-17.0, -67.0, 17.0, 150.0, infos);
            }
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        var rRGroup: Int = r.rGroup;
        switch (rRGroup) {
            case 85:
                if (r.rTemplate == "TU_SwordArena") {
                    this.decorateTumulusSide(r, 0, Std.int(r.wid / 2.0));
                    this.decorateTumulusSide(r, Std.int(r.wid / 2.0), r.wid);
                }
            case 86, 87:
                this.decorateTumulusSide(r, 0, r.wid);
            case 88:
                this.displayTumulusBottom(r);
            case 89, 90:
                this.decorateTumulusSide(r, 0, Std.int(r.wid / 2.0));
                this.decorateTumulusSide(r, Std.int(r.wid / 2.0), r.wid);
        }
        var rRTemplate: String = r.rTemplate;
        var cx: Int;
        var cy: Int;
        switch (rRTemplate) {
            case "FlyingSword":
                var rWid: Int = r.wid;
                for (x in 0...rWid) {
                    var rHei: Int;
                    rHei = r.hei;
                    for (y in 0...rHei) {
                        cx = r.x + x;
                        cy = r.y + y;
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var var81: Int;
                        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                            var81 = lmap2.decoGrid[cx + cy * lmap2.wid];
                        } else {
                            var81 = 0;
                        }
                        var var24: Bool;
                        if (var81 & 512 != 0) {
                            var lmap3: LevelMap;
                            lmap3 = this.lmap;
                            var var97: Int;
                            if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                                var97 = lmap3.decoGrid[cx + cy * lmap3.wid];
                            } else {
                                var97 = 0;
                            }
                            var24 = var97 & 2 == 0;
                        } else {
                            var24 = false;
                        }
                        if (var24 && Math.random() < 0.5) {
                            this.addTumulusCandle((cx + 0.5) * 24.0, (cy + 1) * 24, null);
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            var var120: Int;
                            var120 = cx + cy * lmap4.wid;
                            var decoGrid2: Array<Int>;
                            decoGrid2 = lmap4.decoGrid;
                            decoGrid2[var120] = decoGrid2[var120] | 4;
                        }
                    }
                }
            case "TU_BasicEntrance":
                var ms: Array<Marker> = r.getMarkersOfType("CustomDeco");
                var var133: Int = 0;
                while (true) {
                    if (var133 >= ms.length) {
                        break;
                    }
                    var m: Marker;
                    m = ms[var133];
                    var133++;
                    if (m.customId == "golgoth") {
                        cx = r.x + m.cx;
                        cy = r.y + m.cy;
                        super.addTile(this.groupBackWalls, "GOLGOTH", cx, cy + 1, cast 0, cast 0, 0.5, cast 1, 2, null, null, null, null, null);
                    }
                }
        }
    }

    public function decorateTumulusSide(room: Room, startX: Int, endX: Int): Void {
        var rectToFillWithDirtExt: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = this.findDirtExtRectangleCandidate(room, startX, endX);
        rectToFillWithDirtExt = this.prepareDirtExtRectangle(rectToFillWithDirtExt);
        this.renderDirtExtRectangle(rectToFillWithDirtExt);
        this.displayTumulusBottom(room);
    }

    public function displayLittleTumulus(): Void {
        var roomAt: Room;
        var cx: Int;
        var cy: Int;
        var ncolSelector: Selector = new Selector(8, 8, Compare.Equal, 0, (v) -> (v & 64 == 64) == (v & 128 == 128));
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.Vertical);
        var rects1: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var19 in rects) {
            if (var19.wid > 1) {
                rects1.push(var19);
            }
        }
        var var49: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var53 in rects1) {
            roomAt = this.lmap.getRoomAt(var53.x, var53.y);
            if (roomAt != null && roomAt.rGroup == 94) {
                var49.push(var53);
            }
        }
        rects = var49;
        for (r in rects) {
            cx = r.x + Std.int(r.wid / 2.0);
            cy = r.y + r.hei;
            super.addTile(this.groupOutsideBackWalls, "tumulusExt", cx, cy, cast 0, cast 0, 0.5, cast 1, 2, null, null, null, null, null);
        }
    }

    public function findDirtExtRectangleCandidate(room: Room, startX: Int, endX: Int): Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> {
        var type: CornerType;
        var result: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = ([] : Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>);
        var var60: Int = room.hei - 1;
        for (ry in 1...var60) {
            var var61: Int;
            var61 = endX - 1;
            for (rx in startX + 1...var61) {
                var cx: Int;
                cx = rx + room.x;
                var cy: Int;
                cy = ry + room.y;
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var19: Bool;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    var19 = lmap2.collisions[cx + cy * lmap2.wid] & 225 == 1;
                } else {
                    var19 = true;
                }
                if (var19) {
                    continue;
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var85: Int;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                    var85 = lmap3.decoGrid[cx + cy * lmap3.wid];
                } else {
                    var85 = 0;
                }
                if (var85 & 8 != 0) {
                    continue;
                }
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var var109: Bool;
                if (cx - 1 >= 0 && cx - 1 < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                    var109 = lmap4.collisions[cx - 1 + cy * lmap4.wid] & 225 == 1;
                } else {
                    var109 = true;
                }
                var var27: Bool;
                if (!var109) {
                    var lmap5: LevelMap;
                    lmap5 = this.lmap;
                    var var120: Int;
                    if (cx - 1 >= 0 && cx - 1 < lmap5.wid && cy >= 0 && cy < lmap5.hei) {
                        var120 = lmap5.decoGrid[cx - 1 + cy * lmap5.wid];
                    } else {
                        var120 = 0;
                    }
                    var27 = var120 & 131072 != 0;
                } else {
                    var27 = true;
                }
                var var30: Bool;
                if (!var27) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var var139: Int;
                    if (cx - 1 >= 0 && cx - 1 < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                        var139 = lmap8.decoGrid[cx - 1 + cy * lmap8.wid];
                    } else {
                        var139 = 0;
                    }
                    var30 = var139 & 256 != 0;
                } else {
                    var30 = true;
                }
                var var31: Bool;
                if (!var30) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    if (cx - 1 >= 0 && cx - 1 < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                        var31 = lmap9.collisions[cx - 1 + cy * lmap9.wid] & 64 != 0;
                    } else {
                        var31 = false;
                    }
                } else {
                    var31 = true;
                }
                var var32: Bool;
                if (var31) {
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    if (cx >= 0 && cx < lmap10.wid && cy + 1 >= 0 && cy + 1 < lmap10.hei) {
                        var32 = lmap10.collisions[cx + (cy + 1) * lmap10.wid] & 225 == 1;
                    } else {
                        var32 = true;
                    }
                } else {
                    var32 = false;
                }
                var var228: Bool;
                if (var32) {
                    var lmap11: LevelMap;
                    lmap11 = this.lmap;
                    var var186: Int;
                    var186 = cy + 1;
                    var var34: Bool;
                    if (cx >= 0 && cx < lmap11.wid && cy + 1 >= 0 && cy + 1 < lmap11.hei) {
                        if (lmap11.collisions[cx + var186 * lmap11.wid] & 8 != 0) {
                            var var220: Bool;
                            if (cx >= 0 && cx < lmap11.wid && var186 + 1 >= 0 && var186 + 1 < lmap11.hei) {
                                var220 = lmap11.collisions[cx + (var186 + 1) * lmap11.wid] & 1 != 0;
                            } else {
                                var220 = true;
                            }
                            if (var220) {
                                var var222: Int;
                                var222 = var186 - 1;
                                if (cx >= 0 && cx < lmap11.wid && var222 >= 0 && var222 < lmap11.hei) {
                                    var collisions2: Array<Int>;
                                    collisions2 = lmap11.collisions;
                                    var var224: Int;
                                    var224 = cx + var222 * lmap11.wid;
                                    var var225: Int;
                                    if ((var224 : UInt) >= (collisions2.length : UInt)) {
                                        var225 = 0;
                                    } else {
                                        var225 = collisions2[var224];
                                    }
                                    var34 = var225 & 512 != 0;
                                } else {
                                    var34 = false;
                                }
                            } else {
                                var34 = true;
                            }
                        } else {
                            var34 = false;
                        }
                    } else {
                        var34 = false;
                    }
                    var228 = !var34;
                } else {
                    var228 = false;
                }
                var var38: CornerType;
                var var44: Int;
                var var33: Int;
                var var35: Int;
                if (var228) {
                    var38 = CornerType.BotLeft;
                    type = var38;
                } else {
                    var lmap12: LevelMap;
                    lmap12 = this.lmap;
                    var var249: Bool;
                    if (cx + 1 >= 0 && cx + 1 < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                        var249 = lmap12.collisions[cx + 1 + cy * lmap12.wid] & 225 == 1;
                    } else {
                        var249 = true;
                    }
                    var var267: Bool;
                    if (!var249) {
                        var lmap6: LevelMap;
                        lmap6 = this.lmap;
                        var var260: Int;
                        if (cx + 1 >= 0 && cx + 1 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                            var260 = lmap6.decoGrid[cx + 1 + cy * lmap6.wid];
                        } else {
                            var260 = 0;
                        }
                        var267 = var260 & 131072 != 0;
                    } else {
                        var267 = true;
                    }
                    var var40: Bool;
                    if (!var267) {
                        var lmap13: LevelMap;
                        lmap13 = this.lmap;
                        var var279: Int;
                        if (cx + 1 >= 0 && cx + 1 < lmap13.wid && cy >= 0 && cy < lmap13.hei) {
                            var279 = lmap13.decoGrid[cx + 1 + cy * lmap13.wid];
                        } else {
                            var279 = 0;
                        }
                        var40 = var279 & 256 != 0;
                    } else {
                        var40 = true;
                    }
                    var var41: Bool;
                    if (!var40) {
                        var lmap14: LevelMap;
                        lmap14 = this.lmap;
                        if (cx + 1 >= 0 && cx + 1 < lmap14.wid && cy >= 0 && cy < lmap14.hei) {
                            var41 = lmap14.collisions[cx + 1 + cy * lmap14.wid] & 64 != 0;
                        } else {
                            var41 = false;
                        }
                    } else {
                        var41 = true;
                    }
                    var var42: Bool;
                    if (var41) {
                        var lmap15: LevelMap;
                        lmap15 = this.lmap;
                        if (cx >= 0 && cx < lmap15.wid && cy + 1 >= 0 && cy + 1 < lmap15.hei) {
                            var42 = lmap15.collisions[cx + (cy + 1) * lmap15.wid] & 225 == 1;
                        } else {
                            var42 = true;
                        }
                    } else {
                        var42 = false;
                    }
                    var var351: Bool;
                    if (var42) {
                        var lmap16: LevelMap;
                        lmap16 = this.lmap;
                        var var324: Int;
                        var324 = cy + 1;
                        var var43: Bool;
                        if (cx >= 0 && cx < lmap16.wid && cy + 1 >= 0 && cy + 1 < lmap16.hei) {
                            if (lmap16.collisions[cx + var324 * lmap16.wid] & 8 != 0) {
                                var var341: Int;
                                var341 = var324 + 1;
                                var var347: Bool;
                                if (cx >= 0 && cx < lmap16.wid && var341 >= 0 && var341 < lmap16.hei) {
                                    var collisions3: Array<Int>;
                                    collisions3 = lmap16.collisions;
                                    var var343: Int;
                                    var343 = cx + var341 * lmap16.wid;
                                    var var344: Int;
                                    if ((var343 : UInt) >= (collisions3.length : UInt)) {
                                        var344 = 0;
                                    } else {
                                        var344 = collisions3[var343];
                                    }
                                    var347 = var344 & 1 != 0;
                                } else {
                                    var347 = true;
                                }
                                if (var347) {
                                    var var348: Int;
                                    var348 = var324 - 1;
                                    if (cx >= 0 && cx < lmap16.wid && var348 >= 0 && var348 < lmap16.hei) {
                                        var collisions4: Array<Int>;
                                        collisions4 = lmap16.collisions;
                                        var44 = lmap16.wid;
                                        var33 = cx + var348 * var44;
                                        var35 = collisions4.length;
                                        if ((cx + var348 * var44 : UInt) >= (var35 : UInt)) {
                                            var33 = 0;
                                        } else {
                                            var33 = collisions4[var33];
                                        }
                                        var33 = var33 & 512;
                                        var43 = var33 != 0;
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = true;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = false;
                        }
                        var351 = !var43;
                    } else {
                        var351 = false;
                    }
                    if (!var351) {
                        continue;
                    }
                    var38 = CornerType.BotRight;
                    type = var38;
                }
                var dx: Int;
                dx = 0;
                var dy: Int;
                dy = 0;
                switch (var38) {
                    case BotRight:
                        dx = -1;
                        dy = -1;
                    case BotLeft:
                        dx = 1;
                        dy = -1;
                    default:
                }
                var currentWidth: Int;
                currentWidth = 0;
                var valid: Bool;
                valid = true;
                while (valid) {
                    if (currentWidth >= 7) {
                        break;
                    }
                    currentWidth++;
                    var tx: Int;
                    tx = cx + currentWidth * dx;
                    var lmap17: LevelMap;
                    lmap17 = this.lmap;
                    var var361: Bool;
                    if (tx >= 0 && tx < lmap17.wid && cy >= 0 && cy < lmap17.hei) {
                        var collisions5: Array<Int>;
                        collisions5 = lmap17.collisions;
                        var44 = lmap17.wid;
                        var33 = tx + cy * var44;
                        var35 = collisions5.length;
                        if ((tx + cy * var44 : UInt) >= (var35 : UInt)) {
                            var33 = 0;
                        } else {
                            var33 = collisions5[var33];
                        }
                        var33 = var33 & 225;
                        var361 = var33 == 1;
                    } else {
                        var361 = true;
                    }
                    var var365: Bool;
                    if (!var361) {
                        var lmap18: LevelMap;
                        lmap18 = this.lmap;
                        var33 = cy - dy;
                        if (tx >= 0 && tx < lmap18.wid && var33 >= 0 && var33 < lmap18.hei) {
                            var35 = tx + var33 * lmap18.wid;
                            var35 = lmap18.collisions[var35];
                            var35 = var35 & 225;
                            var365 = var35 == 1;
                        } else {
                            var365 = true;
                        }
                        valid = var365;
                    } else {
                        var365 = false;
                        valid = false;
                    }
                    if (!var365) {
                        currentWidth--;
                    }
                }
                var currentHeight: Int;
                currentHeight = 0;
                valid = true;
                while (valid) {
                    if (currentHeight >= 12) {
                        break;
                    }
                    currentHeight++;
                    var ty: Int;
                    ty = cy + currentHeight * dy;
                    var lmap19: LevelMap;
                    lmap19 = this.lmap;
                    var var370: Bool;
                    if (cx >= 0 && cx < lmap19.wid && ty >= 0 && ty < lmap19.hei) {
                        var35 = cx + ty * lmap19.wid;
                        var35 = lmap19.collisions[var35];
                        var35 = var35 & 225;
                        var370 = var35 == 1;
                    } else {
                        var370 = true;
                    }
                    var var394: Bool;
                    if (var370) {
                        var lmap20: LevelMap;
                        lmap20 = this.lmap;
                        if (cx >= 0 && cx < lmap20.wid && ty >= 0 && ty < lmap20.hei) {
                            var35 = cx + ty * lmap20.wid;
                            var35 = lmap20.collisions[var35];
                            var35 = var35 & 8;
                            if (var35 != 0) {
                                var var387: Bool;
                                if (cx >= 0 && cx < lmap20.wid && ty + 1 >= 0 && ty + 1 < lmap20.hei) {
                                    var44 = cx + (ty + 1) * lmap20.wid;
                                    var44 = lmap20.collisions[var44];
                                    var44 = var44 & 1;
                                    var387 = var44 != 0;
                                } else {
                                    var387 = true;
                                }
                                if (var387) {
                                    var44 = ty - 1;
                                    var394 = cx >= 0 && cx < lmap20.wid && var44 >= 0 && var44 < lmap20.hei && lmap20.collisions[cx + var44 * lmap20.wid] & 512 != 0;
                                } else {
                                    var394 = true;
                                }
                            } else {
                                var394 = false;
                            }
                        } else {
                            var394 = false;
                        }
                    } else {
                        var394 = true;
                    }
                    if (var394) {
                        var lmap21: LevelMap;
                        lmap21 = this.lmap;
                        var var408: Bool;
                        if (cx - dx >= 0 && cx - dx < lmap21.wid && ty >= 0 && ty < lmap21.hei) {
                            var44 = cx - dx + ty * lmap21.wid;
                            var44 = lmap21.collisions[var44];
                            var44 = var44 & 225;
                            var408 = var44 == 1;
                        } else {
                            var408 = true;
                        }
                        var var414: Bool;
                        if (!var408) {
                            var lmap7: LevelMap;
                            lmap7 = this.lmap;
                            var44 = cx - dx;
                            var var411: Int;
                            if (var44 >= 0 && var44 < lmap7.wid && ty >= 0 && ty < lmap7.hei) {
                                var411 = lmap7.decoGrid[var44 + ty * lmap7.wid];
                            } else {
                                var411 = 0;
                            }
                            var414 = var411 & 131072 != 0;
                        } else {
                            var414 = true;
                        }
                        var var421: Bool;
                        if (!var414) {
                            var lmap22: LevelMap;
                            lmap22 = this.lmap;
                            var44 = cx - dx;
                            var var418: Int;
                            if (var44 >= 0 && var44 < lmap22.wid && ty >= 0 && ty < lmap22.hei) {
                                var418 = lmap22.decoGrid[var44 + ty * lmap22.wid];
                            } else {
                                var418 = 0;
                            }
                            var421 = var418 & 256 != 0;
                        } else {
                            var421 = true;
                        }
                        if (!var421) {
                            var lmap23: LevelMap;
                            lmap23 = this.lmap;
                            var44 = cx - dx;
                            valid = var44 >= 0 && var44 < lmap23.wid && ty >= 0 && ty < lmap23.hei && lmap23.collisions[var44 + ty * lmap23.wid] & 64 != 0;
                        } else {
                            valid = true;
                        }
                    } else {
                        valid = false;
                    }
                    if (!valid) {
                        currentHeight--;
                    }
                }
                if (currentHeight < 1) {
                    continue;
                }
                switch (type) {
                    case BotRight:
                        result.push({ rectangle: new Rectangle(cx - currentWidth, cy - currentHeight, currentWidth + 1, currentHeight + 1), cornerType: type, type: DirtExtRectangleType.None });
                    case BotLeft:
                        result.push({ rectangle: new Rectangle(cx, cy - currentHeight, currentWidth + 1, currentHeight + 1), cornerType: type, type: DirtExtRectangleType.None });
                    default:
                }
            }
        }
        return result;
    }

    public function prepareDirtExtRectangle(rectCandidates: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>): Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> {
        if (rectCandidates.length <= 0) {
            return rectCandidates;
        }
        var topExtCornerRect: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = ([] : Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>);
        var bottomIntCornerRect: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = ([] : Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>);
        var horizontalDirtExtRect: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }> = ([] : Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>);
        var lastRectCandidate: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = rectCandidates[rectCandidates.length - 1];
        lastRectCandidate.type = DirtExtRectangleType.TumulusBottom;
        var newTopRect: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = { rectangle: new Rectangle(lastRectCandidate.rectangle.x, lastRectCandidate.rectangle.y - 2, 2, 2), cornerType: lastRectCandidate.cornerType, type: DirtExtRectangleType.ExtCorner };
        if (lastRectCandidate.cornerType == CornerType.BotRight) {
            var newTopRectRectangle: Rectangle = newTopRect.rectangle;
            var rectangleX: Int = lastRectCandidate.rectangle.x;
            newTopRectRectangle.x = rectangleX + lastRectCandidate.rectangle.wid - 2;
            if (lastRectCandidate.rectangle.wid > 6) {
                var lastRectCandidateRectangle: Rectangle;
                lastRectCandidateRectangle = lastRectCandidate.rectangle;
                lastRectCandidateRectangle.x += lastRectCandidate.rectangle.wid - 6;
            }
        }
        topExtCornerRect.push(newTopRect);
        var var78: Int = rectCandidates.length - 1;
        for (i in 0...var78) {
            var dirtExtRect: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; };
            dirtExtRect = rectCandidates[i];
            var dirtExtRectRectangle: Rectangle;
            dirtExtRectRectangle = dirtExtRect.rectangle;
            var rect: Rectangle;
            rect = dirtExtRectRectangle;
            dirtExtRect.type = DirtExtRectangleType.Vertical;
            var var29: Int;
            var29 = rect.wid;
            var var35: Int;
            if (var29 > 2) {
                var29 = dirtExtRectRectangle.wid;
                var horizontalWid: Int;
                horizontalWid = dirtExtRectRectangle.wid - 2;
                var rectWid: Int;
                rectWid = rect.wid;
                var newHorizontalRect: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; };
                newHorizontalRect = { rectangle: new Rectangle(0, 0, rect.wid - 2, 2), cornerType: dirtExtRect.cornerType, type: DirtExtRectangleType.Horizontal };
                if (dirtExtRect.cornerType == CornerType.BotRight) {
                    newHorizontalRect.rectangle.x = rect.x;
                    var35 = rect.x;
                    rect.x += horizontalWid;
                } else {
                    var newHorizontalRectRectangle: Rectangle;
                    newHorizontalRectRectangle = newHorizontalRect.rectangle;
                    var35 = rect.x;
                    var35 = rect.x + 2;
                    newHorizontalRectRectangle.x = var35;
                }
                rect.wid = 2;
                var newHorizontalRectRectangle2: Rectangle;
                newHorizontalRectRectangle2 = newHorizontalRect.rectangle;
                var35 = rect.y;
                var35 = rect.y + rect.hei;
                var35 -= 2;
                var35 -= 1;
                newHorizontalRectRectangle2.y = var35;
                horizontalDirtExtRect.push(newHorizontalRect);
            }
            var29 = rect.hei;
            if (var29 > 2) {
                var29 = rect.hei;
                var29 = rect.hei - 2;
                rect.hei = var29;
            }
            var29 = rect.x;
            var35 = rect.y;
            var rectangle2: Rectangle;
            rectangle2 = new Rectangle(var29, rect.y + rect.hei, rect.wid, 2);
            var var96: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; };
            var96 = cast {};
            var96.rectangle = rectangle2;
            var dirtExtRectCornerType: CornerType;
            dirtExtRectCornerType = dirtExtRect.cornerType;
            var96.cornerType = dirtExtRect.cornerType;
            var96.type = DirtExtRectangleType.IntCorner;
            bottomIntCornerRect.push(var96);
            if (i != 0) {
                var rectX: Int;
                rectX = rect.x;
                var rectY: Int;
                rectY = rect.y;
                var rectangle3: Rectangle;
                rectangle3 = new Rectangle(rectX, rect.y - 2, rect.wid, 2);
                topExtCornerRect.push({ rectangle: rectangle3, cornerType: dirtExtRect.cornerType, type: DirtExtRectangleType.ExtCorner });
            } else {
                var horizontalOffset: Int;
                horizontalOffset = (dirtExtRect.cornerType == CornerType.BotLeft ? 5 : 0);
                var var43: Int;
                var43 = rect.x;
                var43 = rect.x - horizontalOffset;
                var var44: Int;
                var44 = rect.y;
                var44 = rect.y - 5;
                var rectWid2: Int;
                rectWid2 = rect.wid;
                var rectangle4: Rectangle;
                rectangle4 = new Rectangle(var43, var44, rect.wid + 5, 5);
                topExtCornerRect.push({ rectangle: rectangle4, cornerType: dirtExtRect.cornerType, type: DirtExtRectangleType.TumulusTopCorner });
                if (dirtExtRect.cornerType == CornerType.BotRight) {
                    var startingRectTopOutlineTumulus2: Array<Rectangle>;
                    startingRectTopOutlineTumulus2 = cast this.startingRectTopOutlineTumulus;
                    var var47: Int;
                    var47 = rect.x;
                    var47 = rect.x - horizontalOffset;
                    var47 += 7;
                    var rectY2: Int;
                    rectY2 = rect.y;
                    startingRectTopOutlineTumulus2.push(new Rectangle(var47, rect.y - 5, 1, 5));
                }
            }
            if (dirtExtRect.cornerType == CornerType.BotRight) {
                var dirtExtRectRectangle2: Rectangle;
                dirtExtRectRectangle2 = dirtExtRect.rectangle;
                dirtExtRectRectangle2.x--;
            }
        }
        var rect1: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = null;
        for (rect1_it in topExtCornerRect) {
            rect1 = rect1_it;
            rectCandidates.push(rect1);
        }
        var rect1: { var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; } = null;
        for (rect1_it in bottomIntCornerRect) {
            rect1 = rect1_it;
            rectCandidates.push(rect1);
        }
        for (rect1 in horizontalDirtExtRect) {
            rectCandidates.push(rect1);
        }
        return rectCandidates;
    }

    public function renderDirtExtRectangle(rectCanditates: Array<{ var cornerType: CornerType; var rectangle: Rectangle; var type: DirtExtRectangleType; }>): Void {
        var type: CornerType;
        var rect: Rectangle;
        var flipMode: TileFlipMode;
        var var4: Int;
        for (candidate in rectCanditates) {
            type = candidate.cornerType;
            rect = candidate.rectangle;
            if (type == CornerType.BotLeft) {
                flipMode = TileFlipMode.FlipX;
            } else {
                flipMode = TileFlipMode.None;
            }
            var4 = Type.enumIndex(candidate.type);
            switch (var4) {
                case 0:
                    super.addTile(this.groupOutsideBackWalls, "dirtExtHorizontal" + rect.wid, rect.x, rect.y, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 1:
                    super.addTile(this.groupOutsideBackWalls, "dirtExtVertical" + rect.hei, rect.x, rect.y, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 2:
                    super.addTile(this.groupOutsideBackWalls, "dirtExtIntCorner", rect.x, rect.y, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 3:
                    super.addTile(this.groupOutsideBackWalls, "dirtExtExtcorner", rect.x, rect.y, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 4:
                    super.addTile(this.groupOutsideBackWalls, "dirtExtBase", rect.x, rect.y, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
                case 5:
                    super.addTile(this.groupOutsideBackWalls, "dirtExtTopCorner", rect.x, rect.y, 0.0, 0.0, 0.0, 0.0, 2, null, null, flipMode, null, null);
            }
        }
    }

    public function displayTumulusBottom(room: Room): Void {
        if (room.rGroup == 88) {
            super.addTile(this.groupFrontWalls, "tumulusBottomMid", room.x, room.y + room.hei - 1, 0.0, 0.0, 0.0, 0.0, 268435456, null, null, null, null, null);
        } else {
            var cx: Int;
            var flipMode: TileFlipMode;
            var px: Float;
            if (cast(room.genData.shouldBeFlipped, Bool)) {
                cx = room.x + room.wid - 1;
                flipMode = TileFlipMode.FlipX;
                px = 1.0;
            } else {
                cx = room.x;
                flipMode = TileFlipMode.None;
                px = 0.0;
            }
            var cy: Int = 0;
            var var53: Int = room.hei - 1;
            for (i in 0...var53) {
                var ry: Int;
                ry = room.hei - 1 - i;
                ry += room.y;
                cy = ry;
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var59: Int;
                var59 = (cast(room.genData.shouldBeFlipped, Bool) ? -1 : 1);
                var var60: Int;
                var60 = cx + var59;
                var var67: Int;
                if (cx + var59 >= 0 && cx + var59 < lmap2.wid && ry >= 0 && ry < lmap2.hei) {
                    var67 = lmap2.decoGrid[var60 + ry * lmap2.wid];
                } else {
                    var67 = 0;
                }
                if (var67 & 4194304 != 0) {
                    break;
                }
            }
            if (cast(room.genData.shouldBeFlipped, Bool)) {
                cx++;
            }
            var roomRGroup: Int = room.rGroup;
            var spriteName: String;
            switch (roomRGroup) {
                case 85:
                    if (room.rTemplate == "TU_SwordArena") {
                        cx++;
                        spriteName = "tumulusBottom33";
                    } else {
                        spriteName = "todo";
                    }
                case 86, 87:
                    spriteName = "tumulusBottomCorner";
                case 89:
                    cx++;
                    spriteName = (room.wid > 28 ? "tumulusBottom20" : "tumulusBottom16");
                case 90:
                    cx++;
                    spriteName = "tumulusBottom33";
                default:
                    spriteName = "todo";
            }
            super.addTile(this.groupFrontWalls, spriteName, cx, cy, 0.0, 0.0, px, 0.0, 268435456, null, null, flipMode, null, null);
        }
    }

    public override function updateBiomeFx(): Void {
        var var31: Int;
        var var49: Null<Int>;
        super.updateBiomeFx();
        var hero: en.Hero = this.level.game.hero;
        var shouldDisplayDust: Bool = false;
        var shouldDisplayWindAndLeaves: Bool = true;
        if (hero != null) {
            var levelMap: LevelMap = this.level.map;
            var heroCx: Int = hero.cx;
            var heroCy: Int = hero.cy;
            if (heroCx >= 0 && heroCx < levelMap.wid && heroCy >= 0 && heroCy < levelMap.hei) {
                var31 = levelMap.decoGrid[heroCx + heroCy * levelMap.wid];
            } else {
                var31 = 0;
            }
            shouldDisplayDust = var31 & 8 == 0;
            var room: Room = this.level.map.getRoomAt(hero.cx, hero.cy);
            if (room != null && room.isInZBranch()) {
                shouldDisplayWindAndLeaves = false;
            }
        }
        var levelFx: Fx = this.level.fx;
        var rainLayerSb2: HSpriteBatch = this.rainLayerSb;
        var windLayerSb2: HSpriteBatch = this.windLayerSb;
        if (this.lmap.biome.waterLight == null) {
            var49 = Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25);
        } else {
            var49 = this.lmap.biome.waterLight;
        }
        levelFx.biomeTumulus(rainLayerSb2, windLayerSb2, cast(var49, Int), this.lmap.hei * 24, shouldDisplayDust, shouldDisplayWindAndLeaves);
    }

    public function addHangedDeadBody(cx: Int, cy: Int): Void {
        (new en.deco.HangedDeadBody(this.level, (cx + 0.5) * 24.0, cy * 24)).init();
    }

    public override function reloadRenderConf(): Void {
        super.reloadRenderConf();
        if (this.cloudGroups != null) {
            for (cb in this.cloudGroups) {
                var cbColor: h3d.Vector;
                cbColor = cb.color;
                var cloudColor2: h3d.Vector;
                cloudColor2 = this.cloudColor;
                cbColor.x = cloudColor2.x;
                cbColor.y = cloudColor2.y;
                cbColor.z = cloudColor2.z;
                cbColor.w = cloudColor2.w;
            }
        }
    }

    public static function __anon_33419(infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, __cx1: ParallaxEmitter, __cx2: Float, __cx3: Tumulus): Void {
        __cx3.level.fx.godRays(__cx3.godrayLayerSb, __cx1, cast(infos.color, Int), __cx2);
    }
}
