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

enum __ClosureCtx_18831 {
    Ctx(arg0: ((Float, Float, Float, Int, Bool) -> Void), arg1: Float, arg2: Float, arg3: Int, arg4: Bool);
}

enum __ClosureCtx_9109 {
    Ctx(arg0: ((Float, Float, Int) -> Void), arg1: Float, arg2: Float);
}

class Shipwreck extends DynamicBiomeDisp {
    public var glowShader: GlowKey;
    public var horizonCY: Int;
    public var horizonY: Float;
    public var centerX: Float;
    public var fishSprite: HSprite;
    public var godrayInfos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; };
    public var behindWaterfallScrollers: Array<h2d.Bitmap>;
    public var frontOfWaterfallScrollers: Array<h2d.Bitmap>;
    public var maskScrollers: Array<h2d.Mask>;
    public var godRays: Array<{ var mask: h2d.Mask; var rays: Array<Dynamic>; var room: Room; var sb: HSpriteBatch; }>;
    public var blorgSprites: Array<HSprite>;
    public var waterfallInfos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; };
    public var waterfallSprite: h2d.Object<Dynamic>;
    public var waterfallDisplaceSb: HSpriteBatch;
    public var waterfallAddSb: HSpriteBatch;
    public var waterfalls: Array<WaterFall>;
    public var seaSprite: h2d.Object<Dynamic>;
    public var seaSurfaceSb: HSpriteBatch;
    public var bubblesFxSb: HSpriteBatch;
    public var gradientMapShaderToUpdate: Array<GradientMap>;
    public var dioramaFog: h2d.Graphics;
    public var dioramaDarkness: h2d.Graphics;
    public var mainPropsGlowShader: GlowKey;
    public var ambiantChannel: hxd.snd.Channel;

    public function new(p: pr.Level, m: LevelMap, biome1: String, biome2: String) {
        this.godRays = ([] : Array<{ var mask: h2d.Mask; var rays: Array<Dynamic>; var room: Room; var sb: HSpriteBatch; }>);
        var blendConf: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; } = { blendLights: true, blendCamDust: true, blendCamFog: true, blendAmbientFog: true, blendAmbient: true, blendGroundSmoke: true, blendShadows: false };
        this.gradientMapShaderToUpdate = ([] : Array<GradientMap>);
        super(p, m, biome1, biome2, blendConf, (cast Data.level.byId.get("Shipwreck") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        var var58: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var58[0] = cast { inner: 4438814, outer: 2509740 };
        var colorsData1: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var58);
        this.glowShader = new GlowKey(colorsData1);
        this.groupFrontWalls.addShader(this.glowShader);
        var var65: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var65[0] = cast { inner: cast(m.infos.props.propsInnerGlow, Int), outer: m.infos.props.propsOuterGlow };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var65);
        this.mainPropsGlowShader = new GlowKey(colorsData);
        this.groupMainProps.addShader(this.glowShader);
        this.waterfallSprite = new h2d.Object<Dynamic>(null);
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
        this.seaSprite = new h2d.Object<Dynamic>(null);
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

    public function findParallaxInfoByName(name: String): { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; } {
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
        var var8: Int = Std.int(px / 24.0);
        var var91: Int = Std.int(py / 24.0) - 1;
        var var98: Int;
        if (var8 >= 0 && var8 < lmap2.wid && var91 >= 0 && var91 < lmap2.hei) {
            var98 = lmap2.decoGrid[var8 + var91 * lmap2.wid];
        } else {
            var98 = 0;
        }
        if (var98 & 262144 != 0 && checkWallUsed) {
            return;
        }
        var lmap3: LevelMap = this.lmap;
        var var104: Int = Std.int(px / 24.0);
        var var107: Int = Std.int(py / 24.0) - 1;
        var var115: Int;
        if (var104 >= 0 && var104 < lmap3.wid && var107 >= 0 && var107 < lmap3.hei) {
            var115 = lmap3.decoGrid[var104 + var107 * lmap3.wid];
        } else {
            var115 = 0;
        }
        if (var115 & 64 != 0) {
            return;
        }
        var lmap4: LevelMap = this.lmap;
        var var122: Int = Std.int(px / 24.0);
        var var125: Int = Std.int(py / 24.0) - 1;
        var var133: Int;
        if (var122 >= 0 && var122 < lmap4.wid && var125 >= 0 && var125 < lmap4.hei) {
            var133 = lmap4.decoGrid[var122 + var125 * lmap4.wid];
        } else {
            var133 = 0;
        }
        if (var133 & 16384 != 0) {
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
        var light_: HSpriteBE;
        if (this.horizonY < py1) {
            light_ = super.addLightFX("fxTorchTurquoise");
        } else {
            light_ = super.addLightFX("fxTorchYellow");
        }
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
        var var163: AnimManager = light_._animManager;
        if (!var163.destroyed && var163.stack.length > 0) {
            var163.stack[var163.stack.length - 1].speed = 0.5;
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
        var e: Emitter = new Emitter("torch", 60);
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
        e.x = px1;
        e.y = py1 - 2;
        if (null != null) {
            e.wid = cast(null, Float);
        }
        if (null != null) {
            e.hei = cast(null, Float);
        }
        if (null == null && null != null) {
            e.hei = cast(null, Float);
        }
        e.padding = 50;
        e.tickS = 0.3;
        var __cap0: ((Float, Float, Int) -> Void) = fx.torchFlame;
        var __cap1: Float = e.x;
        var __cap2: Float = e.y;
        e.onUpdate = (function(): Void { __anon_33290(__cap0, __cap1, __cap2); });
        var lmap5: LevelMap = this.lmap;
        var var70: DecoFlag = DecoFlag.WallUsed;
        var var209: Int = Std.int(px1 / 24);
        var var212: Int = Std.int(py1 / 24) - 1;
        for (var73 in 0...2) {
            for (var76 in 0...1) {
                var var215: Int;
                var215 = var209 + var76 + (var212 + var73) * lmap5.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap5.decoGrid;
                var var219: Int;
                var219 = 1 << Type.enumIndex(var70);
                decoGrid2[var215] = decoGrid2[var215] | var219;
            }
        }
        this.level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/env/torch_loop1.wav", hxd.res.Sound) : hxd.res.Sound), px1, py1, 0.1);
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
            var var18: Int;
            var18 = 0;
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            while (var18 < lmapWid) {
                var cx: Int;
                cx = var18;
                var xmax: Int;
                xmax = cx;
                xmax = cx;
                var18++;
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var46: Int;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                    var46 = lmap3.decoGrid[cx + cy * lmap3.wid];
                } else {
                    var46 = 0;
                }
                var var27: Bool;
                if (var46 & 512 != 0) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var61: Int;
                    if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                        var61 = lmap2.decoGrid[cx + cy * lmap2.wid];
                    } else {
                        var61 = 0;
                    }
                    var27 = var61 & 131072 == 0;
                } else {
                    var27 = false;
                }
                var var28: Bool;
                if (var27) {
                    var lmap4: LevelMap;
                    lmap4 = this.lmap;
                    var var78: Int;
                    if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                        var78 = lmap4.decoGrid[cx + cy * lmap4.wid];
                    } else {
                        var78 = 0;
                    }
                    var28 = var78 & 134217728 == 0;
                } else {
                    var28 = false;
                }
                var isValid: Bool;
                isValid = var28 && cx < this.lmap.wid;
                if (start < 0 && isValid) {
                    start = cx;
                } else {
                    if (start > 0 && !isValid) {
                        var width: Int;
                        width = cx - start;
                        if (width < 4) {
                            start = -1;
                        } else {
                            var tgSmoke2: h2d.TileGroup;
                            tgSmoke2 = this.tgSmoke;
                            tgSmoke2.content.addTransform(start * 24, (cy + 1) * 24, width * 24 / tile.width, 1.0, 0.0, tgSmoke2.curColor, tile);
                            start = -1;
                        }
                    }
                }
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        var waterfallDisplaceSb2: HSpriteBatch = this.waterfallDisplaceSb;
        if (waterfallDisplaceSb2 != null && waterfallDisplaceSb2.parent != null) {
            waterfallDisplaceSb2.parent.removeChild(waterfallDisplaceSb2);
        }
        var waterfallAddSb2: HSpriteBatch = this.waterfallAddSb;
        if (waterfallAddSb2 != null && waterfallAddSb2.parent != null) {
            waterfallAddSb2.parent.removeChild(waterfallAddSb2);
        }
        var waterfallSprite2: h2d.Object<Dynamic> = this.waterfallSprite;
        if (waterfallSprite2 != null && waterfallSprite2.parent != null) {
            waterfallSprite2.parent.removeChild(waterfallSprite2);
        }
        var seaSurfaceSb2: HSpriteBatch = this.seaSurfaceSb;
        if (seaSurfaceSb2 != null && seaSurfaceSb2.parent != null) {
            seaSurfaceSb2.parent.removeChild(seaSurfaceSb2);
        }
        var bubblesFxSb2: HSpriteBatch = this.bubblesFxSb;
        if (bubblesFxSb2 != null && bubblesFxSb2.parent != null) {
            bubblesFxSb2.parent.removeChild(bubblesFxSb2);
        }
        var seaSprite2: h2d.Object<Dynamic> = this.seaSprite;
        if (seaSprite2 != null && seaSprite2.parent != null) {
            seaSprite2.parent.removeChild(seaSprite2);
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
        var var13: Array<Rectangle> = ([] : Array<Rectangle>);
        for (var17 in rects) {
            if (var17.wid >= 3 && var17.hei >= 3) {
                var13.push(var17);
            }
        }
        rects = var13;
        for (r in rects) {
            if (Math.random() < (cast 0)) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var rX: Int;
                rX = r.x;
                var rY: Int;
                rY = r.y;
                var var53: Int;
                if (rX >= 0 && rX < lmap2.wid && rY >= 0 && rY < lmap2.hei) {
                    var53 = lmap2.decoGrid[rX + rY * lmap2.wid];
                } else {
                    var53 = 0;
                }
                if (var53 & 4194304 != 0 && r.hei <= 3) {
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
            var var15: Array<Rectangle> = ([] : Array<Rectangle>);
            for (var21 in rects) {
                if (var21.hei >= smallestTile.height && var21.wid >= smallestTile.width) {
                    var15.push(var21);
                }
            }
            rects = var15;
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
                var var63: Int;
                var63 = rect.x + rect.wid - 1;
                var cx: Int;
                for (cx in rect.x...var63) {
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
            var var15: Array<Rectangle> = ([] : Array<Rectangle>);
            for (var21 in rects) {
                if (var21.hei >= smallestTile.height && var21.wid >= smallestTile.width) {
                    var15.push(var21);
                }
            }
            rects = var15;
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
            var var16: Array<Rectangle> = ([] : Array<Rectangle>);
            for (var22 in rects) {
                if (var22.hei >= smallestTile.height && var22.wid >= smallestTile.width) {
                    var16.push(var22);
                }
            }
            rects = var16;
            blorgSpriteSizes.reverse();
            blorgGlowSpriteSizes.reverse();
            for (r in rects) {
                if (Math.random() < 0.6) {
                    var withGlow: Bool;
                    withGlow = Math.random() > 0.5;
                    var cx: Int;
                    cx = r.x;
                    var cy: Int;
                    cy = r.y;
                    var rWid: Int;
                    rWid = r.wid;
                    var rHei: Int;
                    rHei = r.hei;
                    var var73: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>;
                    if (withGlow) {
                        var73 = blorgGlowSpriteSizes;
                    } else {
                        var73 = blorgSpriteSizes;
                    }
                    var tileData: { var frames: Array<Int>; var height: Int; var width: Int; };
                    tileData = this.getBiggestSpriteSizeThatFit(rWid, rHei, var73);
                    cx = r.x + Std.random(r.wid - tileData.width + 1);
                    cy = r.y + Std.random(r.hei - tileData.height + 1);
                    var frame: Int;
                    frame = tileData.frames[Std.random(tileData.frames.length - 1 + 1)];
                    this.placeBlorg(frame, cx, cy, withGlow);
                    var levelFx: Fx;
                    levelFx = this.level.fx;
                    var e: Emitter;
                    e = new Emitter("blorg", 60);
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
                    e.x = cx * 24;
                    e.y = cy * 24;
                    if (null != null) {
                        e.wid = cast(null, Float);
                    }
                    if (null != null) {
                        e.hei = cast(null, Float);
                    }
                    if (null == null && null != null) {
                        e.hei = cast(null, Float);
                    }
                    e.padding = 50;
                    e.tickS = 0.5;
                    e.onUpdate = () -> __anon_33292(__ClosureCtx_18831.Ctx(this.level.fx.blorgDisplace, cx * 24, cy * 24, frame, withGlow));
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
        ncolSelector = new Selector(768, 776, Compare.Equal, 0, null);
        var iterator2: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
        while (iterator2.hasNext()) {
            rects.push(iterator2.next());
        }
        var ncolSelector1: Selector = new Selector(4194560, 4194568, Compare.Equal, 0, null);
        var iterator3: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
        while (iterator3.hasNext()) {
            rects.push(iterator3.next());
        }
        var frontJunkSpriteSizes: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSizeByHeight(spriteName);
        var maxWidth: Int = this.getMaxWidth(frontJunkSpriteSizes);
        var minWidth: Int = this.getMinWidth(frontJunkSpriteSizes);
        var samples: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = ([] : Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>);
        for (rect in rects) {
            var var24: Int;
            var24 = rect.x;
            if (var24 != 0 && rect.x != this.lmap.wid - 1) {
                var24 = rect.wid;
                if (var24 > 1 && rect.hei > 1) {
                    var min: Float;
                    min = Math.min(rect.wid, rect.hei);
                    if (min == rect.wid && rect.wid == 2) {
                        rect.wid = 1;
                        var24 = rect.x;
                        rects.push(new Rectangle(rect.x + 1, rect.y, 1, rect.hei));
                    } else {
                        if (min != rect.hei || rect.hei != 2) {
                            continue;
                        }
                        rect.hei = 1;
                        var rectX: Int;
                        rectX = rect.x;
                        var rectY: Int;
                        rectY = rect.y;
                        rects.push(new Rectangle(rectX, rect.y + 1, rect.wid, 1));
                    }
                }
                var cx: Int;
                cx = rect.x;
                var cy: Int;
                cy = rect.y;
                var flipMode: TileFlipMode;
                var widthThreshold: Int;
                var frame: Int;
                if (rect.wid == 1 && rect.hei > 1) {
                    flipMode = TileFlipMode.None;
                    if (cx < this.lmap.wid && this.lmap.getRoomAt(cx + 1, cy) != null) {
                        if (this.lmap.getRoomAt(cx - 1, cy) != null) {
                            var rectCY: Int;
                            rectCY = 1;
                            while (rectCY < rect.hei) {
                                var roomAt: Room;
                                roomAt = this.lmap.getRoomAt(cx - 1, cy + rectCY);
                                if (roomAt == null) {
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
                            var rectCX: Int;
                            rectCX = 1;
                            while (rectCX < rect.wid) {
                                var roomAt2: Room;
                                roomAt2 = this.lmap.getRoomAt(cx + rectCX, cy + 1);
                                if (roomAt2 == null) {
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
            rects.push(iterator2.next());
        }
        var ncolSelector1: Selector = new Selector(4194560, 4194568, Compare.Equal, 0, null);
        var iterator3: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
        while (iterator3.hasNext()) {
            rects.push(iterator3.next());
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
                                frame = outlineBoatSpriteSizes[id].frames[Std.random(outlineBoatSpriteSizes[id].frames.length - 1 + 1)];
                                offsetY = Std.random(Std.int(Math.max(0.0, rect.hei - this.getHeightForFrame(spriteName, frame, outlineBoatSpriteSizes))) + 1);
                                super.addTileAtFrame(this.groupFrontWalls, spriteName, rect.x, rect.y + offsetY, frame, cast 0, cast 0, cast 0, cast 0, 2, 0, null, flipMode, null, null);
                            }
                        } else {
                            minSpace = this.getMinWidthSpaceInLevelMap(rect, maxWidth, true);
                            if (minWidth < minSpace) {
                                id = this.getRandomSpriteThatFit(rect.hei, outlineBoatSpriteSizes);
                                frame = outlineBoatSpriteSizes[id].frames[Std.random(outlineBoatSpriteSizes[id].frames.length - 1 + 1)];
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
                                    frame = outlineBoatSpriteSizes[id].frames[Std.random(outlineBoatSpriteSizes[id].frames.length - 1 + 1)];
                                    offsetX = Std.random(Std.int(Math.max(0.0, rect.wid - this.getHeightForFrame(spriteName, frame, outlineBoatSpriteSizes))) + 1);
                                    super.addRotatedTileAtFrame(this.groupFrontWalls, spriteName, rect.x + offsetX, rect.y + 1, frame, cast 0, cast 0, cast 0, cast 0, 2, 0, flipMode, -Math.PI / 2.0, null);
                                }
                            } else {
                                minSpace = this.getMinHeightSpaceInLevelMap(rect, maxWidth, true);
                                if (minWidth < minSpace) {
                                    id = this.getRandomSpriteThatFit(rect.wid, outlineBoatSpriteSizes);
                                    frame = outlineBoatSpriteSizes[id].frames[Std.random(outlineBoatSpriteSizes[id].frames.length - 1 + 1)];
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
        var iterator2: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
        while (iterator2.hasNext()) {
            rects.push(iterator2.next());
        }
        var ncolSelector1: Selector = new Selector(4194560, 4194568, Compare.Equal, 0, null);
        var iterator3: { function hasNext(): Bool; function next(): Rectangle; } = (cast this.lmap.parser.getCoveringRectangles(ncolSelector1, SplitMode.MinRects) : { function iterator(): { function hasNext(): Bool; function next(): Rectangle; }; }).iterator();
        while (iterator3.hasNext()) {
            rects.push(iterator3.next());
        }
        spriteName = "outline/outlineBoatCornerFront";
        var outlineBoatSpriteSizes: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = this.getSortedDeckOfTileSize(spriteName);
        var maxWidth: Int = this.getMaxWidth(outlineBoatSpriteSizes);
        var maxHeight: Int = this.getMaxHeight(outlineBoatSpriteSizes);
        var maxSideLength: Float = Math.max(maxWidth, maxHeight);
        if (outlineBoatSpriteSizes.length != 0) {
            outlineBoatSpriteSizes.reverse();
            var cornerPoints: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
            var wid: Int;
            var hei: Int;
            for (rect in rects) {
                if (rect.x != 0 && rect.x != this.lmap.wid - 1 && rect.y != 0 && rect.y != this.lmap.hei - 1) {
                    cornerPoints.push(new tool.CPoint(rect.x, rect.y));
                    if (rect.wid > 1) {
                        cornerPoints.push(new tool.CPoint(rect.x + rect.wid - 1, rect.y));
                    } else {
                        if (rect.hei > 1) {
                            cornerPoints.push(new tool.CPoint(rect.x, rect.y + rect.hei - 1));
                        }
                    }
                }
            }
            var flipMode: TileFlipMode = TileFlipMode.None;
            for (point in cornerPoints) {
                var cx: Int;
                cx = point.cx;
                var cy: Int;
                cy = point.cy;
                var lmap6: LevelMap;
                lmap6 = this.lmap;
                var var153: Bool;
                if (cx - 1 >= 0 && cx - 1 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                    var153 = lmap6.collisions[cx - 1 + cy * lmap6.wid] & 225 == 1;
                } else {
                    var153 = true;
                }
                var var38: Bool;
                if (var153) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    if (cx >= 0 && cx < lmap2.wid && cy - 1 >= 0 && cy - 1 < lmap2.hei) {
                        var38 = lmap2.collisions[cx + (cy - 1) * lmap2.wid] & 225 == 1;
                    } else {
                        var38 = true;
                    }
                } else {
                    var38 = false;
                }
                var var42: CornerType;
                var type: CornerType;
                if (var38) {
                    var42 = CornerType.TopLeft;
                    type = var42;
                } else {
                    var lmap7: LevelMap;
                    lmap7 = this.lmap;
                    var var190: Bool;
                    if (cx + 1 >= 0 && cx + 1 < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                        var190 = lmap7.collisions[cx + 1 + cy * lmap7.wid] & 225 == 1;
                    } else {
                        var190 = true;
                    }
                    var var43: Bool;
                    if (var190) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        if (cx >= 0 && cx < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei) {
                            var43 = lmap3.collisions[cx + (cy - 1) * lmap3.wid] & 225 == 1;
                        } else {
                            var43 = true;
                        }
                    } else {
                        var43 = false;
                    }
                    if (var43) {
                        var42 = CornerType.TopRight;
                        type = var42;
                    } else {
                        var lmap8: LevelMap;
                        lmap8 = this.lmap;
                        var var227: Bool;
                        if (cx - 1 >= 0 && cx - 1 < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                            var227 = lmap8.collisions[cx - 1 + cy * lmap8.wid] & 225 == 1;
                        } else {
                            var227 = true;
                        }
                        var var46: Bool;
                        if (var227) {
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            if (cx >= 0 && cx < lmap4.wid && cy + 1 >= 0 && cy + 1 < lmap4.hei) {
                                var46 = lmap4.collisions[cx + (cy + 1) * lmap4.wid] & 225 == 1;
                            } else {
                                var46 = true;
                            }
                        } else {
                            var46 = false;
                        }
                        if (var46) {
                            var42 = CornerType.BotLeft;
                            type = var42;
                        } else {
                            var lmap9: LevelMap;
                            lmap9 = this.lmap;
                            var var264: Bool;
                            if (cx + 1 >= 0 && cx + 1 < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                                var264 = lmap9.collisions[cx + 1 + cy * lmap9.wid] & 225 == 1;
                            } else {
                                var264 = true;
                            }
                            var var49: Bool;
                            if (var264) {
                                var lmap5: LevelMap;
                                lmap5 = this.lmap;
                                if (cx >= 0 && cx < lmap5.wid && cy + 1 >= 0 && cy + 1 < lmap5.hei) {
                                    var49 = lmap5.collisions[cx + (cy + 1) * lmap5.wid] & 225 == 1;
                                } else {
                                    var49 = true;
                                }
                            } else {
                                var49 = false;
                            }
                            if (!var49) {
                                continue;
                            }
                            var42 = CornerType.BotRight;
                            type = var42;
                        }
                    }
                }
                var dx: Int;
                dx = 0;
                var dy: Int;
                dy = 0;
                switch (var42) {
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
                wid = 0;
                var valid: Bool;
                valid = true;
                while (valid) {
                    var var291: Float;
                    var291 = wid;
                    if (!(maxSideLength >= var291)) {
                        break;
                    }
                    wid++;
                    var tx: Int;
                    tx = cx + wid * dx;
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    var var310: Bool;
                    if (tx >= 0 && tx < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                        var310 = lmap10.collisions[tx + cy * lmap10.wid] & 225 == 1;
                    } else {
                        var310 = true;
                    }
                    if (!var310) {
                        var lmap11: LevelMap;
                        lmap11 = this.lmap;
                        valid = tx < 0 || tx >= lmap11.wid || cy - dy < 0 || cy - dy >= lmap11.hei || lmap11.collisions[tx + (cy - dy) * lmap11.wid] & 225 == 1;
                    } else {
                        valid = false;
                    }
                }
                hei = 0;
                valid = true;
                while (valid) {
                    var var330: Float;
                    var330 = hei;
                    if (!(maxSideLength >= var330)) {
                        break;
                    }
                    hei++;
                    var ty: Int;
                    ty = cy + hei * dy;
                    var lmap12: LevelMap;
                    lmap12 = this.lmap;
                    if (!(cx < 0 || cx >= lmap12.wid || ty < 0 || ty >= lmap12.hei || lmap12.collisions[cx + ty * lmap12.wid] & 225 == 1)) {
                        var lmap13: LevelMap;
                        lmap13 = this.lmap;
                        valid = cx - dx < 0 || cx - dx >= lmap13.wid || ty < 0 || ty >= lmap13.hei || lmap13.collisions[cx - dx + ty * lmap13.wid] & 225 == 1;
                    } else {
                        valid = false;
                    }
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
                var tileData: { var frames: Array<Int>; var height: Int; var width: Int; };
                tileData = this.getBiggestSpriteSizeThatFit(wid, hei, outlineBoatSpriteSizes);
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
                var var392: Int;
                switch (type) {
                    case TopLeft:
                    case TopRight:
                        cx += wid - tileData.width;
                    case BotRight:
                        var392 = cx + (wid - tileData.width);
                        cx = var392;
                        cy += hei - tileData.height;
                    case BotLeft:
                        cy += hei - tileData.height;
                }
                var tileDataFrames: Array<Int>;
                tileDataFrames = tileData.frames;
                var frame: Int;
                frame = tileData.frames[Std.random(tileData.frames.length - 1 + 1)];
                super.addTileAtFrame(this.groupFrontWalls, spriteName, cx, cy, frame, cast 0, cast 0, cast 0, cast 0, 2, 0, null, flipMode, null, null);
            }
        }
    }

    public function renderCornerExt(): Void {
        var flipMode: TileFlipMode = TileFlipMode.None;
        var shouldDisplay: Bool = false;
        var var32: Int = this.level.map.wid - 1;
        for (cx in 1...var32) {
            var levelMap: LevelMap;
            levelMap = this.level.map;
            var hei2: Int;
            hei2 = levelMap.hei;
            var var35: Int;
            var35 = levelMap.hei - 1;
            for (cy in 1...var35) {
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
        var var15: Int = rect.y + rect.hei;
        for (cy in rect.y...var15) {
            while (cx > 0) {
                if (cx >= this.lmap.wid || this.lmap.getRoomAt(cx, cy) != null || currentWidth >= maxLimit) {
                    break;
                }
                var var12: Int;
                var12 = cx + (towardLeft ? -1 : 1);
                cx = var12;
                currentWidth = (var12 - rect.x) * (towardLeft ? -1 : 1);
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
        var var15: Int = rect.x + rect.wid;
        for (cx in rect.x...var15) {
            while (cy > 0) {
                if (cy >= this.lmap.hei || this.lmap.getRoomAt(cx, cy) != null || currentHeight >= maxLimit) {
                    break;
                }
                var var12: Int;
                var12 = cy + (towardUp ? 1 : -1);
                cy = var12;
                currentHeight = (var12 - rect.y) * (towardUp ? 1 : -1);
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
            var var12: Array<{ var frames: Array<Int>; var height: Int; var width: Int; }> = ([] : Array<{ var frames: Array<Int>; var height: Int; var width: Int; }>);
            for (var36 in sizeOfSpritesDeck) {
                if (widthThreshold >= var36.width) {
                    var12.push(var36);
                }
            }
            sizeOfSpritesDeck = var12;
            if (sizeOfSpritesDeck.length == 0) {
                break;
            }
            var randomSprite: { var frames: Array<Int>; var height: Int; var width: Int; } = ArrayStd.getRandom((cast var12 : Array<Dynamic>), null);
            spritesArray.push(randomSprite);
            sizeToComplete -= randomSprite.height;
        }
        return spritesArray;
    }

    public function placeBlorg(frame: Int, cx: Int, cy: Int, withGlow: Bool): Void {
        var var86: Int;
        var decoGrid2: Array<Int>;
        var var89: Int;
        var spriteName: String = "blorg/blorg";
        if (withGlow) {
            spriteName = spriteName + "Glow";
        }
        var var11: Null<Int> = frame;
        if (var11 == null) {
            var11 = 0;
        }
        var hSprite: HSprite = new HSprite(this.level.slib, spriteName, var11, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        var blorg: HSprite = hSprite;
        this.blorgSprites.push(blorg);
        this.level.scroller.addChildAt(blorg, Const.DP_ROOM_WALLS);
        this.applyLayerConf(blorg, "MainBackWalls");
        var shaderNorm: NormalMap = new NormalMap(this.level.norm);
        (cast blorg.addShader(shaderNorm) : NormalMap);
        if (withGlow) {
            var var33: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var33[0] = cast { inner: 5247770, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var33);
            var glow: GlowKey = new GlowKey(colorsData);
            (cast hSprite.addShader(glow) : GlowKey);
        }
        blorg.posChanged = true;
        blorg.x = cx * 24;
        blorg.posChanged = true;
        blorg.y = cy * 24;
        var tileSize: tool.CPoint = this.level.slib.getTileSize(spriteName, frame);
        var lmap2: LevelMap = this.lmap;
        var var46: DecoFlag = DecoFlag.WallUsed;
        var var80: Int = Math.ceil(tileSize.cx * 0.041666666666666664);
        var var84: Int = Math.ceil(tileSize.cy * 0.041666666666666664);
        for (var50 in 0...var84) {
            for (var53 in 0...var80) {
                var86 = cx + var53 + (cy + var50) * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                var89 = 1 << Type.enumIndex(var46);
                decoGrid2[var86] = decoGrid2[var86] | var89;
            }
        }
        if (withGlow) {
            this.addLightOnBlorg(blorg.x, blorg.y, frame);
        }
    }

    public function addLightOnBlorg(px: Float, py: Float, frame: Int): Void {
        var var8: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var14: Array<Float>;
        var var15: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var36: Array<Float>;
        var var45: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var53: Array<Float>;
        var offsetX: Float = 0.0;
        var offsetY: Float = 0.0;
        if (frame < 5 && frame >= 0) {
            if (Data.truelle == null) {
                var8 = null;
            } else {
                var8 = Data.truelle.byId.get("ShipwreckBlorgLightOffset");
            }
            if (var8 == null) {
                var14 = null;
            } else {
                var14 = var8.value0;
            }
            offsetX = var14[frame];
            if (Data.truelle == null) {
                var15 = null;
            } else {
                var15 = Data.truelle.byId.get("ShipwreckBlorgLightOffset");
            }
            if (var15 == null) {
                var36 = null;
            } else {
                var36 = var15.value1;
            }
            offsetY = var36[frame];
        }
        if (Data.truelle == null) {
            var45 = null;
        } else {
            var45 = Data.truelle.byId.get("ShipwreckBlorgLightRadius");
        }
        if (var45 == null) {
            var53 = null;
        } else {
            var53 = var45.value0;
        }
        super.addDecoLight(px + offsetX, py + offsetY, "Torch", var53[frame]);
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
        for (var11 in sortedDeck) {
            if (width >= var11.width && height >= var11.height) {
                sortedDeck1.push(var11);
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
            var var16: tool.CPoint;
            var16 = frameSizeArray[i];
            var point: tool.CPoint;
            point = var16;
            if (point == null) {
                continue;
            }
            width = Math.ceil(var16.cx * 0.041666666666666664);
            height = Math.ceil(var16.cy * 0.041666666666666664);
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
        var var28: ((Dynamic, Dynamic) -> Int);
        if (__anon_33293 == null) {
            var28 = null;
        } else {
            var28 = __anon_33293;
        }
        result.sort(var28);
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
        var var22: ((Dynamic, Dynamic) -> Int);
        if (__anon_33295 == null) {
            var22 = null;
        } else {
            var22 = __anon_33295;
        }
        result.sort(var22);
        return result;
    }

    public function addFish(inner: Int, outer: Int): Void {
        this.fishSprite = new HSprite(Assets.gameElements, "AnchorWeapon", 0, null);
        this.level.scroller.addChildAt(this.fishSprite, Const.DP_BACKGROUND);
        var fishSpritePivot: SpritePivot = this.fishSprite.pivot;
        fishSpritePivot.centerFactorX = 0.5;
        fishSpritePivot.centerFactorY = 0.5;
        fishSpritePivot.usingFactor = true;
        fishSpritePivot.isUndefined = false;
        var fishSprite2: HSprite = this.fishSprite;
        fishSprite2.posChanged = true;
        fishSprite2.x = 48.0;
        fishSprite2.posChanged = true;
        fishSprite2.y = (this.horizonCY + 2) * 24;
        var var19: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var19[0] = cast { inner: inner, outer: outer };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var19);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.fishSprite.addShader(glowShader) : GlowKey);
    }

    public function renderWaterInBackground(cx: Int, cy: Int, width: Int, height: Int, waterColor: Int, waterColorLight: Int): Void {
        var padding: Int = 5;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var waterTile: h2d.Tile = (cast hxd.Res.get_loader().loadCache("textures/water.png", hxd.res.Image) : hxd.res.Image).toTile();
        var x: Int = cx * 24;
        var y: Int = cy * 24;
        var b: h2d.Bitmap;
        var bArray: Array<{ var b: h2d.Bitmap; var dx: Float; }> = ([] : Array<{ var b: h2d.Bitmap; var dx: Float; }>);
        var n: Int = 2;
        var var96: Float;
        for (i in 0...n) {
            b = new h2d.Bitmap(waterTile.clone(), null);
            this.level.scroller.addChildAt(b, Const.DP_BACKGROUND);
            b.posChanged = true;
            b.x = x;
            b.posChanged = true;
            b.y = y;
            var bTile2: h2d.Tile;
            bTile2 = b.tile;
            var var79: Float;
            var79 = width * 24 + padding * 2;
            var var84: Int;
            if (var79 > 0.0) {
                var var81: Int;
                var81 = Std.int(var79 + 0.5);
                var84 = (var81 < var79 ? var81 + 1 : var81);
            } else {
                if (var79 < 0.0) {
                    var var88: Int;
                    var88 = Std.int(var79 - 0.5);
                    var84 = (var88 < var79 ? var88 + 1 : var88);
                } else {
                    var84 = 0;
                }
            }
            var96 = height * 24 + padding;
            var var102: Int;
            if (var96 > 0.0) {
                var var99: Int;
                var99 = Std.int(var96 + 0.5);
                var102 = (var99 < var96 ? var99 + 1 : var99);
            } else {
                if (var96 < 0.0) {
                    var var106: Int;
                    var106 = Std.int(var96 - 0.5);
                    var102 = (var106 < var96 ? var106 + 1 : var106);
                } else {
                    var102 = 0;
                }
            }
            bTile2.setSize(var84, var102);
            b.set_tileWrap(true);
            var bColor: h3d.Vector;
            bColor = b.color;
            var var117: Int;
            var117 = Std.int(255.0) << 24 | waterColor;
            bColor.x = (var117 >> 16 & 255) / 255.0;
            bColor.y = (var117 >> 8 & 255) / 255.0;
            bColor.z = (var117 & 255) / 255.0;
            bColor.w = (var117 >>> 24) / 255.0;
            b.alpha = 0.6;
            bArray.push({ b: b, dx: i * 24 });
        }
        this.waterPools.push(bArray);
        var b1: h2d.Bitmap = new h2d.Bitmap(h2d.Tile.fromColor(waterColorLight, null, null, null, null), null);
        this.level.scroller.addChildAt(b1, Const.DP_BACKGROUND);
        b1.posChanged = true;
        b1.x = x;
        b1.posChanged = true;
        b1.y = y;
        b1.alpha = 0.1;
        b1.posChanged = true;
        b1.scaleX = width * 24;
        var levelFx: Fx = this.level.fx;
        var e: Emitter = new Emitter("waterTexture", 60);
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
        var var53: Null<Float> = (width * 24 : Float);
        var var57: Null<Float> = (height * 24 : Float);
        e.x = x;
        e.y = y;
        if (var53 != null) {
            e.wid = cast(var53, Float);
        }
        if (var57 != null) {
            e.hei = cast(var57, Float);
        }
        if (var57 == null && var53 != null) {
            e.hei = cast(var53, Float);
        }
        e.tickS = 0.03;
        e.onActivate = () -> {
        b1.set_visible(true);
        var var3: Int = 0;
        while (true) {
            var length2: Int = bArray.length;
            if (var3 >= length2) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[var3];
            var3++;
            e.b.set_visible(true);
        }
        return;
    };
        e.onDeactivate = () -> {
        b1.set_visible(false);
        var var3: Int = 0;
        while (true) {
            var length2: Int = bArray.length;
            if (var3 >= length2) {
                break;
            }
            var e: { var b: h2d.Bitmap; var dx: Float; } = bArray[var3];
            var3++;
            e.b.set_visible(false);
        }
        return;
    };
        var t: Array<Int> = [0];
        e.onUpdate = () -> {
        var length2: Int;
        var e: { var b: h2d.Bitmap; var dx: Float; };
        var bTile: h2d.Tile;
        var var27: Float;
        var var37: Float;
        var var41: Int;
        var levelFx2: Float;
        if ((hxd.Timer.frameCount : Int) % 2 == 0) {
            var i: Int = 0;
            var var23: Int = 0;
            while (true) {
                length2 = bArray.length;
                if (var23 >= length2) {
                    break;
                }
                e = bArray[var23];
                var23++;
                bTile = e.b.tile;
                var27 = e.dx + i * 30;
                var37 = Math.cos(t[0] * 0.02 + i);
                var41 = Std.int(var27 + var37 * 4.0);
                levelFx2 = Math.cos(i * 1.5 + t[0] * 0.06);
                bTile.setPosition(var41, Std.int(4.0 + levelFx2 * 4.0));
                e.dx -= 0.15;
                i++;
            }
            var var62: Array<Int> = t;
            var62[0]++;
        }
        return;
    };
        var levelFx2: Fx = this.level.fx;
        var e1: Emitter = new Emitter("waterPool", 60);
        if (null != null) {
            e1.x = cast(null, Float);
        }
        if (null != null) {
            e1.y = cast(null, Float);
        }
        if (null != null) {
            e1.tickS = cast(null, Float);
        }
        e1.padding = 100;
        levelFx2.emitters.push(e1);
        e1.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx2.viewport;
        var x2: Float = e1.x;
        var y2: Float = e1.y;
        var padding2: Int = e1.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e1.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e1.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        var var65: Null<Float> = (width * 24 : Float);
        var var67: Null<Float> = (height * 24 : Float);
        e1.x = x;
        e1.y = y;
        if (var65 != null) {
            e1.wid = cast(var65, Float);
        }
        if (var67 != null) {
            e1.hei = cast(var67, Float);
        }
        if (var67 == null && var65 != null) {
            e1.hei = cast(var65, Float);
        }
        e1.tickS = 0.5;
        e1.onUpdate = () -> {
        var var18: Bool;
        var var21: Int;
        var var169: Int;
        var levelViewport2: Viewport;
        var var198: Float;
        var var26: Bool;
        var pixelX: Float = e1.x + rnd(6.0, e1.wid - 6.0);
        var pixelY: Float = e1.y + rnd(3.0, e1.hei - 6.0);
        var levelViewport: Viewport = this.level.viewport;
        var var43: Float = pixelX - levelViewport.x;
        if (((levelViewport.wid >> 1) + 100 : Float) >= (var43 < 0.0 ? -var43 : var43)) {
            var var50: Float = pixelY - levelViewport.y;
            var18 = (var50 < 0.0 ? -var50 : var50) <= ((levelViewport.hei >> 1) + 100 : Float);
        } else {
            var18 = false;
        }
        if (var18) {
            this.level.fx.waterPoolDisp(pixelX, pixelY);
        }
        pixelX = e1.x + rnd(6.0, e1.wid - 6.0);
        pixelY = e1.y + rnd(3.0, e1.hei - 6.0);
        var levelViewport3: Viewport = this.level.viewport;
        var var87: Float = pixelX - levelViewport3.x;
        if (((levelViewport3.wid >> 1) + 100 : Float) >= (var87 < 0.0 ? -var87 : var87)) {
            var var96: Float = pixelY - levelViewport3.y;
            var18 = (var96 < 0.0 ? -var96 : var96) <= ((levelViewport3.hei >> 1) + 100 : Float);
        } else {
            var18 = false;
        }
        if (var18) {
            this.level.fx.waterPoolDisp(pixelX, pixelY);
        }
        pixelX = e1.x + rnd(2.0, e1.wid - 2.0);
        pixelY = e1.y + rnd(3.0, e1.hei);
        var levelViewport4: Viewport = this.level.viewport;
        var var132: Float = pixelX - levelViewport4.x;
        if (((levelViewport4.wid >> 1) + 100 : Float) >= (var132 < 0.0 ? -var132 : var132)) {
            var var141: Float = pixelY - levelViewport4.y;
            var18 = (var141 < 0.0 ? -var141 : var141) <= ((levelViewport4.hei >> 1) + 100 : Float);
        } else {
            var18 = false;
        }
        if (var18) {
            this.level.fx.waterDirt(pixelX, pixelY, e1.y + 3.0);
        }
        var i: Int = 0;
        var var160: Float = 0.3 * e1.wid / 24.0;
        if (var160 > 0.0) {
            var var164: Int = Std.int(var160 + 0.5);
            var21 = (var164 < var160 ? var164 + 1 : var164);
        } else {
            if (var160 < 0.0) {
                var169 = Std.int(var160 - 0.5);
                var21 = (var169 < var160 ? var169 + 1 : var169);
            } else {
                var21 = 0;
            }
        }
        while (i < var21) {
            i++;
            var x2: Float = e1.x;
            var var176: ((Float, Float, ?Null<Bool>) -> Float) = rnd;
            var var178: Emitter = e1;
            var wid2: Float = var178.wid;
            var var182: Float = var176(14.0, var178.wid - 14.0);
            pixelX = x2 + var182;
            var y2: Float = e1.y;
            var var186: ((Float, Float, ?Null<Bool>) -> Float) = rnd;
            var18 = true;
            var var189: hl.Ref<Bool> = new hl.Ref(var18);
            var var190: Float = var186(0.0, 1.0, var18);
            pixelY = y2 + var190;
            var var192: Shipwreck = this;
            var level2: pr.Level = var192.level;
            levelViewport2 = var192.level.viewport;
            var x3: Float = levelViewport2.x;
            var var196: Float = pixelX - levelViewport2.x;
            var198 = (var196 < 0.0 ? -var196 : var196);
            var wid3: Int = levelViewport2.wid;
            if ((levelViewport2.wid >> 1) + 100 >= var198) {
                var var204: Float = pixelY - levelViewport2.y;
                var26 = (var204 < 0.0 ? -var204 : var204) <= ((levelViewport2.hei >> 1) + 100 : Float);
            } else {
                var26 = false;
            }
            if (var26) {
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
                var bubblesEmitter: Emitter = new Emitter("waterBubbles", 60);
                if (null != null) {
                    bubblesEmitter.x = cast(null, Float);
                }
                if (null != null) {
                    bubblesEmitter.y = cast(null, Float);
                }
                if (null != null) {
                    bubblesEmitter.tickS = cast(null, Float);
                }
                bubblesEmitter.padding = 100;
                levelFx3.emitters.push(bubblesEmitter);
                bubblesEmitter.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = levelFx3.viewport;
        var x2: Float = bubblesEmitter.x;
        var y2: Float = bubblesEmitter.y;
        var padding2: Int = bubblesEmitter.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = bubblesEmitter.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = bubblesEmitter.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                bubblesEmitter.x = bubblesEmitterX;
                bubblesEmitter.y = bubblesEmitterY;
                bubblesEmitter.setSize(bubblesEmitterSize, bubblesEmitterSize);
                bubblesEmitter.tickS = 1.5;
                bubblesEmitter.onUpdate = () -> this.level.fx.shipwreckSeaBubbles(bubblesEmitter.x, bubblesEmitter.y, bubblesEmitter.wid, bubblesEmitter.hei, this.bubblesFxSb);
                bubblesEmitterY += bubblesEmitterSize;
            }
            bubblesEmitterX += bubblesEmitterSize;
            bubblesEmitterY = y;
        }
    }

    public override function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
        super.renderFrontCorner(type, cx, cy, wid, hei, stonePF);
        var var12: Bool;
        if (wid > 4 && hei > 3) {
            var lmap2: LevelMap = this.lmap;
            var var39: Int;
            if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                var39 = lmap2.decoGrid[cx + cy * lmap2.wid];
            } else {
                var39 = 0;
            }
            var12 = var39 & 8 != 0;
        } else {
            var12 = false;
        }
        if (var12) {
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
        var var4: Int = this.holeCpt + 1;
        this.holeCpt = var4;
        var4 = var4 % 2;
        var doHoles: Bool = var4 != 0 || r.flags.value & 32 != 0;
        var hei: Int;
        var4 = r.y + r.hei;
        var horizonCY2: Int = this.horizonCY;
        var wid: Int;
        if (horizonCY2 >= var4) {
            super.createHoles(r, true, false, false);
        } else {
            var4 = r.y;
            if (var4 < this.horizonCY && this.horizonCY < r.y + r.hei) {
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
                var posX: Int;
                posX = (r.x + m.cx) * 24;
                var posY: Int;
                posY = (r.y + m.cy) * 24;
                wid = m.width * 24;
                hei = m.height * 24;
                this.dioramaFog = new h2d.Graphics(null);
                this.dioramaFog.blendMode = h2d.BlendMode.Alpha;
                this.dioramaFog.beginFill(this.lmap.infos.props.fogColor, 1.0);
                this.dioramaFog.drawRect(posX, posY, wid, hei);
                this.dioramaFog.endFill();
                this.level.scroller.addChildAt(this.dioramaFog, Const.DP_ROOM_SMOKE);
                var tex: h3d.mat.Texture;
                tex = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
                tex.set_wrap(h3d.mat.Wrap.Repeat);
                var fogShader: Foggy;
                fogShader = new Foggy(tex);
                fogShader.speed__ = 0.015;
                fogShader.contrib__ = 1.0;
                fogShader.constModified = true;
                fogShader.mode__ = 2;
                fogShader.alpha__ = 1.0;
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
                var rng2: Rand;
                rng2 = this.rng;
                var propsCount: Int;
                propsCount = cast(this.waterfallInfos.props.count, Int);
                var var52: Float;
                var52 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var52;
                var dx: Int;
                dx = 1 + ((Std.int(var52) & 1073741823) : Int) % ((propsCount - 1 + 1) : Int);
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
        var var39: Int = rect.wid * rect.hei;
        var var15: Array<Bool> = [];
        if (var39 > 0) {
            var15[var39 - 1] = cast(null, Bool);
        }
        var rgrid: Array<Bool> = var15;
        var rectHei: Int = rect.hei;
        for (y in 0...rectHei) {
            var rectWid: Int;
            rectWid = rect.wid;
            for (x in 0...rectWid) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var48: Int;
                var48 = r.x + x;
                var var49: Int;
                var49 = r.y + y;
                var var55: Int;
                if (var48 >= 0 && var48 < lmap2.wid && var49 >= 0 && var49 < lmap2.hei) {
                    var55 = lmap2.decoGrid[var48 + var49 * lmap2.wid];
                } else {
                    var55 = 0;
                }
                var var33: Bool;
                if (var55 & 2 == 0) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var62: Int;
                    var62 = r.x + x;
                    var var64: Int;
                    var64 = r.y + y;
                    var var72: Int;
                    if (var62 >= 0 && var62 < lmap3.wid && var64 >= 0 && var64 < lmap3.hei) {
                        var72 = lmap3.decoGrid[var62 + var64 * lmap3.wid];
                    } else {
                        var72 = 0;
                    }
                    var33 = var72 & 32 == 0;
                } else {
                    var33 = false;
                }
                var var81: Int;
                var81 = x + y * r.wid;
                rgrid[var81] = var33;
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
        var var91: Int = r.y + rect.hei;
        for (cy in r.y...var91) {
            var var95: Int;
            var95 = r.x + rect.wid;
            for (cx in r.x...var95) {
                if (!super.isHole(r, cx, cy, holeGrid)) {
                    continue;
                }
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var wid2: Int;
                wid2 = lmap4.wid;
                var var100: Int;
                var100 = cx + cy * lmap4.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap4.decoGrid;
                decoGrid2[var100] = decoGrid2[var100] | 16;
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
        return this.holeGen.build(r.wid, r.hei, (r.flags.value & 32 != 0 ? 0.01 : 0.02), nholes, this.level.map.seed + r.id, rGrid);
    }

    public function createHoleGridWithBounds(r: Room, rect: Rectangle, rGrid: Array<Bool>): Array<Bool> {
        var nholes: Int = 5;
        return this.holeGen.build(rect.wid, rect.hei, (r.flags.value & 32 != 0 ? 0.01 : 0.02), nholes, this.level.map.seed + r.id, rGrid);
    }

    public override function addHoleBackground(r: Room, xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        super.addHoleBackground(r, xmin, xmax, ymin, ymax);
        var scroller1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/shipwreck/prisonScrollerA.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.5, null, true, null, null);
        this.behindWaterfallScrollers.push(scroller1);
        var fog2: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/shipwreck/prisonScrollerB_Fog2.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.5, null, true, null, h2d.BlendMode.Alpha);
        this.behindWaterfallScrollers.push(fog2);
        var scroller2: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/shipwreck/prisonScrollerB.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.6, null, true, null, null);
        this.frontOfWaterfallScrollers.push(scroller2);
        var fog1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/shipwreck/prisonScrollerB_Fog1.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.6, null, true, null, h2d.BlendMode.Alpha);
        this.frontOfWaterfallScrollers.push(fog1);
        this.addGodRays(xmin, xmax, ymin, ymax);
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        var ratio: Float = super.getViewportBlendRatio();
        if (this.horizonY < this.level.viewport.y) {
            this.level.fx.biomeShipwreck(ratio);
            var levelFx: Fx = this.level.fx;
            var smokeColor2: h3d.Vector = this.smokeColor;
            var w2: Float = smokeColor2.w;
            var var10: Float;
            if (w2 < 0.0) {
                var10 = 0.0;
            } else {
                if (w2 > 1.0) {
                    var10 = 1.0;
                } else {
                    var10 = w2;
                }
            }
            var var46: Int = Std.int(var10 * 255.0 + 0.499) << 24;
            var x2: Float = smokeColor2.x;
            var var16: Float;
            if (x2 < 0.0) {
                var16 = 0.0;
            } else {
                if (x2 > 1.0) {
                    var16 = 1.0;
                } else {
                    var16 = x2;
                }
            }
            var var52: Int = var46 | Std.int(var16 * 255.0 + 0.499) << 16;
            var y2: Float = smokeColor2.y;
            var var22: Float;
            if (y2 < 0.0) {
                var22 = 0.0;
            } else {
                if (y2 > 1.0) {
                    var22 = 1.0;
                } else {
                    var22 = y2;
                }
            }
            var var59: Int = var52 | Std.int(var22 * 255.0 + 0.499) << 8;
            var z2: Float = smokeColor2.z;
            var var27: Float;
            if (z2 < 0.0) {
                var27 = 0.0;
            } else {
                if (z2 > 1.0) {
                    var27 = 1.0;
                } else {
                    var27 = z2;
                }
            }
            var var67: Int = var59 | Std.int(var27 * 255.0 + 0.499) & 16777215;
            var var74: Null<Int>;
            if (this.lmap.biome.waterLight == null) {
                var74 = Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25);
            } else {
                var74 = this.lmap.biome.waterLight;
            }
            levelFx.waterDropOnViewport(var67, cast(var74, Int), false);
        }
        for (shader_ in this.gradientMapShaderToUpdate) {
            var tmp: Float;
            tmp = super.getViewportBlendRatio();
            shader_.ratio__ = tmp;
        }
    }

    public function addGodRays(xmin: Int, xmax: Int, ymin: Int, ymax: Int): Void {
        if (this.godrayInfos != null && this.godrayInfos.visible) {
            var bgAddMask: h2d.Mask = new h2d.Mask((xmax - xmin) * 24, (ymax - ymin) * 24, null);
            bgAddMask.posChanged = true;
            var x: Float;
            bgAddMask.x = xmin * 24;
            bgAddMask.posChanged = true;
            var y: Float;
            bgAddMask.y = ymin * 24;
            var assetsFx: SpriteLib = Assets.fx;
            if (assetsFx.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsFx.pages[0], bgAddMask);
            hSpriteBatch.hasRotationScale = true;
            hSpriteBatch.blendMode = h2d.BlendMode.Add;
            hSpriteBatch.posChanged = true;
            hSpriteBatch.x = -xmin * 24;
            hSpriteBatch.posChanged = true;
            hSpriteBatch.y = -ymin * 24;
            this.level.scroller.addChildAt(bgAddMask, Const.DP_BACKGROUND);
            this.maskScrollers.push(bgAddMask);
            var addColor: Null<Int> = this.godrayInfos.color;
            var assetsFx2: SpriteLib = Assets.fx;
            var var28: Null<Float> = 0.5;
            var var29: Null<Float> = 0.5;
            if (var29 == null) {
                var29 = 0.0;
            }
            if (var28 == null) {
                var28 = 0.0;
            }
            if (hSpriteBatch.tile.isDisposed() && assetsFx2.pages.length == 1) {
                hSpriteBatch.tile.setTexture(assetsFx2.pages[0].innerTex);
            }
            var be: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsFx2, "fxRadial", 0);
            var bePivot: SpritePivot = be.pivot;
            bePivot.centerFactorX = cast(var28, Float);
            bePivot.centerFactorY = cast(var29, Float);
            bePivot.usingFactor = true;
            bePivot.isUndefined = false;
            be.updateTile();
            be.x = (xmin + xmax) * 24 * 0.5;
            be.y = ymin * 24;
            be.scaleX = (xmax - xmin) * 24 / be.t.width;
            be.scaleY = (ymax - ymin) * 24 / be.t.height * 1.5;
            var var152: Int = cast(addColor, Int);
            var var156: Float = 16777215 >>> 16;
            var var40: Float = var156 + ((var152 >>> 16) - var156) * 1.0;
            be.r = Std.int((var40 > 0.0 ? var40 + 0.5 : (var40 < 0.0 ? var40 - 0.5 : 0.0))) / 255.0;
            var var174: Float = 16777215 >>> 8 & 255;
            var var181: Float = var174 + ((var152 >>> 8 & 255) - var174) * 1.0;
            be.g = Std.int((var181 > 0.0 ? var181 + 0.5 : (var181 < 0.0 ? var181 - 0.5 : 0.0))) / 255.0;
            var var193: Float = 16777215 & 255;
            var var198: Float = var193 + ((var152 & 255) - var193) * 1.0;
            be.b = Std.int((var198 > 0.0 ? var198 + 0.5 : (var198 < 0.0 ? var198 - 0.5 : 0.0))) / 255.0;
            be.a = cast(this.godrayInfos.props.alpha, Float);
            var z: Float;
            var rays: Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }> = ([] : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>);
            var i: Int = 0;
            while (i < 10) {
                i++;
                var assetsFx3: SpriteLib;
                assetsFx3 = Assets.fx;
                var var215: Null<Float>;
                var215 = 0.5;
                var var49: Null<Float>;
                var49 = 0.0;
                if (var49 == null) {
                    var49 = 0.0;
                }
                if (var215 == null) {
                    var215 = 0.0;
                }
                if (hSpriteBatch.tile.isDisposed() && assetsFx3.pages.length == 1) {
                    hSpriteBatch.tile.setTexture(assetsFx3.pages[0].innerTex);
                }
                be = new HSpriteBE(hSpriteBatch, assetsFx3, "fxGodray", 0);
                var bePivot2: SpritePivot;
                bePivot2 = be.pivot;
                bePivot2.centerFactorX = cast(var215, Float);
                bePivot2.centerFactorY = cast(var49, Float);
                bePivot2.usingFactor = true;
                bePivot2.isUndefined = false;
                be.updateTile();
                var rng2: Rand;
                rng2 = this.rng;
                var seed2: Float;
                seed2 = rng2.seed;
                var var243: Float;
                var243 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var243;
                x = xmin + ((Std.int(var243) & 1073741823) : Int) % 10007 / 10007.0 * (xmax - xmin);
                var rng3: Rand;
                rng3 = this.rng;
                var seed3: Float;
                seed3 = rng3.seed;
                var var260: Float;
                var260 = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = var260;
                z = 0.65 + ((Std.int(var260) & 1073741823) : Int) % 10007 / 10007.0 * 0.25;
                y = ymin - (ymax - ymin) * (1.0 - z);
                be.x = x * 24.0;
                be.y = y * 24.0;
                var godrayInfosProps: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; };
                godrayInfosProps = this.godrayInfos.props;
                var angle2: Null<Float>;
                angle2 = godrayInfosProps.angle;
                be.rotation = cast(godrayInfosProps.angle, Float);
                var rng4: Rand;
                rng4 = this.rng;
                var seed4: Float;
                seed4 = rng4.seed;
                var var290: Float;
                var290 = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = var290;
                be.scaleX = (z + 0.1) * (0.5 + ((Std.int(var290) & 1073741823) : Int) % 10007 / 10007.0 * 0.5);
                var rng5: Rand;
                rng5 = this.rng;
                var seed5: Float;
                seed5 = rng5.seed;
                var var309: Float;
                var309 = (rng5.seed * 16807.0) % 2147483647.0;
                rng5.seed = var309;
                var var313: Float;
                var313 = (ymax - y) * 24.0;
                var beT: h2d.Tile;
                beT = be.t;
                be.scaleY = var313 / be.t.height * (0.5 + ((Std.int(var309) & 1073741823) : Int) % 10007 / 10007.0 * 0.75);
                var var330: Int;
                var330 = cast(addColor, Int);
                var var334: Float;
                var334 = 16777215 >>> 16;
                var var337: Float;
                var337 = var330 >>> 16;
                var var340: Float;
                var340 = var334 + (var337 - var334) * 1.0;
                be.r = Std.int((var334 + (var337 - var334) * 1.0 > 0.0 ? var340 + 0.5 : (var340 < 0.0 ? var340 - 0.5 : 0.0))) / 255.0;
                var var354: Float;
                var354 = 16777215 >>> 8 & 255;
                var var64: Float;
                var64 = var330 >>> 8 & 255;
                var var361: Float;
                var361 = var354 + (var64 - var354) * 1.0;
                be.g = Std.int((var354 + (var64 - var354) * 1.0 > 0.0 ? var361 + 0.5 : (var361 < 0.0 ? var361 - 0.5 : 0.0))) / 255.0;
                var var373: Float;
                var373 = 16777215 & 255;
                var var66: Float;
                var66 = var330 & 255;
                var var378: Float;
                var378 = var373 + (var66 - var373) * 1.0;
                be.b = Std.int((var373 + (var66 - var373) * 1.0 > 0.0 ? var378 + 0.5 : (var378 < 0.0 ? var378 - 0.5 : 0.0))) / 255.0;
                var rng6: Rand;
                rng6 = this.rng;
                var seed6: Float;
                seed6 = rng6.seed;
                var var391: Float;
                var391 = (rng6.seed * 16807.0) % 2147483647.0;
                rng6.seed = var391;
                var var399: Float;
                var399 = ((Std.int(var391) & 1073741823) : Int) % 10007 / 10007.0;
                var rng7: Rand;
                rng7 = this.rng;
                var seed7: Float;
                seed7 = rng7.seed;
                var var406: Float;
                var406 = (rng7.seed * 16807.0) % 2147483647.0;
                rng7.seed = var406;
                var var68: { var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; };
                var68 = cast {};
                var68.be = be;
                var68.t = var399 * 6.28;
                var beX: Float;
                beX = be.x;
                var68.x = be.x;
                var beY: Float;
                beY = be.y;
                var68.y = be.y;
                var68.z = z;
                var68.speed = 1.0 + ((Std.int(var406) & 1073741823) : Int) % 10007 / 10007.0;
                rays.push(var68);
            }
            this.godRays.push(cast { room: this.level.map.getRoomAt(xmin + 1, ymin + 1), mask: bgAddMask, sb: hSpriteBatch, rays: rays });
        }
    }

    public override function createLightWalls(): Void {
        var vl: Visibility = this.level.scroller.lightVisibility;
        for (p in this.lmap.getCollisionPolygons()) {
            for (s in p.getEdges()) {
                vl.addStaticWall(s.a.x * 24, s.a.y * 24, s.b.x * 24, s.b.y * 24);
            }
        }
        var opaque: Bool = this.lmap.biome.oneWayOpaque;
        var mask: Int = -3;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var py: Float;
            py = (cy + this.oneWayLightWallOffset) * 24.0;
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var lmap4: LevelMap;
                lmap4 = this.lmap;
                var var28: Int;
                var var36: Bool;
                if (cx >= 0 && cx < lmap4.wid && cy >= 0 && cy < lmap4.hei) {
                    var28 = cx + cy * lmap4.wid;
                    var28 = lmap4.collisions[var28];
                    var28 = var28 & 8;
                    if (var28 != 0) {
                        if (cx < 0 || cx >= lmap4.wid || cy + 1 < 0 || cy + 1 >= lmap4.hei || lmap4.collisions[cx + (cy + 1) * lmap4.wid] & 1 != 0) {
                            var var127: Int;
                            var127 = cy - 1;
                            if (cx >= 0 && cx < lmap4.wid && var127 >= 0 && var127 < lmap4.hei) {
                                var36 = lmap4.collisions[cx + var127 * lmap4.wid] & 512 != 0;
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = true;
                        }
                    } else {
                        var36 = false;
                    }
                } else {
                    var36 = false;
                }
                if (!var36) {
                    continue;
                }
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    var28 = cx + cy * lmap2.wid;
                    var28 = lmap2.collisions[var28];
                    var28 = var28 & 32;
                    if (var28 != 0) {
                        continue;
                    }
                }
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                    var28 = cx + cy * lmap3.wid;
                    var28 = lmap3.collisions[var28];
                    var28 = var28 & 128;
                    if (var28 != 0) {
                        continue;
                    }
                }
                if (opaque) {
                    vl.addStaticWall(cx * 24, py, (cx + 1) * 24, py, mask);
                } else {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var41: Null<Bool>;
                    var41 = true;
                    if (var41 == null) {
                        var41 = false;
                    }
                    var var171: Float;
                    var171 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var171;
                    var var181: Float;
                    var181 = ((Std.int(var171) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var192: Int;
                    if (cast(var41, Bool)) {
                        var var186: Float;
                        var186 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var186;
                        var192 = ((Std.int(var186) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var192 = 1;
                    }
                    var rng3: Rand;
                    rng3 = this.rng;
                    var var195: Null<Bool>;
                    var195 = true;
                    if (var195 == null) {
                        var195 = false;
                    }
                    var var201: Float;
                    var201 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var201;
                    var var208: Float;
                    var208 = ((Std.int(var201) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var218: Int;
                    if (cast(var195, Bool)) {
                        var var213: Float;
                        var213 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var213;
                        var var35: Int;
                        var35 = Std.int(var213);
                        var35 = var35 & 1073741823;
                        var35 = var35 % 2;
                        var35 *= 2;
                        var35 -= 1;
                        var218 = var35;
                    } else {
                        var218 = 1;
                    }
                    vl.addStaticWall((cx + 0.0 + var181 * var192) * 24.0, py, (cx + 0.16666666666666666 + var208 * var218) * 24.0, py, mask);
                    var rng4: Rand;
                    rng4 = this.rng;
                    var var234: Null<Bool>;
                    var234 = true;
                    if (var234 == null) {
                        var234 = false;
                    }
                    var var240: Float;
                    var240 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var240;
                    var var249: Float;
                    var249 = ((Std.int(var240) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var261: Int;
                    if (cast(var234, Bool)) {
                        var var255: Float;
                        var255 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = var255;
                        var261 = ((Std.int(var255) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var261 = 1;
                    }
                    var rng5: Rand;
                    rng5 = this.rng;
                    var var264: Null<Bool>;
                    var264 = true;
                    if (var264 == null) {
                        var264 = false;
                    }
                    var var270: Float;
                    var270 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var270;
                    var var278: Float;
                    var278 = ((Std.int(var270) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var287: Int;
                    if (cast(var264, Bool)) {
                        var var283: Float;
                        var283 = (rng5.seed * 16807.0) % 2147483647.0;
                        rng5.seed = var283;
                        var var55: Int;
                        var55 = Std.int(var283);
                        var55 = var55 & 1073741823;
                        var55 = var55 % 2;
                        var55 *= 2;
                        var55 -= 1;
                        var287 = var55;
                    } else {
                        var287 = 1;
                    }
                    vl.addStaticWall((cx + 0.3333333333333333 + var249 * var261) * 24.0, py, (cx + 0.5 + var278 * var287) * 24.0, py, mask);
                    var rng6: Rand;
                    rng6 = this.rng;
                    var var303: Null<Bool>;
                    var303 = true;
                    if (var303 == null) {
                        var303 = false;
                    }
                    var var309: Float;
                    var309 = (rng6.seed * 16807.0) % 2147483647.0;
                    rng6.seed = var309;
                    var var318: Float;
                    var318 = ((Std.int(var309) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var330: Int;
                    if (cast(var303, Bool)) {
                        var var324: Float;
                        var324 = (rng6.seed * 16807.0) % 2147483647.0;
                        rng6.seed = var324;
                        var330 = ((Std.int(var324) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var330 = 1;
                    }
                    var rng7: Rand;
                    rng7 = this.rng;
                    var var333: Null<Bool>;
                    var333 = true;
                    if (var333 == null) {
                        var333 = false;
                    }
                    var var339: Float;
                    var339 = (rng7.seed * 16807.0) % 2147483647.0;
                    rng7.seed = var339;
                    var var347: Float;
                    var347 = ((Std.int(var339) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var356: Int;
                    if (cast(var333, Bool)) {
                        var var352: Float;
                        var352 = (rng7.seed * 16807.0) % 2147483647.0;
                        rng7.seed = var352;
                        var var65: Int;
                        var65 = Std.int(var352);
                        var65 = var65 & 1073741823;
                        var65 = var65 % 2;
                        var65 *= 2;
                        var65 -= 1;
                        var356 = var65;
                    } else {
                        var356 = 1;
                    }
                    vl.addStaticWall((cx + 0.6666666666666666 + var318 * var330) * 24.0, py, (cx + 0.8333333333333334 + var347 * var356) * 24.0, py, mask);
                }
            }
        }
    }

    public override function generateParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Parallax {
        var var37: h2d.BlendMode = cast null;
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
        p.posChanged = true;
        var var79: Float = (limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        var var83: Float;
        if (cast(inf.props.customCentered, Bool)) {
            var83 = this.centerX;
        } else {
            var83 = 0.0;
        }
        p.x = var79 + var83;
        p.posChanged = true;
        p.y = (limitBounds.yMax - limitBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int) + limitBounds.yMin;
        var var33: h2d.Bitmap;
        var bitmap: h2d.Bitmap;
        if (inf.scatter) {
            var scatterer: Scatterer = new Scatterer(p);
            var33 = new h2d.Bitmap(tile, scatterer);
            bitmap = var33;
            super.applyScatterConf(scatterer, this.lmap.biome.scatterConf);
        } else {
            var33 = new h2d.Bitmap(tile, p);
            bitmap = var33;
        }
        if (inf.scaling.type != 0) {
            if (inf.scaling.type == 1) {
                var pVwid: Float;
                pVwid = p.vwid;
                var33.posChanged = true;
                var33.scaleX = ((limitBounds.xMax - limitBounds.xMin - pVwid) * p.scrollX + pVwid) / tile.width;
                var pVhei: Float;
                pVhei = p.vhei;
                var33.posChanged = true;
                var33.scaleY = ((limitBounds.yMax - limitBounds.yMin - pVhei) * p.scrollY + pVhei) / tile.height;
            }
            var33.posChanged = true;
            var scaleX2: Float = var33.scaleX;
            var var137: Null<Float>;
            if (cast(inf.scaling.scaleX, Float) > 0.0) {
                var137 = inf.scaling.scaleX;
            } else {
                var137 = cast 1;
            }
            var33.scaleX = scaleX2 * cast(var137, Float);
            var33.posChanged = true;
            var scaleY2: Float = var33.scaleY;
            var var149: Null<Float>;
            if (cast(inf.scaling.scaleY, Float) > 0.0) {
                var149 = inf.scaling.scaleY;
            } else {
                var149 = cast 1;
            }
            var33.scaleY = scaleY2 * cast(var149, Float);
        }
        if (inf.props.flipY == true) {
            tile.flipY();
        }
        if (inf.props.flipX == true) {
            tile.flipX();
        }
        var infBlendMode: Int = inf.blendMode;
        switch (infBlendMode) {
            case 0:
                var37 = h2d.BlendMode.None;
            case 1:
                var37 = h2d.BlendMode.Alpha;
            case 2:
                var37 = h2d.BlendMode.Add;
            case 3:
                var37 = h2d.BlendMode.AlphaAdd;
            case 4:
                var37 = h2d.BlendMode.SoftAdd;
            case 5:
                var37 = h2d.BlendMode.Multiply;
            case 6:
                var37 = h2d.BlendMode.Erase;
            case 7:
                var37 = h2d.BlendMode.Screen;
            case 8:
                var37 = h2d.BlendMode.Sub;
            case 9:
                var37 = h2d.BlendMode.Max;
            case 10:
                var37 = h2d.BlendMode.Min;
        }
        var33.blendMode = var37;
        if (inf.color != null) {
            var color2: h3d.Vector = var33.color;
            var var177: Int = -16777216 | cast(inf.color, Int);
            color2.x = (var177 >> 16 & 255) / 255.0;
            color2.y = (var177 >> 8 & 255) / 255.0;
            color2.z = (var177 & 255) / 255.0;
            color2.w = (var177 >>> 24) / 255.0;
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            var33.alpha = cast(propsAlpha, Float);
        }
        if (inf.reflected) {
            var reflected2: Reflected = new Reflected(this.level.scroller.reflectFarY);
            (cast var33.addShader(reflected2) : Reflected);
        }
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                super.initCloudShader();
            }
            var color3: h3d.Vector = var33.color;
            var cloudColor2: h3d.Vector = this.cloudColor;
            color3.x = cloudColor2.x;
            color3.y = cloudColor2.y;
            color3.z = cloudColor2.z;
            color3.w = cloudColor2.w;
            (cast var33.addShader(this.cloudShader) : Foggy);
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

    public override function generateParallaxGroup(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): ParallaxGroup {
        var var31: h2d.BlendMode = cast null;
        var var43: LibGroup;
        var tile2: h2d.Tile;
        var parallaxOnAddCallback: ((Float, Null<Float>, Int) -> Void);
        var var55: ((Float, Float, Int) -> Void);
        var density: Null<Float>;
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
        p.posChanged = true;
        p.x = (limitBounds.xMax - limitBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        p.posChanged = true;
        p.y = (limitBounds.yMax - limitBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int) + limitBounds.yMin;
        var infBlendMode: Int = inf.blendMode;
        switch (infBlendMode) {
            case 0:
                var31 = h2d.BlendMode.None;
            case 1:
                var31 = h2d.BlendMode.Alpha;
            case 2:
                var31 = h2d.BlendMode.Add;
            case 3:
                var31 = h2d.BlendMode.AlphaAdd;
            case 4:
                var31 = h2d.BlendMode.SoftAdd;
            case 5:
                var31 = h2d.BlendMode.Multiply;
            case 6:
                var31 = h2d.BlendMode.Erase;
            case 7:
                var31 = h2d.BlendMode.Screen;
            case 8:
                var31 = h2d.BlendMode.Sub;
            case 9:
                var31 = h2d.BlendMode.Max;
            case 10:
                var31 = h2d.BlendMode.Min;
        }
        p.blendMode = var31;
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
            var cloudColor2: h3d.Vector = this.cloudColor;
            pColor2.x = cloudColor2.x;
            pColor2.y = cloudColor2.y;
            pColor2.z = cloudColor2.z;
            pColor2.w = cloudColor2.w;
            (cast p.addShader(this.cloudShader) : Foggy);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            this.applyLayerConf(p, (inf : Data.Level_parallax).layer.id);
        }
        var levelSlib2: SpriteLib = this.level.slib;
        var infTileName: String = inf.tileName;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        if (infTileName == null) {
            var43 = levelSlib2.currentGroup;
        } else {
            var43 = levelSlib2.groups.get(infTileName);
        }
        for (var112 in var43.anim) {
            tile2 = this.level.slib.getTile(inf.tileName, var112, inf.pivotX, inf.pivotY, null);
            if (inf.props.flipY == true) {
                tile2.flipY();
            }
            if (inf.props.flipX == true) {
                tile2.flipX();
            }
            tiles.push(tile2);
        }
        if (inf.fill.hfill != 0) {
            var onAdd: ((Float, Float, Int) -> Void) = null;
            if (inf.fill.vfill != 0) {
                parallaxOnAddCallback = super.getParallaxOnAddCallback(p, tiles, inf);
                var55 = parallaxOnAddCallback;
                onAdd = var55;
            }
            if (inf.fill.hfill == 1) {
                if (cast(inf.fill.densityX, Float) > 0.0) {
                    density = inf.fill.densityX;
                } else {
                    density = 1.0;
                }
                p.hfill(tiles, cast(inf.fill.offsetY, Float), null, null, density, this.rng.random, onAdd);
            } else {
                if (inf.fill.hfill == 2) {
                    p.hfillRand(tiles, cast(inf.fill.offsetY, Float), null, null, cast(inf.fill.minSpaceX, Int), cast(inf.fill.maxSpaceX, Int), this.rng.random, onAdd, 0.0, null);
                }
            }
        } else {
            if (inf.fill.vfill != 0) {
                super.parallaxVFill(p, tiles, inf, this.rng.random, null);
            }
        }
        return p;
    }

    public override function renderParallax(infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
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
                var ymin: Int;
                if (gr.room.y < this.horizonCY) {
                    ymin = this.horizonCY;
                } else {
                    ymin = gr.room.y;
                }
                var grRoom: Room;
                grRoom = gr.room;
                var xmid: Float;
                xmid = (gr.room.x + grRoom.x + grRoom.wid) * 24 * 0.5;
                var grRoom2: Room;
                grRoom2 = gr.room;
                var ymid: Float;
                ymid = (ymin + grRoom2.y + grRoom2.hei) * 24 * 0.5;
                for (ray in (cast gr.rays : Array<{ var be: HSpriteBE; var speed: Float; var t: Float; var x: Float; var y: Float; var z: Float; }>)) {
                    var var107: Float;
                    var107 = Math.cos(ray.t + this.ftime / 60.0 * ray.speed);
                    ray.be.a = (var107 + 1.0) * 0.5 * 0.1;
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
            var var13: Bool;
            if (bounds == null) {
                var13 = false;
            } else {
                var xMin2: Float;
                xMin2 = bounds.xMin;
                var yMin2: Float;
                yMin2 = bounds.yMin;
                var13 = !(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < xMin2) && !(xMin2 + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < yMin2) && !(yMin2 + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - (cast 100));
            }
            blorgSprite.set_visible(var13);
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
            var var13: Bool;
            if (bounds == null) {
                var13 = false;
            } else {
                var xMin2: Float;
                xMin2 = bounds.xMin;
                var yMin2: Float;
                yMin2 = bounds.yMin;
                var13 = !(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < xMin2) && !(xMin2 + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < yMin2) && !(yMin2 + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - (cast 100));
            }
            bmp.set_visible(var13);
        }
        for (bmp in this.frontOfWaterfallScrollers) {
            var levelViewport2: Viewport;
            levelViewport2 = this.level.viewport;
            var bounds2: h2d.col.Bounds;
            bounds2 = bmp.getBounds(bmp.parent, this.cullingBounds);
            var var71: Bool;
            if (bounds2 == null) {
                var71 = false;
            } else {
                var xMin3: Float;
                xMin3 = bounds2.xMin;
                var yMin3: Float;
                yMin3 = bounds2.yMin;
                var71 = !(levelViewport2.x + (levelViewport2.wid >> 1) + (cast 100) < xMin3) && !(xMin3 + (bounds2.xMax - bounds2.xMin) < levelViewport2.x - (levelViewport2.wid >> 1) - (cast 100)) && !(levelViewport2.y + (levelViewport2.hei >> 1) + (cast 100) < yMin3) && !(yMin3 + (bounds2.yMax - bounds2.yMin) < levelViewport2.y - (levelViewport2.hei >> 1) - (cast 100));
            }
            bmp.set_visible(var71);
        }
    }

    public function updateDiorama(): Void {
        if (this.dioramaFog != null) {
            var dioramaFog2: h2d.Graphics = this.dioramaFog;
            var levelViewport: Viewport = this.level.viewport;
            var bounds: h2d.col.Bounds = this.dioramaFog.getBounds(this.dioramaFog.parent, this.cullingBounds);
            var var10: Bool;
            if (bounds == null) {
                var10 = false;
            } else {
                var xMin2: Float;
                xMin2 = bounds.xMin;
                var yMin2: Float;
                yMin2 = bounds.yMin;
                var10 = !(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < xMin2) && !(xMin2 + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < yMin2) && !(yMin2 + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - (cast 100));
            }
            dioramaFog2.set_visible(var10);
        }
        if (this.dioramaDarkness != null) {
            var dioramaDarkness2: h2d.Graphics = this.dioramaDarkness;
            var levelViewport2: Viewport = this.level.viewport;
            var bounds2: h2d.col.Bounds = this.dioramaDarkness.getBounds(this.dioramaDarkness.parent, this.cullingBounds);
            var var66: Bool;
            if (bounds2 == null) {
                var66 = false;
            } else {
                var xMin3: Float;
                xMin3 = bounds2.xMin;
                var yMin3: Float;
                yMin3 = bounds2.yMin;
                var66 = !(levelViewport2.x + (levelViewport2.wid >> 1) + (cast 100) < xMin3) && !(xMin3 + (bounds2.xMax - bounds2.xMin) < levelViewport2.x - (levelViewport2.wid >> 1) - (cast 100)) && !(levelViewport2.y + (levelViewport2.hei >> 1) + (cast 100) < yMin3) && !(yMin3 + (bounds2.yMax - bounds2.yMin) < levelViewport2.y - (levelViewport2.hei >> 1) - (cast 100));
            }
            dioramaDarkness2.set_visible(var66);
        }
    }

    public static function __anon_33290(f: ((Float, Float, Int) -> Void), __cx1: Float, __cx2: Float): Void {
        f(__cx1, __cx2, 16731392);
    }

    public static function __anon_33292(f: __ClosureCtx_18831): Void {
        (switch (f) { case __ClosureCtx_18831.Ctx(__param, _, _, _, _): __param; })((switch (f) { case __ClosureCtx_18831.Ctx(_, __param, _, _, _): __param; }), (switch (f) { case __ClosureCtx_18831.Ctx(_, _, __param, _, _): __param; }), 1.0, (switch (f) { case __ClosureCtx_18831.Ctx(_, _, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_18831.Ctx(_, _, _, _, __param): __param; }));
    }

    public static function __anon_33293(a: { var frames: Array<Int>; var height: Int; var width: Int; }, b: { var frames: Array<Int>; var height: Int; var width: Int; }): Int {
        var diff: Int = a.width * a.height - b.width * b.height;
        return (diff > 0 ? 1 : -1);
    }

    public static function __anon_33295(a: { var frames: Array<Int>; var height: Int; var width: Int; }, b: { var frames: Array<Int>; var height: Int; var width: Int; }): Int {
        var diff: Int = a.height - b.height;
        return (diff > 0 ? 1 : -1);
    }
}
