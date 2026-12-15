// This file has been completely decompiled.
package level.disp;

import level.DecoTypes.DecoZone;
import level.DynamicBiomeDisp;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.ScrollerMovementDirection;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.Emitter;
import libs.MLib;
import libs.Rand;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.TileFlipMode;
import libs.misc.Color;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.tilemap.Compare;
import libs.tilemap.Data.Selector;
import libs.tilemap.Rectangle;
import libs.tilemap.SplitMode;
import light.PointLight;
import light.TopFx;
import light.Water;
import shader.GlowKey;
import shader.NormalMap;
import shader.RedirectToDisplace;
import shader.SSReflection;

enum __ClosureCtx_18429 {
    Ctx(arg0: Array<Int>, arg1: Array<Dynamic>, arg2: Cliff, arg3: { var cxMax: Int; var cxMin: Int; var roof: Bool; }, arg4: Float, arg5: Float, arg6: Bool);
}

enum __ClosureCtx_18435 {
    Ctx(arg0: Cliff, arg1: Array<Int>, arg2: Array<Dynamic>, arg3: Int, arg4: Int, arg5: Bool, arg6: Bool);
}

enum __ClosureCtx_18440 {
    Ctx(arg0: Float, arg1: Int, arg2: Cliff);
}

enum __ClosureCtx_18447 {
    Ctx(arg0: Cliff, arg1: Bool, arg2: Int);
}

enum __ClosureCtx_18452 {
    Ctx(arg0: Int, arg1: Int, arg2: Cliff);
}

enum __ClosureCtx_18472 {
    Ctx(arg0: Float, arg1: Float, arg2: StaticGeometryGroup, arg3: StaticGeometryGroup, arg4: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), arg5: h2d.Tile, arg6: h2d.Tile, arg7: Cliff);
}

class Cliff extends DynamicBiomeDisp {
    public var biome: String;
    public var biome_outside: String;
    public var glowShader: GlowKey;
    public var ladderGlowShader: GlowKey;
    public var groupAlpha: StaticGeometryGroup;
    public var groupAdd: StaticGeometryGroup;
    public var groupMainAlpha: StaticGeometryGroup;
    public var sbFxBack: HSpriteBatch;
    public var sbDisplaceBack: HSpriteBatch;
    public var sbAddWalls: HSpriteBatch;
    public var rainLayer: h2d.Object<Dynamic>;
    public var rainLayerSb: HSpriteBatch;
    public var placedBrokenCuves: Array<{ var curIntensity: Float; var fxAsset: h2d.Tile; var id: Int; var light: PointLight; var px: Float; var py: Float; }>;
    public var thunderSoundsDeck: Array<hxd.res.Sound>;
    public var cliffXperY: Array<Float>;
    public var insideAmbiantChannel: hxd.snd.Channel;
    public var outsideAmbiantChannel: hxd.snd.Channel;
    public var placedScroller: Array<{ var cx: Int; var cy: Int; }>;
    public var minScrollerDistCase: Float;
    public var lightningParallaxes: Array<{ var curAlpha: Float; var isBackgroundLayer: Bool; var parallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>; }>;
    public var lightningFxInf: Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var spriteBatch: HSpriteBatch; }>;
    public var frontLightningParallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>;
    public var frontLightningFxInf: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var spriteBatch: HSpriteBatch; };
    public var lightningFlashPower: Float;
    public var countLightningFlash: Int;
    public var countParallaxFlash: Array<Int>;
    public var water: h2d.col.Bounds;
    public var mainY: Float;
    public var frontY: Float;
    public var horizonY: Float;
    public var sbWaterFx: HSpriteBatch;

    public function new(p: pr.Level, map: LevelMap, biome: String, biome_outside: String) {
        var var335: Int;
        var var337: Int;
        this.countParallaxFlash = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.countLightningFlash = 0;
        this.lightningFlashPower = 0.0;
        this.frontLightningParallaxes = ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>);
        this.minScrollerDistCase = (cast 15) * (cast 15);
        this.placedScroller = ([] : Array<{ var cx: Int; var cy: Int; }>);
        this.biome = biome;
        this.biome_outside = biome_outside;
        var blendConf: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; } = { blendLights: false, blendCamDust: true, blendCamFog: true, blendAmbientFog: true, blendAmbient: true, blendGroundSmoke: true, blendShadows: false };
        super(p, map, biome, biome_outside, blendConf, (cast Data.level.byId.get("Cliff") : { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; }).parallax);
        this.groupAdd = new StaticGeometryGroup([this.level.slib], null);
        this.groupAdd.setBlendMode(h2d.BlendMode.Add);
        super.addGroupToScroller(this.groupAdd, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupAdd, ScrollerMovementDirection.Under);
        this.groupAlpha = new StaticGeometryGroup([this.level.slib], null);
        this.groupAlpha.setBlendMode(h2d.BlendMode.Alpha);
        super.addGroupToScroller(this.groupAlpha, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupAlpha, ScrollerMovementDirection.Under);
        super.moveGroupInScroller(this.groupBackProps, ScrollerMovementDirection.Under);
        var var139: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var139[0] = cast { inner: cast(this.lmap.infos.props.propsInnerGlow, Int), outer: this.lmap.infos.props.propsInnerGlow };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var139);
        this.glowShader = new GlowKey(colorsData);
        this.groupBackProps.addShader(this.glowShader);
        this.groupMainAlpha = new StaticGeometryGroup([this.level.slib], null);
        this.groupMainAlpha.setBlendMode(h2d.BlendMode.Alpha);
        super.addGroupToScroller(this.groupMainAlpha, Const.DP_ROOM_BACK);
        super.moveGroupInScroller(this.groupBackProps, ScrollerMovementDirection.Under);
        var assetsFxDisplace: SpriteLib = Assets.fxDisplace;
        if (assetsFxDisplace.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbDisplaceBack = new HSpriteBatch(assetsFxDisplace.pages[0], null);
        this.sbDisplaceBack.smooth = true;
        this.sbDisplaceBack.hasRotationScale = true;
        (cast this.sbDisplaceBack.addShader(new RedirectToDisplace()) : RedirectToDisplace);
        this.level.scroller.addChildAt(this.sbDisplaceBack, Const.DP_ROOM_BACK);
        this.level.scroller.under(this.sbDisplaceBack);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbFxBack = new HSpriteBatch(assetsFx.pages[0], null);
        this.sbFxBack.hasRotationScale = true;
        this.level.scroller.addChildAt(this.sbFxBack, Const.DP_ROOM_BACK);
        this.level.scroller.under(this.sbFxBack);
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        if (fxLevelCandle.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbAddWalls = new HSpriteBatch(fxLevelCandle.pages[0], null);
        this.sbAddWalls.blendMode = h2d.BlendMode.Add;
        this.sbAddWalls.hasRotationScale = true;
        this.level.scroller.addChildAt(this.sbAddWalls, Const.DP_ROOM_WALLS_FX);
        this.rainLayer = new h2d.Object<Dynamic>(null);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.rainLayerSb = new HSpriteBatch(assetsFx2.pages[0], this.rainLayer);
        this.rainLayerSb.blendMode = h2d.BlendMode.Add;
        this.rainLayerSb.hasRotationScale = true;
        this.level.scroller.addChildAt(this.rainLayer, Const.DP_ROOM_WALLS);
        this.level.scroller.under(this.rainLayer);
        var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        var scale: Null<Float> = this.lmap.infos.props.glowTextureScale;
        var var262: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var var58: { @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var outer: Null<Int>; } = cast {};
        var58.inner = cast(this.lmap.infos.props.propsOuterGlow, Int);
        var58.outer = this.lmap.infos.props.propsOuterGlow;
        var58.animationTextureMask = glowAnimationMask;
        var58.animationSpeed = this.lmap.infos.props.glowTextureSpeed;
        var58.animationScale = new h3d.Vector(cast(scale, Float) / glowAnimationMask.width, cast(scale, Float) / glowAnimationMask.height);
        var262[0] = cast var58;
        colorsData = cast hl.types.ArrayObj.alloc(var262);
        this.ladderGlowShader = new GlowKey(colorsData);
        this.groupGameplayProps.addShader(this.ladderGlowShader);
        this.customFxRunSmoke = (x, y, dir, c) -> this.level.fx.waterSmallHit(x, y, false);
        this.customFxLandSmoke = function(x: Float, y: Float, n: Int) {
        var trueN: Int;
        var var28: Int;
        var var21: Float = n / 10.0;
        if (var21 > 0.0) {
            var var5: Int = Std.int(var21 + 0.5);
            trueN = (var5 < var21 ? var5 + 1 : var5);
        } else {
            if (var21 < 0.0) {
                var28 = Std.int(var21 - 0.5);
                trueN = (var28 < var21 ? var28 + 1 : var28);
            } else {
                trueN = 0;
            }
        }
        for (i in 0...trueN) {
            this.level.fx.waterSmallHit(x + Math.random() * (i + 1) * 5 * (Std.random(2) * 2 - 1), y, false);
        }
    };
        var var66: Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var spriteBatch: HSpriteBatch; }> = ([] : Array<{ var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var spriteBatch: HSpriteBatch; }>);
        var66[2] = null;
        this.lightningFxInf = var66;
        var var69: Array<{ var curAlpha: Float; var isBackgroundLayer: Bool; var parallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>; }> = ([] : Array<{ var curAlpha: Float; var isBackgroundLayer: Bool; var parallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>; }>);
        var69[3] = null;
        this.lightningParallaxes = var69;
        this.thunderSoundsDeck = [(cast hxd.Res.get_loader().loadCache("sfx/env/cliff_thunder1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/cliff_thunder2.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/cliff_thunder3.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/cliff_thunder4.wav", hxd.res.Sound) : hxd.res.Sound)];
        if (this.lmap.id == "T_Castle") {
            this.waterLayer = Const.DP_FOREGROUND_FX;
            var levelMap: LevelMap = this.level.map;
            var bounds: h2d.col.Bounds = new h2d.col.Bounds();
            var var321: Bool = true;
            for (var84 in levelMap.rooms) {
                for (var86 in (cast var84.markers : Array<Marker>)) {
                    if (var86.kind == "ReflectWater") {
                        var335 = var84.x + var86.cx;
                        var337 = var84.y + var86.cy;
                        if (var321 || var335 < bounds.xMin) {
                            bounds.xMin = var335;
                        }
                        if (var321 || var337 < bounds.yMin) {
                            bounds.yMin = var337;
                        }
                        if (var321 || bounds.xMax < var335 + var86.width) {
                            bounds.xMax = var335 + var86.width;
                        }
                        if (var321 || bounds.yMax < var337 + var86.height) {
                            bounds.yMax = var337 + var86.height;
                        }
                        var321 = false;
                    }
                }
            }
            this.water = bounds;
            this.horizonY = this.water.yMin * 24.0;
            this.mainY = this.horizonY + 24.0 + 2.0;
            this.frontY = this.water.yMax * 24.0;
            var s: TopFx = new TopFx(null);
            this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN_FX);
            var assetsFx3: SpriteLib = Assets.fx;
            if (assetsFx3.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbWaterFx = new HSpriteBatch(assetsFx3.pages[0], s);
            this.sbWaterFx.hasRotationScale = true;
        }
    }

    public override function onDispose(): Void {
        var iSpriteBatch: HSpriteBatch;
        super.onDispose();
        this.groupAlpha.dispose();
        this.groupAdd.dispose();
        var sbFxBack2: HSpriteBatch = this.sbFxBack;
        if (sbFxBack2 != null && sbFxBack2.parent != null) {
            sbFxBack2.parent.removeChild(sbFxBack2);
        }
        var sbDisplaceBack2: HSpriteBatch = this.sbDisplaceBack;
        if (sbDisplaceBack2 != null && sbDisplaceBack2.parent != null) {
            sbDisplaceBack2.parent.removeChild(sbDisplaceBack2);
        }
        var sbAddWalls2: HSpriteBatch = this.sbAddWalls;
        if (sbAddWalls2 != null && sbAddWalls2.parent != null) {
            sbAddWalls2.parent.removeChild(sbAddWalls2);
        }
        var rainLayer2: h2d.Object<Dynamic> = this.rainLayer;
        if (rainLayer2 != null && rainLayer2.parent != null) {
            rainLayer2.parent.removeChild(rainLayer2);
        }
        var rainLayerSb2: HSpriteBatch = this.rainLayerSb;
        if (rainLayerSb2 != null && rainLayerSb2.parent != null) {
            rainLayerSb2.parent.removeChild(rainLayerSb2);
        }
        if (this.frontLightningFxInf != null) {
            var frontLightningFxInfSpriteBatch: HSpriteBatch = this.frontLightningFxInf.spriteBatch;
            if (frontLightningFxInfSpriteBatch != null && frontLightningFxInfSpriteBatch.parent != null) {
                frontLightningFxInfSpriteBatch.parent.removeChild(frontLightningFxInfSpriteBatch);
            }
        }
        for (i in this.lightningFxInf) {
            if (i != null && i.spriteBatch != null) {
                iSpriteBatch = i.spriteBatch;
                if (iSpriteBatch != null && iSpriteBatch.parent != null) {
                    iSpriteBatch.parent.removeChild(iSpriteBatch);
                }
            }
        }
        Assets.disposeAtlas(DynamicLoadAtlas.LevelCandle);
    }

    public override function render(): Void {
        Boot.tryRender();
        this.lmap.initDecoFlags();
        Boot.tryRender();
        this.computeCliffXperY();
        super.render();
        var lightningParallaxesLength: Int = this.lightningParallaxes.length;
        for (i in 0...lightningParallaxesLength) {
            if (this.lightningParallaxes[i] == null) {
                this.lightningParallaxes[i] = { parallaxes: ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>), curAlpha: cast 0, isBackgroundLayer: i == 3 };
            }
            if (!this.lightningParallaxes[i].isBackgroundLayer) {
                continue;
            }
            this.countParallaxFlash[i] = 0;
        }
        if (Main.ME.options.lightFlashes) {
            var rng2: Rand = this.rng;
            var var53: Int = this.lightningParallaxes.length - 1;
            var var57: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var57;
            this.parallaxFlash(((Std.int(var57) & 1073741823) : Int) % ((var53 + 1) : Int));
        }
        if (this.lmap.id == "T_Castle") {
            this.level.lAudio.addAmbientLoop(tool.MusicManager.get("cave_loop", null), null);
        } else {
            this.insideAmbiantChannel = this.level.lAudio.addAmbientLoop(tool.MusicManager.get("cliff_ambiant_inside", null), 1.0);
            this.outsideAmbiantChannel = this.level.lAudio.addAmbientLoop(tool.MusicManager.get("cliff_ambiant_outside", null), 0.0);
        }
        if (this.lmap.id == "T_Castle" || this.lmap.id == "GardenerStage") {
            this.addWater();
            this.renderFrontRocks();
        }
    }

    public function computeCliffXperY(): Void {
        var lmapWid: Int;
        var lmap3: LevelMap;
        var var30: Int;
        var lmap2: LevelMap;
        var var46: Int;
        var var16: Bool;
        this.cliffXperY = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        var lmapHei: Int = this.lmap.hei;
        for (y in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (x in 0...lmapWid) {
                lmap3 = this.lmap;
                if (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei) {
                    var30 = lmap3.decoGrid[x + y * lmap3.wid];
                } else {
                    var30 = 0;
                }
                if (var30 & 8 == 0) {
                    lmap2 = this.lmap;
                    if (x >= 0 && x < lmap2.wid && y >= 0 && y < lmap2.hei) {
                        var46 = lmap2.decoGrid[x + y * lmap2.wid];
                    } else {
                        var46 = 0;
                    }
                    var16 = var46 & 64 == 0;
                } else {
                    var16 = false;
                }
                if (var16) {
                    this.cliffXperY.push(x);
                    break;
                }
            }
        }
        var i: Int = 0;
        while (i < 10) {
            i++;
            var cliffXperYLength: Int = this.cliffXperY.length;
            for (y in 1...cliffXperYLength) {
                this.cliffXperY[y] = (this.cliffXperY[y] + this.cliffXperY[y - 1] + this.cliffXperY[y + 1]) / 3.0;
            }
        }
    }

    public override function decorateLevel(): Void {
        var lmap3: LevelMap;
        var var109: Int;
        var cx: Int;
        var cy: Int;
        var lmap4: LevelMap;
        var lmapBlurredCols: Array<Float>;
        var lmap5: LevelMap;
        var v: Float;
        var lmap6: LevelMap;
        var wid5: Int;
        var var24: Bool;
        var lmap2: LevelMap;
        var wid6: Int;
        var var27: Bool;
        var var151: Bool;
        var lmap7: LevelMap;
        var wid2: Int;
        var var28: Bool;
        var lmap8: LevelMap;
        var wid7: Int;
        var var30: Bool;
        var var189: Bool;
        var lmap9: LevelMap;
        var wid8: Int;
        var var31: Bool;
        var lmap10: LevelMap;
        var wid9: Int;
        var var32: Bool;
        var var228: Bool;
        var lmap11: LevelMap;
        var var231: Int;
        var wid3: Int;
        var var33: Bool;
        var lmap12: LevelMap;
        var var251: Int;
        var wid10: Int;
        var var35: Bool;
        var var270: Bool;
        var level2: pr.Level;
        var levelSlib: SpriteLib;
        var rng2: Rand;
        var t: h2d.Tile;
        var z: DecoZone;
        var rX: Int;
        var rWid: Int;
        var rY: Int;
        var rHei: Int;
        var lmap13: LevelMap;
        var placementZones: Array<{ var cxMax: Int; var cxMin: Int; var roof: Bool; }>;
        var rX2: Int;
        var var338: Int;
        var rWid2: Int;
        var rx: Int;
        var curZone: { var cxMax: Int; var cxMin: Int; var roof: Bool; };
        var lmap14: LevelMap;
        var rY2: Int;
        var var348: Int;
        var wid11: Int;
        var var364: Bool;
        var lmap15: LevelMap;
        var rY3: Int;
        var var368: Int;
        var wid12: Int;
        var var378: Int;
        var var385: Bool;
        var lmap16: LevelMap;
        var rHei2: Int;
        var var406: Int;
        var wid13: Int;
        var var416: Int;
        var picker: tool.DecisionHelper;
        var pickerElementsCount: Int;
        var var446: tool.DecisionHelper.DecisionElement;
        var item2: Dynamic;
        var item3: { var cxMax: Int; var cxMin: Int; var roof: Bool; };
        var cxMin2: Int;
        var var4: Float;
        var var456: tool.DecisionHelper.DecisionElement;
        var pickerElementsCount2: Int;
        var var474: tool.DecisionHelper.DecisionElement;
        var var77: tool.DecisionHelper.DecisionElement;
        var item4: Dynamic;
        var rng3: Rand;
        var seed2: Float;
        var var488: Float;
        var zone: { var cxMax: Int; var cxMin: Int; var roof: Bool; };
        var zoneCxMax: Int;
        var var502: Int;
        var zoneCxMin: Int;
        var var509: Float;
        var rY4: Int;
        var var514: Float;
        var rHei3: Int;
        var var520: Float;
        var abort: Bool;
        var cPx: Float;
        var var527: Float;
        var var528: Float;
        var var48: Float;
        var var49: Float;
        var spriteName: String;
        var rng4: Rand;
        var seed3: Float;
        var var544: Float;
        var var552: Bool;
        var broken: Bool;
        var decoZone: DecoZone;
        var x2: Int;
        var wid14: Int;
        var y2: Int;
        var lmap17: LevelMap;
        var flags2: Int;
        var z1: DecoZone;
        var rX3: Int;
        var rWid3: Int;
        var rY5: Int;
        var lmap18: LevelMap;
        var z1Flags: Int;
        var pfWid2: Int;
        var var723: Float;
        var var725: Int;
        var var726: Int;
        var maxPossibleCuves: Int;
        var possiblePlaces: Array<{ var cx: Int; var nbCuves: Int; }>;
        var pfWalkY: Int;
        var var735: Int;
        var pfLeft: Int;
        var pfWid3: Int;
        var var745: Int;
        var var748: Int;
        var var752: Float;
        var var755: Int;
        var zoneWidth: Int;
        var var760: Int;
        var z11: DecoZone;
        var actualCx: Int;
        var pfWalkY2: Int;
        var lmap19: LevelMap;
        var lmap20: LevelMap;
        var room: Room;
        var pfWid: Int;
        var chosenPlace: { var cx: Int; var nbCuves: Int; };
        var rng5: Rand;
        var seed4: Float;
        var var800: Float;
        var roundFn: ((Float) -> Int);
        var chosenPlaceNbCuves: Int;
        var nbLightedExpected: Int;
        var idealMobTier: Int;
        var lighted: Array<Null<Bool>>;
        var chosenPlaceNbCuves2: Int;
        var chosenPlaceCx: Int;
        var startPx: Float;
        var chosenPlaceNbCuves3: Int;
        var px: Float;
        var py: Float;
        var lmap21: LevelMap;
        var wid4: Int;
        var var852: Bool;
        var lmap22: LevelMap;
        var wid15: Int;
        var var863: Int;
        var hasCeiling: Bool;
        var arraySplice2: Bool;
        var prefix: String;
        var suffix: String;
        super.decorateLevel();
        var perlin: hxd.Perlin = new hxd.Perlin();
        var scale: Float = 0.8;
        var threshold: Float = 0.55;
        var flags: Int = 16777216;
        var var107: Int = this.lmap.hei >> 1;
        for (y in 0...var107) {
            lmap3 = this.lmap;
            var109 = this.lmap.wid >> 1;
            for (x in 0...var109) {
                cx = x << 1;
                cy = y << 1;
                lmap4 = this.lmap;
                lmapBlurredCols = this.lmap.blurredCols;
                lmap5 = this.lmap;
                v = 1.0 - Math.pow((lmapBlurredCols[cx + cy * this.lmap.wid] - 0.5) * 2.0, 1.5);
                if (v <= 0.1) {
                    continue;
                }
                lmap6 = this.lmap;
                if (cx >= 0 && cx < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                    wid5 = lmap6.wid;
                    var24 = lmap6.collisions[cx + cy * lmap6.wid] & 225 == 1;
                } else {
                    var24 = true;
                }
                if (var24) {
                    lmap2 = this.lmap;
                    if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                        wid6 = lmap2.wid;
                        var27 = lmap2.collisions[cx + cy * lmap2.wid] & 64 != 0;
                    } else {
                        var27 = false;
                    }
                    var151 = !var27;
                } else {
                    var151 = false;
                }
                if (var151) {
                    lmap7 = this.lmap;
                    if (cx + 1 >= 0 && cx + 1 < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                        wid2 = lmap7.wid;
                        var28 = lmap7.collisions[cx + 1 + cy * lmap7.wid] & 225 == 1;
                    } else {
                        var28 = true;
                    }
                } else {
                    var28 = false;
                }
                if (var28) {
                    lmap8 = this.lmap;
                    if (cx + 1 >= 0 && cx + 1 < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                        wid7 = lmap8.wid;
                        var30 = lmap8.collisions[cx + 1 + cy * lmap8.wid] & 64 != 0;
                    } else {
                        var30 = false;
                    }
                    var189 = !var30;
                } else {
                    var189 = false;
                }
                if (var189) {
                    lmap9 = this.lmap;
                    if (cx >= 0 && cx < lmap9.wid && cy + 1 >= 0 && cy + 1 < lmap9.hei) {
                        wid8 = lmap9.wid;
                        var31 = lmap9.collisions[cx + (cy + 1) * lmap9.wid] & 225 == 1;
                    } else {
                        var31 = true;
                    }
                } else {
                    var31 = false;
                }
                if (var31) {
                    lmap10 = this.lmap;
                    if (cx >= 0 && cx < lmap10.wid && cy + 1 >= 0 && cy + 1 < lmap10.hei) {
                        wid9 = lmap10.wid;
                        var32 = lmap10.collisions[cx + (cy + 1) * lmap10.wid] & 64 != 0;
                    } else {
                        var32 = false;
                    }
                    var228 = !var32;
                } else {
                    var228 = false;
                }
                if (var228) {
                    lmap11 = this.lmap;
                    var231 = cx + 1;
                    if (var231 >= 0 && var231 < lmap11.wid && cy + 1 >= 0 && cy + 1 < lmap11.hei) {
                        wid3 = lmap11.wid;
                        var33 = lmap11.collisions[var231 + (cy + 1) * lmap11.wid] & 225 == 1;
                    } else {
                        var33 = true;
                    }
                } else {
                    var33 = false;
                }
                if (var33) {
                    lmap12 = this.lmap;
                    var251 = cx + 1;
                    if (var251 >= 0 && var251 < lmap12.wid && cy + 1 >= 0 && cy + 1 < lmap12.hei) {
                        wid10 = lmap12.wid;
                        var35 = lmap12.collisions[var251 + (cy + 1) * lmap12.wid] & 64 != 0;
                    } else {
                        var35 = false;
                    }
                    var270 = !var35;
                } else {
                    var270 = false;
                }
                if (var270 && threshold < (perlin.perlin(this.level.map.seed, cx * scale, cy * scale, 4) + 1.0) * 0.4) {
                    level2 = this.level;
                    levelSlib = this.level.slib;
                    rng2 = this.rng;
                    t = levelSlib.getTileRandom("stoneStamp", cast 0, cast 0, this.rng.random, null);
                    super.addPixelTile(this.groupFrontWallProps, t, cx * 24, cy * 24, flags, flags, null, null, null, null);
                }
            }
        }
        var selector: Selector = new Selector(8, 262170, Compare.Equal, 0, null);
        var rects: Array<Rectangle> = this.lmap.parser.getCoveringRectangles(selector, SplitMode.MinRects);
        var r: Rectangle = null;
        for (r_it in rects) {
            r = r_it;
            z = new DecoZone(null, null, null, null);
            rX = r.x;
            z.xmin = r.x;
            rWid = r.wid;
            z.xmax = r.x + r.wid;
            rY = r.y;
            z.ymin = r.y;
            rHei = r.hei;
            z.ymax = r.y + r.hei;
            lmap13 = this.lmap;
            z.init(this.lmap);
            this.addScroller(z);
        }
        var selector1: Selector = new Selector(8, 311450, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(selector1, SplitMode.MinRects);
        var bigCuveWidth: Int = 4;
        var bigCuveHeight: Int = 9;
        var globalBigCuveId: Array<Int> = [0];
        var placedCuves: Array<{ var px: Float; var py: Float; }> = ([] : Array<{ var px: Float; var py: Float; }>);
        var r: Rectangle = null;
        for (r_it in rects) {
            r = r_it;
            if (r.wid >= bigCuveWidth && r.hei >= bigCuveHeight) {
                placementZones = ([] : Array<{ var cxMax: Int; var cxMin: Int; var roof: Bool; }>);
                rX2 = r.x;
                var338 = r.x + 1;
                rWid2 = r.wid;
                rx = r.x + r.wid - 1;
                curZone = null;
                for (cx in var338...rx) {
                    lmap14 = this.lmap;
                    rY2 = r.y;
                    var348 = r.y - 1;
                    if (cx >= 0 && cx < lmap14.wid && var348 >= 0 && var348 < lmap14.hei) {
                        wid11 = lmap14.wid;
                        var364 = lmap14.collisions[cx + var348 * lmap14.wid] & 1 != 0;
                    } else {
                        var364 = true;
                    }
                    if (var364) {
                        lmap15 = this.lmap;
                        rY3 = r.y;
                        var368 = r.y - 1;
                        if (cx >= 0 && cx < lmap15.wid && var368 >= 0 && var368 < lmap15.hei) {
                            wid12 = lmap15.wid;
                            var378 = lmap15.decoGrid[cx + var368 * lmap15.wid];
                        } else {
                            var378 = 0;
                        }
                        var385 = var378 & 128 == 0;
                    } else {
                        var385 = false;
                    }
                    if (var385) {
                        if (curZone == null) {
                            curZone = { cxMin: cx, cxMax: cx, roof: true };
                        } else {
                            curZone.cxMax = cx;
                        }
                    } else {
                        if (curZone != null && curZone.cxMax - curZone.cxMin >= 1) {
                            placementZones.push(curZone);
                        }
                        curZone = null;
                    }
                }
                if (curZone != null && curZone.cxMax - curZone.cxMin >= 1) {
                    placementZones.push(curZone);
                }
                curZone = null;
                for (cx in var338...rx) {
                    lmap16 = this.lmap;
                    rHei2 = r.hei;
                    var406 = r.y + r.hei - 1;
                    if (cx >= 0 && cx < lmap16.wid && var406 >= 0 && var406 < lmap16.hei) {
                        wid13 = lmap16.wid;
                        var416 = lmap16.decoGrid[cx + var406 * lmap16.wid];
                    } else {
                        var416 = 0;
                    }
                    if (var416 & 512 != 0) {
                        if (curZone == null) {
                            curZone = { cxMin: cx, cxMax: cx, roof: false };
                        } else {
                            curZone.cxMax = cx;
                        }
                    } else {
                        if (curZone != null && curZone.cxMax - curZone.cxMin >= 1) {
                            placementZones.push(curZone);
                        }
                        curZone = null;
                    }
                }
                if (curZone != null && curZone.cxMax - curZone.cxMin >= 1) {
                    placementZones.push(curZone);
                }
                if (placementZones.length == 0) {
                    continue;
                }
                picker = new tool.DecisionHelper((cast placementZones : Array<Dynamic>));
                pickerElementsCount = picker.elementsCount;
                for (var14 in 0...pickerElementsCount) {
                    if (!picker.all[var14].out) {
                        var446 = picker.all[var14];
                        item2 = var446.item;
                        item3 = var446.item;
                        cxMin2 = item3.cxMin;
                        var4 = item3.cxMax - item3.cxMin;
                        var456 = picker.all[var14];
                        var456.score += -(var4 < 0.0 ? -var4 : var4);
                    }
                }
                pickerElementsCount2 = picker.elementsCount;
                for (var465 in 0...pickerElementsCount2) {
                    if (!picker.all[var465].out) {
                        var474 = picker.all[var465];
                        var77 = picker.all[var465];
                        item4 = var77.item;
                        var77.item;
                        rng3 = this.rng;
                        seed2 = rng3.seed;
                        var488 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var488;
                        var474.score += ((Std.int(var488) & 1073741823) : Int) % 10007 / 10007.0;
                    }
                }
                zone = picker.getBest();
                zoneCxMax = zone.cxMax;
                var502 = zone.cxMax + 1;
                zoneCxMin = zone.cxMin;
                var509 = (var502 + zone.cxMin) / 2.0 * 24.0;
                if (zone.roof) {
                    rY4 = r.y;
                    var514 = r.y - 0.5;
                } else {
                    rHei3 = r.hei;
                    var514 = r.y + r.hei - bigCuveHeight;
                }
                var520 = var514 * 24.0;
                abort = false;
                for (c in placedCuves) {
                    cPx = c.px;
                    var527 = var509 - c.px;
                    var528 = var520 - c.py;
                    var48 = Math.sqrt(var527 * var527 + var528 * var528);
                    var49 = cast 20;
                    var49 *= 24.0;
                    if (var49 >= var48) {
                        abort = true;
                    }
                }
                spriteName = "cuves/" + (zone.roof ? "roof" : "wall") + "CuveBig";
                if (placedCuves.length >= Std.int(cast 3)) {
                    rng4 = this.rng;
                    seed3 = rng4.seed;
                    var544 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var544;
                    var552 = ((Std.int(var544) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
                    broken = var552;
                } else {
                    var552 = false;
                    broken = false;
                }
                if (var552) {
                    spriteName = spriteName + "Broken";
                }
                if (!abort) {
                    this.addCompositeTile(spriteName, var509, var520, null, null, null, 0.5, 0.0, 786432, null, null, (__anon_32800).bind(__ClosureCtx_18429.Ctx(globalBigCuveId, placedCuves, this, zone, var509, var520, broken), _, _, _, _, _, _, _, _));
                }
            }
        }
        var selector11: Selector = new Selector(4194304, 4198464, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(selector11, SplitMode.Horizontal);
        var zones: Array<DecoZone> = ([] : Array<DecoZone>);
        for (var62 in rects) {
            decoZone = new DecoZone(null, null, null, null);
            x2 = var62.x;
            decoZone.xmin = var62.x;
            wid14 = var62.wid;
            decoZone.xmax = var62.x + var62.wid;
            y2 = var62.y;
            decoZone.ymin = var62.y;
            decoZone.ymax = var62.y + Std.int(cast 4);
            lmap17 = this.lmap;
            decoZone.init(this.lmap);
            zones.push(decoZone);
        }
        var var598: Array<DecoZone> = ([] : Array<DecoZone>);
        for (var602 in zones) {
            flags2 = var602.flags;
            if (var602.flags & 64 == 0 && var602.xmax - var602.xmin >= Std.int(cast 6) && var602.ymax - var602.ymin >= Std.int(cast 4)) {
                var598.push(var602);
            }
        }
        var zones1: Array<DecoZone> = var598;
        if (this.needToPlaceEnigma()) {
            var soluce: en.inter.zdoor.CliffRuneCombo = this.level.getCliffEnigmaAnswer();
            var tileName1: String = "roofFabric_rune" + (soluce == en.inter.zdoor.CliffRuneCombo.BC ? "2" : "1");
            var tileName2: String = "roofFabric_rune" + (soluce == en.inter.zdoor.CliffRuneCombo.AB ? "2" : "3");
            var zoneFlagHint1: DecoZone = this.rng.arraySplice((cast var598 : Array<Dynamic>));
            var zoneFlagHint2: DecoZone = this.rng.arraySplice((cast var598 : Array<Dynamic>));
            this.addFabric(zoneFlagHint1, false, tileName1);
            this.addFabric(zoneFlagHint2, false, tileName2);
        }
        for (z in zones1) {
            this.addFabric(z, false, null);
        }
        selector = new Selector(4198400, 4198464, Compare.Equal, 0, null);
        rects = this.lmap.parser.getCoveringRectangles(selector, SplitMode.Horizontal);
        for (r in rects) {
            z1 = new DecoZone(null, null, null, null);
            rX3 = r.x;
            z1.xmin = r.x;
            rWid3 = r.wid;
            z1.xmax = r.x + r.wid;
            rY5 = r.y;
            z1.ymin = r.y;
            z1.ymax = r.y + Std.int(cast 4);
            lmap18 = this.lmap;
            z1.init(this.lmap);
            z1Flags = z1.flags;
            if (z1.flags & 64 == 0 && z1.xmax - z1.xmin >= Std.int(cast 6) && z1.ymax - z1.ymin >= Std.int(cast 4)) {
                this.addFabric(z1, true, null);
            }
        }
        var globalCuveId: Array<Int> = [0];
        var placedLightedCuves: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
        var globalBrokenCuveId: Int = 0;
        this.placedBrokenCuves = ([] : Array<{ var curIntensity: Float; var fxAsset: h2d.Tile; var id: Int; var light: PointLight; var px: Float; var py: Float; }>);
        var nearBorderRatioMax: Float = 0.9;
        var minNbCuves: Int = Std.int(cast 2);
        var maxNbCuves: Int = Std.int(cast 7);
        var cuveWidth: Float = cast 80;
        var lightedCuvesDensity: Float = 0.4;
        for (pf in this.lmap.platforms) {
            pfWid2 = pf.wid;
            var723 = ((pf.wid : Int) - 2) * 24 / cuveWidth;
            if (var723 >= 0.0) {
                var725 = Std.int(var723);
            } else {
                var726 = Std.int(var723);
                var725 = (var723 == var726 ? var726 : var726 - 1);
            }
            if (maxNbCuves < var725) {
                maxPossibleCuves = maxNbCuves;
            } else {
                maxPossibleCuves = var725;
            }
            if (maxPossibleCuves < minNbCuves) {
                continue;
            }
            possiblePlaces = ([] : Array<{ var cx: Int; var nbCuves: Int; }>);
            pfWalkY = pf.walkY;
            var735 = (pf.walkY : Int) - 4;
            pfLeft = pf.left;
            pfWid3 = pf.wid;
            var745 = pf.left + pf.wid - 1 - 1;
            for (cx in pf.left + 1...var745) {
                var748 = maxPossibleCuves + 1;
                for (i in minNbCuves...var748) {
                    var752 = i * cuveWidth / 24.0;
                    if (var752 > 0.0) {
                        var755 = Std.int(var752 + 0.5);
                        zoneWidth = (var755 < var752 ? var755 + 1 : var755);
                    } else {
                        if (var752 < 0.0) {
                            var760 = Std.int(var752 - 0.5);
                            zoneWidth = (var760 < var752 ? var760 + 1 : var760);
                        } else {
                            zoneWidth = 0;
                        }
                    }
                    z11 = new DecoZone(null, null, null, null);
                    z11.xmin = cx;
                    actualCx = cx + zoneWidth;
                    z11.xmax = actualCx;
                    z11.ymin = var735;
                    pfWalkY2 = pf.walkY;
                    z11.ymax = pf.walkY + 1;
                    lmap19 = this.lmap;
                    z11.init(this.lmap);
                    lmap20 = this.lmap;
                    room = this.lmap.getRoomAt(actualCx, var735);
                    pfWid = pf.wid;
                    if (actualCx < pf.left + pf.wid - 1 && room != null && room.rType != "Entrance" && z11.flags & 2932946 == 0 && !(nearBorderRatioMax < this.getNearBorderRatioAtPos(actualCx * 24, var735 * 24))) {
                        possiblePlaces.push({ cx: cx, nbCuves: i });
                    }
                }
            }
            chosenPlace = this.rng.arrayPick((cast possiblePlaces : Array<Dynamic>));
            if (chosenPlace == null) {
                continue;
            }
            rng5 = this.rng;
            seed4 = rng5.seed;
            var800 = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var800;
            roundFn = (((Std.int(var800) & 1073741823) : Int) % 10007 / 10007.0 < 0.5 ? MLib.ceil : MLib.floor);
            chosenPlaceNbCuves = chosenPlace.nbCuves;
            nbLightedExpected = roundFn(chosenPlace.nbCuves * lightedCuvesDensity);
            idealMobTier = Const.getIdealMobTier(nbLightedExpected);
            nbLightedExpected = idealMobTier;
            lighted = [];
            chosenPlaceNbCuves2 = chosenPlace.nbCuves;
            for (i1 in 0...chosenPlaceNbCuves2) {
                lighted.push(i1 < nbLightedExpected);
            }
            chosenPlaceCx = chosenPlace.cx;
            startPx = chosenPlace.cx * 24 + cuveWidth / 2.0;
            chosenPlaceNbCuves3 = chosenPlace.nbCuves;
            for (i1 in 0...chosenPlaceNbCuves3) {
                px = startPx + i1 * cuveWidth;
                py = (var735 + 0.3) * 24.0;
                cx = Std.int(px / 24.0);
                lmap21 = this.lmap;
                if (cx >= 0 && cx < lmap21.wid && var735 >= 0 && var735 < lmap21.hei) {
                    wid4 = lmap21.wid;
                    var852 = lmap21.collisions[cx + var735 * lmap21.wid] & 1 != 0;
                } else {
                    var852 = true;
                }
                if (var852) {
                    lmap22 = this.lmap;
                    if (cx >= 0 && cx < lmap22.wid && var735 >= 0 && var735 < lmap22.hei) {
                        wid15 = lmap22.wid;
                        var863 = lmap22.decoGrid[cx + var735 * lmap22.wid];
                    } else {
                        var863 = 0;
                    }
                    hasCeiling = var863 & 128 == 0;
                } else {
                    hasCeiling = false;
                }
                arraySplice2 = cast(this.rng.arraySplice((cast lighted : Array<Dynamic>)), Bool);
                prefix = (hasCeiling ? "roof" : "wall");
                suffix = (!hasCeiling && !arraySplice2 ? "Broken" : "");
                this.addCompositeTile('cuves/${prefix}CuveSmall$suffix', px, py, null, null, null, 0.5, 0.0, 262144, null, null, (__anon_32803).bind(__ClosureCtx_18435.Ctx(this, globalCuveId, placedLightedCuves, var735, cx, hasCeiling, !arraySplice2), _, _, _, _, _, _, _, _));
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        if (z.gFlags & 8 == 0 || z.flags & 16 != 0) {
            return;
        }
        this.addScroller(z);
        if (z.hasGround && z.xmax - z.xmin >= 7 && z.ymax - z.ymin >= 5 && z.flags & 2359296 == 0) {
            var rng2: Rand = this.rng;
            var var34: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var34;
            if (((Std.int(var34) & 1073741823) : Int) % 10007 / 10007.0 < 0.5) {
                this.addAlcoves(z);
            } else {
                this.addDesk(z);
            }
        }
    }

    public function addDesk(z: DecoZone): Void {
        var var18: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void);
        var px: Float = (z.xmin + z.xmax) / 2.0 * 24.0;
        var py: Int = z.ymax * 24;
        var groupBackWallProps2: StaticGeometryGroup = this.groupBackWallProps;
        var var10: Float = py;
        var var12: Null<Float> = 0.5;
        var var13: Null<Float> = 1.0;
        var var14: Null<Int> = 786432;
        var var16: ((Int, Int, Int, Int, Float, Float, Float, Float) -> PointLight) = (__anon_32806).bind(__ClosureCtx_18440.Ctx(px, py, this), _, _, _, _, _, _, _, _);
        var18 = var16;
        super.addRandomPixelTile(groupBackWallProps2, "autopsyDesk", px, var10, var12, var13, var14, null, var18, null, null, null, null);
    }

    public function needToPlaceEnigma(): Bool {
        if (this.level.map.id == "Cliff") {
            if (this.lmap != null) {
                if (this.lmap.rooms[0] != null) {
                    if (!this.lmap.rooms[0].isInZBranch() && this.level.game != null && this.level.game.user != null) {
                        return !this.level.game.user.itemMeta.hasRevealedItem("BubbleShieldPower");
                    }
                } else {
                    if (this.level.game != null && this.level.game.user != null) {
                        return !this.level.game.user.itemMeta.hasRevealedItem("BubbleShieldPower");
                    }
                }
            } else {
                if (this.level.game != null && this.level.game.user != null) {
                    return !this.level.game.user.itemMeta.hasRevealedItem("BubbleShieldPower");
                }
            }
        }
        return false;
    }

    public function placeRuneFabric(tileName: String, px: Float, py: Float): Void {
        var var47: LibGroup;
        var levelSlib: SpriteLib = this.level.slib;
        if (tileName == null || 0 < 0 || !levelSlib.groups.exists(tileName) || (levelSlib.groups.get(tileName) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + tileName;
        }
        if (tileName == null) {
            var47 = levelSlib.currentGroup;
        } else {
            var47 = levelSlib.groups.get(tileName);
        }
        var var19: Null<Int> = (null == null ? Std.random : null)(var47.frames.length);
        if (var19 == null) {
            var19 = 0;
        }
        var spriteFabric: HSprite = new HSprite(levelSlib, tileName, var19, null);
        if (null != null) {
            null.addChild(spriteFabric);
        }
        var spriteFabricPivot: SpritePivot = spriteFabric.pivot;
        spriteFabricPivot.centerFactorX = 0.0;
        spriteFabricPivot.centerFactorY = 0.0;
        spriteFabricPivot.usingFactor = true;
        spriteFabricPivot.isUndefined = false;
        if (null != null) {
            spriteFabric.smooth = null;
        }
        this.level.scroller.addChildAt(spriteFabric, Const.DP_ROOM_MAIN_BACK);
        super.applyLayerConf(spriteFabric, "MainProps");
        var shaderNorm: NormalMap = new NormalMap(this.level.norm);
        (cast spriteFabric.addShader(shaderNorm) : NormalMap);
        var var35: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var35[0] = cast { inner: 12278476, outer: 6036618, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var35);
        var glow: GlowKey = new GlowKey(colorsData);
        (cast spriteFabric.addShader(glow) : GlowKey);
        spriteFabric.posChanged = true;
        spriteFabric.x = px;
        spriteFabric.posChanged = true;
        spriteFabric.y = py;
    }

    public function addFabric(z: DecoZone, oneWay: Bool, hintFabricTileName: String): Void {
        var leftCornerCWid: Int;
        var var63: Int;
        var var26: Bool;
        var var31: Bool;
        var hasLeftCorner: Bool;
        var rightCornerCWid: Int;
        var var135: Int;
        var var37: Bool;
        var var39: Bool;
        var var40: Bool;
        var hasRightCorner: Bool;
        var rng4: Rand;
        var var195: Float;
        var var42: Bool;
        var rightCornerFirst: Bool;
        var indexHint: Int;
        var tile: h2d.Tile;
        var var55: Float;
        var tileWidth: Int;
        var px: Int;
        var roofY: Float = (z.ymin - (oneWay ? 0.5 : 0.0)) * 24.0;
        var leftCornerTile: h2d.Tile = this.level.slib.getTileRandom("cornerFabric", 0.0, 0.0, this.rng.random, null);
        var var61: Float = leftCornerTile.width / 24.0;
        if (var61 > 0.0) {
            var var62: Int = Std.int(var61 + 0.5);
            leftCornerCWid = (var62 < var61 ? var62 + 1 : var62);
        } else {
            if (var61 < 0.0) {
                var63 = Std.int(var61 - 0.5);
                leftCornerCWid = (var63 < var61 ? var63 + 1 : var63);
            } else {
                leftCornerCWid = 0;
            }
        }
        if (hintFabricTileName == null) {
            var lmap2: LevelMap = this.lmap;
            var var69: Int = z.xmin - 1;
            var zYmin: Int = z.ymin;
            if (var69 >= 0 && var69 < lmap2.wid && zYmin >= 0 && zYmin < lmap2.hei) {
                var26 = lmap2.collisions[var69 + zYmin * lmap2.wid] & 1 != 0;
            } else {
                var26 = true;
            }
        } else {
            var26 = false;
        }
        if (var26) {
            var lmap3: LevelMap = this.lmap;
            var var86: Int = z.xmin - 1;
            var var89: Int = z.ymin + 1;
            if (var86 >= 0 && var86 < lmap3.wid && var89 >= 0 && var89 < lmap3.hei) {
                var31 = lmap3.collisions[var86 + var89 * lmap3.wid] & 1 != 0;
            } else {
                var31 = true;
            }
        } else {
            var31 = false;
        }
        if (var31 && z.xmax - z.xmin >= leftCornerCWid) {
            var rng2: Rand = this.rng;
            var var20: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var20;
            hasLeftCorner = ((Std.int(var20) & 1073741823) : Int) % 10007 / 10007.0 < (cast 1);
        } else {
            hasLeftCorner = false;
        }
        var rightCornerTile: h2d.Tile = this.level.slib.getTileRandom("cornerFabric", 1.0, 0.0, this.rng.random, TileFlipMode.FlipX);
        var var128: Float = rightCornerTile.width / 24.0;
        if (var128 > 0.0) {
            var var130: Int = Std.int(var128 + 0.5);
            rightCornerCWid = (var130 < var128 ? var130 + 1 : var130);
        } else {
            if (var128 < 0.0) {
                var135 = Std.int(var128 - 0.5);
                rightCornerCWid = (var135 < var128 ? var135 + 1 : var135);
            } else {
                rightCornerCWid = 0;
            }
        }
        if (hintFabricTileName == null) {
            var lmap4: LevelMap = this.lmap;
            var zXmax: Int = z.xmax;
            var zYmin2: Int = z.ymin;
            var37 = zXmax < 0 || zXmax >= lmap4.wid || zYmin2 < 0 || zYmin2 >= lmap4.hei || lmap4.collisions[zXmax + zYmin2 * lmap4.wid] & 1 != 0;
        } else {
            var37 = false;
        }
        if (var37) {
            var lmap5: LevelMap = this.lmap;
            var zXmax2: Int = z.xmax;
            var var162: Int = z.ymin + 1;
            var39 = zXmax2 < 0 || zXmax2 >= lmap5.wid || var162 < 0 || var162 >= lmap5.hei || lmap5.collisions[zXmax2 + var162 * lmap5.wid] & 1 != 0;
        } else {
            var39 = false;
        }
        if (var39 && z.xmax - z.xmin >= rightCornerCWid) {
            var rng3: Rand = this.rng;
            var var185: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var185;
            var40 = ((Std.int(var185) & 1073741823) : Int) % 10007 / 10007.0 < (cast 1);
            hasRightCorner = var40;
        } else {
            var40 = false;
            hasRightCorner = false;
        }
        if (var40) {
            if (hasLeftCorner) {
                rng4 = this.rng;
                var195 = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = var195;
                var42 = ((Std.int(var195) & 1073741823) : Int) % 10007 / 10007.0 < 0.5;
                rightCornerFirst = var42;
            } else {
                var42 = true;
                rightCornerFirst = true;
            }
        } else {
            var42 = false;
            rightCornerFirst = false;
        }
        if (var42) {
            z.xmax -= rightCornerCWid;
        }
        if (hasLeftCorner && z.xmax - z.xmin >= leftCornerCWid && super.addPixelTile(this.groupMainProps, leftCornerTile, z.xmin * 24, roofY, null, null, null, null, null, null) != null) {
            z.xmin += leftCornerCWid;
        }
        if (hasRightCorner && z.xmax - z.xmin >= rightCornerCWid) {
            var cx: Int = z.xmax + (rightCornerFirst ? rightCornerCWid : 0);
            var t: h2d.Tile = super.addPixelTile(this.groupMainProps, rightCornerTile, cx * 24, roofY, null, null, null, null, null, null);
            if (t != null && !rightCornerFirst) {
                z.xmax -= rightCornerCWid;
            }
        }
        var size: Int = Std.int(cast 6);
        var nFabric: Int = Std.int((z.xmax - z.xmin) / size);
        if (nFabric == 0) {
            return;
        }
        var tile1: h2d.Tile = this.level.slib.getTileRandom("roofFabric", 0.5, 0.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nFabric * tile1.width) / (nFabric + 1);
        if (hintFabricTileName != null) {
            var rng5: Rand = this.rng;
            var var51: Float = (rng5.seed * 16807.0) % 2147483647.0;
            rng5.seed = var51;
            indexHint = ((Std.int(var51) & 1073741823) : Int) % ((nFabric - 1 + 1) : Int);
        } else {
            indexHint = -1;
        }
        for (i in 0...nFabric) {
            tile = this.level.slib.getTileRandom("roofFabric", 0.0, 0.0, this.rng.random, null);
            var55 = z.xmin * 24;
            tileWidth = tile.width;
            px = Std.int(var55 + (margin + tile.width) * i);
            if (i == indexHint) {
                this.placeRuneFabric(hintFabricTileName, px, roofY);
            } else {
                super.addPixelTile(this.groupMainProps, tile, px, roofY, null, null, null, null, null, null);
            }
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var levelSlib: SpriteLib;
        var rngRandom: ((Int) -> Int);
        var var35: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<FrameData>;
        var frame: Int;
        var var38: Float;
        var tileWidth: Int;
        var var113: Float;
        var tileWidth2: Int;
        var px: Int;
        var tileWidth3: Int;
        var var125: Float;
        var cxMin: Int;
        var var44: Int;
        var var133: Float;
        var cxMax: Int;
        var var49: Null<Int>;
        var zYmax: Null<Int>;
        var var51: Null<Int>;
        var underZone: DecoZone;
        var fxLevelCandle: SpriteLib;
        var sbAddWalls2: HSpriteBatch;
        var tile2: h2d.Tile;
        var fx: HSpriteBE;
        var fxPivot: SpritePivot;
        var var172: AnimManager;
        var fxPivot2: SpritePivot;
        var var194: AnimManager;
        var size: Int = 7;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        for (i in 0...nalcoves) {
            levelSlib = this.level.slib;
            rngRandom = this.rng.random;
            if (0 < 0 || !levelSlib.groups.exists("alcove") || (levelSlib.groups.get("alcove") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "alcove";
            }
            var35 = (rngRandom == null ? Std.random : rngRandom);
            groups2 = levelSlib.groups;
            get2 = levelSlib.groups.get("alcove");
            frames2 = cast get2.frames;
            frame = var35(get2.frames.length);
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            var38 = z.xmin * 24;
            tileWidth = tile.width;
            var113 = var38 + (margin + tile.width) * (i + 1);
            tileWidth2 = tile.width;
            px = Std.int(var113 - (tile.width >> 1));
            tileWidth3 = tile.width;
            var125 = (px - tile.width * 0.5) / 24.0;
            if (var125 >= 0.0) {
                cxMin = Std.int(var125);
            } else {
                var44 = Std.int(var125);
                cxMin = (var125 == var44 ? var44 : var44 - 1);
            }
            var133 = (px + tile.width * 0.5) / 24.0;
            if (var133 > 0.0) {
                var44 = Std.int(var133 + 0.5);
                cxMax = (var44 < var133 ? var44 + 1 : var44);
            } else {
                if (var133 < 0.0) {
                    var44 = Std.int(var133 - 0.5);
                    cxMax = (var44 < var133 ? var44 + 1 : var44);
                } else {
                    cxMax = 0;
                }
            }
            var49 = cxMin;
            zYmax = z.ymax;
            var51 = cxMax;
            var44 = z.ymax;
            underZone = new DecoZone(var49, zYmax, var51, z.ymax + 1);
            underZone.init(this.lmap);
            var44 = underZone.flags;
            if (underZone.flags & 128 != 0 || super.addPixelTile(this.groupBackWallProps, tile, px, floorY, 786432, null, null, null, null, null) == null) {
                continue;
            }
            fxLevelCandle = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
            sbAddWalls2 = this.sbAddWalls;
            tile2 = sbAddWalls2.tile;
            if (sbAddWalls2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                sbAddWalls2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
            }
            fx = new HSpriteBE(sbAddWalls2, fxLevelCandle, "fxCliffAlcoveFlame/fxCliffAlcoveFlame", 0);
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
            var172 = fx._animManager;
            fx._animManager.play("fxCliffAlcoveFlame/fxCliffAlcoveFlame", 99999, null);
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
            var194 = fx._animManager;
            if (!var194.destroyed && var194.stack.length > 0) {
                var194.stack[var194.stack.length - 1].speed = 0.5;
            }
            super.addDecoLight(px, floorY - 24, "CliffAlcove");
        }
    }

    public override function decorateRoom(r: Room): Void {
        var mcx: Int;
        var mcy: Int;
        var mCustomId: String;
        var isCabled: Bool;
        var dir: Int;
        var var70: Int;
        var var19: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var23: Float;
        var var25: Float;
        var var26: Array<Float>;
        var px: Float;
        var var27: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var94: Float;
        var var95: Array<Float>;
        var py: Float;
        var groupBackProps2: StaticGeometryGroup;
        var var104: String;
        var var32: Null<Float>;
        var var34: Null<Float>;
        var var37: ((Int, Int, Int, Int, Float, Float, Float, Float) -> en.deco.CliffCraneCage);
        var var39: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void);
        var var40: TileFlipMode;
        var z: DecoZone;
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            mcx = r.x + m.cx;
            mcy = r.y + m.cy;
            mCustomId = m.customId;
            if (mCustomId != null) {
                switch (mCustomId) {
                    case "crane":
                        isCabled = Std.random(2) * 2 - 1 == 1;
                        if (m.dir == 0) {
                            dir = 1;
                        } else {
                            dir = m.dir;
                        }
                        var70 = (m.dir == 1 ? 1 : 0);
                        if (Data.truelle == null) {
                            var19 = null;
                        } else {
                            var19 = Data.truelle.byId.get("CliffCrane");
                        }
                        var23 = (mcx + var70) * 24;
                        var25 = dir;
                        if (var19 == null) {
                            var26 = null;
                        } else {
                            var26 = var19.value0;
                        }
                        px = var23 - var25 * var26[0];
                        if (Data.truelle == null) {
                            var27 = null;
                        } else {
                            var27 = Data.truelle.byId.get("CliffCrane");
                        }
                        var94 = (mcy + 1) * 24;
                        if (var27 == null) {
                            var95 = null;
                        } else {
                            var95 = var27.value0;
                        }
                        py = var94 - var95[1];
                        groupBackProps2 = this.groupBackProps;
                        var104 = "crane" + (isCabled ? "Cable" : "");
                        if (dir == 1) {
                            var32 = 0.0;
                        } else {
                            var32 = 1.0;
                        }
                        var34 = 0.0;
                        var37 = (__anon_32808).bind(__ClosureCtx_18447.Ctx(this, isCabled, dir), _, _, _, _, _, _, _, _);
                        var39 = var37;
                        if (dir == 1) {
                            var40 = TileFlipMode.None;
                        } else {
                            var40 = TileFlipMode.FlipX;
                        }
                        super.addRandomPixelTile(groupBackProps2, var104, px, py, var32, var34, null, null, var39, var40, null, null, null);
                    case "scroller":
                        z = new DecoZone(null, null, null, null);
                        z.xmin = mcx;
                        z.xmax = mcx + m.width;
                        z.ymin = mcy;
                        z.ymax = mcy + m.height;
                        z.init(this.lmap);
                        this.addScroller(z);
                    default:
                        continue;
                }
            }
        }
    }

    public function addScroller(z: DecoZone): Void {
        var var55: Float;
        var var58: Float;
        var lmap2: LevelMap;
        var var68: Int;
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy: Int = z.ymax - 1;
        if (this.getNearBorderRatioAtPos(cx * 24, cy * 24) > 0.4) {
            return;
        }
        for (scroller in this.placedScroller) {
            var55 = cx - (scroller.cx : Int);
            var58 = cy - (scroller.cy : Int);
            if (var55 * var55 + var58 * var58 < this.minScrollerDistCase) {
                return;
            }
        }
        var spriteName: String = "cavity";
        var onGround: Bool = true;
        var zXmax: Int = z.xmax;
        for (x in z.xmin...zXmax) {
            lmap2 = this.lmap;
            if (x >= 0 && x < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                var68 = lmap2.decoGrid[x + cy * lmap2.wid];
            } else {
                var68 = 0;
            }
            if (var68 & 512 == 0) {
                onGround = false;
                break;
            }
        }
        spriteName = spriteName + (onGround ? "Ground" : "Wall");
        if (z.xmax - z.xmin >= 17 && z.ymax - z.ymin >= 11) {
            spriteName = spriteName + "Big";
        } else {
            if (z.xmax - z.xmin >= 11 && z.ymax - z.ymin >= 8) {
                spriteName = spriteName + "Medium";
            } else {
                if (z.xmax - z.xmin < 9 || z.ymax - z.ymin < 6) {
                    return;
                }
                spriteName = spriteName + "Small";
            }
        }
        super.addTile(this.groupBackWallProps, spriteName, cx, cy, 0.5, 1.0, 0.5, 1.0, 262160, null, (__anon_32810).bind(__ClosureCtx_18452.Ctx(cx, cy, this), _, _, _, _, _, _, _, _), null, null, null);
    }

    public override function renderOneWay(cx: Int, cy: Int, leftCorner: Bool, rightCorner: Bool, isLadder: Bool): Void {
        var var11: Bool;
        var var18: Bool;
        var var121: Bool;
        var var179: Bool;
        var var21: Bool;
        var var250: Int;
        var lmap3: LevelMap;
        var var35: Bool;
        var lmap9: LevelMap;
        var var277: Int;
        var var37: Bool;
        var var331: Bool;
        var lmap10: LevelMap;
        var var335: Int;
        var var354: Bool;
        var lmap11: LevelMap;
        var var357: Int;
        var var359: Int;
        var var39: Bool;
        var var412: Bool;
        var lmap12: LevelMap;
        var var416: Int;
        var var470: Bool;
        var lmap13: LevelMap;
        var var473: Int;
        var var42: Bool;
        var var580: Bool;
        var var591: Int;
        var var598: Bool;
        var lmap4: LevelMap;
        if (!isLadder && leftCorner) {
            var lmap2: LevelMap = this.lmap;
            var var8: Int = cx - 1;
            var11 = var8 < 0 || var8 >= lmap2.wid || cy + 1 < 0 || cy + 1 >= lmap2.hei || lmap2.collisions[var8 + (cy + 1) * lmap2.wid] & 225 == 1;
        } else {
            var11 = false;
        }
        if (var11) {
            var lmap5: LevelMap = this.lmap;
            var var67: Int = cx - 1;
            var var69: Int = cy + 1;
            if (var67 >= 0 && var67 < lmap5.wid && cy + 1 >= 0 && cy + 1 < lmap5.hei) {
                if (lmap5.collisions[var67 + var69 * lmap5.wid] & 8 != 0) {
                    if (var67 < 0 || var67 >= lmap5.wid || var69 + 1 < 0 || var69 + 1 >= lmap5.hei || lmap5.collisions[var67 + (var69 + 1) * lmap5.wid] & 1 != 0) {
                        var18 = var67 >= 0 && var67 < lmap5.wid && var69 - 1 >= 0 && var69 - 1 < lmap5.hei && lmap5.collisions[var67 + (var69 - 1) * lmap5.wid] & 512 != 0;
                    } else {
                        var18 = true;
                    }
                } else {
                    var18 = false;
                }
            } else {
                var18 = false;
            }
            var121 = !var18;
        } else {
            var121 = false;
        }
        if (var121) {
            var lmap6: LevelMap = this.lmap;
            var var125: Int = cx + 1;
            if (cx + 1 >= 0 && cx + 1 < lmap6.wid && cy >= 0 && cy < lmap6.hei) {
                if (lmap6.collisions[var125 + cy * lmap6.wid] & 8 != 0) {
                    if (var125 < 0 || var125 >= lmap6.wid || cy + 1 < 0 || cy + 1 >= lmap6.hei || lmap6.collisions[var125 + (cy + 1) * lmap6.wid] & 1 != 0) {
                        var179 = var125 >= 0 && var125 < lmap6.wid && cy - 1 >= 0 && cy - 1 < lmap6.hei && lmap6.collisions[var125 + (cy - 1) * lmap6.wid] & 512 != 0;
                    } else {
                        var179 = true;
                    }
                } else {
                    var179 = false;
                }
            } else {
                var179 = false;
            }
        } else {
            var179 = false;
        }
        if (var179) {
            var lmap7: LevelMap = this.lmap;
            var var182: Int = cx + 2;
            if (cx + 2 >= 0 && cx + 2 < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                if (lmap7.collisions[var182 + cy * lmap7.wid] & 8 != 0) {
                    if (var182 < 0 || var182 >= lmap7.wid || cy + 1 < 0 || cy + 1 >= lmap7.hei || lmap7.collisions[var182 + (cy + 1) * lmap7.wid] & 1 != 0) {
                        var21 = var182 >= 0 && var182 < lmap7.wid && cy - 1 >= 0 && cy - 1 < lmap7.hei && lmap7.collisions[var182 + (cy - 1) * lmap7.wid] & 512 != 0;
                    } else {
                        var21 = true;
                    }
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21) {
            super.addTile(this.groupGameplayProps, "woodenCornerLeft", cx - 1, cy, null, null, null, null, null, null, null, null, null, null);
        } else {
            var lmap8: LevelMap = this.lmap;
            if (cx + 1 >= 0 && cx + 1 < lmap8.wid && cy >= 0 && cy < lmap8.hei) {
                var250 = lmap8.decoGrid[cx + 1 + cy * lmap8.wid];
            } else {
                var250 = 0;
            }
            if (var250 & 16384 == 0) {
                lmap3 = this.lmap;
                var35 = cx + 2 < 0 || cx + 2 >= lmap3.wid || cy < 0 || cy >= lmap3.hei || lmap3.collisions[cx + 2 + cy * lmap3.wid] & 225 == 1;
            } else {
                var35 = false;
            }
            if (var35) {
                lmap9 = this.lmap;
                var277 = cx + 2;
                if (cx + 2 >= 0 && cx + 2 < lmap9.wid && cy >= 0 && cy < lmap9.hei) {
                    if (lmap9.collisions[var277 + cy * lmap9.wid] & 8 != 0) {
                        if (var277 < 0 || var277 >= lmap9.wid || cy + 1 < 0 || cy + 1 >= lmap9.hei || lmap9.collisions[var277 + (cy + 1) * lmap9.wid] & 1 != 0) {
                            var37 = var277 >= 0 && var277 < lmap9.wid && cy - 1 >= 0 && cy - 1 < lmap9.hei && lmap9.collisions[var277 + (cy - 1) * lmap9.wid] & 512 != 0;
                        } else {
                            var37 = true;
                        }
                    } else {
                        var37 = false;
                    }
                } else {
                    var37 = false;
                }
                var331 = !var37;
            } else {
                var331 = false;
            }
            if (var331) {
                lmap10 = this.lmap;
                var335 = cx + 2;
                var354 = var335 < 0 || var335 >= lmap10.wid || cy + 1 < 0 || cy + 1 >= lmap10.hei || lmap10.collisions[var335 + (cy + 1) * lmap10.wid] & 225 == 1;
            } else {
                var354 = false;
            }
            if (var354) {
                lmap11 = this.lmap;
                var357 = cx + 2;
                var359 = cy + 1;
                if (var357 >= 0 && var357 < lmap11.wid && cy + 1 >= 0 && cy + 1 < lmap11.hei) {
                    if (lmap11.collisions[var357 + var359 * lmap11.wid] & 8 != 0) {
                        if (var357 < 0 || var357 >= lmap11.wid || var359 + 1 < 0 || var359 + 1 >= lmap11.hei || lmap11.collisions[var357 + (var359 + 1) * lmap11.wid] & 1 != 0) {
                            var39 = var357 >= 0 && var357 < lmap11.wid && var359 - 1 >= 0 && var359 - 1 < lmap11.hei && lmap11.collisions[var357 + (var359 - 1) * lmap11.wid] & 512 != 0;
                        } else {
                            var39 = true;
                        }
                    } else {
                        var39 = false;
                    }
                } else {
                    var39 = false;
                }
                var412 = !var39;
            } else {
                var412 = false;
            }
            if (var412) {
                lmap12 = this.lmap;
                var416 = cx + 1;
                if (cx + 1 >= 0 && cx + 1 < lmap12.wid && cy >= 0 && cy < lmap12.hei) {
                    if (lmap12.collisions[var416 + cy * lmap12.wid] & 8 != 0) {
                        if (var416 < 0 || var416 >= lmap12.wid || cy + 1 < 0 || cy + 1 >= lmap12.hei || lmap12.collisions[var416 + (cy + 1) * lmap12.wid] & 1 != 0) {
                            var470 = var416 >= 0 && var416 < lmap12.wid && cy - 1 >= 0 && cy - 1 < lmap12.hei && lmap12.collisions[var416 + (cy - 1) * lmap12.wid] & 512 != 0;
                        } else {
                            var470 = true;
                        }
                    } else {
                        var470 = false;
                    }
                } else {
                    var470 = false;
                }
            } else {
                var470 = false;
            }
            if (var470) {
                lmap13 = this.lmap;
                var473 = cx - 1;
                if (cx - 1 >= 0 && cx - 1 < lmap13.wid && cy >= 0 && cy < lmap13.hei) {
                    if (lmap13.collisions[var473 + cy * lmap13.wid] & 8 != 0) {
                        if (var473 < 0 || var473 >= lmap13.wid || cy + 1 < 0 || cy + 1 >= lmap13.hei || lmap13.collisions[var473 + (cy + 1) * lmap13.wid] & 1 != 0) {
                            var42 = var473 >= 0 && var473 < lmap13.wid && cy - 1 >= 0 && cy - 1 < lmap13.hei && lmap13.collisions[var473 + (cy - 1) * lmap13.wid] & 512 != 0;
                        } else {
                            var42 = true;
                        }
                    } else {
                        var42 = false;
                    }
                } else {
                    var42 = false;
                }
            } else {
                var42 = false;
            }
            if (var42) {
                super.addTile(this.groupGameplayProps, "woodenCornerRight", cx, cy, null, null, null, null, null, null, null, null, null, null);
            }
        }
        var t: String = "woodenPlatform";
        var lmap14: LevelMap = this.lmap;
        if (cx - 1 < 0 || cx - 1 >= lmap14.wid || cy < 0 || cy >= lmap14.hei || lmap14.collisions[cx - 1 + cy * lmap14.wid] & 225 == 1) {
            var lmap15: LevelMap = this.lmap;
            var580 = !(cx + 1 < 0 || cx + 1 >= lmap15.wid || cy < 0 || cy >= lmap15.hei || lmap15.collisions[cx + 1 + cy * lmap15.wid] & 225 == 1);
        } else {
            var580 = true;
        }
        if (var580) {
            var lmap16: LevelMap = this.lmap;
            if (cx >= 0 && cx < lmap16.wid && cy >= 0 && cy < lmap16.hei) {
                var591 = lmap16.decoGrid[cx + cy * lmap16.wid];
            } else {
                var591 = 0;
            }
            var598 = var591 & 24 != 8;
        } else {
            var598 = false;
        }
        if (var598) {
            t = t + "Anchor";
        }
        if (isLadder) {
            t = "ladderPlatform";
        } else {
            var lmap17: LevelMap = this.lmap;
            if (!(cx - 1 < 0 || cx - 1 >= lmap17.wid || cy < 0 || cy >= lmap17.hei || lmap17.collisions[cx - 1 + cy * lmap17.wid] & 225 == 1)) {
                t = t + "_left";
            } else {
                lmap4 = this.lmap;
                if (!(cx + 1 < 0 || cx + 1 >= lmap4.wid || cy < 0 || cy >= lmap4.hei || lmap4.collisions[cx + 1 + cy * lmap4.wid] & 225 == 1)) {
                    t = t + "_right";
                }
            }
        }
        this.addCompositeTile(t, cx * 24, cy * 24, this.groupGameplayProps, this.groupMainAlpha, null, 0.0, 0.5, null, null, null, null);
    }

    public override function renderLadders(): Void {
        var lmapWid: Int;
        var lmap3: LevelMap;
        var df: Int;
        var px: Float;
        var py: Int;
        var lmap2: LevelMap;
        var var61: Int;
        var var18: Bool;
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                lmap3 = this.lmap;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                    df = lmap3.decoGrid[cx + cy * lmap3.wid];
                } else {
                    df = 0;
                }
                px = (cx + 0.5) * 24.0;
                py = cy * 24;
                if (df & 16384 != 0) {
                    lmap2 = this.lmap;
                    if (cx >= 0 && cx < lmap2.wid && cy + 1 >= 0 && cy + 1 < lmap2.hei) {
                        var61 = lmap2.decoGrid[cx + (cy + 1) * lmap2.wid];
                    } else {
                        var61 = 0;
                    }
                    var18 = var61 & 16384 == 0;
                } else {
                    var18 = false;
                }
                if (var18) {
                    this.addCompositeTile("chainDown", px, py, this.groupGameplayProps, this.groupMainAlpha, null, 0.5, 0.0, null, null, null, null);
                } else {
                    if (df & 16384 != 0 && df & 128 == 0) {
                        this.addCompositeTile("chain", px, py, this.groupGameplayProps, this.groupMainAlpha, null, 0.5, 0.0, null, null, null, null);
                    } else {
                        if (df & 32768 != 0) {
                            if (df & 24 == 8) {
                                this.addCompositeTile("chainUp", px, py + 24, this.groupGameplayProps, this.groupMainAlpha, null, 0.5, cast 1, null, null, null, null);
                            } else {
                                this.addCompositeTile("chainAnchor", px, py + 24, this.groupGameplayProps, this.groupMainAlpha, null, 0.5, cast 1, null, null, null, null);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function renderWallTransitions(): Void {
        var lmapWid: Int;
        var lmap4: LevelMap;
        var var91: Int;
        var lmap2: LevelMap;
        var var106: Int;
        var lmap3: LevelMap;
        var var122: Int;
        var var24: Bool;
        var var132: Int;
        var lmapWid2: Int;
        var sample: Int;
        var t: h2d.Tile;
        var a: Float;
        var var41: Float;
        var var46: Float;
        var var52: Float;
        var var54: Float;
        var var60: Float;
        var groupBackWallProps2: StaticGeometryGroup;
        var objectFromTile: h2d.TileGroup;
        var var74: Int = this.lmap.wid * this.lmap.hei;
        var var6: Array<Dynamic> = [];
        if (var74 > 0) {
            var6[var74 - 1] = cast(null, Bool);
        }
        var hg: Array<Dynamic> = var6;
        var lmapHei: Int = this.lmap.hei;
        for (y in 0...lmapHei) {
            lmapWid = this.lmap.wid;
            for (x in 0...lmapWid) {
                lmap4 = this.lmap;
                if (x >= 0 && x < lmap4.wid && y >= 0 && y < lmap4.hei) {
                    var91 = lmap4.decoGrid[x + y * lmap4.wid];
                } else {
                    var91 = 0;
                }
                if (var91 & 8 == 0) {
                    lmap2 = this.lmap;
                    if (x >= 0 && x < lmap2.wid && y >= 0 && y < lmap2.hei) {
                        var106 = lmap2.decoGrid[x + y * lmap2.wid];
                    } else {
                        var106 = 0;
                    }
                    if (var106 & 64 != 0) {
                        lmap3 = this.lmap;
                        if (x >= 0 && x < lmap3.wid && y >= 0 && y < lmap3.hei) {
                            var122 = lmap3.decoGrid[x + y * lmap3.wid];
                        } else {
                            var122 = 0;
                        }
                        var24 = var122 & 128 != 0;
                    } else {
                        var24 = true;
                    }
                } else {
                    var24 = false;
                }
                var132 = x + y * this.lmap.wid;
                hg[var132] = var24;
            }
        }
        var isHole: ((Int, Int, Array<Dynamic>) -> Bool) = function(cx: Int, cy: Int, holeGrid: Array<Dynamic>): Bool {
        if (cx < 0 || cx >= this.lmap.wid || cy < 0 || cy >= this.lmap.hei) {
            return false;
        }
        return holeGrid[cx + cy * this.lmap.wid];
    };
        var lmapHei2: Int = this.lmap.hei;
        for (cy in 0...lmapHei2) {
            lmapWid2 = this.lmap.wid;
            for (cx in 0...lmapWid2) {
                sample = 0;
                sample = sample | (isHole(cx - 1, cy - 1, hg) ? 1 : 0);
                sample = sample | (isHole(cx, cy - 1, hg) ? 1 : 0) << 1;
                sample = sample | (isHole(cx - 1, cy, hg) ? 1 : 0) << 2;
                sample = sample | (isHole(cx, cy, hg) ? 1 : 0) << 3;
                t = null;
                a = 0.0;
                switch (sample) {
                    case 1:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        var41 = Math.PI;
                        var41 = -Math.PI;
                        var41 *= 0.5;
                        a = var41;
                    case 2:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = 0.0;
                    case 3:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        var46 = Math.PI;
                        var46 = -Math.PI;
                        var46 *= 0.5;
                        a = var46;
                    case 4:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI;
                    case 5:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = Math.PI;
                    case 7:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        var52 = Math.PI;
                        var52 = -Math.PI;
                        var52 *= 0.5;
                        a = var52;
                    case 8:
                        t = this.level.slib.getTileRandom("rockStampCorner", 0.5, 0.5, this.rng.random, null);
                        var54 = Math.PI;
                        var54 = Math.PI * 0.5;
                        a = var54;
                    case 10:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        a = 0.0;
                    case 11:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = 0.0;
                    case 12:
                        t = this.level.slib.getTileRandom("rockStampSide", 0.5, 0.5, this.rng.random, null);
                        var60 = Math.PI;
                        var60 = Math.PI * 0.5;
                        a = var60;
                    case 13:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = Math.PI;
                    case 14:
                        t = this.level.slib.getTileRandom("rockStampEdge", 0.6, 0.3, this.rng.random, null);
                        a = Math.PI * 0.5;
                    default:
                        continue;
                }
                groupBackWallProps2 = this.groupBackWallProps;
                if (t == null) {
                    tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
                } else {
                    objectFromTile = groupBackWallProps2.getObjectFromTile(t);
                    if (objectFromTile != null) {
                        objectFromTile.content.addTransform(cx * 24, cy * 24, 1.0, 1.0, a, objectFromTile.curColor, t);
                    }
                }
            }
        }
    }

    public override function renderParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
        var var30: h2d.BlendMode = cast null;
        var infName: String;
        var index: Int;
        if (this.lmap != null) {
            if (this.lmap.rooms[0] != null) {
                if (this.lmap.rooms[0].isInZBranch() && cast(inf.props.disableInZDoor, Bool)) {
                    return;
                }
            }
        }
        if (inf.name != "CL_Cloud0_FX" && inf.name != "CL_Cloud0_FX_" && inf.name != "CL_Cloud1_FX" && inf.name != "CL_Cloud1_FX_" && inf.name != "CL_Cloud2_FX" && inf.name != "CL_Cloud2_FX_" && inf.name != "CL_Cloud3_FX" && inf.name != "CL_Cloud3_FX_") {
            super.renderParallax(inf, parallaxName);
        } else {
            var p: Parallax = super.createParallax(Const.DP_BACKGROUND, inf.scrollX, inf.scrollY);
            var levelSlib: SpriteLib = this.level.slib;
            if (levelSlib.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            var hSpriteBatch: HSpriteBatch = new HSpriteBatch(levelSlib.pages[0], p);
            var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
            var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
            hSpriteBatch.posChanged = true;
            hSpriteBatch.x = (lmapBounds.xMax - lmapBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
            hSpriteBatch.posChanged = true;
            hSpriteBatch.y = (lmapBounds2.yMax - lmapBounds2.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int);
            hSpriteBatch.hasRotationScale = true;
            var infBlendMode: Int = inf.blendMode;
            switch (infBlendMode) {
                case 0:
                    var30 = h2d.BlendMode.None;
                case 1:
                    var30 = h2d.BlendMode.Alpha;
                case 2:
                    var30 = h2d.BlendMode.Add;
                case 3:
                    var30 = h2d.BlendMode.AlphaAdd;
                case 4:
                    var30 = h2d.BlendMode.SoftAdd;
                case 5:
                    var30 = h2d.BlendMode.Multiply;
                case 6:
                    var30 = h2d.BlendMode.Erase;
                case 7:
                    var30 = h2d.BlendMode.Screen;
                case 8:
                    var30 = h2d.BlendMode.Sub;
                case 9:
                    var30 = h2d.BlendMode.Max;
                case 10:
                    var30 = h2d.BlendMode.Min;
            }
            hSpriteBatch.blendMode = var30;
            if (inf.name != "CL_Cloud0_FX" && inf.name != "CL_Cloud0_FX_") {
                infName = inf.name;
                switch (infName) {
                    case "CL_Cloud1_FX", "CL_Cloud1_FX_":
                        index = 2;
                    case "CL_Cloud2_FX", "CL_Cloud2_FX_":
                        index = 1;
                    case "CL_Cloud3_FX", "CL_Cloud3_FX_":
                        index = 0;
                    default:
                        throw "Shouldn't be happening";
                }
                this.lightningFxInf[index] = { spriteBatch: hSpriteBatch, inf: inf };
            } else {
                this.frontLightningFxInf = { spriteBatch: hSpriteBatch, inf: inf };
            }
        }
    }

    public override function onAddParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, p: Parallax, pg: ParallaxGroup): Void {
        var data: { @:optional var maxAlpha: Null<Float>; @:optional var parallax: Parallax; @:optional var parallaxGroup: ParallaxGroup; };
        var index: Int;
        if (inf.name != "CL_Cloud1_Lighted" && inf.name != "CL_Cloud1_Lighted_" && inf.name != "CL_LighthouseSea1_LightedB" && inf.name != "CL_LighthouseSea1_LightedB_" && inf.name != "CL_Cloud2_Lighted" && inf.name != "CL_Cloud2_Lighted_" && inf.name != "CL_Cloud3_Lighted" && inf.name != "CL_Cloud3_Lighted_") {
            if (inf.name == "CL_Cloud0_Lighted" || inf.name == "CL_Cloud0_Lighted_" || inf.name == "CL_BoatsSea0_Lighted" || inf.name == "CL_BoatsSea0_Lighted_" || inf.name == "CL_BoatsSea1_Lighted" || inf.name == "CL_BoatsSea1_Lighted_" || inf.name == "CL_LighthouseSea1_LightedF" || inf.name == "CL_LighthouseSea1_LightedF_" || inf.name == "CL_LightningGradient" || inf.name == "CL_LightningGradient_") {
                if (this.lightningParallaxes[3] == null) {
                    this.lightningParallaxes[3] = { parallaxes: ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>), curAlpha: 0.0, isBackgroundLayer: false };
                }
                data = { parallax: p, parallaxGroup: pg, maxAlpha: inf.props.alpha };
                if (inf.name != "CL_LightningGradient" && inf.name != "CL_LightningGradient_") {
                    this.lightningParallaxes[3].parallaxes.push(data);
                }
                this.frontLightningParallaxes.push(data);
            }
        } else {
            var infName: String = inf.name;
            switch (infName) {
                case "CL_Cloud2_Lighted", "CL_Cloud2_Lighted_":
                    index = 1;
                case "CL_Cloud3_Lighted", "CL_Cloud3_Lighted_":
                    index = 0;
                case "CL_Cloud1_Lighted", "CL_Cloud1_Lighted_", "CL_LighthouseSea1_LightedB", "CL_LighthouseSea1_LightedB_":
                    index = 2;
                default:
                    throw "Shouldn't be happening";
            }
            if (this.lightningParallaxes[index] == null) {
                this.lightningParallaxes[index] = { parallaxes: ([] : Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>), curAlpha: 0.0, isBackgroundLayer: true };
            }
            this.lightningParallaxes[index].parallaxes.push(cast { parallax: p, parallaxGroup: pg, maxAlpha: inf.props.alpha });
        }
    }

    public function lightningFlash(): Void {
        var var16: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var21: Array<Float>;
        var var22: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var111: Array<Float>;
        var var33: (Void -> Float);
        var var35: ((Float) -> Void);
        var var24: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var204: Array<Float>;
        var var52: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var219: Array<Float>;
        var var54: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var234: Array<Float>;
        var var57: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var251: Array<Float>;
        var var60: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var266: Array<Float>;
        var time: Float;
        var var289: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var295: Array<Float>;
        var var305: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var311: Array<Float>;
        var var66: Bool;
        var var389: CdInst;
        var var436: CdInst;
        if (!Main.ME.options.lightFlashes) {
            this.lightningFlashPower = 0.0;
            return;
        }
        var rng2: Rand = this.rng;
        var var87: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var87;
        this.lightningFlashPower = 0.5 + ((Std.int(var87) & 1073741823) : Int) % 10007 / 10007.0 * 0.5;
        var rng3: Rand = this.rng;
        if (Data.truelle == null) {
            var16 = null;
        } else {
            var16 = Data.truelle.byId.get("CliffLightningFlashes");
        }
        if (var16 == null) {
            var21 = null;
        } else {
            var21 = var16.value1;
        }
        var var101: Float = var21[0];
        if (Data.truelle == null) {
            var22 = null;
        } else {
            var22 = Data.truelle.byId.get("CliffLightningFlashes");
        }
        if (var22 == null) {
            var111 = null;
        } else {
            var111 = var22.value1;
        }
        var var115: Float = var111[1];
        var var122: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var122;
        var duration: Float = (var101 + ((Std.int(var122) & 1073741823) : Int) % 10007 / 10007.0 * (var115 - var101)) * this.lightningFlashPower;
        var tw2: Tweenie = this.tw;
        var var32: (Void -> Dynamic) = () -> this.lightningFlashPower;
        if (var32 == null) {
            var33 = null;
        } else {
            var33 = () -> cast(var32(), Float);
        }
        var var34: ((Dynamic) -> Void) = (_setV) -> this.lightningFlashPower = cast(_setV, Float);
        var35 = var34;
        var _tween: Tween = tw2.create_(var33, var35, null, 0.0, TType.TBurnOut, duration * 1000.0);
        var flashPosX: Float = this.level.viewport.x + this.level.viewport.wid * 2;
        var rng4: Rand = this.rng;
        var var146: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var146;
        var flashPosY: Float = this.level.viewport.realY - (5.0 + ((Std.int(var146) & 1073741823) : Int) % 10007 / 10007.0 * 10.0) * 24.0;
        var radius: Int = this.level.viewport.wid * 3;
        var intensity: Float = this.getLightningFlashPower() * 10.0;
        if (intensity > 0.0) {
            FlashLight.create(this.level, flashPosX, flashPosY, (cast Data.biome.byId.get("Cliff") : { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<Dynamic>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; }).ambient, radius, intensity, duration, 0.2);
        }
        if (this.countLightningFlash == 0) {
            this.thunder(0, false);
        }
        this.countLightningFlash++;
        var rng5: Rand = this.rng;
        var var186: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = var186;
        var var194: Float = ((Std.int(var186) & 1073741823) : Int) % 10007 / 10007.0;
        var countLightningFlash2: Int = this.countLightningFlash;
        if (Data.truelle == null) {
            var24 = null;
        } else {
            var24 = Data.truelle.byId.get("CliffLightningFlashes");
        }
        var var203: Float = countLightningFlash2;
        if (var24 == null) {
            var204 = null;
        } else {
            var204 = var24.value0;
        }
        var var211: Float = var203 - var204[0];
        if (Data.truelle == null) {
            var52 = null;
        } else {
            var52 = Data.truelle.byId.get("CliffLightningFlashes");
        }
        if (var52 == null) {
            var219 = null;
        } else {
            var219 = var52.value0;
        }
        var var223: Float = var219[1];
        if (Data.truelle == null) {
            var54 = null;
        } else {
            var54 = Data.truelle.byId.get("CliffLightningFlashes");
        }
        if (var54 == null) {
            var234 = null;
        } else {
            var234 = var54.value0;
        }
        var var55: Float = var211 / (var223 - var234[0]);
        var longPause: Bool = var194 < (var55 < 0.0 ? 0.0 : (var55 > 1.0 ? 1.0 : var55));
        if (longPause) {
            this.countLightningFlash = 0;
        }
        if (longPause) {
            var rng6: Rand = this.rng;
            if (Data.truelle == null) {
                var57 = null;
            } else {
                var57 = Data.truelle.byId.get("CliffLightningDelay");
            }
            if (var57 == null) {
                var251 = null;
            } else {
                var251 = var57.value0;
            }
            var var255: Float = var251[0];
            if (Data.truelle == null) {
                var60 = null;
            } else {
                var60 = Data.truelle.byId.get("CliffLightningDelay");
            }
            if (var60 == null) {
                var266 = null;
            } else {
                var266 = var60.value0;
            }
            var var270: Float = var266[1];
            var var277: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var277;
            time = var255 + ((Std.int(var277) & 1073741823) : Int) % 10007 / 10007.0 * (var270 - var255);
        } else {
            var rng7: Rand = this.rng;
            if (Data.truelle == null) {
                var289 = null;
            } else {
                var289 = Data.truelle.byId.get("CliffLightningDelay");
            }
            if (var289 == null) {
                var295 = null;
            } else {
                var295 = var289.value1;
            }
            var var299: Float = var295[0];
            if (Data.truelle == null) {
                var305 = null;
            } else {
                var305 = Data.truelle.byId.get("CliffLightningDelay");
            }
            if (var305 == null) {
                var311 = null;
            } else {
                var311 = var305.value1;
            }
            var var315: Float = var311[1];
            var var322: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = var322;
            time = var299 + ((Std.int(var322) & 1073741823) : Int) % 10007 / 10007.0 * (var315 - var299);
        }
        var fxInf: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var spriteBatch: HSpriteBatch; } = this.frontLightningFxInf;
        if (fxInf != null) {
            var rng8: Rand = this.rng;
            var var338: Float = (rng8.seed * 16807.0) % 2147483647.0;
            rng8.seed = var338;
            var66 = ((Std.int(var338) & 1073741823) : Int) % 10007 / 10007.0 < cast(fxInf.inf.props.prct, Float);
        } else {
            var66 = false;
        }
        if (var66) {
            this.lightningFx(fxInf.spriteBatch, fxInf.inf);
        }
        if (longPause) {
            var cd2: Cooldown = this.cd;
            var var351: Float = time * this.cd.baseFps;
            var parallaxFlash2: ((Int) -> Void) = this.parallaxFlash;
            var rng9: Rand = this.rng;
            var var355: Int = this.lightningParallaxes.length - 1;
            var var360: Float = (rng9.seed * 16807.0) % 2147483647.0;
            rng9.seed = var360;
            var var76: (Void -> Void) = parallaxFlash2.bind(((Std.int(var360) & 1073741823) : Int) % ((var355 + 1) : Int));
            var var369: Float = Math.ffloor(var351 * 1000.0) / 1000.0;
            var var78: CdInst = cd2._getCdObject(432013312);
            if (var78 == null || var369 >= var78.frames || !false) {
                if (var369 <= 0.0) {
                    if (var78 != null) {
                        cd2.cdList.remove(var78);
                        var78.frames = 0.0;
                        var78.cb = null;
                        cd2.fastCheck.remove(var78.k);
                    }
                } else {
                    cd2.fastCheck.set(432013312, true);
                    if (var78 != null) {
                        var78.frames = var369;
                    } else {
                        cd2.cdList.push(new CdInst(432013312, var369));
                    }
                }
                if (var76 != null) {
                    if (var369 <= 0.0) {
                        var76();
                    } else {
                        var389 = cd2._getCdObject(432013312);
                        if (var389 == null) {
                            throw 'cannot bind onComplete(${432013312}): cooldown ${432013312} isn\'t running';
                        }
                        var389.cb = var76;
                    }
                }
            }
        } else {
            var cd3: Cooldown = this.cd;
            var var406: Float = time * this.cd.baseFps;
            var lightningFlash2: (Void -> Void) = this.lightningFlash;
            var var412: Float = Math.ffloor(var406 * 1000.0) / 1000.0;
            var var415: CdInst = cd3._getCdObject(436207616);
            if (var415 == null || var412 >= var415.frames || !false) {
                if (var412 <= 0.0) {
                    if (var415 != null) {
                        cd3.cdList.remove(var415);
                        var415.frames = 0.0;
                        var415.cb = null;
                        cd3.fastCheck.remove(var415.k);
                    }
                } else {
                    cd3.fastCheck.set(436207616, true);
                    if (var415 != null) {
                        var415.frames = var412;
                    } else {
                        cd3.cdList.push(new CdInst(436207616, var412));
                    }
                }
                if (lightningFlash2 != null) {
                    if (var412 <= 0.0) {
                        lightningFlash2();
                    } else {
                        var436 = cd3._getCdObject(436207616);
                        if (var436 == null) {
                            throw 'cannot bind onComplete(${436207616}): cooldown ${436207616} isn\'t running';
                        }
                        var436.cb = lightningFlash2;
                    }
                }
            }
        }
    }

    public function thunder(index: Int, lowPitch: Bool): Void {
        var var67: Float;
        var arrayPick2: hxd.res.Sound;
        var playEvent2: Event;
        var var34: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var38: Array<Float>;
        var var81: CdInst;
        var cd2: Cooldown = this.cd;
        var var42: Int = 427819008 | (index & 4194303);
        var var47: Float = (index + 1) * 0.33 * this.cd.baseFps;
        var var11: (Void -> Void) = () -> {
        var var21: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var25: Array<Float>;
        var ratio: Float = this.getCurrentNearBorderRatio();
        var volume: Float = ratio * (1.0 - index * 0.1);
        if (volume > 0.0) {
            var sound: hxd.res.Sound = this.rng.arrayPick((cast this.thunderSoundsDeck : Array<Dynamic>));
            var event: Event = this.level.lAudio.playEvent(sound, volume, null, null);
            if (Data.truelle == null) {
                var21 = null;
            } else {
                var21 = Data.truelle.byId.get("CliffParallaxThunderLowPass");
            }
            if (var21 == null) {
                var25 = null;
            } else {
                var25 = var21.value0;
            }
            var lowPassGain: Float = var25[index];
            event.lowPass = lowPassGain;
        }
        return;
    };
        var var51: Float = Math.ffloor(var47 * 1000.0) / 1000.0;
        var var52: Float = var51;
        var var14: CdInst = cd2._getCdObject(var42);
        if (var14 == null || var51 >= var14.frames || !false) {
            if (var51 <= 0.0) {
                if (var14 != null) {
                    cd2.cdList.remove(var14);
                    var14.frames = 0.0;
                    var14.cb = null;
                    cd2.fastCheck.remove(var14.k);
                }
            } else {
                cd2.fastCheck.set(var42, true);
                if (var14 != null) {
                    var14.frames = var51;
                } else {
                    cd2.cdList.push(new CdInst(var42, var51));
                }
            }
            if (var11 != null) {
                if (var52 <= 0.0) {
                    var67 = this.getCurrentNearBorderRatio() * (1.0 - index * 0.1);
                    if (var67 > 0.0) {
                        arrayPick2 = this.rng.arrayPick((cast this.thunderSoundsDeck : Array<Dynamic>));
                        playEvent2 = this.level.lAudio.playEvent(arrayPick2, var67, null, null);
                        if (Data.truelle == null) {
                            var34 = null;
                        } else {
                            var34 = Data.truelle.byId.get("CliffParallaxThunderLowPass");
                        }
                        if (var34 == null) {
                            var38 = null;
                        } else {
                            var38 = var34.value0;
                        }
                        playEvent2.lowPass = var38[index];
                    }
                } else {
                    var81 = cd2._getCdObject(var42);
                    if (var81 == null) {
                        throw 'cannot bind onComplete($var42): cooldown $var42 isn\'t running';
                    }
                    var81.cb = var11;
                }
            }
        }
    }

    public function parallaxFlash(index: Int): Void {
        var var27: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var32: Array<Float>;
        var var33: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var144: Array<Float>;
        var var41: (Void -> Float);
        var var43: ((Float) -> Void);
        var var195: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var202: Array<Float>;
        var var213: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var219: Array<Float>;
        var var35: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var234: Array<Float>;
        var var54: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var258: Array<Float>;
        var var56: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var273: Array<Float>;
        var time: Float;
        var var296: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var302: Array<Float>;
        var var312: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var318: Array<Float>;
        var var62: Bool;
        var nextIndex: Int;
        var var402: CdInst;
        for (parallax_ in this.lightningParallaxes) {
            parallax_.curAlpha = 0.0;
        }
        if (this.lmap != null) {
            if (this.lmap.rooms[0] != null && this.lmap.rooms[0].isInZBranch()) {
                if (this.level.map.rooms[1].flags.value & 8 == 0) {
                    return;
                }
            }
        }
        if (!Main.ME.options.lightFlashes) {
            return;
        }
        if (!this.lightningParallaxes[index].isBackgroundLayer) {
            this.lightningFlash();
            return;
        }
        var rng2: Rand = this.rng;
        var var112: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var112;
        this.lightningParallaxes[index].curAlpha = 0.4 + ((Std.int(var112) & 1073741823) : Int) % 10007 / 10007.0 * 0.6;
        var tw2: Tweenie = this.tw;
        var rng3: Rand = this.rng;
        if (Data.truelle == null) {
            var27 = null;
        } else {
            var27 = Data.truelle.byId.get("CliffParallaxLightningFlashes");
        }
        if (var27 == null) {
            var32 = null;
        } else {
            var32 = var27.value1;
        }
        var var134: Float = var32[0];
        if (Data.truelle == null) {
            var33 = null;
        } else {
            var33 = Data.truelle.byId.get("CliffParallaxLightningFlashes");
        }
        if (var33 == null) {
            var144 = null;
        } else {
            var144 = var33.value1;
        }
        var var148: Float = var144[1];
        var var154: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var154;
        var var39: (Void -> Dynamic) = () -> this.lightningParallaxes[index].curAlpha;
        if (var39 == null) {
            var41 = null;
        } else {
            var41 = () -> cast(var39(), Float);
        }
        var var42: ((Dynamic) -> Void) = (this_) -> this.lightningParallaxes[index].curAlpha = cast(this_, Float);
        var43 = var42;
        var _tween: Tween = tw2.create_(var41, var43, null, 0.0, TType.TBurnOut, (var134 + ((Std.int(var154) & 1073741823) : Int) % 10007 / 10007.0 * (var148 - var134)) * 1000.0);
        this.countParallaxFlash[index]++;
        var rng5: Rand = this.rng;
        var var178: Float = (rng5.seed * 16807.0) % 2147483647.0;
        rng5.seed = var178;
        var var186: Float = ((Std.int(var178) & 1073741823) : Int) % 10007 / 10007.0;
        var var189: Int = this.countParallaxFlash[index];
        if (Data.truelle == null) {
            var195 = null;
        } else {
            var195 = Data.truelle.byId.get("CliffParallaxLightningFlashes");
        }
        var var201: Float = var189;
        if (var195 == null) {
            var202 = null;
        } else {
            var202 = var195.value0;
        }
        var var210: Float = var201 - var202[0];
        if (Data.truelle == null) {
            var213 = null;
        } else {
            var213 = Data.truelle.byId.get("CliffParallaxLightningFlashes");
        }
        if (var213 == null) {
            var219 = null;
        } else {
            var219 = var213.value0;
        }
        var var223: Float = var219[1];
        if (Data.truelle == null) {
            var35 = null;
        } else {
            var35 = Data.truelle.byId.get("CliffParallaxLightningFlashes");
        }
        if (var35 == null) {
            var234 = null;
        } else {
            var234 = var35.value0;
        }
        var var243: Float = var210 / (var223 - var234[0]);
        var longPause: Bool = var186 < (var243 < 0.0 ? 0.0 : (var243 > 1.0 ? 1.0 : var243));
        if (longPause) {
            this.countParallaxFlash[index] = 0;
        }
        if (longPause) {
            var rng4: Rand = this.rng;
            if (Data.truelle == null) {
                var54 = null;
            } else {
                var54 = Data.truelle.byId.get("CliffParallaxLightningDelay");
            }
            if (var54 == null) {
                var258 = null;
            } else {
                var258 = var54.value0;
            }
            var var262: Float = var258[0];
            if (Data.truelle == null) {
                var56 = null;
            } else {
                var56 = Data.truelle.byId.get("CliffParallaxLightningDelay");
            }
            if (var56 == null) {
                var273 = null;
            } else {
                var273 = var56.value0;
            }
            var var277: Float = var273[1];
            var var284: Float = (rng4.seed * 16807.0) % 2147483647.0;
            rng4.seed = var284;
            time = var262 + ((Std.int(var284) & 1073741823) : Int) % 10007 / 10007.0 * (var277 - var262);
        } else {
            var rng6: Rand = this.rng;
            if (Data.truelle == null) {
                var296 = null;
            } else {
                var296 = Data.truelle.byId.get("CliffParallaxLightningDelay");
            }
            if (var296 == null) {
                var302 = null;
            } else {
                var302 = var296.value1;
            }
            var var306: Float = var302[0];
            if (Data.truelle == null) {
                var312 = null;
            } else {
                var312 = Data.truelle.byId.get("CliffParallaxLightningDelay");
            }
            if (var312 == null) {
                var318 = null;
            } else {
                var318 = var312.value1;
            }
            var var322: Float = var318[1];
            var var329: Float = (rng6.seed * 16807.0) % 2147483647.0;
            rng6.seed = var329;
            time = var306 + ((Std.int(var329) & 1073741823) : Int) % 10007 / 10007.0 * (var322 - var306);
        }
        var fxInf: { var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }; var spriteBatch: HSpriteBatch; } = this.lightningFxInf[index];
        var lowPitch: Bool = true;
        if (fxInf != null) {
            var rng7: Rand = this.rng;
            var var349: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = var349;
            var62 = ((Std.int(var349) & 1073741823) : Int) % 10007 / 10007.0 < cast(fxInf.inf.props.prct, Float);
        } else {
            var62 = false;
        }
        if (var62) {
            this.lightningFx(fxInf.spriteBatch, fxInf.inf);
            lowPitch = false;
        }
        this.thunder(index, lowPitch);
        if (longPause) {
            var rng8: Rand = this.rng;
            var var366: Int = this.lightningParallaxes.length - 1;
            var var371: Float = (rng8.seed * 16807.0) % 2147483647.0;
            rng8.seed = var371;
            nextIndex = ((Std.int(var371) & 1073741823) : Int) % ((var366 + 1) : Int);
        } else {
            nextIndex = index;
        }
        var cd2: Cooldown = this.cd;
        var var377: Float = time * this.cd.baseFps;
        var var71: (Void -> Void) = this.parallaxFlash.bind(nextIndex);
        var var382: Float = Math.ffloor(var377 * 1000.0) / 1000.0;
        var var73: CdInst = cd2._getCdObject(432013312);
        if (var73 == null || var382 >= var73.frames || !false) {
            if (var382 <= 0.0) {
                if (var73 != null) {
                    cd2.cdList.remove(var73);
                    var73.frames = 0.0;
                    var73.cb = null;
                    cd2.fastCheck.remove(var73.k);
                }
            } else {
                cd2.fastCheck.set(432013312, true);
                if (var73 != null) {
                    var73.frames = var382;
                } else {
                    cd2.cdList.push(new CdInst(432013312, var382));
                }
            }
            if (var71 != null) {
                if (var382 <= 0.0) {
                    var71();
                } else {
                    var402 = cd2._getCdObject(432013312);
                    if (var402 == null) {
                        throw 'cannot bind onComplete(${432013312}): cooldown ${432013312} isn\'t running';
                    }
                    var402.cb = var71;
                }
            }
        }
    }

    public function lightningFx(spriteBatch: HSpriteBatch, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Void {
        var rng2: Rand = this.rng;
        var var50: Int = Std.int(cast 3) - 1;
        var var54: Float = (rng2.seed * 16807.0) % 2147483647.0;
        rng2.seed = var54;
        var i: Int = ((Std.int(var54) & 1073741823) : Int) % ((var50 + 1) : Int);
        var levelSlib: SpriteLib = this.level.slib;
        var var59: String = "fxCliffLightning_" + i;
        if (spriteBatch.tile.isDisposed() && levelSlib.pages.length == 1) {
            spriteBatch.tile.setTexture(levelSlib.pages[0].innerTex);
        }
        var fx: HSpriteBE = new HSpriteBE(spriteBatch, levelSlib, var59, 0);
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
        fx._animManager.play(var59, 1, null);
        var fxPivot2: SpritePivot = fx.pivot;
        fxPivot2.centerFactorX = inf.pivotX;
        fxPivot2.centerFactorY = inf.pivotY;
        fxPivot2.usingFactor = true;
        fxPivot2.isUndefined = false;
        fx.updateTile();
        var rng3: Rand = this.rng;
        var var88: Float = this.level.viewport.wid - 10;
        var var91: Float = (rng3.seed * 16807.0) % 2147483647.0;
        rng3.seed = var91;
        var pos: Float = 10.0 + ((Std.int(var91) & 1073741823) : Int) % 10007 / 10007.0 * (var88 - 10.0);
        fx.x = pos;
        fx.y = 0.0;
        fx.scaleX = cast(inf.scaling.scaleX, Float) * (Std.random(2) * 2 - 1);
        var scalingScaleY: Null<Float> = inf.scaling.scaleY;
        fx.scaleY = cast(scalingScaleY, Float);
        var rng4: Rand = this.rng;
        var propsMidDensity: Float = cast(inf.props.midDensity, Float);
        var propsTopDensity: Float = cast(inf.props.topDensity, Float);
        var var122: Float = (rng4.seed * 16807.0) % 2147483647.0;
        rng4.seed = var122;
        var speed: Float = propsMidDensity + ((Std.int(var122) & 1073741823) : Int) % 10007 / 10007.0 * (propsTopDensity - propsMidDensity);
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        var var140: AnimManager = fx._animManager;
        if (!var140.destroyed && var140.stack.length > 0) {
            var140.stack[var140.stack.length - 1].speed = speed;
        }
        fx.a = cast(inf.props.alpha, Float);
    }

    public override function getViewportBlendRatio(): Float {
        return this.getCurrentNearBorderRatio();
    }

    public override function getBlendRatioAt(px: Float, py: Float): Float {
        return this.getNearBorderRatioAtPos(px, py);
    }

    public function getCurrentNearBorderRatio(clamped: Bool = true): Float {
        var ret: Float = 0.0;
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -120), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -96), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -72), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -48), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + (cast -24), clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y, clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + 24.0, clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + 48.0, clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + 72.0, clamped);
        ret += this.getNearBorderRatioAtPos(this.level.viewport.x, this.level.viewport.y + 96.0, clamped);
        ret *= 0.1;
        return ret;
    }

    public function getNearBorderRatioAtPos(px: Float, py: Float, clamped: Bool = true): Float {
        var camY: Int;
        var camRy: Float;
        var var59: Float;
        var cliffX: Float;
        var var73: Float;
        var camFogBufferZone: Float;
        var var94: Float;
        if (this.level.map.id == "Cliff") {
            if (this.lmap != null) {
                if (this.lmap.rooms[0] != null) {
                    if (this.lmap.rooms[0].isInZBranch()) {
                        if (this.level.map.rooms[1].flags.value & 8 != 0) {
                            camY = Std.int(py * 0.041666666666666664);
                            camRy = py % 24.0 * 0.041666666666666664 * 2.0;
                            if (camRy > 0.0) {
                                var59 = this.cliffXperY[camY - 1];
                                cliffX = var59 + (this.cliffXperY[camY] - var59) * (camRy - 1.0);
                            } else {
                                var73 = this.cliffXperY[camY + 1];
                                cliffX = var73 + (this.cliffXperY[camY] - var73) * (camRy + 1.0);
                            }
                            cliffX *= 24.0;
                            camFogBufferZone = cast(this.lmap.biome.camEffects.ambianceChangeBufferSize, Float) * 24.0;
                            var94 = (px - cliffX + camFogBufferZone) / camFogBufferZone;
                            if (clamped) {
                                if (var94 < 0.0) {
                                    return 0.0;
                                }
                                return (var94 > 1.0 ? 1.0 : var94);
                            }
                            return var94;
                        }
                    } else {
                        camY = Std.int(py * 0.041666666666666664);
                        camRy = py % 24.0 * 0.041666666666666664 * 2.0;
                        if (camRy > 0.0) {
                            var59 = this.cliffXperY[camY - 1];
                            cliffX = var59 + (this.cliffXperY[camY] - var59) * (camRy - 1.0);
                        } else {
                            var73 = this.cliffXperY[camY + 1];
                            cliffX = var73 + (this.cliffXperY[camY] - var73) * (camRy + 1.0);
                        }
                        cliffX *= 24.0;
                        camFogBufferZone = cast(this.lmap.biome.camEffects.ambianceChangeBufferSize, Float) * 24.0;
                        var94 = (px - cliffX + camFogBufferZone) / camFogBufferZone;
                        if (clamped) {
                            if (var94 < 0.0) {
                                return 0.0;
                            }
                            return (var94 > 1.0 ? 1.0 : var94);
                        }
                        return var94;
                    }
                } else {
                    camY = Std.int(py * 0.041666666666666664);
                    camRy = py % 24.0 * 0.041666666666666664 * 2.0;
                    if (camRy > 0.0) {
                        var59 = this.cliffXperY[camY - 1];
                        cliffX = var59 + (this.cliffXperY[camY] - var59) * (camRy - 1.0);
                    } else {
                        var73 = this.cliffXperY[camY + 1];
                        cliffX = var73 + (this.cliffXperY[camY] - var73) * (camRy + 1.0);
                    }
                    cliffX *= 24.0;
                    camFogBufferZone = cast(this.lmap.biome.camEffects.ambianceChangeBufferSize, Float) * 24.0;
                    var94 = (px - cliffX + camFogBufferZone) / camFogBufferZone;
                    if (clamped) {
                        if (var94 < 0.0) {
                            return 0.0;
                        }
                        return (var94 > 1.0 ? 1.0 : var94);
                    }
                    return var94;
                }
            } else {
                camY = Std.int(py * 0.041666666666666664);
                camRy = py % 24.0 * 0.041666666666666664 * 2.0;
                if (camRy > 0.0) {
                    var59 = this.cliffXperY[camY - 1];
                    cliffX = var59 + (this.cliffXperY[camY] - var59) * (camRy - 1.0);
                } else {
                    var73 = this.cliffXperY[camY + 1];
                    cliffX = var73 + (this.cliffXperY[camY] - var73) * (camRy + 1.0);
                }
                cliffX *= 24.0;
                camFogBufferZone = cast(this.lmap.biome.camEffects.ambianceChangeBufferSize, Float) * 24.0;
                var94 = (px - cliffX + camFogBufferZone) / camFogBufferZone;
                if (clamped) {
                    if (var94 < 0.0) {
                        return 0.0;
                    }
                    return (var94 > 1.0 ? 1.0 : var94);
                }
                return var94;
            }
        }
        return 0.0;
    }

    public function getLightningFlashPower(): Float {
        var var7: Float = this.lightningFlashPower * (this.getCurrentNearBorderRatio(false) + 0.5);
        if (var7 < 0.0) {
            return 0.0;
        }
        return (var7 > 1.0 ? 1.0 : var7);
    }

    public override function postUpdate(): Void {
        var var6: LevelMap;
        var var51: LevelMap;
        var heroCx: Int;
        var var53: Int;
        var heroYr: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var76: LevelMap;
        var var78: Int;
        var var79: Int;
        var var94: Bool;
        var lmap2: LevelMap;
        var heroCx2: Int;
        var var113: Int;
        var var130: Bool;
        var ratio: Float;
        var minAlpha: Float;
        var lightningParallaxesLength2: Int;
        var var156: Float;
        var var163: Float;
        var var164: Float;
        var cur: { var curAlpha: Float; var isBackgroundLayer: Bool; var parallaxes: Array<{ var maxAlpha: Float; var parallax: Parallax; var parallaxGroup: ParallaxGroup; }>; };
        var curCurAlpha: Float;
        var parallax_ParallaxGroup: ParallaxGroup;
        var var179: Float;
        var parallaxGroupAlpha: Float;
        var var185: Float;
        var parallax_ParallaxGroup2: ParallaxGroup;
        var var187: Float;
        var curCurAlpha2: Float;
        var parallax_Parallax: Parallax;
        var var192: Float;
        var parallaxAlpha: Float;
        var var198: Float;
        var parallax_Parallax2: Parallax;
        var var200: Float;
        super.postUpdate();
        var hero: en.Hero = pr.Game.ME.hero;
        if (hero != null) {
            if (hero._level != null) {
                if (hero._level == null) {
                    var6 = null;
                } else {
                    var6 = hero._level.map;
                }
                if (var6 != null) {
                    if (hero._level == null) {
                        var51 = null;
                    } else {
                        var51 = hero._level.map;
                    }
                    heroCx = hero.cx;
                    var53 = hero.cy + 1;
                    if (heroCx < 0 || heroCx >= var51.wid || var53 < 0 || var53 >= var51.hei || var51.collisions[heroCx + var53 * var51.wid] & 1 != 0) {
                        heroYr = hero.yr;
                        if (hero._level == null) {
                            var12 = null;
                        } else {
                            var12 = hero._level.map;
                        }
                        groundYr = var12.getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr);
                        if (heroYr >= groundYr && hero.dy == 0.0) {
                            var22 = true;
                        } else {
                            if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                                if (hero._level == null) {
                                    var76 = null;
                                } else {
                                    var76 = hero._level.map;
                                }
                                var78 = hero.cx;
                                var79 = hero.cy;
                                if (var78 >= 0 && var78 < var76.wid && var79 >= 0 && var79 < var76.hei) {
                                    var22 = var76.collisions[var78 + var79 * var76.wid] & 512 != 0;
                                } else {
                                    var22 = false;
                                }
                            } else {
                                var22 = false;
                            }
                        }
                    } else {
                        if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                            if (hero._level == null) {
                                var76 = null;
                            } else {
                                var76 = hero._level.map;
                            }
                            var78 = hero.cx;
                            var79 = hero.cy;
                            if (var78 >= 0 && var78 < var76.wid && var79 >= 0 && var79 < var76.hei) {
                                var22 = var76.collisions[var78 + var79 * var76.wid] & 512 != 0;
                            } else {
                                var22 = false;
                            }
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    var22 = false;
                }
            } else {
                var22 = false;
            }
            var94 = !var22;
        } else {
            var94 = false;
        }
        if (var94 && this.lmap.wid - Std.int(this.level.viewport.wid / 24.0) < hero.cx && !hero.cd.fastCheck.exists(264241152)) {
            var stillInTheMap: Bool = false;
            for (i in 1...20) {
                lmap2 = this.lmap;
                heroCx2 = hero.cx;
                var113 = hero.cy + i;
                if (heroCx2 >= 0 && heroCx2 < lmap2.wid && var113 >= 0 && var113 < lmap2.hei) {
                    var130 = lmap2.collisions[heroCx2 + var113 * lmap2.wid] & 1 != 0;
                } else {
                    var130 = true;
                }
                if (var130) {
                    stillInTheMap = true;
                    break;
                }
            }
            if (!stillInTheMap) {
                hero.onFatalFallStart();
            }
        }
        super.updateAmbianceBlends();
        var nearBorderBlend: Float = this.getCurrentNearBorderRatio();
        if (this.lmap.id != "T_Castle") {
            this.insideAmbiantChannel.set_volume(1.0 - nearBorderBlend);
            this.outsideAmbiantChannel.set_volume(nearBorderBlend);
        }
        var lightningFlashPower: Float = this.getLightningFlashPower();
        for (p in this.frontLightningParallaxes) {
            if (p.parallax != null) {
                p.parallax.alpha = lightningFlashPower * p.maxAlpha;
            }
            if (p.parallaxGroup != null) {
                p.parallaxGroup.alpha = lightningFlashPower * p.maxAlpha;
            }
        }
        var lightningParallaxesLength: Int = this.lightningParallaxes.length;
        for (i in 0...lightningParallaxesLength) {
            ratio = 0.15 - 0.05 * i;
            minAlpha = lightningFlashPower * ratio;
            lightningParallaxesLength2 = this.lightningParallaxes.length;
            for (j in 0...lightningParallaxesLength2) {
                var156 = i - j;
                ratio = 0.15 - 0.05 * (var156 < 0.0 ? -var156 : var156);
                var163 = this.lightningParallaxes[j].curAlpha * ratio;
                if (minAlpha < var163) {
                    var164 = var163;
                } else {
                    var164 = minAlpha;
                }
                minAlpha = var164;
            }
            cur = this.lightningParallaxes[i];
            for (parallax_ in cur.parallaxes) {
                if (parallax_.parallaxGroup != null) {
                    if (cur.isBackgroundLayer) {
                        curCurAlpha = cur.curAlpha;
                        parallax_ParallaxGroup = parallax_.parallaxGroup;
                        if (minAlpha < curCurAlpha) {
                            var179 = curCurAlpha;
                        } else {
                            var179 = minAlpha;
                        }
                        parallax_ParallaxGroup.alpha = var179 * parallax_.maxAlpha;
                    } else {
                        parallaxGroupAlpha = parallax_.parallaxGroup.alpha;
                        var185 = minAlpha * parallax_.maxAlpha;
                        parallax_ParallaxGroup2 = parallax_.parallaxGroup;
                        if (var185 < parallaxGroupAlpha) {
                            var187 = parallaxGroupAlpha;
                        } else {
                            var187 = var185;
                        }
                        parallax_ParallaxGroup2.alpha = var187;
                    }
                }
                if (parallax_.parallax != null) {
                    if (cur.isBackgroundLayer) {
                        curCurAlpha2 = cur.curAlpha;
                        parallax_Parallax = parallax_.parallax;
                        if (minAlpha < curCurAlpha2) {
                            var192 = curCurAlpha2;
                        } else {
                            var192 = minAlpha;
                        }
                        parallax_Parallax.alpha = var192 * parallax_.maxAlpha;
                    } else {
                        parallaxAlpha = parallax_.parallax.alpha;
                        var198 = minAlpha * parallax_.maxAlpha;
                        parallax_Parallax2 = parallax_.parallax;
                        if (var198 < parallaxAlpha) {
                            var200 = parallaxAlpha;
                        } else {
                            var200 = var198;
                        }
                        parallax_Parallax2.alpha = var200;
                    }
                }
            }
        }
    }

    public override function updateBiomeFx(): Void {
        var var18: Null<Int>;
        super.updateBiomeFx();
        var ratio: Float = this.getViewportBlendRatio();
        if (ratio > 0.0) {
            var levelFx: Fx = this.level.fx;
            var rainLayerSb2: HSpriteBatch = this.rainLayerSb;
            if (this.lmap.biome.waterLight == null) {
                var18 = Color.brightnessInt(this.level.lDisp.lmap.biome.water, 0.25);
            } else {
                var18 = this.lmap.biome.waterLight;
            }
            levelFx.biomeCliff(rainLayerSb2, cast(var18, Int), null, ratio, this.sbFxBack);
        }
    }

    public function addCompositeTile(spriteName: String, pixelPosX: Float, pixelPosY: Float, groupMain: StaticGeometryGroup, groupAlpha: StaticGeometryGroup, groupAdd: StaticGeometryGroup, pivotX: Float = 0.0, pivotY: Float = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, flipMode: TileFlipMode, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void)): Void {
        var var64: LibGroup;
        var var34: LibGroup;
        var var41: FrameData;
        var var42: LibGroup;
        var var86: FrameData;
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        if (groupMain == null) {
            groupMain = this.groupBackProps;
        }
        if (groupAlpha == null) {
            groupAlpha = this.groupAlpha;
        }
        if (groupAdd == null) {
            groupAdd = this.groupAdd;
        }
        var levelSlib: SpriteLib = this.level.slib;
        var rngRandom: ((Int) -> Int) = this.rng.random;
        if (spriteName == null || 0 < 0 || !levelSlib.groups.exists(spriteName) || (levelSlib.groups.get(spriteName) : LibGroup).frames.length <= 0) {
            throw "Unknown group " + spriteName;
        }
        if (spriteName == null) {
            var64 = levelSlib.currentGroup;
        } else {
            var64 = levelSlib.groups.get(spriteName);
        }
        var idFrame: Int = (rngRandom == null ? Std.random : rngRandom)(var64.frames.length);
        var opaqueTile: h2d.Tile = this.level.slib.getTile(spriteName, idFrame, pivotX, pivotY, flipMode);
        var alphaTile: h2d.Tile = null;
        var levelSlib2: SpriteLib = this.level.slib;
        var var72: String = spriteName + "_alpha";
        if (var72 == null) {
            var34 = levelSlib2.currentGroup;
        } else {
            var34 = levelSlib2.groups.get(var72);
        }
        if (var34 == null) {
            var41 = null;
        } else {
            var41 = var34.frames[idFrame];
        }
        if (var41 != null) {
            alphaTile = this.level.slib.getTile(spriteName + "_alpha", idFrame, pivotX, pivotY, flipMode);
        }
        var addTile: h2d.Tile = null;
        var levelSlib3: SpriteLib = this.level.slib;
        var var83: String = spriteName + "_add";
        if (var83 == null) {
            var42 = levelSlib3.currentGroup;
        } else {
            var42 = levelSlib3.groups.get(var83);
        }
        if (var42 == null) {
            var86 = null;
        } else {
            var86 = var42.frames[idFrame];
        }
        if (var86 != null) {
            addTile = this.level.slib.getTile(spriteName + "_add", idFrame, pivotX, pivotY, flipMode);
        }
        super.addPixelTile(groupMain, opaqueTile, pixelPosX, pixelPosY, setFlags, abortFlags, null, (__anon_32819).bind(__ClosureCtx_18472.Ctx(pixelPosX, pixelPosY, groupAlpha, groupAdd, onBounds, alphaTile, addTile, this), _, _, _, _, _, _, _, _), null, null);
    }

    public function addWater(): Void {
        var w: Water = new Water(null);
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        w.shader.normal__ = t;
        var tileBackStretch: h2d.Tile = this.level.slib.getTile("backWater", 0, (null : libs.heaps.slib.TileFlipMode)).clone();
        var gStretch: h2d.Bitmap = new h2d.Bitmap(tileBackStretch, w);
        gStretch.posChanged = true;
        gStretch.x = 0.0;
        gStretch.posChanged = true;
        gStretch.y = this.horizonY + 24.0 + 2.0;
        gStretch.posChanged = true;
        gStretch.scaleY = (this.frontY - this.horizonY) / tileBackStretch.height;
        var lmapBounds: h2d.col.Bounds = this.lmap.bounds;
        var var66: Int = Math.ceil(lmapBounds.xMax - lmapBounds.xMin);
        gStretch.posChanged = true;
        gStretch.scaleX = var66;
        gStretch.posChanged = true;
        gStretch.x = 0.0;
        gStretch.set_tileWrap(true);
        gStretch.blendMode = h2d.BlendMode.None;
        var tile: h2d.Tile = this.level.slib.getTile("bridgeWaterGradient", 0, (null : libs.heaps.slib.TileFlipMode)).clone();
        var g: h2d.Bitmap = new h2d.Bitmap(tile, w);
        g.posChanged = true;
        g.x = 0.0;
        g.posChanged = true;
        g.y = this.horizonY + 24.0 + 2.0;
        g.posChanged = true;
        g.scaleY = (this.frontY - this.horizonY) / tile.height;
        var lmapBounds2: h2d.col.Bounds = this.lmap.bounds;
        var var100: Int = Math.ceil(lmapBounds2.xMax - lmapBounds2.xMin);
        g.posChanged = true;
        g.scaleX = var100;
        g.posChanged = true;
        g.x = 0.0;
        g.set_tileWrap(true);
        g.blendMode = h2d.BlendMode.None;
        (cast g.addShader(w.shader) : SSReflection);
        this.level.scroller.hasReflectBg = true;
        this.level.scroller.reflectFarY = this.horizonY;
        this.level.scroller.reflectNearY = this.frontY;
        this.level.scroller.reflectedDefaultY = this.mainY;
        this.level.scroller.addChildAt(w, Const.DP_FOREGROUND);
        var levelFx: Fx = this.level.fx;
        var e: Emitter = new Emitter("waterWave", 60);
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
        var lmapBounds3: h2d.col.Bounds = this.lmap.bounds;
        var var37: Null<Float> = lmapBounds3.xMax - lmapBounds3.xMin;
        var var42: Null<Float> = this.frontY - this.horizonY;
        e.x = 0.0;
        e.y = this.horizonY + 24.0;
        if (var37 != null) {
            e.wid = cast(var37, Float);
        }
        if (var42 != null) {
            e.hei = cast(var42, Float);
        }
        if (var42 == null && var37 != null) {
            e.hei = cast(var37, Float);
        }
        e.tickS = 0.25;
        e.onUpdate = () -> {
        var i: Int = 0;
        while (i < 8) {
            i++;
            var var6: Cliff = this;
            var level2: pr.Level = var6.level;
            var levelViewport: Viewport = var6.level.viewport;
            var wid2: Int = levelViewport.wid;
            var var23: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
            var var24: Cliff = this;
            var level3: pr.Level = var24.level;
            var levelViewport2: Viewport = var24.level.viewport;
            var realX2: Float = levelViewport2.realX;
            var wid3: Int = levelViewport2.wid;
            var wid4: Float = levelViewport2.wid;
            var var34: Float = Math.random() * (realX2 + wid4 * 0.5 + 100.0 - var23);
            var x: Float = var23 + var34;
            var y2: Float = e.y;
            var y3: Float = e.y;
            var var38: Emitter = e;
            var hei2: Float = var38.hei;
            var levelFx2: Float = y3 + var38.hei;
            var var42: Float = Math.random() * (levelFx2 - 1.0 - y2);
            var y: Float = y2 + var42;
            var var43: Emitter = e;
            var y4: Float = var43.y;
            var var45: Float = y - var43.y;
            var var46: Emitter = e;
            var hei3: Float = var46.hei;
            var z: Float = var45 / var46.hei;
            var var48: Cliff = this;
            var level4: pr.Level = var48.level;
            var48.level.fx.waterWave(this.sbWaterFx, x, y, z);
        }
        return;
    };
        var levelFx2: Fx = this.level.fx;
        var e1: Emitter = new Emitter("waterHalo", 60);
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
        var lmapBounds4: h2d.col.Bounds = this.lmap.bounds;
        var var47: Null<Float> = lmapBounds4.xMax - lmapBounds4.xMin;
        var var48: Null<Float> = this.frontY - this.horizonY;
        e1.x = 0.0;
        e1.y = this.horizonY + 24.0;
        if (var47 != null) {
            e1.wid = cast(var47, Float);
        }
        if (var48 != null) {
            e1.hei = cast(var48, Float);
        }
        if (var48 == null && var47 != null) {
            e1.hei = cast(var47, Float);
        }
        e1.tickS = 0.25;
        e1.onUpdate = () -> {
        var levelViewport: Viewport = this.level.viewport;
        var var22: Float = levelViewport.realX - levelViewport.wid * 0.5 - 100.0;
        var levelViewport2: Viewport = this.level.viewport;
        var var31: Float = levelViewport2.realX + levelViewport2.wid * 0.5 + 100.0;
        var x: Float = var22 + Math.random() * (var31 - var22);
        var y2: Float = e1.y;
        var var38: Float = e1.y + e1.hei;
        var y: Float = y2 + Math.random() * (var38 - 1.0 - y2);
        var z: Float = (y - e1.y) / e1.hei;
        this.level.fx.waterHalo(this.sbWaterFx, x, y, z, null);
        return;
    };
    }

    public function renderFrontRocks(): Void {
        var lmapBounds: h2d.col.Bounds;
        var var23: Float;
        var var25: Float;
        var rng2: Rand;
        var lmapBounds2: h2d.col.Bounds;
        var var26: Float;
        var var29: Null<Bool>;
        var var32: Float;
        var var34: Float;
        var var33: Int;
        var var83: Int;
        var rng3: Rand;
        var water2: h2d.col.Bounds;
        var yMin2: Float;
        var seed2: Float;
        var var89: Float;
        var var39: hl.Bytes;
        var var47: ((Dynamic, Dynamic) -> Int);
        var frame: Int;
        var t: h2d.Tile;
        var var113: Int;
        var p: Parallax;
        var bmp: h2d.Bitmap;
        var levelSlib: SpriteLib = this.level.slib;
        if (0 < 0 || !levelSlib.groups.exists("rockGard") || (levelSlib.groups.get("rockGard") : LibGroup).frames.length <= 0) {
            throw "Unknown group " + "rockGard";
        }
        var frames: Int = (levelSlib.groups.get("rockGard") : LibGroup).frames.length;
        var n: Int = 55;
        var pos: Array<Array<Float>> = ([] : Array<Array<Float>>);
        for (i in 0...n) {
            lmapBounds = this.lmap.bounds;
            var23 = lmapBounds.xMax;
            var25 = lmapBounds.xMin;
            var23 -= var25;
            var25 = i;
            var25 /= n;
            var23 *= var25;
            rng2 = this.rng;
            lmapBounds2 = this.lmap.bounds;
            var25 = lmapBounds2.xMax;
            var26 = lmapBounds2.xMin;
            var25 -= var26;
            var25 *= 0.6;
            var25 /= n;
            var29 = true;
            if (var29 == null) {
                var29 = false;
            }
            var26 = rng2.seed;
            var26 = rng2.seed * 16807.0;
            var26 %= 2147483647.0;
            rng2.seed = var26;
            var32 = ((Std.int(var26) & 1073741823) : Int) % 10007;
            var32 /= 10007.0;
            var32 *= var25;
            if (cast(var29, Bool)) {
                var34 = rng2.seed;
                var34 = rng2.seed * 16807.0;
                var34 %= 2147483647.0;
                rng2.seed = var34;
                var33 = Std.int(var34);
                var33 = var33 & 1073741823;
                var33 = var33 % 2;
                var33 *= 2;
                var33 -= 1;
                var83 = var33;
            } else {
                var83 = 1;
            }
            rng3 = this.rng;
            water2 = this.water;
            var34 = water2.yMax;
            yMin2 = water2.yMin;
            var34 -= water2.yMin;
            var34 += 2.0;
            var33 = Std.int(var34);
            seed2 = rng3.seed;
            var89 = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var89;
            var39 = new hl.Bytes(16);
            var39.setF64(0 << 3, var23 + var32 * var83);
            var39.setF64(0 + 1 << 3, 2 + ((Std.int(var89) & 1073741823) : Int) % ((var33 - 2 + 1) : Int));
            pos.push(cast hl.types.ArrayBase.allocF64(var39, 2));
        }
        if (__anon_32824 == null) {
            var47 = null;
        } else {
            var47 = __anon_32824;
        }
        pos.sort(var47);
        var posLength: Int = pos.length;
        for (i in 0...posLength) {
            frame = i % frames;
            if (frame == 1) {
                continue;
            }
            t = this.level.slib.getTile("rockGard", frame, 0.5, 1.0, null);
            var113 = Const.DP_FOREGROUND_FX;
            var32 = pos[i][1];
            var32 *= 0.08;
            p = super.createParallax(var113, 1.0 + var32, cast 1);
            var26 = this.horizonY;
            var32 = pos[i][1];
            var32 *= 24.0;
            var26 += var32;
            var26 += 3.0;
            p.posChanged = true;
            p.x = pos[i][0];
            p.posChanged = true;
            p.y = var26;
            bmp = new h2d.Bitmap(t, p);
            bmp.color = new h3d.Vector(0.5, 0.5, 0.8, 1.0);
            bmp.blendMode = h2d.BlendMode.None;
            super.applyLayerConf(bmp, "MainFrontWalls");
        }
    }

    public static function __anon_32800(globalBigCuveId: __ClosureCtx_18429, placedCuves: Int, this_: Int, zone: Int, px: Int, py: Float, broken: Float, xmin: Float, xmax: Float): Void {
        var xmid: Float = (this_ + placedCuves) / 2.0;
        var ymid: Float = (px + zone) / 2.0;
        var cxmid: Float = (broken + py) / 2.0;
        var cymid: Float = (xmax + xmin) / 2.0;
        (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, __param, _, _, _, _, _): __param; }).push({ px: (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, _, _, __param, _, _): __param; }), py: (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, _, _, _, __param, _): __param; }) });
        if (!(switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, _, _, _, _, __param): __param; })) {
            (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, __param, _, _, _, _): __param; }).addDecoLight(xmid * 24.0, ymid * 24.0, "CliffBigCuve");
            var levelFx: Fx = (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, __param, _, _, _, _): __param; }).level.fx;
            var e: Emitter = new Emitter("bigCliffCuve", 60);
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
            e.x = xmid * 24.0;
            e.y = ymid * 24.0;
            if (null != null) {
                e.wid = cast(null, Float);
            }
            if (null != null) {
                e.hei = cast(null, Float);
            }
            if (null == null && null != null) {
                e.hei = cast(null, Float);
            }
            e.setSize(broken - py, xmax - xmin);
            e.padding = 50;
            var cuveId: Int = (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(__param, _, _, _, _, _, _): __param; })[0]++;
            var glassX: Int = ((switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, _, __param, _, _, _): __param; }).roof ? 19 : 19);
            var glassY: Int = ((switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, _, __param, _, _, _): __param; }).roof ? 67 : 67);
            var glassWid: Int = 64;
            var glassHei: Int = 103;
            (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, __param, _, _, _, _): __param; }).level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/env/cliff_big_cuve_bubble.wav", hxd.res.Sound) : hxd.res.Sound), cxmid, cymid, 0.5);
            e.onUpdate = () -> {
        var var12: Bool;
        var var51: CdInst;
        var cd2: Cooldown = (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, __param, _, _, _, _): __param; }).cd;
        var var31: Int = 440401920 | (cuveId & 4194303);
        var var33: Float = 0.03 * (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, __param, _, _, _, _): __param; }).cd.baseFps;
        if (cd2.fastCheck.exists(var31)) {
            var12 = true;
        } else {
            var var36: Float = Math.ffloor(var33 * 1000.0) / 1000.0;
            var var16: CdInst = cd2._getCdObject(var31);
            if (var16 == null || var36 >= var16.frames || !false) {
                if (var36 <= 0.0) {
                    if (var16 != null) {
                        cd2.cdList.remove(var16);
                        var16.frames = 0.0;
                        var16.cb = null;
                        cd2.fastCheck.remove(var16.k);
                    }
                } else {
                    cd2.fastCheck.set(var31, true);
                    if (var16 != null) {
                        var16.frames = var36;
                    } else {
                        cd2.cdList.push(new CdInst(var31, var36));
                    }
                }
                if (null != null) {
                    if (var36 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var51 = cd2._getCdObject(var31);
                        if (var51 == null) {
                            throw 'cannot bind onComplete($var31): cooldown $var31 isn\'t running';
                        }
                        var51.cb = null;
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, __param, _, _, _, _): __param; }).level.fx.cliffCuveBubble(py + glassX, xmin + glassY, glassWid, glassHei, true, (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, __param, _, _, _, _): __param; }).sbFxBack, (switch (globalBigCuveId) { case __ClosureCtx_18429.Ctx(_, _, __param, _, _, _, _): __param; }).sbDisplaceBack);
        }
        return;
    };
        }
    }

    public static function __anon_32803(arg0: __ClosureCtx_18435, globalCuveId: Int, placedLightedCuves: Int, cy: Int, cx: Int, hasCeiling: Float, isBroken: Float, xmin: Float, xmax: Float): Void {
        var var39: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var dimensions: Array<Float>;
        var var88: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var cxmid: Float = (placedLightedCuves + globalCuveId) / 2.0;
        var cymid: Float = (cx + cy) / 2.0;
        var xmid: Float = cxmid * 24.0;
        var ymid: Float = cymid * 24.0;
        if (!(switch (arg0) { case __ClosureCtx_18435.Ctx(_, _, _, _, _, _, __param): __param; })) {
            (switch (arg0) { case __ClosureCtx_18435.Ctx(_, _, __param, _, _, _, _): __param; }).push({ x: (switch (arg0) { case __ClosureCtx_18435.Ctx(_, _, _, _, __param, _, _): __param; }), y: (switch (arg0) { case __ClosureCtx_18435.Ctx(_, _, _, __param, _, _, _): __param; }) });
            (switch (arg0) { case __ClosureCtx_18435.Ctx(__param, _, _, _, _, _, _): __param; }).addDecoLight(xmid, ymid, "CliffCuve");
            var levelFx: Fx = (switch (arg0) { case __ClosureCtx_18435.Ctx(__param, _, _, _, _, _, _): __param; }).level.fx;
            var e: Emitter = new Emitter("smolCliffCuve", 60);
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
            var var25_: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25_) {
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
            e.x = xmid;
            e.y = ymid;
            if (null != null) {
                e.wid = cast(null, Float);
            }
            if (null != null) {
                e.hei = cast(null, Float);
            }
            if (null == null && null != null) {
                e.hei = cast(null, Float);
            }
            e.setSize(isBroken - hasCeiling, xmax - xmin);
            e.padding = 50;
            var var35: Array<Int> = (switch (arg0) { case __ClosureCtx_18435.Ctx(_, __param, _, _, _, _, _): __param; });
            var cuveId: Int = var35[0];
            var35[0] = cuveId + 1;
            if ((switch (arg0) { case __ClosureCtx_18435.Ctx(_, _, _, _, _, __param, _): __param; })) {
                if (Data.truelle == null) {
                    var39 = null;
                } else {
                    var39 = Data.truelle.byId.get("CliffCuveGlassDimension");
                }
                if (var39 == null) {
                    dimensions = null;
                } else {
                    dimensions = var39.value0;
                }
            } else {
                if (Data.truelle == null) {
                    var88 = null;
                } else {
                    var88 = Data.truelle.byId.get("CliffCuveGlassDimension");
                }
                if (var88 == null) {
                    dimensions = null;
                } else {
                    dimensions = var88.value1;
                }
            }
            var glassX: Float = dimensions[0];
            var glassY: Float = dimensions[1];
            var glassWid: Float = dimensions[2] - dimensions[0];
            var glassHei: Float = dimensions[3] - dimensions[1];
            (switch (arg0) { case __ClosureCtx_18435.Ctx(__param, _, _, _, _, _, _): __param; }).level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/env/cliff_small_cuve_bubble.wav", hxd.res.Sound) : hxd.res.Sound), xmid, ymid, 0.3);
            e.onUpdate = () -> {
        var var12: Bool;
        var var51: CdInst;
        var cd2: Cooldown = (switch (arg0) { case __ClosureCtx_18435.Ctx(__param, _, _, _, _, _, _): __param; }).cd;
        var var31: Int = 444596224 | (cuveId & 4194303);
        var var33: Float = 0.03 * (switch (arg0) { case __ClosureCtx_18435.Ctx(__param, _, _, _, _, _, _): __param; }).cd.baseFps;
        if (cd2.fastCheck.exists(var31)) {
            var12 = true;
        } else {
            var var36: Float = Math.ffloor(var33 * 1000.0) / 1000.0;
            var var16: CdInst = cd2._getCdObject(var31);
            if (var16 == null || var36 >= var16.frames || !false) {
                if (var36 <= 0.0) {
                    if (var16 != null) {
                        cd2.cdList.remove(var16);
                        var16.frames = 0.0;
                        var16.cb = null;
                        cd2.fastCheck.remove(var16.k);
                    }
                } else {
                    cd2.fastCheck.set(var31, true);
                    if (var16 != null) {
                        var16.frames = var36;
                    } else {
                        cd2.cdList.push(new CdInst(var31, var36));
                    }
                }
                if (null != null) {
                    if (var36 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var51 = cd2._getCdObject(var31);
                        if (var51 == null) {
                            throw 'cannot bind onComplete($var31): cooldown $var31 isn\'t running';
                        }
                        var51.cb = null;
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            (switch (arg0) { case __ClosureCtx_18435.Ctx(__param, _, _, _, _, _, _): __param; }).level.fx.cliffCuveBubble(hasCeiling + glassX, xmin + glassY, glassWid, glassHei, false, (switch (arg0) { case __ClosureCtx_18435.Ctx(__param, _, _, _, _, _, _): __param; }).sbFxBack, (switch (arg0) { case __ClosureCtx_18435.Ctx(__param, _, _, _, _, _, _): __param; }).sbDisplaceBack);
        }
        return;
    };
        }
    }

    public static function __anon_32806(px: __ClosureCtx_18440, py: Int, this_: Int, xmin: Int, xmax: Int, ymin: Float, ymax: Float, pxmin: Float, pxmax: Float): PointLight {
        (switch (px) { case __ClosureCtx_18440.Ctx(_, _, __param): __param; }).lightPoints.push(new tool.CPoint(Std.int((switch (px) { case __ClosureCtx_18440.Ctx(__param, _, _): __param; })), (switch (px) { case __ClosureCtx_18440.Ctx(_, __param, _): __param; })));
        var flameX: Float = ymin + 97.0;
        var flameY: Float = pxmax - 48.0;
        var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
        var sbAddWalls2: HSpriteBatch = (switch (px) { case __ClosureCtx_18440.Ctx(_, _, __param): __param; }).sbAddWalls;
        if (sbAddWalls2.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
            sbAddWalls2.tile.setTexture(fxLevelCandle.pages[0].innerTex);
        }
        var light_: HSpriteBE = new HSpriteBE(sbAddWalls2, fxLevelCandle, "fxCliffCandle_0/fxCliffCandle_0", 0);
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
        light_._animManager.play("fxCliffCandle_0/fxCliffCandle_0", 99999, null);
        (switch (px) { case __ClosureCtx_18440.Ctx(_, _, __param): __param; }).lightFX.push(light_);
        var light_Pivot2: SpritePivot = light_.pivot;
        light_Pivot2.centerFactorX = 0.5;
        light_Pivot2.centerFactorY = 0.5;
        light_Pivot2.usingFactor = true;
        light_Pivot2.isUndefined = false;
        light_.updateTile();
        light_.x = flameX;
        light_.y = flameY;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        var var82: AnimManager = light_._animManager;
        if (!var82.destroyed && var82.stack.length > 0) {
            var82.stack[var82.stack.length - 1].speed = 0.5;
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
        return (switch (px) { case __ClosureCtx_18440.Ctx(_, _, __param): __param; }).addDecoLight(flameX, flameY, "CliffDeskCandle");
    }

    public static function __anon_32808(arg0: __ClosureCtx_18447, isCabled: Int, dir: Int, xmin: Int, xmax: Int, ymin: Float, ymax: Float, pxmin: Float, pxmax: Float): en.deco.CliffCraneCage {
        var var9: Float;
        var var13: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var21: Array<Float>;
        var var22: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var47: Array<Float>;
        if ((switch (arg0) { case __ClosureCtx_18447.Ctx(_, _, __param): __param; }) == 1) {
            var9 = ymax;
        } else {
            var9 = ymin;
        }
        if (Data.truelle == null) {
            var13 = null;
        } else {
            var13 = Data.truelle.byId.get("CliffCrane");
        }
        var var20: Float = (switch (arg0) { case __ClosureCtx_18447.Ctx(_, _, __param): __param; });
        if (var13 == null) {
            var21 = null;
        } else {
            var21 = var13.value1;
        }
        var chainPx: Float = var9 - var20 * var21[0];
        if (Data.truelle == null) {
            var22 = null;
        } else {
            var22 = Data.truelle.byId.get("CliffCrane");
        }
        if (var22 == null) {
            var47 = null;
        } else {
            var47 = var22.value1;
        }
        var chainPy: Float = pxmin + var47[1];
        var level2: pr.Level = (switch (arg0) { case __ClosureCtx_18447.Ctx(__param, _, _): __param; }).level;
        var var58: Int = 4 + Std.random(3);
        var cliffCraneCage: en.deco.CliffCraneCage = new en.deco.CliffCraneCage(level2, chainPx, chainPy, (switch (arg0) { case __ClosureCtx_18447.Ctx(_, __param, _): __param; }), var58 * 24);
        cliffCraneCage.init();
        return cliffCraneCage;
    }

    public static function __anon_32810(cx: __ClosureCtx_18452, cy: Int, this_: Int, xmin: Int, xmax: Int, ymin: Float, ymax: Float, pxmin: Float, pxmax: Float): Void {
        (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).placedScroller.push(cast { cx: (switch (cx) { case __ClosureCtx_18452.Ctx(__param, _, _): __param; }), cy: (switch (cx) { case __ClosureCtx_18452.Ctx(_, __param, _): __param; }) });
        var lightPx: Float = (cy + this_) / 2.0 * 24.0;
        var lightPy: Float = (xmin + xmax) / 2.0 * 24.0;
        (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addDecoLight(lightPx, lightPy, "CliffScroller");
        if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller9")) {
            var toTile2: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cliff/scrollerBg_0.png", hxd.res.Image) : hxd.res.Image).toTile();
            (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addBgScroller(cy, this_, xmin, xmax, toTile2, 1.0, null, true, null, null);
        }
        if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller8")) {
            var toTile3: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cliff/glow2.png", hxd.res.Image) : hxd.res.Image).toTile();
            (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addBgScroller(cy, this_, xmin, xmax, toTile3, 1.0, null, true, null, h2d.BlendMode.Add);
        }
        if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller7")) {
            var toTile4: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cliff/godray_2.png", hxd.res.Image) : hxd.res.Image).toTile();
            (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addBgScroller(cy, this_, xmin, xmax, toTile4, 1.0, null, true, null, h2d.BlendMode.Add);
        }
        if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller6")) {
            var toTile5: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cliff/scrollerLayer2_0.png", hxd.res.Image) : hxd.res.Image).toTile();
            (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addBgScroller(cy, this_, xmin, xmax, toTile5, 0.99, null, true, null, null);
        }
        if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller5")) {
            var toTile6: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cliff/godray_1.png", hxd.res.Image) : hxd.res.Image).toTile();
            (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addBgScroller(cy, this_, xmin, xmax, toTile6, 1.0, null, true, null, h2d.BlendMode.Add);
        }
        if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller4")) {
            var toTile7: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cliff/godray_0.png", hxd.res.Image) : hxd.res.Image).toTile();
            (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addBgScroller(cy, this_, xmin, xmax, toTile7, 1.0, null, true, null, h2d.BlendMode.Add);
        }
        if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller3")) {
            var toTile8: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cliff/glow1.png", hxd.res.Image) : hxd.res.Image).toTile();
            (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addBgScroller(cy, this_, xmin, xmax, toTile8, 1.0, null, true, null, h2d.BlendMode.Add);
        }
        if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller2")) {
            var toTile9: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cliff/scrollerLayer1_0.png", hxd.res.Image) : hxd.res.Image).toTile();
            (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addBgScroller(cy, this_, xmin, xmax, toTile9, 0.98, null, true, null, null);
        }
        if (ui.Console.ME.flags.exists("cliffScrollerNone") == ui.Console.ME.flags.exists("cliffScroller1")) {
            var toTile10: h2d.Tile = (cast hxd.Res.get_loader().loadCache("scroller/cliff/glow0.png", hxd.res.Image) : hxd.res.Image).toTile();
            (switch (cx) { case __ClosureCtx_18452.Ctx(_, _, __param): __param; }).addBgScroller(cy, this_, xmin, xmax, toTile10, 1.0, null, true, null, h2d.BlendMode.Add);
        }
    }

    public static function __anon_32819(pixelPosX: __ClosureCtx_18472, pixelPosY: Int, groupAlpha: Int, groupAdd: Int, onBounds: Int, alphaTile: Float, addTile: Float, this_: Float, xmin: Float): Void {
        if ((switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, _, _, _, __param, _, _): __param; }) != null) {
            (switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, _, _, _, _, _, __param): __param; }).addPixelTile((switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, __param, _, _, _, _, _): __param; }), (switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, _, _, _, __param, _, _): __param; }), (switch (pixelPosX) { case __ClosureCtx_18472.Ctx(__param, _, _, _, _, _, _, _): __param; }), (switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, __param, _, _, _, _, _, _): __param; }), null, null, null, null, null, null);
        }
        if ((switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, _, _, _, _, __param, _): __param; }) != null) {
            (switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, _, _, _, _, _, __param): __param; }).addPixelTile((switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, _, __param, _, _, _, _): __param; }), (switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, _, _, _, _, __param, _): __param; }), (switch (pixelPosX) { case __ClosureCtx_18472.Ctx(__param, _, _, _, _, _, _, _): __param; }), (switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, __param, _, _, _, _, _, _): __param; }), null, null, null, null, null, null);
        }
        if ((switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, _, _, __param, _, _, _): __param; }) != null) {
            (switch (pixelPosX) { case __ClosureCtx_18472.Ctx(_, _, _, _, __param, _, _, _): __param; })(pixelPosY, groupAlpha, groupAdd, onBounds, alphaTile, addTile, this_, xmin);
        }
    }

    public static function __anon_32824(a: Array<Float>, b: Array<Float>): Int {
        if (a[1] < b[1]) {
            return -1;
        }
        return (b[1] < a[1] ? 1 : 0);
    }
}
