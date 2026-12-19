// This file has been completely decompiled.
package level;

import level.DecoFlag;
import level.DecoTypes.AnimatedLight;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.ScrollerMovementDirection;
import libs.Delayer;
import libs.Process;
import libs.Rand;
import libs.RandDeck;
import libs.heaps.StaticGeometryGroup;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.TileFlipMode;
import libs.misc.Bresenham;
import libs.tilemap.CornerType;
import light.PointLight;
import light.Scatterer;
import light.Visibility;
import shader.CamFog;
import shader.DefLighted;
import shader.DirLight;
import shader.DirLighted;
import shader.Foggy;
import shader.GlowKey;
import shader.GradientMap;
import shader.NormalMap;
import shader.ReflectIgnored;

enum __ClosureCtx_17552 {
    Ctx(arg0: ParallaxGroup, arg1: Array<Dynamic>, arg2: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, arg3: LevelDisp);
}

class LevelDisp extends Process {
    public var lmap: LevelMap;
    public var level: pr.Level;
    public var parallaxInfo: Array<{ var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }>;
    public var debug: h2d.Graphics;
    public var decoZones: Array<DecoZone>;
    public var smokeColor: h3d.Vector;
    public var cloudColor: h3d.Vector;
    public var rng: Rand;
    public var lights: Array<PointLight>;
    public var animatedLights: Array<AnimatedLight>;
    public var customDecos: Array<en.LoreDeco>;
    public var groupBackWalls: StaticGeometryGroup;
    public var groupBackWallProps: StaticGeometryGroup;
    public var groupBackWallProps2: StaticGeometryGroup;
    public var groupBackProps: StaticGeometryGroup;
    public var groupMainProps: StaticGeometryGroup;
    public var groupGameplayProps: StaticGeometryGroup;
    public var groupBgFilterProps: StaticGeometryGroup;
    public var groupMainPropsTop: StaticGeometryGroup;
    public var groupFrontWalls: StaticGeometryGroup;
    public var groupFrontWallProps: StaticGeometryGroup;
    public var sbAddProps: HSpriteBatch;
    public var sbLevelPropsFront: HSpriteBatch;
    public var tgSmoke: h2d.TileGroup;
    public var parallaxes: Array<h2d.Object<Dynamic>>;
    public var useStonePlatform: Bool;
    public var smokeShader: Foggy;
    public var camFog: h2d.Graphics;
    public var camFogShader: CamFog;
    public var biomeFxColor: Int;
    public var parallaxGlowShaders: Array<GlowKey>;
    public var cloudShader: Foggy;
    public var customFxRunSmoke: ((Float, Float, Int, Int) -> Void);
    public var customFxLandSmoke: ((Float, Float, Int) -> Void);
    public var cullingBounds: h2d.col.Bounds;
    public var rendered: Bool;
    public var layerConfs: haxe.ds.ObjectMap<Dynamic,String>;
    public var lightConfs: haxe.ds.ObjectMap<Dynamic,String>;
    public var scatterConfs: haxe.ds.ObjectMap<Dynamic,String>;
    public var oneWayLightWallOffset: Float;

    public function new(p: pr.Level, map: LevelMap, parallaxInfo: Array<{ var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }>) {
        this.oneWayLightWallOffset = 0.25;
        this.rendered = false;
        super(p);
        this.level = p;
        this.lmap = map;
        this.parallaxInfo = parallaxInfo;
        this.parallaxes = ([] : Array<h2d.Object<Dynamic>>);
        this.decoZones = ([] : Array<DecoZone>);
        this.lights = ([] : Array<PointLight>);
        this.animatedLights = ([] : Array<AnimatedLight>);
        this.customDecos = ([] : Array<en.LoreDeco>);
        this.rng = new Rand(this.level.map.seed);
        this.useStonePlatform = this.level.slib.groups.exists("stonePlatform");
        if (!this.level.isSubLevel && !this.level.isSecret) {
            Assets.replaceLevelCommonAtlas(cast(this.lmap.biome.commonAtlas, Int));
        }
        this.initGroups();
        this.loadRenderConf(null);
        var glowDatas: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        var glowShader: GlowKey = null;
        var tileGroup: { function hasNext(): Bool; function next(): h2d.TileGroup; } = this.groupFrontWallProps.getTileGroups();
        while (tileGroup.hasNext()) {
            var tileGroup1: h2d.TileGroup = tileGroup.next();
            glowShader = (cast tileGroup1.getShader(GlowKey) : GlowKey);
            if (glowShader != null) {
                break;
            }
        }
        if (glowShader != null) {
            glowDatas = glowShader.getGlowDatas();
        } else {
            glowShader = new GlowKey(null);
            this.groupFrontWallProps.addShader(glowShader);
        }
        glowDatas.push({ inner: 1639980 });
        glowShader.setGlowDatas(glowDatas);
        glowDatas = ([] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        var shader2: GlowKey = (cast this.sbLevelPropsFront.getShader(GlowKey) : GlowKey);
        glowShader = shader2;
        if (shader2 != null) {
            glowDatas = shader2.getGlowDatas();
        } else {
            glowShader = new GlowKey(null);
            (cast this.sbLevelPropsFront.addShader(glowShader) : GlowKey);
        }
        glowDatas.push({ inner: 1639980 });
        glowShader.setGlowDatas(glowDatas);
        this.addGroupToScroller(this.groupBackWalls, Const.DP_ROOM_WALLS);
        this.addGroupToScroller(this.groupBackWallProps, Const.DP_ROOM_WALLS);
        this.addGroupToScroller(this.groupBackWallProps2, Const.DP_ROOM_WALLS_FX);
        this.addGroupToScroller(this.groupBackProps, Const.DP_ROOM_BACK_DECO);
        this.addGroupToScroller(this.groupMainProps, Const.DP_ROOM_BACK_DECO);
        this.addGroupToScroller(this.groupGameplayProps, Const.DP_ROOM_BACK);
        this.addGroupToScroller(this.groupBgFilterProps, Const.DP_ROOM_BACK);
        this.addGroupToScroller(this.groupFrontWalls, Const.DP_FOREGROUND);
        this.addGroupToScroller(this.groupFrontWallProps, Const.DP_FOREGROUND);
        this.level.scroller.addChildAt(this.tgSmoke, Const.DP_ROOM_SMOKE);
        this.level.scroller.addChildAt(this.sbAddProps, Const.DP_ROOM_BACK_FX);
        this.level.scroller.addChildAt(this.sbLevelPropsFront, Const.DP_FOREGROUND);
        this.parallaxGlowShaders = new Array();
        this.cullingBounds = new h2d.col.Bounds();
        this.clear();
    }

    public function loadRenderConf(forceBiome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<Dynamic>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; }): Void {
        var dat: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<Dynamic>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = (forceBiome != null ? forceBiome : this.lmap.biome);
        var ambientScale: Float = 1.0;
        if (dat.ambientScale != null) {
            ambientScale = cast(dat.ambientScale, Float);
        }
        var datAmbient: Int = dat.ambient;
        var var7: Float = ambientScale / 255.0;
        var var9: Float = (datAmbient >> 16 & 255) * var7;
        var var12: Float = (datAmbient >> 8 & 255) * var7;
        var var81: Float = (datAmbient & 255) * var7;
        (datAmbient >>> 24) * var7;
        var scrollerAmbientLight: h3d.Vector = this.level.scroller.ambientLight;
        scrollerAmbientLight.x = var9;
        scrollerAmbientLight.y = var12;
        scrollerAmbientLight.z = var81;
        scrollerAmbientLight.w = 1.0;
        var scrollerFogColor: h3d.Vector = this.level.scroller.fogColor;
        var var91: Int = -16777216 | dat.fog;
        scrollerFogColor.x = (var91 >> 16 & 255) / 255.0;
        scrollerFogColor.y = (var91 >> 8 & 255) / 255.0;
        scrollerFogColor.z = (var91 & 255) / 255.0;
        scrollerFogColor.w = (var91 >>> 24) / 255.0;
        var scrollerShadowColor: h3d.Vector = this.level.scroller.shadowColor;
        var var116: Int = -16777216 | dat.celShadow;
        scrollerShadowColor.x = (var116 >> 16 & 255) / 255.0;
        scrollerShadowColor.y = (var116 >> 8 & 255) / 255.0;
        scrollerShadowColor.z = (var116 & 255) / 255.0;
        scrollerShadowColor.w = (var116 >>> 24) / 255.0;
        var var139: Null<Int>;
        if (dat.cloud == null) {
            var139 = 16777215;
        } else {
            var139 = dat.cloud;
        }
        var var141: Int = -16777216 | cast(var139, Int);
        this.cloudColor = new h3d.Vector((var141 >> 16 & 255) * 0.00392156862745098, (var141 >> 8 & 255) * 0.00392156862745098, (var141 & 255) * 0.00392156862745098, (var141 >>> 24) * 0.00392156862745098);
        this.level.scroller.fogFactor = dat.fogScale;
        var var163: Int = -16777216 | dat.smoke;
        this.smokeColor = new h3d.Vector((var163 >> 16 & 255) * 0.00392156862745098, (var163 >> 8 & 255) * 0.00392156862745098, (var163 & 255) * 0.00392156862745098, (var163 >>> 24) * 0.00392156862745098);
        var tgSmokeColor: h3d.Vector = this.tgSmoke.color;
        var smokeColor2: h3d.Vector = this.smokeColor;
        tgSmokeColor.x = smokeColor2.x;
        tgSmokeColor.y = smokeColor2.y;
        tgSmokeColor.z = smokeColor2.z;
        tgSmokeColor.w = smokeColor2.w;
        this.applyGroupLayerConf(this.groupBackWalls, "MainBackWalls");
        this.applyGroupLayerConf(this.groupBackWallProps, "MainBackWalls");
        this.applyGroupLayerConf(this.groupBackWallProps2, "MainBackWalls");
        this.applyGroupLayerConf(this.groupBackProps, "MainBackProps");
        this.applyGroupLayerConf(this.groupMainProps, "MainProps");
        this.applyGroupLayerConf(this.groupGameplayProps, "MainProps");
        this.applyGroupLayerConf(this.groupBgFilterProps, "MainProps");
        this.applyGroupLayerConf(this.groupMainPropsTop, "MainProps");
        this.applyGroupLayerConf(this.groupGameplayProps, "MainProps");
        this.applyGroupLayerConf(this.groupBgFilterProps, "MainProps");
        this.applyGroupLayerConf(this.groupFrontWalls, "MainFrontWalls");
        this.applyGroupLayerConf(this.groupFrontWallProps, "MainFrontWalls");
        this.applyLayerConf(this.sbLevelPropsFront, "MainFrontWalls");
        this.level.scroller.depthScale = cast 110;
        if (this.smokeShader != null) {
            this.tgSmoke.removeShader(this.smokeShader);
        }
        var tex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tex.set_wrap(h3d.mat.Wrap.Repeat);
        this.smokeShader = new Foggy(tex);
        (cast this.tgSmoke.addShader(this.smokeShader) : Foggy);
        if (dat.smokeShader != null) {
            var sdat: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; } = dat.smokeShader;
            if (sdat.mode != null) {
                var smokeShader2: Foggy;
                smokeShader2 = this.smokeShader;
                smokeShader2.constModified = true;
                smokeShader2.mode__ = cast(sdat.mode, Int);
            }
            if (sdat.alpha != null) {
                this.smokeShader.alpha__ = cast(sdat.alpha, Float);
            }
            if (sdat.contrib != null) {
                this.smokeShader.contrib__ = cast(sdat.contrib, Float);
            }
            if (sdat.power != null) {
                this.smokeShader.power__ = cast(sdat.power, Float);
            }
            if (sdat.scale != null) {
                this.smokeShader.scale__ = cast(sdat.scale, Float);
            }
            if (sdat.speed != null) {
                this.smokeShader.speed__ = cast(sdat.speed, Float);
            }
        }
        if (ui.Console.ME.flags.exists("nofx")) {
            this.smokeShader.alpha__ = 0.0;
        }
        var smokeColor3: h3d.Vector = this.smokeColor;
        var w2: Float = smokeColor3.w;
        var var261: Float = smokeColor3.x * 0.33;
        var var264: Float = smokeColor3.y * 0.33;
        var var267: Float = smokeColor3.z * 0.33;
        var var55: Float;
        if (w2 < 0.0) {
            var55 = 0.0;
        } else {
            if (w2 > 1.0) {
                var55 = 1.0;
            } else {
                var55 = w2;
            }
        }
        var var274: Int = Std.int(var55 * 255.0 + 0.499) << 24;
        var var59: Float;
        if (var261 < 0.0) {
            var59 = 0.0;
        } else {
            if (var261 > 1.0) {
                var59 = 1.0;
            } else {
                var59 = var261;
            }
        }
        var var279: Int = var274 | Std.int(var59 * 255.0 + 0.499) << 16;
        var var65: Float;
        if (var264 < 0.0) {
            var65 = 0.0;
        } else {
            if (var264 > 1.0) {
                var65 = 1.0;
            } else {
                var65 = var264;
            }
        }
        var var285: Int = var279 | Std.int(var65 * 255.0 + 0.499) << 8;
        var var70: Float;
        if (var267 < 0.0) {
            var70 = 0.0;
        } else {
            if (var267 > 1.0) {
                var70 = 1.0;
            } else {
                var70 = var267;
            }
        }
        this.biomeFxColor = var285 | Std.int(var70 * 255.0 + 0.499) & 16777215;
        if (!ui.Console.ME.flags.exists("nofx")) {
            this.loadCamFog(dat);
        }
    }

    public function loadCamFog(dat: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<Dynamic>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<Dynamic>; @:optional var lightColors: Array<Dynamic>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; }): Void {
        if (this.camFog != null) {
            var camFog2: h2d.Graphics = this.camFog;
            if (camFog2 != null && camFog2.parent != null) {
                camFog2.parent.removeChild(camFog2);
            }
            this.camFogShader = null;
        }
        var topColor: Int = this.biomeFxColor;
        var topAlpha: Float = 0.0;
        var botColor: Int = this.biomeFxColor;
        var botAlpha: Float = 0.0;
        if (dat.camEffects != null) {
            if (dat.camEffects.camFogTopColor != null) {
                topColor = cast(dat.camEffects.camFogTopColor, Int);
            }
            if (dat.camEffects.camFogTopAlpha != null) {
                topAlpha = cast(dat.camEffects.camFogTopAlpha, Float);
            }
            if (dat.camEffects.camFogBotColor != null) {
                botColor = cast(dat.camEffects.camFogBotColor, Int);
            }
            if (dat.camEffects.camFogBotAlpha != null) {
                botAlpha = cast(dat.camEffects.camFogBotAlpha, Float);
            }
        }
        if (0.0 < topAlpha || 0.0 < botAlpha) {
            this.camFog = new h2d.Graphics(null);
            this.camFog.beginFill(16777215);
            this.camFog.drawRect(0.0, 0.0, this.lmap.wid * 24, this.lmap.hei * 24);
            this.camFog.endFill();
            this.camFog.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.camFog, Const.DP_FOREGROUND_FX);
            var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
            t.set_wrap(h3d.mat.Wrap.Repeat);
            var s: CamFog = new CamFog(t);
            this.camFogShader = s;
            var sColor__: h3d.Vector = s.topColor__;
            sColor__.x = (topColor >>> 16 & 255) / 255.0;
            sColor__.y = (topColor >>> 8 & 255) / 255.0;
            sColor__.z = (topColor & 255) / 255.0;
            sColor__.w = (topColor >>> 24) / 255.0;
            sColor__ = s.botColor__;
            sColor__.x = (botColor >>> 16 & 255) / 255.0;
            sColor__.y = (botColor >>> 8 & 255) / 255.0;
            sColor__.z = (botColor & 255) / 255.0;
            sColor__.w = (botColor >>> 24) / 255.0;
            s.topColor__.w = topAlpha;
            s.botColor__.w = botAlpha;
            (cast this.camFog.addShader(s) : CamFog);
        }
    }

    public function initGroups(): Void {
        var staticAssetsAtlases: Array<SpriteLib> = [this.level.slib, Assets.common];
        this.groupBackWalls = new StaticGeometryGroup(staticAssetsAtlases, null);
        this.groupBackWallProps = new StaticGeometryGroup(staticAssetsAtlases, null);
        this.groupBackWallProps2 = new StaticGeometryGroup(staticAssetsAtlases, null);
        this.groupBackProps = new StaticGeometryGroup(staticAssetsAtlases, null);
        this.groupMainProps = new StaticGeometryGroup(staticAssetsAtlases, null);
        this.groupMainPropsTop = new StaticGeometryGroup(staticAssetsAtlases, null);
        this.groupGameplayProps = new StaticGeometryGroup(staticAssetsAtlases, null);
        this.groupBgFilterProps = new StaticGeometryGroup(staticAssetsAtlases, null);
        this.groupFrontWalls = new StaticGeometryGroup(staticAssetsAtlases, null);
        this.groupFrontWallProps = new StaticGeometryGroup(staticAssetsAtlases, null);
        var assetsCommon: SpriteLib = Assets.common;
        if (assetsCommon.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.tgSmoke = new h2d.TileGroup(assetsCommon.pages[0], null);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbAddProps = new HSpriteBatch(assetsFx.pages[0], null);
        this.sbAddProps.hasRotationScale = true;
        this.sbAddProps.blendMode = h2d.BlendMode.Add;
        (cast this.sbAddProps.addShader(new ReflectIgnored()) : ReflectIgnored);
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbLevelPropsFront = new HSpriteBatch(levelSlib.pages[0], null);
        this.sbLevelPropsFront.hasRotationScale = true;
        this.sbLevelPropsFront.blendMode = h2d.BlendMode.None;
        var levelGlowColorData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = tool.CdbTypeConverter.getGlowData(this.lmap.biome);
        if (levelGlowColorData.length > 0) {
            this.addLevelAssetsGlow(levelGlowColorData);
        }
    }

    public function addLevelAssetsGlow(glowColorData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>): Void {
        var glowShader: GlowKey = new GlowKey(glowColorData);
        this.groupBackWalls.addShader(glowShader);
        this.groupBackWallProps.addShader(glowShader);
        this.groupBackWallProps2.addShader(glowShader);
        this.groupBackProps.addShader(glowShader);
        this.groupMainProps.addShader(glowShader);
        this.groupMainPropsTop.addShader(glowShader);
        this.groupGameplayProps.addShader(glowShader);
        this.groupBgFilterProps.addShader(glowShader);
        this.groupFrontWalls.addShader(glowShader);
        this.groupFrontWallProps.addShader(glowShader);
        (cast this.sbLevelPropsFront.addShader(glowShader) : GlowKey);
    }

    public function clear(): Void {
        this.rendered = false;
        this.groupBackWalls.clear();
        this.groupBackWallProps.clear();
        this.groupBackWallProps2.clear();
        this.groupBackProps.clear();
        this.groupMainProps.clear();
        this.groupMainPropsTop.clear();
        this.groupGameplayProps.clear();
        this.groupBgFilterProps.clear();
        this.groupFrontWalls.clear();
        this.groupFrontWallProps.clear();
        this.tgSmoke.clear();
        this.level.scroller.lightVisibility.clear();
        var sbAddPropsChildren: Array<h2d.Object<Dynamic>> = cast this.sbAddProps.children;
        var length2: Int = sbAddPropsChildren.length;
        var e: h2d.Object<Dynamic>;
        for (var12 in 0...length2) {
            e = sbAddPropsChildren[var12];
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        var sbLevelPropsFrontChildren: Array<h2d.Object<Dynamic>> = cast this.sbLevelPropsFront.children;
        var length3: Int = sbLevelPropsFrontChildren.length;
        for (var34 in 0...length3) {
            e = sbLevelPropsFrontChildren[var34];
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        for (p in this.parallaxes) {
            if (p != null && p.parent != null) {
                p.parent.removeChild(p);
            }
        }
        for (l in this.lights) {
            if (l != null && l.parent != null) {
                l.parent.removeChild(l);
            }
        }
        this.lights = ([] : Array<PointLight>);
        this.animatedLights = ([] : Array<AnimatedLight>);
        this.customDecos = ([] : Array<en.LoreDeco>);
        this.parallaxes = ([] : Array<h2d.Object<Dynamic>>);
        this.decoZones = ([] : Array<DecoZone>);
    }

    public function render(): Void {
        if (this.rendered) {
            throw "Render called twice without a clear()";
        }
        this.rendered = true;
        Boot.tryRender();
        this.renderParallaxes();
        Boot.tryRender();
        this.lmap.initDecoFlags();
        var var7: Null<Int> = 0;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lmap.infos.flagsProps;
        var var27: Bool;
        if (var7 != null) {
            var27 = infosFlagsProps.genFlags & 1 << cast(var7, Int) != 0;
        } else {
            if (null != null) {
                var27 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var27 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var27 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var27 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var27) {
            Boot.tryRender();
            this.renderRoofs();
            Boot.tryRender();
            this.renderWallTransitions();
        }
        Boot.tryRender();
        this.renderFloorStamps();
        for (r in this.lmap.rooms) {
            this.decorateRoom(r);
            Boot.tryRender();
        }
        Boot.tryRender();
        this.decorateLevel();
        Boot.tryRender();
        this.decoZones = this.parseDecoZones();
        Boot.tryRender();
        this.renderFrontWalls();
        Boot.tryRender();
        this.renderSlopes();
        Boot.tryRender();
        this.renderFrontCorners();
        var i: Int = 0;
        for (z in this.decoZones) {
            this.decorateZone(z);
            z.updateFlags(this.lmap);
            if (z.gFlags & 64 == 0 && z.gFlags & 256 == 0) {
                this.addJunk(z);
            }
            var var71: Int;
            var71 = i;
            i++;
            if (var71 % 20 == 0) {
                Boot.tryRender();
            }
        }
        Boot.tryRender();
        this.renderBackWalls();
        Boot.tryRender();
        this.renderFrontVegetation();
        Boot.tryRender();
        this.renderGroundSmoke();
        Boot.tryRender();
        this.renderWaterPools();
        Boot.tryRender();
        this.addCliffLights();
        Boot.tryRender();
        this.renderFakeBlackWalls();
        Boot.tryRender();
        this.renderStructures();
        Boot.tryRender();
        this.createLightWalls();
        Boot.tryRender();
        this.initDecoEntities();
        Boot.tryRender();
        this.addFrontProps();
        Boot.tryRender();
    }

    public function renderParallaxes(): Void {
        if (this.parallaxInfo == null || this.parallaxInfo.length == 0) {
            return;
        }
        var parallaxes: Array<{ var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }> = cast this.parallaxInfo.copy();
        parallaxes.reverse();
        for (inf in parallaxes) {
            if (inf.visible) {
                this.renderParallax(inf, null);
            }
        }
    }

    public function getDepthFromInfos(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Int {
        if (inf.props.customDepth == null) {
            return Const.DP_BACKGROUND;
        }
        var propsCustomDepth: Int = cast(inf.props.customDepth, Int);
        switch (propsCustomDepth) {
            case 0:
                return Const.DP_BACKGROUND;
            case 1:
                return Const.DP_ROOM_WALLS_BG;
            case 2:
                return Const.DP_ROOM_WALLS;
            case 3:
                return Const.DP_ROOM_WALLS_FX;
            case 4:
                return Const.DP_ROOM_BACK_DECO;
            case 5:
                return Const.DP_ROOM_BACK;
            case 6:
                return Const.DP_ROOM_BACK_FX;
            case 7:
                return Const.DP_ROOM_MAIN_BACK;
            case 8:
                return Const.DP_ROOM_MAIN;
            case 9:
                return Const.DP_ROOM_MAIN_HERO;
            case 10:
                return Const.DP_ROOM_FRONT_HERO;
            case 11:
                return Const.DP_ROOM_MAIN_FX;
            case 12:
                return Const.DP_ROOM_FRONT;
            case 13:
                return Const.DP_ROOM_SMOKE;
            case 14:
                return Const.DP_FOREGROUND_BG;
            case 15:
                return Const.DP_FOREGROUND;
            case 16:
                return Const.DP_FOREGROUND_FX;
            case 17:
                return Const.DP_CTX_UI;
            case 18:
                return Const.DP_DEBUG;
            case 19:
                return Const.DP_MAX;
            default:
                return 0;
        }
    }

    public function getParallaxBounds(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): h2d.col.Bounds {
        return null;
    }

    public function getParallaxScrollMaxY(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Null<Int> {
        return null;
    }

    public function createBoundedParallax(layer: Int, limitBounds: h2d.col.Bounds, scrollX: Null<Float> = 1.0, scrollY: Null<Float> = 1.0): Parallax {
        var p: Parallax = new Parallax(this.lmap.bounds, this.level.viewport, null, limitBounds);
        p.scrollX = cast(scrollX, Float);
        p.scrollY = cast(scrollY, Float);
        this.parallaxes.push(p);
        this.level.scroller.addChildAt(p, layer);
        return p;
    }

    public function createBoundedParallaxGroup(t: h2d.Tile, layer: Int, limitBounds: h2d.col.Bounds, scrollMaxY: Null<Int>, scrollX: Null<Float> = 1.0, scrollY: Null<Float> = 1.0, levelX: Null<Float> = 0.0, levelY: Null<Float> = 0.0): ParallaxGroup {
        var p: ParallaxGroup = new ParallaxGroup(t, this.lmap.bounds, this.level.viewport, scrollX, scrollY, null, limitBounds, scrollMaxY, levelX, levelY);
        this.parallaxes.push(p);
        this.level.scroller.addChildAt(p, layer);
        return p;
    }

    public function generateParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): Parallax {
        var var37: h2d.BlendMode = cast null;
        var bounds: h2d.col.Bounds = this.getParallaxBounds(inf);
        var p: Parallax = this.createBoundedParallax(this.getDepthFromInfos(inf), bounds, inf.scrollX, inf.scrollY);
        var positionBounds: h2d.col.Bounds = (bounds != null ? bounds : this.lmap.bounds);
        p.posChanged = true;
        p.x = (positionBounds.xMax - positionBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        p.posChanged = true;
        p.y = (positionBounds.yMax - positionBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int);
        var tile: h2d.Tile = this.level.slib.getTileRandom(inf.tileName, inf.pivotX, inf.pivotY, this.rng.random, null);
        var var27: h2d.Bitmap;
        var bitmap: h2d.Bitmap;
        if (inf.scatter) {
            var scatterer: Scatterer = new Scatterer(p);
            var27 = new h2d.Bitmap(tile, scatterer);
            bitmap = var27;
            this.applyScatterConf(scatterer, this.lmap.biome.scatterConf);
        } else {
            var27 = new h2d.Bitmap(tile, p);
            bitmap = var27;
        }
        if (inf.scaling.type != 0) {
            if (inf.scaling.type == 1) {
                var pVwid: Float;
                pVwid = p.vwid;
                var pBounds: h2d.col.Bounds;
                pBounds = p.bounds;
                var27.posChanged = true;
                var27.scaleX = ((pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid) / tile.width;
                var pVhei: Float;
                pVhei = p.vhei;
                var pBounds2: h2d.col.Bounds;
                pBounds2 = p.bounds;
                var27.posChanged = true;
                var27.scaleY = ((pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei) / tile.height;
            }
            var27.posChanged = true;
            var scaleX2: Float = var27.scaleX;
            var var102: Null<Float>;
            if (cast(inf.scaling.scaleX, Float) > 0.0) {
                var102 = inf.scaling.scaleX;
            } else {
                var102 = cast 1;
            }
            var27.scaleX = scaleX2 * cast(var102, Float);
            var27.posChanged = true;
            var scaleY2: Float = var27.scaleY;
            var var114: Null<Float>;
            if (cast(inf.scaling.scaleY, Float) > 0.0) {
                var114 = inf.scaling.scaleY;
            } else {
                var114 = cast 1;
            }
            var27.scaleY = scaleY2 * cast(var114, Float);
        }
        if (inf.props.flipY == true) {
            tile.flipY();
        }
        if (inf.props.flipX == true) {
            tile.flipX();
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            var27.alpha = cast(propsAlpha, Float);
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
        var27.blendMode = var37;
        if (inf.props.normalMap != null && inf.props.normalMap == true) {
            var shader_: NormalMap = new NormalMap(this.level.norm);
            if (cast(inf.props.flipX, Bool)) {
                shader_.scale__.x = -1.0;
            }
            (cast var27.addShader(shader_) : NormalMap);
        }
        if (inf.props.angle != null) {
            p.posChanged = true;
            p.rotation = cast(inf.props.angle, Float) * 0.01745329238;
        }
        if (inf.color != null) {
            var color2: h3d.Vector = var27.color;
            var var164: Int = -16777216 | cast(inf.color, Int);
            color2.x = (var164 >> 16 & 255) / 255.0;
            color2.y = (var164 >> 8 & 255) / 255.0;
            color2.z = (var164 & 255) / 255.0;
            color2.w = (var164 >>> 24) / 255.0;
        }
        var infReflected: Bool = inf.reflected;
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                this.initCloudShader();
            }
            var color3: h3d.Vector = var27.color;
            var cloudColor2: h3d.Vector = this.cloudColor;
            color3.x = cloudColor2.x;
            color3.y = cloudColor2.y;
            color3.z = cloudColor2.z;
            color3.w = cloudColor2.w;
            (cast var27.addShader(this.cloudShader) : Foggy);
        }
        if (inf.innerGlow != null && inf.outerGlow != null) {
            var colorData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = cast { inner: cast(inf.innerGlow, Int), outer: inf.outerGlow };
            var glowShader: GlowKey = null;
            for (shader_1 in this.parallaxGlowShaders) {
                if (shader_1.hasColorData(colorData)) {
                    glowShader = shader_1;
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
            var layer2: { var id: String; } = (inf : Data.Level_parallax).layer;
            this.applyLayerConf(bitmap, layer2.id);
        }
        return p;
    }

    public function generateParallaxGroup(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): ParallaxGroup {
        var var28: h2d.BlendMode = cast null;
        var var46: LibGroup;
        var tile3: h2d.Tile;
        var parallaxOnAddCallback: ((Float, Null<Float>, Int) -> Void);
        var var64: ((Float, Float, Int) -> Void);
        var bounds: h2d.col.Bounds = this.getParallaxBounds(inf);
        var scrollMaxY: Null<Int> = this.getParallaxScrollMaxY(inf);
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var p: ParallaxGroup = this.createBoundedParallaxGroup(levelSlib.pages[0], this.getDepthFromInfos(inf), bounds, scrollMaxY, inf.scrollX, inf.scrollY, inf.position.levelX, inf.position.levelY);
        var positionBounds: h2d.col.Bounds = (bounds != null ? bounds : this.lmap.bounds);
        p.posChanged = true;
        p.x = (positionBounds.xMax - positionBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        p.posChanged = true;
        p.y = (positionBounds.yMax - positionBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int);
        var var8: Int = inf.blendMode;
        switch (var8) {
            case 0:
                var28 = h2d.BlendMode.None;
            case 1:
                var28 = h2d.BlendMode.Alpha;
            case 2:
                var28 = h2d.BlendMode.Add;
            case 3:
                var28 = h2d.BlendMode.AlphaAdd;
            case 4:
                var28 = h2d.BlendMode.SoftAdd;
            case 5:
                var28 = h2d.BlendMode.Multiply;
            case 6:
                var28 = h2d.BlendMode.Erase;
            case 7:
                var28 = h2d.BlendMode.Screen;
            case 8:
                var28 = h2d.BlendMode.Sub;
            case 9:
                var28 = h2d.BlendMode.Max;
            case 10:
                var28 = h2d.BlendMode.Min;
        }
        p.blendMode = var28;
        if (inf.color != null) {
            var pColor: h3d.Vector = p.color;
            var8 = -16777216 | cast(inf.color, Int);
            pColor.x = (var8 >> 16 & 255) / 255.0;
            pColor.y = (var8 >> 8 & 255) / 255.0;
            pColor.z = (var8 & 255) / 255.0;
            pColor.w = (var8 >>> 24) / 255.0;
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            p.alpha = cast(propsAlpha, Float);
        }
        var infReflected: Bool = inf.reflected;
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                this.initCloudShader();
            }
            var pColor2: h3d.Vector = p.color;
            var cloudColor2: h3d.Vector = this.cloudColor;
            pColor2.x = cloudColor2.x;
            pColor2.y = cloudColor2.y;
            pColor2.z = cloudColor2.z;
            pColor2.w = cloudColor2.w;
            (cast p.addShader(this.cloudShader) : Foggy);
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
                this.parallaxGlowShaders.push(glowShader);
            }
            (cast p.addShader(glowShader) : GlowKey);
        }
        if ((inf : Data.Level_parallax).layer != null) {
            var layer2: { var id: String; } = (inf : Data.Level_parallax).layer;
            this.applyLayerConf(p, layer2.id);
        }
        var levelSlib2: SpriteLib = this.level.slib;
        var infTileName: String = inf.tileName;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        if (infTileName == null) {
            var46 = levelSlib2.currentGroup;
        } else {
            var46 = levelSlib2.groups.get(infTileName);
        }
        for (var122 in var46.anim) {
            tile3 = this.level.slib.getTile(inf.tileName, var122, inf.pivotX, inf.pivotY, null);
            if (inf.props.flipY == true) {
                tile3.flipY();
            }
            if (inf.props.flipX == true) {
                tile3.flipX();
            }
            tiles.push(tile3);
        }
        var randomAdditionalTile: h2d.Tile = null;
        if (inf.fill.randomAdditionalTile != null && inf.fill.randomAdditionalTile != "") {
            var tile2: h2d.Tile = this.level.slib.getTile(inf.fill.randomAdditionalTile, 0, inf.pivotX, inf.pivotY, null);
            randomAdditionalTile = tile2;
            if (inf.props.flipY == true) {
                tile2.flipY();
            }
            if (inf.props.flipX == true) {
                tile2.flipX();
            }
        }
        if (inf.fill.hfill != 0) {
            var onAdd: ((Float, Float, Int) -> Void) = null;
            if (inf.fill.vfill != 0) {
                parallaxOnAddCallback = this.getParallaxOnAddCallback(p, tiles, inf);
                var64 = parallaxOnAddCallback;
                onAdd = var64;
            }
            this.parallaxHFill(p, tiles, inf, this.rng.random, onAdd, randomAdditionalTile);
        } else {
            if (inf.fill.vfill != 0) {
                this.parallaxVFill(p, tiles, inf, this.rng.random, null);
            }
        }
        return p;
    }

    public function renderParallax(infos: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, parallaxName: String): Void {
        var inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; } = infos;
        if (infos == null && parallaxName != null) {
            for (p in this.parallaxInfo) {
                if (p.name == parallaxName) {
                    inf = p;
                    break;
                }
            }
        }
        if (inf == null) {
            return;
        }
        var levelSlib: SpriteLib = this.level.slib;
        var infTileName: String = inf.tileName;
        var var16: LibGroup;
        if (infTileName == null) {
            var16 = levelSlib.currentGroup;
        } else {
            var16 = levelSlib.groups.get(infTileName);
        }
        if (var16 == null) {
            var errorMsg: String = 'Parallax layer "${inf.name}": No tile or group of name "${inf.tileName}" found.';
            throw errorMsg;
        }
        if (inf.fill.hfill == 0 && inf.fill.vfill == 0) {
            var generateParallax2: Parallax = this.generateParallax(inf);
            this.onAddParallax(inf, generateParallax2, null);
        } else {
            var generateParallaxGroup2: ParallaxGroup = this.generateParallaxGroup(inf);
            this.onAddParallax(inf, null, generateParallaxGroup2);
        }
    }

    public function parallaxHFill(p: ParallaxGroup, tiles: Array<Dynamic>, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), y: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
        var var15: Float;
        var var16: Float;
        var fromX: Null<Float>;
        if (inf.fill.fromX != null) {
            var pBounds: h2d.col.Bounds = p.bounds;
            var boundsXMin: Float = p.bounds.xMin;
            var15 = pBounds.xMax;
            var16 = pBounds.xMin;
            var15 -= var16;
            var16 = cast(inf.fill.fromX, Float);
            var15 *= var16;
            var var26: Float = boundsXMin + var15;
            fromX = var26;
        } else {
            fromX = null;
        }
        var toX: Null<Float>;
        if (inf.fill.toX != null) {
            var pBounds2: h2d.col.Bounds = p.bounds;
            var boundsXMin2: Float = p.bounds.xMin;
            var15 = pBounds2.xMax;
            var16 = pBounds2.xMin;
            var15 -= var16;
            var16 = cast(inf.fill.toX, Float);
            var15 *= var16;
            var var35: Float = boundsXMin2 + var15;
            toX = var35;
        } else {
            toX = null;
        }
        if (inf.fill.hfill == 1) {
            var fillDensityX: Float = cast(inf.fill.densityX, Float);
            var15 = 0.0;
            var density: Null<Float>;
            if (var15 < fillDensityX) {
                density = inf.fill.densityX;
            } else {
                density = 1.0;
            }
            var15 = cast(inf.fill.offsetY, Float);
            var var45: Float = y + var15;
            var fillScrollX2: Null<Float> = inf.fill.scrollX;
            if (fillScrollX2 != null) {
                var15 = cast(fillScrollX2, Float);
                new hl.Ref(var15);
            }
            p.hfill(cast tiles, var45, fromX, toX, density, rng, onAdd);
        } else {
            if (inf.fill.hfill == 2) {
                var16 = cast(inf.fill.offsetY, Float);
                var var52: Float;
                var52 = y + var16;
                var fillMinSpaceX: Int;
                fillMinSpaceX = cast(inf.fill.minSpaceX, Int);
                var fillMaxSpaceX: Int;
                fillMaxSpaceX = cast(inf.fill.maxSpaceX, Int);
                var fillScrollX: Null<Float>;
                fillScrollX = inf.fill.scrollX;
                if (fillScrollX != null) {
                    var16 = cast(fillScrollX, Float);
                    new hl.Ref(var16);
                }
                p.hfillRand(cast tiles, var52, fromX, toX, fillMinSpaceX, fillMaxSpaceX, rng, onAdd, randomAdditionalTile);
            }
        }
    }

    public function parallaxVFill(p: ParallaxGroup, tiles: Array<h2d.Tile>, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void)): Void {
        var fromY: Null<Float>;
        if (inf.fill.fromY != null) {
            var pBounds: h2d.col.Bounds = p.bounds;
            fromY = p.bounds.yMin + (pBounds.yMax - pBounds.yMin) * cast(inf.fill.fromY, Float);
        } else {
            fromY = null;
        }
        var toY: Null<Float>;
        if (inf.fill.toY != null) {
            var pBounds2: h2d.col.Bounds = p.bounds;
            toY = p.bounds.yMin + (pBounds2.yMax - pBounds2.yMin) * cast(inf.fill.toY, Float);
        } else {
            toY = null;
        }
        if (inf.fill.vfill == 1) {
            var density: Null<Float> = cast(inf.fill.densityY, Float) > 0.0 ? inf.fill.densityY : 1.0;
            p.vfill(tiles, cast(inf.fill.offsetX, Float), fromY, toY, density, rng, onAdd, 0.0, inf.fill.scrollY);
        } else {
            if (inf.fill.vfill == 2) {
                p.vfillRand(tiles, cast(inf.fill.offsetX, Float), fromY, toY, cast(inf.fill.minSpaceY, Int), cast(inf.fill.maxSpaceY, Int), rng, onAdd, inf.fill.scrollY, null);
            }
        }
    }

    public function getParallaxOnAddCallback(p: ParallaxGroup, tiles: Array<Dynamic>, inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }): ((Float, Null<Float>, Int) -> Void) {
        return function(x: Float, y: Null<Float>, id: Int): Void {
            p.vfill(cast tiles, x, y, null, null, this.rng.random, null, 0.0, inf.fill.scrollY);
        };
    }

    public function initCloudShader(): Void {
        var tfog: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tfog.set_wrap(h3d.mat.Wrap.Repeat);
        this.cloudShader = new Foggy(tfog);
    }

    public function onAddParallax(inf: { var blendMode: Int; @:optional var color: Null<Int>; @:optional var fill: { @:optional var densityX: Null<Float>; @:optional var densityY: Null<Float>; @:optional var fromX: Null<Float>; @:optional var fromY: Null<Float>; var hfill: Int; @:optional var maxSpaceX: Null<Int>; @:optional var maxSpaceY: Null<Int>; @:optional var minSpaceX: Null<Int>; @:optional var minSpaceY: Null<Int>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var randomAdditionalTile: String; @:optional var scrollX: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var toX: Null<Float>; @:optional var toY: Null<Float>; var vfill: Int; }; @:optional var innerGlow: Null<Int>; var isCloud: Bool; @:optional var layer: String; @:optional var name: String; @:optional var outerGlow: Null<Int>; var pivotX: Float; var pivotY: Float; @:optional var position: { var levelX: Float; var levelY: Float; @:optional var offsetX: Null<Int>; @:optional var offsetY: Null<Int>; }; @:optional var props: { @:optional var aboveSurface: Null<Bool>; @:optional var alpha: Null<Float>; @:optional var angle: Null<Float>; @:optional var count: Null<Int>; @:optional var customCentered: Null<Bool>; @:optional var customDepth: Null<Int>; @:optional var disableInZDoor: Null<Bool>; @:optional var duration: Null<Float>; @:optional var flipX: Null<Bool>; @:optional var flipY: Null<Bool>; @:optional var midDensity: Null<Float>; @:optional var normalMap: Null<Bool>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Dynamic; @:optional var rotation: Null<Float>; @:optional var scrollY: Null<Float>; @:optional var topDensity: Null<Float>; @:optional var vFillAngle: Null<Float>; }; var reflected: Bool; @:optional var scaling: { @:optional var scaleX: Null<Float>; @:optional var scaleY: Null<Float>; var type: Int; }; var scatter: Bool; var scrollX: Float; var scrollY: Float; @:optional var tileName: String; var visible: Bool; }, p: Parallax, pg: ParallaxGroup): Void {
    }

    public function addJunk(z: DecoZone): Void {
    }

    public function initDecoEntities(): Void {
    }

    public function addFrontProps(): Void {
        this.addGroupToScroller(this.groupMainPropsTop, Const.DP_ROOM_BACK_DECO);
    }

    public function decorateLevel(): Void {
    }

    public function renderBackWalls(): Void {
    }

    public function renderFloorStamps(): Void {
    }

    public function renderRoofs(): Void {
    }

    public function renderFrontCorners(): Void {
        var hei: Int;
        var var40: Int = this.lmap.hei - 1;
        for (cy in 1...var40) {
            var var42: Int;
            var wid: Int;
            var42 = this.lmap.wid - 1;
            for (cx in 1...var42) {
                var lmap7: LevelMap;
                lmap7 = this.lmap;
                var var10: Bool;
                if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                    var10 = lmap7.collisions[cx + cy * lmap7.wid] & 225 == 1;
                } else {
                    var10 = true;
                }
                if (var10) {
                    continue;
                }
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var var72: Bool;
                if (cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    var72 = lmap2.collisions[cx - 1 + cy * lmap2.wid] & 225 == 1;
                } else {
                    var72 = true;
                }
                var var18: Bool;
                if (var72) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    if (cx >= 0 && cx < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei) {
                        var18 = lmap3.collisions[cx + (cy - 1) * lmap3.wid] & 225 == 1;
                    } else {
                        var18 = true;
                    }
                } else {
                    var18 = false;
                }
                var var21: Bool;
                if (var18) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    var var102: Int;
                    if (cx >= 0 && cx < lmap8.wid && cy - 1 >= 0 && cy - 1 < lmap8.hei) {
                        var102 = lmap8.decoGrid[cx + (cy - 1) * lmap8.wid];
                    } else {
                        var102 = 0;
                    }
                    var21 = var102 & 16384 == 0;
                } else {
                    var21 = false;
                }
                var var163: Bool;
                if (var21) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var var111: Int;
                    var111 = cy - 1;
                    var var23: Bool;
                    if (cx >= 0 && cx < lmap9.wid && cy - 1 >= 0 && cy - 1 < lmap9.hei) {
                        if (lmap9.collisions[cx + var111 * lmap9.wid] & 8 != 0) {
                            var var145: Bool;
                            if (cx >= 0 && cx < lmap9.wid && var111 + 1 >= 0 && var111 + 1 < lmap9.hei) {
                                var145 = lmap9.collisions[cx + (var111 + 1) * lmap9.wid] & 1 != 0;
                            } else {
                                var145 = true;
                            }
                            if (var145) {
                                if (cx >= 0 && cx < lmap9.wid && var111 - 1 >= 0 && var111 - 1 < lmap9.hei) {
                                    var23 = lmap9.collisions[cx + (var111 - 1) * lmap9.wid] & 512 != 0;
                                } else {
                                    var23 = false;
                                }
                            } else {
                                var23 = true;
                            }
                        } else {
                            var23 = false;
                        }
                    } else {
                        var23 = false;
                    }
                    var163 = !var23;
                } else {
                    var163 = false;
                }
                var var27: CornerType;
                var type: CornerType;
                if (var163) {
                    var27 = CornerType.TopLeft;
                    type = var27;
                } else {
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    var var184: Bool;
                    if (cx + 1 >= 0 && cx + 1 < lmap10.wid && cy >= 0 && cy < lmap10.hei) {
                        var184 = lmap10.collisions[cx + 1 + cy * lmap10.wid] & 225 == 1;
                    } else {
                        var184 = true;
                    }
                    var var203: Bool;
                    if (var184) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        if (cx >= 0 && cx < lmap4.wid && cy - 1 >= 0 && cy - 1 < lmap4.hei) {
                            var203 = lmap4.collisions[cx + (cy - 1) * lmap4.wid] & 225 == 1;
                        } else {
                            var203 = true;
                        }
                    } else {
                        var203 = false;
                    }
                    var var29: Bool;
                    if (var203) {
                        var lmap11: LevelMap;
                        lmap11 = this.lmap;
                        var var216: Int;
                        if (cx >= 0 && cx < lmap11.wid && cy - 1 >= 0 && cy - 1 < lmap11.hei) {
                            var216 = lmap11.decoGrid[cx + (cy - 1) * lmap11.wid];
                        } else {
                            var216 = 0;
                        }
                        var29 = var216 & 16384 == 0;
                    } else {
                        var29 = false;
                    }
                    var var278: Bool;
                    if (var29) {
                        var lmap12: LevelMap;
                        lmap12 = this.lmap;
                        var var225: Int;
                        var225 = cy - 1;
                        var var30: Bool;
                        if (cx >= 0 && cx < lmap12.wid && cy - 1 >= 0 && cy - 1 < lmap12.hei) {
                            if (lmap12.collisions[cx + var225 * lmap12.wid] & 8 != 0) {
                                var var260: Bool;
                                if (cx >= 0 && cx < lmap12.wid && var225 + 1 >= 0 && var225 + 1 < lmap12.hei) {
                                    var260 = lmap12.collisions[cx + (var225 + 1) * lmap12.wid] & 1 != 0;
                                } else {
                                    var260 = true;
                                }
                                if (var260) {
                                    var30 = cx >= 0 && cx < lmap12.wid && var225 - 1 >= 0 && var225 - 1 < lmap12.hei && lmap12.collisions[cx + (var225 - 1) * lmap12.wid] & 512 != 0;
                                } else {
                                    var30 = true;
                                }
                            } else {
                                var30 = false;
                            }
                        } else {
                            var30 = false;
                        }
                        var278 = !var30;
                    } else {
                        var278 = false;
                    }
                    if (var278) {
                        var27 = CornerType.TopRight;
                        type = var27;
                    } else {
                        var lmap13: LevelMap;
                        lmap13 = this.lmap;
                        var var299: Bool;
                        if (cx - 1 >= 0 && cx - 1 < lmap13.wid && cy >= 0 && cy < lmap13.hei) {
                            var299 = lmap13.collisions[cx - 1 + cy * lmap13.wid] & 225 == 1;
                        } else {
                            var299 = true;
                        }
                        var var318: Bool;
                        if (var299) {
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            if (cx >= 0 && cx < lmap5.wid && cy + 1 >= 0 && cy + 1 < lmap5.hei) {
                                var318 = lmap5.collisions[cx + (cy + 1) * lmap5.wid] & 225 == 1;
                            } else {
                                var318 = true;
                            }
                        } else {
                            var318 = false;
                        }
                        var var34: Bool;
                        if (var318) {
                            var lmap14: LevelMap;
                            lmap14 = this.lmap;
                            var var331: Int;
                            if (cx >= 0 && cx < lmap14.wid && cy + 1 >= 0 && cy + 1 < lmap14.hei) {
                                var331 = lmap14.decoGrid[cx + (cy + 1) * lmap14.wid];
                            } else {
                                var331 = 0;
                            }
                            var34 = var331 & 16384 == 0;
                        } else {
                            var34 = false;
                        }
                        if (var34) {
                            var27 = CornerType.BotLeft;
                            type = var27;
                        } else {
                            var lmap15: LevelMap;
                            lmap15 = this.lmap;
                            var var357: Bool;
                            if (cx + 1 >= 0 && cx + 1 < lmap15.wid && cy >= 0 && cy < lmap15.hei) {
                                var357 = lmap15.collisions[cx + 1 + cy * lmap15.wid] & 225 == 1;
                            } else {
                                var357 = true;
                            }
                            var var35: Bool;
                            if (var357) {
                                var lmap6: LevelMap;
                                lmap6 = this.lmap;
                                var35 = cx < 0 || cx >= lmap6.wid || cy + 1 < 0 || cy + 1 >= lmap6.hei || lmap6.collisions[cx + (cy + 1) * lmap6.wid] & 225 == 1;
                            } else {
                                var35 = false;
                            }
                            var var36: Bool;
                            if (var35) {
                                var lmap16: LevelMap;
                                lmap16 = this.lmap;
                                var var388: Int;
                                if (cx >= 0 && cx < lmap16.wid && cy + 1 >= 0 && cy + 1 < lmap16.hei) {
                                    var388 = lmap16.decoGrid[cx + (cy + 1) * lmap16.wid];
                                } else {
                                    var388 = 0;
                                }
                                var36 = var388 & 16384 == 0;
                            } else {
                                var36 = false;
                            }
                            if (!var36) {
                                continue;
                            }
                            var27 = CornerType.BotRight;
                            type = var27;
                        }
                    }
                }
                var dx: Int;
                dx = 0;
                var dy: Int;
                dy = 0;
                switch (var27) {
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
                var stonePF: Bool;
                stonePF = false;
                wid = 0;
                var valid: Bool;
                valid = true;
                while (valid) {
                    if (wid >= 8) {
                        break;
                    }
                    wid++;
                    var tx: Int;
                    tx = cx + wid * dx;
                    var lmap17: LevelMap;
                    lmap17 = this.lmap;
                    var var441: Bool;
                    if (!(tx < 0 || tx >= lmap17.wid || cy < 0 || cy >= lmap17.hei || lmap17.collisions[tx + cy * lmap17.wid] & 225 == 1)) {
                        var lmap18: LevelMap;
                        lmap18 = this.lmap;
                        var441 = tx < 0 || tx >= lmap18.wid || cy - dy < 0 || cy - dy >= lmap18.hei || lmap18.collisions[tx + (cy - dy) * lmap18.wid] & 225 == 1;
                    } else {
                        var441 = false;
                    }
                    var var497: Bool;
                    if (var441) {
                        var lmap19: LevelMap;
                        lmap19 = this.lmap;
                        var var443: Int;
                        var443 = cy - dy;
                        var var495: Bool;
                        if (tx >= 0 && tx < lmap19.wid && cy - dy >= 0 && cy - dy < lmap19.hei) {
                            if (lmap19.collisions[tx + var443 * lmap19.wid] & 8 != 0) {
                                if (tx < 0 || tx >= lmap19.wid || var443 + 1 < 0 || var443 + 1 >= lmap19.hei || lmap19.collisions[tx + (var443 + 1) * lmap19.wid] & 1 != 0) {
                                    var495 = tx >= 0 && tx < lmap19.wid && var443 - 1 >= 0 && var443 - 1 < lmap19.hei && lmap19.collisions[tx + (var443 - 1) * lmap19.wid] & 512 != 0;
                                } else {
                                    var495 = true;
                                }
                            } else {
                                var495 = false;
                            }
                        } else {
                            var495 = false;
                        }
                        var497 = !var495;
                    } else {
                        var497 = false;
                    }
                    if (var497) {
                        var lmap20: LevelMap;
                        lmap20 = this.lmap;
                        var var510: Int;
                        if (tx >= 0 && tx < lmap20.wid && cy - dy >= 0 && cy - dy < lmap20.hei) {
                            var510 = lmap20.decoGrid[tx + (cy - dy) * lmap20.wid];
                        } else {
                            var510 = 0;
                        }
                        valid = var510 & 16384 == 0;
                    } else {
                        valid = false;
                    }
                    if (!stonePF) {
                        var lmap21: LevelMap;
                        lmap21 = this.lmap;
                        var var531: Int;
                        if (tx >= 0 && tx < lmap21.wid && cy - 1 >= 0 && cy - 1 < lmap21.hei) {
                            var531 = lmap21.decoGrid[tx + (cy - 1) * lmap21.wid];
                        } else {
                            var531 = 0;
                        }
                        stonePF = var531 & 1048576 != 0;
                    } else {
                        stonePF = true;
                    }
                }
                hei = 0;
                valid = true;
                while (valid) {
                    if (hei >= 8) {
                        break;
                    }
                    hei++;
                    var ty: Int;
                    ty = cy + hei * dy;
                    var lmap22: LevelMap;
                    lmap22 = this.lmap;
                    if (!(cx < 0 || cx >= lmap22.wid || ty < 0 || ty >= lmap22.hei || lmap22.collisions[cx + ty * lmap22.wid] & 225 == 1)) {
                        var lmap23: LevelMap;
                        lmap23 = this.lmap;
                        valid = cx - dx < 0 || cx - dx >= lmap23.wid || ty < 0 || ty >= lmap23.hei || lmap23.collisions[cx - dx + ty * lmap23.wid] & 225 == 1;
                    } else {
                        valid = false;
                    }
                }
                this.renderFrontCorner(type, cx, cy, wid, hei, this.useStonePlatform && stonePF);
            }
        }
    }

    public function renderFrontCorner(type: CornerType, cx: Int, cy: Int, wid: Int, hei: Int, stonePF: Bool): Void {
    }

    public function renderFrontWalls(): Void {
    }

    public function renderSlopes(): Void {
    }

    public function renderFrontVegetation(): Void {
    }

    public function renderStructures(): Void {
    }

    public function renderFakeBlackWalls(): Void {
    }

    public function renderGroundSmoke(): Void {
    }

    public function renderWaterPools(): Void {
    }

    public function addCliffLights(): Void {
    }

    public function renderWallTransitions(): Void {
    }

    public function decorateRoom(r: Room): Void {
        var m: Marker;
        var m: Marker = null;
        var var7: Int;
        for (m_it in r.getMarkersOfType("DisableDecorator")) {
            m = m_it;
            var var37: Int;
            var37 = r.x + m.cx;
            var7 = r.y;
            this.disableDecoratorAt(var37, r.y + m.cy, m.width, m.height, m.customId != null && m.customId.indexOf("noStamp", null) > -1);
        }
        var m: Marker = null;
        for (m_it in r.getMarkersOfType("Examinable")) {
            m = m_it;
            var var46: Int;
            var46 = r.x + m.cx;
            var7 = r.y;
            var7 = r.y + m.cy;
            var7 -= 2;
            var var17: Int;
            var17 = m.width;
            var17 = m.width + 6;
            var mHeight: Int;
            mHeight = m.height;
            this.disableDecoratorAt(var46 - 3, var7, var17, m.height + 4);
        }
        var m: Marker = null;
        for (m_it in r.getMarkersOfType("BreakableGround")) {
            m = m_it;
            var var57: Int;
            var57 = r.x + m.cx;
            var7 = r.y;
            this.disableDecoratorAt(var57, r.y + m.cy, m.width, m.height);
        }
        m = r.getMarker("SpecialEquipment", null, false);
        if (m != null) {
            if (r.rType != "Entrance" && r.rType != "Exit") {
                this.disableDecoratorAt(r.x + m.cx, r.y + m.cy, m.width, m.height);
            } else {
                this.disableDecoratorAt(r.x + m.cx + (m.width >> 1) - 5, r.y + m.cy + m.height - 5, 10, 5);
            }
        }
        var m: Marker = null;
        for (m_it in r.getMarkersOfType("ZDoor")) {
            m = m_it;
            var var97: Int;
            var97 = r.x + m.cx;
            var rY: Int;
            rY = r.y;
            this.disableDecoratorAt(var97, r.y + m.cy, m.width, m.height);
        }
        m = r.getMarker("EliteShrine", null, false);
        if (m != null) {
            this.disableDecoratorAt(r.x + m.cx, r.y + m.cy, m.width, m.height);
        }
        if (r.rType == "Shop" || r.rType == "ShopMimic") {
            m = r.getMarker("SpecialEquipment", null, false);
            if (m != null) {
                this.disableDecoratorAt(r.x + m.cx, r.y + m.cy, m.width, m.height);
            }
        }
    }

    public function decorateZone(z: DecoZone): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var animatedLightsLength: Int = this.animatedLights.length;
        for (i in 0...animatedLightsLength) {
            var al: AnimatedLight;
            al = this.animatedLights[i];
            var q1: Float;
            q1 = (Math.cos(this.ftime * 0.05 + i) + 1.0) * 0.5;
            var q2: Float;
            q2 = Math.random();
            al.light.shader.intensity__ = al.intensity + q1 * 0.1 + q2 * 0.06 + 0.16;
        }
        if (this.camFogShader != null) {
            var camFogShaderCameraPos__: h3d.Vector = this.camFogShader.cameraPos__;
            camFogShaderCameraPos__.x = this.level.viewport.x;
            camFogShaderCameraPos__.y = this.level.viewport.y;
            camFogShaderCameraPos__.z = 0.0;
            camFogShaderCameraPos__.w = 1.0;
        }
        this.updateLoreDecos();
    }

    public function updateLoreDecos(): Void {
        for (deco in this.customDecos) {
            if (deco.sprite != null) {
                var decoSprite: HSprite;
                decoSprite = deco.sprite;
                var levelViewport: Viewport;
                levelViewport = this.level.viewport;
                var bounds: h2d.col.Bounds;
                bounds = deco.sprite.getBounds(deco.sprite.parent, this.cullingBounds);
                var var16: Bool;
                if (bounds == null) {
                    var16 = false;
                } else {
                    var xMin2: Float;
                    xMin2 = bounds.xMin;
                    var yMin2: Float;
                    yMin2 = bounds.yMin;
                    var16 = !(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < xMin2) && !(xMin2 + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < yMin2) && !(yMin2 + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - (cast 100));
                }
                decoSprite.set_visible(var16);
            }
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.groupBackWalls.dispose();
        this.groupBackWallProps.dispose();
        this.groupBackWallProps2.dispose();
        this.groupBackProps.dispose();
        this.groupMainProps.dispose();
        this.groupMainPropsTop.dispose();
        this.groupGameplayProps.dispose();
        this.groupBgFilterProps.dispose();
        this.groupFrontWalls.dispose();
        this.groupFrontWallProps.dispose();
        var tgSmoke2: h2d.TileGroup = this.tgSmoke;
        if (tgSmoke2 != null && tgSmoke2.parent != null) {
            tgSmoke2.parent.removeChild(tgSmoke2);
        }
        var sbAddProps2: HSpriteBatch = this.sbAddProps;
        if (sbAddProps2 != null && sbAddProps2.parent != null) {
            sbAddProps2.parent.removeChild(sbAddProps2);
        }
        var sbLevelPropsFront2: HSpriteBatch = this.sbLevelPropsFront;
        if (sbLevelPropsFront2 != null && sbLevelPropsFront2.parent != null) {
            sbLevelPropsFront2.parent.removeChild(sbLevelPropsFront2);
        }
        for (p in this.parallaxes) {
            if (p != null && p.parent != null) {
                p.parent.removeChild(p);
            }
        }
        for (l in this.lights) {
            if (l != null && l.parent != null) {
                l.parent.removeChild(l);
            }
        }
    }

    public function addTile(group: StaticGeometryGroup, spriteName: String, casePosX: Int, casePosY: Int, caseRatioX: Null<Float> = 0.0, caseRatioY: Null<Float> = 0.0, pivotX: Null<Float> = 0.0, pivotY: Null<Float> = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), flipMode: TileFlipMode, offset: String, overBgFilter: Null<Bool>): h2d.Tile {
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        if (offset == null) {
            offset = "";
        }
        if (overBgFilter == null) {
            overBgFilter = false;
        }
        var pixelPosX: Int = Std.int((casePosX + cast(caseRatioX, Float)) * 24.0);
        var pixelPosY: Int = Std.int((casePosY + cast(caseRatioY, Float)) * 24.0);
        return this.addRandomPixelTile(group, spriteName, pixelPosX, pixelPosY, pivotX, pivotY, setFlags, abortFlags, onBounds, flipMode, offset, null, overBgFilter);
    }

    public function addTileAtFrame(group: StaticGeometryGroup, spriteName: String, casePosX: Int, casePosY: Int, frame: Int, caseRatioX: Null<Float> = 0.0, caseRatioY: Null<Float> = 0.0, pivotX: Null<Float> = 0.0, pivotY: Null<Float> = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), flipMode: TileFlipMode, offset: String, overBgFilter: Null<Bool>): h2d.Tile {
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        if (offset == null) {
            offset = "";
        }
        if (overBgFilter == null) {
            overBgFilter = false;
        }
        var pixelPosX: Int = Std.int((casePosX + cast(caseRatioX, Float)) * 24.0);
        var pixelPosY: Int = Std.int((casePosY + cast(caseRatioY, Float)) * 24.0);
        var t: h2d.Tile = group.getTile(spriteName, frame, pivotX, pivotY, flipMode);
        return this.addPixelTile(group, t, pixelPosX, pixelPosY, setFlags, abortFlags, null, onBounds, offset, overBgFilter);
    }

    public function addRotatedTileAtFrame(group: StaticGeometryGroup, spriteName: String, casePosX: Int, casePosY: Int, frame: Int, caseRatioX: Null<Float> = 0.0, caseRatioY: Null<Float> = 0.0, pivotX: Null<Float> = 0.0, pivotY: Null<Float> = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, flipMode: TileFlipMode, rotationAngle: Null<Float>, overBgFilter: Null<Bool>): h2d.Tile {
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        if (rotationAngle == null) {
            rotationAngle = 0.0;
        }
        if (overBgFilter == null) {
            overBgFilter = false;
        }
        var pixelPosX: Int = Std.int((casePosX + cast(caseRatioX, Float)) * 24.0);
        var pixelPosY: Int = Std.int((casePosY + cast(caseRatioY, Float)) * 24.0);
        var t: h2d.Tile = group.getTile(spriteName, frame, pivotX, pivotY, flipMode);
        if (t == null) {
            return null;
        }
        return this.addPixelRotatedTile(group, t, pixelPosX, pixelPosY, setFlags, abortFlags, null, cast(rotationAngle, Float), overBgFilter);
    }

    public function addRandomPixelTile(group: StaticGeometryGroup, spriteName: String, pixelPosX: Float, pixelPosY: Float, pivotX: Null<Float> = 0.0, pivotY: Null<Float> = 0.0, setFlags: Null<Int>, abortFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), flipMode: TileFlipMode, offset: String, rotationAngle: Null<Float>, overBgFilter: Null<Bool>): h2d.Tile {
        if (flipMode == null) {
            flipMode = TileFlipMode.None;
        }
        if (offset == null) {
            offset = "";
        }
        if (rotationAngle == null) {
            rotationAngle = 0.0;
        }
        if (overBgFilter == null) {
            overBgFilter = false;
        }
        var t: h2d.Tile = group.getTileRandom(spriteName, pivotX, pivotY, this.rng.random, flipMode, !(Main.ME != null && Main.ME.options.noBlood == false));
        if (t == null) {
            return null;
        }
        return this.addPixelTile(group, t, pixelPosX, pixelPosY, setFlags, abortFlags, null, onBounds, offset, overBgFilter);
    }

    public function addPixelTile(group: StaticGeometryGroup, t: h2d.Tile, pixelPosX: Float, pixelPosY: Float, setFlags: Null<Int>, abortFlags: Null<Int>, requiredFlags: Null<Int>, onBounds: ((Int, Int, Int, Int, Float, Float, Float, Float) -> Void), offset: String = "", overBgFilter: Null<Bool> = false): h2d.Tile {
        if (setFlags != null || abortFlags != null || requiredFlags != null || onBounds != null) {
            var pxmin: Float = pixelPosX + t.dx;
            var pymin: Float = pixelPosY + t.dy;
            var pxmax: Float = pixelPosX + t.dx + t.width;
            var pymax: Float = pixelPosY + t.dy + t.height;
            var xmin: Int = Math.floor(pxmin / 24.0);
            var ymin: Int = Math.floor(pymin / 24.0);
            var xmax: Int = Math.ceil(pxmax / 24.0);
            var ymax: Int = Math.ceil(pymax / 24.0);
            if (xmin < 0) {
                xmin = 0;
            }
            if (ymin < 0) {
                ymin = 0;
            }
            if (this.lmap.wid < xmax) {
                xmax = this.lmap.wid;
            }
            if (this.lmap.hei < ymax) {
                ymax = this.lmap.hei;
            }
            if (abortFlags != null) {
                for (cy in ymin...ymax) {
                    for (cx in xmin...xmax) {
                        var lmap2: LevelMap;
                        lmap2 = this.lmap;
                        var var75: Int;
                        if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                            var75 = lmap2.decoGrid[cx + cy * lmap2.wid];
                        } else {
                            var75 = 0;
                        }
                        if (var75 & cast(abortFlags, Int) != 0) {
                            return null;
                        }
                    }
                }
            }
            if (requiredFlags != null) {
                for (cy in ymin...ymax) {
                    for (cx in xmin...xmax) {
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var var95: Int;
                        if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                            var95 = lmap3.decoGrid[cx + cy * lmap3.wid];
                        } else {
                            var95 = 0;
                        }
                        if (var95 & cast(requiredFlags, Int) == 0) {
                            return null;
                        }
                    }
                }
            }
            if (onBounds != null) {
                onBounds(xmin, xmax, ymin, ymax, pxmin, pxmax, pymin, pymax);
            }
            if (setFlags != null) {
                for (cy in ymin...ymax) {
                    for (cx in xmin...xmax) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        var decoGrid2: Array<Int>;
                        decoGrid2 = lmap4.decoGrid;
                        var wid3: Int;
                        wid3 = lmap4.wid;
                        var var111: Int;
                        var111 = cx + cy * lmap4.wid;
                        var wid2: Int;
                        wid2 = lmap4.wid;
                        decoGrid2[var111] = lmap4.decoGrid[cx + cy * lmap4.wid] | cast(setFlags, Int);
                    }
                }
            }
        }
        if (offset == "BottomLeft") {
            pixelPosY -= t.height - 24 + t.dy;
        } else {
            if (offset == "BottomRight") {
                pixelPosY -= t.height - 24 + t.dy;
                pixelPosX -= t.width + t.dx;
            } else {
                if (offset == "TopRight") {
                    pixelPosY -= t.dy;
                    pixelPosX -= t.width + t.dx - 24;
                } else {
                    if (offset == "TopLeft") {
                        pixelPosY -= t.dy;
                    }
                }
            }
        }
        group.add(Std.int(pixelPosX), Std.int(pixelPosY), t);
        if (cast(overBgFilter, Bool)) {
            this.addPixelTile(this.groupBgFilterProps, t, pixelPosX, pixelPosY, setFlags, abortFlags, requiredFlags, onBounds, offset, null);
        }
        return t;
    }

    public function addPixelRotatedTile(group: StaticGeometryGroup, t: h2d.Tile, pixelPosX: Float, pixelPosY: Float, setFlags: Null<Int>, abortFlags: Null<Int>, requiredFlags: Null<Int>, rotationAngle: Float, overBgFilter: Null<Bool> = false): h2d.Tile {
        var firstPoint: { var x: Int; var y: Int; };
        var secondPoint: { var x: Int; var y: Int; };
        var secondPointY: Int;
        var iterator2: { function hasNext(): Bool; function next(): { var x: Int; var y: Int; }; };
        var lmap2: LevelMap;
        var pX: Int;
        var pY: Int;
        var var183: Int;
        var lmap3: LevelMap;
        var pX2: Int;
        var pY2: Int;
        var var206: Int;
        var lmap4: LevelMap;
        var pX3: Int;
        var pY3: Int;
        var decoGrid2: Array<Int>;
        var wid2: Int;
        var var225: Int;
        var wid3: Int;
        if (setFlags != null || abortFlags != null || requiredFlags != null) {
            var rotatedAx: Float = pixelPosX + t.dx * Math.cos(rotationAngle) - t.dy * Math.sin(rotationAngle);
            var rotatedAy: Float = pixelPosY + t.dx * Math.sin(rotationAngle) + t.dy * Math.cos(rotationAngle);
            var rotatedBx: Float = pixelPosX + (t.dx + t.width) * Math.cos(rotationAngle) - t.dy * Math.sin(rotationAngle);
            var rotatedBy: Float = pixelPosY + (t.dx + t.width) * Math.sin(rotationAngle) + t.dy * Math.cos(rotationAngle);
            var rotatedCx: Float = pixelPosX + t.dx * Math.cos(rotationAngle) - (t.dy + t.height) * Math.sin(rotationAngle);
            var rotatedCy: Float = pixelPosY + t.dx * Math.sin(rotationAngle) + (t.dy + t.height) * Math.cos(rotationAngle);
            var rotatedDx: Float = pixelPosX + (t.dx + t.width) * Math.cos(rotationAngle) - (t.dy + t.height) * Math.sin(rotationAngle);
            var rotatedDy: Float = pixelPosY + (t.dx + t.width) * Math.sin(rotationAngle) + (t.dy + t.height) * Math.cos(rotationAngle);
            var cax: Int = Std.int(rotatedAx * 0.041666666666666664);
            var cay: Int = Std.int(rotatedAy * 0.041666666666666664);
            var cbx: Int = Std.int(rotatedBx * 0.041666666666666664);
            var cby: Int = Std.int(rotatedBy * 0.041666666666666664);
            var ccx: Int = Std.int(rotatedCx * 0.041666666666666664);
            var ccy: Int = Std.int(rotatedCy * 0.041666666666666664);
            var cdx: Int = Std.int(rotatedDx * 0.041666666666666664);
            var cdy: Int = Std.int(rotatedDy * 0.041666666666666664);
            var overlappedCells: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
            var firstLine: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(cbx, cby, cdx, cdy, true);
            var secondLine: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(cax, cay, ccx, ccy, true);
            var firstLineLength: Int = firstLine.length;
            for (i in 0...firstLineLength) {
                if (i >= secondLine.length) {
                    break;
                }
                firstPoint = firstLine[i];
                secondPoint = secondLine[i];
                secondPointY = secondPoint.y;
                iterator2 = (cast Bresenham.getFatLine(firstPoint.x, firstPoint.y, secondPoint.x, secondPoint.y, null) : { function iterator(): { function hasNext(): Bool; function next(): { var x: Int; var y: Int; }; }; }).iterator();
                while (iterator2.hasNext()) {
                    overlappedCells.push(cast iterator2.next());
                }
            }
            if (abortFlags != null) {
                for (p in overlappedCells) {
                    lmap2 = this.lmap;
                    pX = p.x;
                    pY = p.y;
                    if (pX >= 0 && pX < lmap2.wid && pY >= 0 && pY < lmap2.hei) {
                        var183 = lmap2.decoGrid[pX + pY * lmap2.wid];
                    } else {
                        var183 = 0;
                    }
                    if (var183 & cast(abortFlags, Int) != 0) {
                        return null;
                    }
                }
            }
            if (requiredFlags != null) {
                for (p in overlappedCells) {
                    lmap3 = this.lmap;
                    pX2 = p.x;
                    pY2 = p.y;
                    if (pX2 >= 0 && pX2 < lmap3.wid && pY2 >= 0 && pY2 < lmap3.hei) {
                        var206 = lmap3.decoGrid[pX2 + pY2 * lmap3.wid];
                    } else {
                        var206 = 0;
                    }
                    if (var206 & cast(requiredFlags, Int) == 0) {
                        return null;
                    }
                }
            }
            if (setFlags != null) {
                for (p in overlappedCells) {
                    lmap4 = this.lmap;
                    pX3 = p.x;
                    pY3 = p.y;
                    decoGrid2 = lmap4.decoGrid;
                    wid2 = lmap4.wid;
                    var225 = pX3 + pY3 * lmap4.wid;
                    wid3 = lmap4.wid;
                    decoGrid2[var225] = lmap4.decoGrid[pX3 + pY3 * lmap4.wid] | cast(setFlags, Int);
                }
            }
        }
        var var240: Int = Std.int(pixelPosX);
        var var241: Int = Std.int(pixelPosY);
        if (t == null) {
            tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
        } else {
            var objectFromTile: h2d.TileGroup = group.getObjectFromTile(t);
            if (objectFromTile != null) {
                objectFromTile.content.addTransform(var240, var241, 1.0, 1.0, rotationAngle, objectFromTile.curColor, t);
            }
        }
        if (cast(overBgFilter, Bool)) {
            this.addPixelRotatedTile(this.groupBgFilterProps, t, pixelPosX, pixelPosY, setFlags, abortFlags, requiredFlags, rotationAngle, null);
        }
        return t;
    }

    public function hfill(group: StaticGeometryGroup, deck: RandDeck, cx: Int, cy: Int, cwid: Int, density: Float = 1.0): Void {
        var targetWid: Int = cwid * 24;
        var curWid: Int = 0;
        var t: h2d.Tile;
        var tiles: Array<{ var t: h2d.Tile; var w: Int; }> = ([] : Array<{ var t: h2d.Tile; var w: Int; }>);
        while (true) {
            t = deck.peek();
            if (targetWid < curWid + t.width) {
                break;
            }
            curWid += t.width;
            var rng2: Rand = this.rng;
            var var35: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var35;
            var var19: h2d.Tile;
            if (density >= ((Std.int(var35) & 1073741823) : Int) % 10007 / 10007.0) {
                var19 = deck.pop();
            } else {
                var19 = null;
            }
            tiles.push({ t: var19, w: t.width });
            var lt: { var t: h2d.Tile; var w: Int; };
            lt = tiles[tiles.length - 1];
            if (lt.t != null && lt.t != t) {
                throw "nope";
            }
        }
        var offset: Int = Std.int((targetWid - curWid) * 0.5);
        var tx: Int = cx * 24 + offset;
        var ty: Int = (cy + 1) * 24;
        for (t1 in tiles) {
            if (t1.t != null) {
                group.add(tx, ty, t1.t);
            }
            tx += t1.w;
        }
    }

    public function addFX(k: String, cx: Int, cy: Int, xr: Float, yr: Float): HSpriteBE {
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps2: HSpriteBatch = this.sbAddProps;
        var var11: Null<Int> = 0;
        var var13: Null<Float> = xr;
        var var14: Null<Float> = yr;
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var11 == null) {
            var11 = 0;
        }
        if (sbAddProps2.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps2.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbAddProps2, assetsFx, k, var11);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var13, Float);
        pivot2.centerFactorY = cast(var14, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        var var47: Float = Std.int((cx + xr) * 24.0);
        var var51: Int = Std.int((cy + yr) * 24.0);
        hSpriteBE.x = var47;
        hSpriteBE.y = var51;
        return hSpriteBE;
    }

    public function addLight(x: Float, y: Float, col: Int, radiusCase: Float, intensity: Float, decayStart: Null<Float> = 0.55, animated: Null<Bool> = false): PointLight {
        var l: PointLight = new PointLight(null);
        this.level.scroller.addChildAt(l, Const.DP_ROOM_BACK_FX);
        this.lights.push(l);
        l.posChanged = true;
        l.x = x;
        l.posChanged = true;
        l.y = y;
        l.setColor(col);
        l.shader.intensity__ = intensity;
        l.set_range(radiusCase * 24.0);
        l.shader.decayStart__ = cast(decayStart, Float);
        l.depth = 0.25;
        if (cast(animated, Bool)) {
            this.animatedLights.push(new AnimatedLight(l));
        }
        return l;
    }

    public function addDecoLight(x: Float, y: Float, kind: String, radius: Float = -1.0): PointLight {
        var l: PointLight = new PointLight(null);
        this.level.scroller.addChildAt(l, Const.DP_ROOM_BACK_FX);
        l.posChanged = true;
        l.x = x;
        l.posChanged = true;
        l.y = y;
        this.applyLightConf(l, kind, radius);
        this.lights.push(l);
        return l;
    }

    public function disableDecoratorAt(cx: Int, cy: Int, wid: Int = 1, hei: Int = 1, noStamp: Bool = false): Void {
        var var11: Int = cy + hei;
        for (y in cy...var11) {
            var var14: Int;
            var14 = cx + wid;
            for (x in cx...var14) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var wid2: Int;
                wid2 = lmap2.wid;
                var var16: Int;
                var16 = x + y * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                decoGrid2[var16] = decoGrid2[var16] | 2;
                if (noStamp) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var35: Int;
                    var35 = x + y * lmap3.wid;
                    var decoGrid3: Array<Int>;
                    decoGrid3 = lmap3.decoGrid;
                    decoGrid3[var35] = decoGrid3[var35] | 8388608;
                }
            }
        }
    }

    public function createParallaxBatch(t: h2d.Tile, layer: Int): ParallaxBatch {
        var p: ParallaxBatch = new ParallaxBatch(t, this.lmap.bounds, this.level.viewport, null);
        this.parallaxes.push(p);
        this.level.scroller.addChildAt(p, layer);
        p.hasRotationScale = false;
        return p;
    }

    public function createParallaxGroup(t: h2d.Tile, layer: Int, scrollX: Null<Float> = 1.0, scrollY: Null<Float> = 1.0): ParallaxGroup {
        var p: ParallaxGroup = new ParallaxGroup(t, this.lmap.bounds, this.level.viewport, scrollX, scrollY, null, null, null, null, null);
        this.parallaxes.push(p);
        this.level.scroller.addChildAt(p, layer);
        return p;
    }

    public function createParallax(layer: Int, scrollX: Null<Float> = 1.0, scrollY: Null<Float> = 1.0): Parallax {
        var p: Parallax = new Parallax(this.lmap.bounds, this.level.viewport, null, null);
        p.scrollX = cast(scrollX, Float);
        p.scrollY = cast(scrollY, Float);
        this.parallaxes.push(p);
        this.level.scroller.addChildAt(p, layer);
        return p;
    }

    public function removeShaderIfExists(obj: h2d.Drawable, stype: Class<Dynamic>): Void {
        var s: hxsl.Shader = obj.getShader(stype);
        if (s != null) {
            obj.removeShader(s);
        }
    }

    public function getLayerConf(layer: String): { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } {
        var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = null;
        var layers: Array<{ @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; }> = this.lmap.biome.layers;
        var i: Int = 0;
        while (i < layers.length) {
            var e: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = layers[i++];
            if (e.layer == layer) {
                cfg = e;
                break;
            }
        }
        return cfg;
    }

    public function applyLayerConf(obj: h2d.Drawable, layer: String, allowAlpha: Bool = false, ratio: Float = 0.5): Void {
        var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = this.getLayerConf(layer);
        if (cfg == null) {
            return;
        }
        this.removeShaderIfExists(obj, DirLighted);
        this.removeShaderIfExists(obj, DefLighted);
        this.removeShaderIfExists(obj, DirLight);
        var cfgLightType: Int = cfg.lightType;
        switch (cfgLightType) {
            case 0:
            case 1:
                if (!allowAlpha) {
                    (cast obj.addShader(new DefLighted(cfg.lightDepth)) : DefLighted);
                    obj.blendMode = h2d.BlendMode.None;
                }
            case 2:
                (cast obj.addShader(new DirLighted()) : DirLighted);
        }
        this.removeShaderIfExists(obj, GradientMap);
        if (cfg.gradientName != null) {
            (cast obj.addShader(new GradientMap(hxd.Res.load("gradients/" + cfg.gradientName + ".png").toTexture(), cfg.gradientScale, ratio)) : GradientMap);
        }
    }

    public function applyLightConf(l: PointLight, kind: String, radius: Float = -1.0): Void {
        var conf: { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; } = Data.lightConf.byId.get(kind);
        l.setColor(conf.color);
        var confIntensity: Dynamic = conf.intensity;
        var var17: Float;
        if (confIntensity == null) {
            var17 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(confIntensity);
            switch (typeof2) {
                case TInt, TFloat:
                    var17 = cast(confIntensity, Float);
                case TBool:
                    var17 = (cast(confIntensity, Bool) == true ? 1.0 : 0.0);
                case TClass(var23):
                    if (var23 != hl.types.ArrayBase) {
                        if (var23 != String) {
                            var17 = 0.0;
                        } else {
                            var var39: String;
                            if (confIntensity == null) {
                                var39 = null;
                            } else {
                                var39 = Std.string(confIntensity);
                            }
                            var17 = cast(Std.parseInt("0x" + var39.substr(1, 999)), Int);
                        }
                    } else {
                        var var26: Array<Float>;
                        var26 = confIntensity;
                        if (var26.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var73: Float;
                                var73 = var26[0];
                                var var31: Float;
                                if (null == null) {
                                    var31 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var83: Float;
                                    var83 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var83;
                                    var31 = 0.9 + ((Std.int(var83) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var95: Float;
                                var95 = var73 * var31;
                                var var108: Float;
                                if (Type.typeof(var26[0]) == Type.ValueType.TInt) {
                                    var108 = Std.int((var95 > 0.0 ? var95 + 0.5 : (var95 < 0.0 ? var95 - 0.5 : 0.0)));
                                } else {
                                    var108 = var95;
                                }
                                var17 = var108;
                            } else {
                                var17 = var26[0];
                            }
                        } else {
                            if (false) {
                                var17 = (var26[0] + var26[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var126: Float;
                                    var126 = var26[0];
                                    var17 = var126 + Math.random() * (var26[1] - var126);
                                } else {
                                    var var142: Float;
                                    var142 = var26[0];
                                    var var150: Float;
                                    var150 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var150;
                                    var17 = var142 + ((Std.int(var150) & 1073741823) : Int) % 10007 / 10007.0 * (var26[1] - var142);
                                }
                            }
                        }
                    }
                default:
                    var17 = 0.0;
            }
        }
        l.shader.intensity__ = var17;
        var confDecayStart: Dynamic = conf.decayStart;
        var var179: Float;
        if (confDecayStart == null) {
            var179 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(confDecayStart);
            switch (typeof3) {
                case TInt, TFloat:
                    var179 = cast(confDecayStart, Float);
                case TBool:
                    var179 = (cast(confDecayStart, Bool) == true ? 1.0 : 0.0);
                case TClass(var187):
                    if (var187 != hl.types.ArrayBase) {
                        if (var187 != String) {
                            var179 = 0.0;
                        } else {
                            var var308: String;
                            if (confDecayStart == null) {
                                var308 = null;
                            } else {
                                var308 = Std.string(confDecayStart);
                            }
                            var179 = cast(Std.parseInt("0x" + var308.substr(1, 999)), Int);
                        }
                    } else {
                        var var191: Array<Float>;
                        var191 = confDecayStart;
                        if (var191.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var204: Float;
                                var204 = var191[0];
                                var var213: Float;
                                if (null == null) {
                                    var213 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var218: Float;
                                    var218 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var218;
                                    var213 = 0.9 + ((Std.int(var218) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var231: Float;
                                var231 = var204 * var213;
                                var var247: Float;
                                if (Type.typeof(var191[0]) == Type.ValueType.TInt) {
                                    var247 = Std.int((var231 > 0.0 ? var231 + 0.5 : (var231 < 0.0 ? var231 - 0.5 : 0.0)));
                                } else {
                                    var247 = var231;
                                }
                                var179 = var247;
                            } else {
                                var179 = var191[0];
                            }
                        } else {
                            if (false) {
                                var179 = (var191[0] + var191[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var265: Float;
                                    var265 = var191[0];
                                    var179 = var265 + Math.random() * (var191[1] - var265);
                                } else {
                                    var var281: Float;
                                    var281 = var191[0];
                                    var var289: Float;
                                    var289 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var289;
                                    var179 = var281 + ((Std.int(var289) & 1073741823) : Int) % 10007 / 10007.0 * (var191[1] - var281);
                                }
                            }
                        }
                    }
                default:
                    var179 = 0.0;
            }
        }
        l.shader.decayStart__ = var179;
        var confDecayPower: Dynamic = conf.decayPower;
        var var322: Float;
        if (confDecayPower == null) {
            var322 = 0.0;
        } else {
            var typeof4: Type.ValueType = Type.typeof(confDecayPower);
            switch (typeof4) {
                case TInt, TFloat:
                    var322 = cast(confDecayPower, Float);
                case TBool:
                    var322 = (cast(confDecayPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var330):
                    if (var330 != hl.types.ArrayBase) {
                        if (var330 != String) {
                            var322 = 0.0;
                        } else {
                            var var451: String;
                            if (confDecayPower == null) {
                                var451 = null;
                            } else {
                                var451 = Std.string(confDecayPower);
                            }
                            var322 = cast(Std.parseInt("0x" + var451.substr(1, 999)), Int);
                        }
                    } else {
                        var var334: Array<Float>;
                        var334 = confDecayPower;
                        if (var334.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var347: Float;
                                var347 = var334[0];
                                var var356: Float;
                                if (null == null) {
                                    var356 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var361: Float;
                                    var361 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var361;
                                    var356 = 0.9 + ((Std.int(var361) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var374: Float;
                                var374 = var347 * var356;
                                var var390: Float;
                                if (Type.typeof(var334[0]) == Type.ValueType.TInt) {
                                    var390 = Std.int((var374 > 0.0 ? var374 + 0.5 : (var374 < 0.0 ? var374 - 0.5 : 0.0)));
                                } else {
                                    var390 = var374;
                                }
                                var322 = var390;
                            } else {
                                var322 = var334[0];
                            }
                        } else {
                            if (false) {
                                var322 = (var334[0] + var334[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var408: Float;
                                    var408 = var334[0];
                                    var322 = var408 + Math.random() * (var334[1] - var408);
                                } else {
                                    var var424: Float;
                                    var424 = var334[0];
                                    var var432: Float;
                                    var432 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var432;
                                    var322 = var424 + ((Std.int(var432) & 1073741823) : Int) % 10007 / 10007.0 * (var334[1] - var424);
                                }
                            }
                        }
                    }
                default:
                    var322 = 0.0;
            }
        }
        l.shader.decayPower__ = var322;
        var confRadius: Dynamic = conf.radius;
        var var465: Float;
        if (confRadius == null) {
            var465 = 0.0;
        } else {
            var typeof5: Type.ValueType = Type.typeof(confRadius);
            switch (typeof5) {
                case TInt, TFloat:
                    var465 = cast(confRadius, Float);
                case TBool:
                    var465 = (cast(confRadius, Bool) == true ? 1.0 : 0.0);
                case TClass(var473):
                    if (var473 != hl.types.ArrayBase) {
                        if (var473 != String) {
                            var465 = 0.0;
                        } else {
                            var var594: String;
                            if (confRadius == null) {
                                var594 = null;
                            } else {
                                var594 = Std.string(confRadius);
                            }
                            var465 = cast(Std.parseInt("0x" + var594.substr(1, 999)), Int);
                        }
                    } else {
                        var var477: Array<Float>;
                        var477 = confRadius;
                        if (var477.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var490: Float;
                                var490 = var477[0];
                                var var499: Float;
                                if (null == null) {
                                    var499 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var504: Float;
                                    var504 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var504;
                                    var499 = 0.9 + ((Std.int(var504) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var517: Float;
                                var517 = var490 * var499;
                                var var533: Float;
                                if (Type.typeof(var477[0]) == Type.ValueType.TInt) {
                                    var533 = Std.int((var517 > 0.0 ? var517 + 0.5 : (var517 < 0.0 ? var517 - 0.5 : 0.0)));
                                } else {
                                    var533 = var517;
                                }
                                var465 = var533;
                            } else {
                                var465 = var477[0];
                            }
                        } else {
                            if (false) {
                                var465 = (var477[0] + var477[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var551: Float;
                                    var551 = var477[0];
                                    var465 = var551 + Math.random() * (var477[1] - var551);
                                } else {
                                    var var567: Float;
                                    var567 = var477[0];
                                    var var575: Float;
                                    var575 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var575;
                                    var465 = var567 + ((Std.int(var575) & 1073741823) : Int) % 10007 / 10007.0 * (var477[1] - var567);
                                }
                            }
                        }
                    }
                default:
                    var465 = 0.0;
            }
        }
        l.set_range(var465);
        var confDepth: Dynamic = conf.depth;
        var var607: Float;
        if (confDepth == null) {
            var607 = 0.0;
        } else {
            var typeof6: Type.ValueType = Type.typeof(confDepth);
            switch (typeof6) {
                case TInt, TFloat:
                    var607 = cast(confDepth, Float);
                case TBool:
                    var607 = (cast(confDepth, Bool) == true ? 1.0 : 0.0);
                case TClass(var614):
                    if (var614 != hl.types.ArrayBase) {
                        if (var614 != String) {
                            var607 = 0.0;
                        } else {
                            var var733: String;
                            if (confDepth == null) {
                                var733 = null;
                            } else {
                                var733 = Std.string(confDepth);
                            }
                            var607 = cast(Std.parseInt("0x" + var733.substr(1, 999)), Int);
                        }
                    } else {
                        var var618: Array<Float>;
                        var618 = confDepth;
                        if (var618.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var631: Float;
                                var631 = var618[0];
                                var var640: Float;
                                if (null == null) {
                                    var640 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var645: Float;
                                    var645 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var645;
                                    var640 = 0.9 + ((Std.int(var645) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var657: Float;
                                var657 = var631 * var640;
                                var var672: Float;
                                if (Type.typeof(var618[0]) == Type.ValueType.TInt) {
                                    var672 = Std.int((var657 > 0.0 ? var657 + 0.5 : (var657 < 0.0 ? var657 - 0.5 : 0.0)));
                                } else {
                                    var672 = var657;
                                }
                                var607 = var672;
                            } else {
                                var607 = var618[0];
                            }
                        } else {
                            if (false) {
                                var607 = (var618[0] + var618[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var690: Float;
                                    var690 = var618[0];
                                    var607 = var690 + Math.random() * (var618[1] - var690);
                                } else {
                                    var var706: Float;
                                    var706 = var618[0];
                                    var var714: Float;
                                    var714 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var714;
                                    var607 = var706 + ((Std.int(var714) & 1073741823) : Int) % 10007 / 10007.0 * (var618[1] - var706);
                                }
                            }
                        }
                    }
                default:
                    var607 = 0.0;
            }
        }
        l.depth = var607;
        if (conf.disableWallShadows) {
            l.visibilityGroup = 2;
        }
        for (al in this.animatedLights) {
            if (al.light == l) {
                var animatedLights2: Array<AnimatedLight>;
                animatedLights2 = cast this.animatedLights;
                this.animatedLights.remove(al);
                break;
            }
        }
        var confs: Array<{ var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; }> = ([] : Array<{ var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; }>);
        for (var53 in this.lmap.biome.lightColors) {
            if (var53.conf == kind) {
                confs.push(var53);
            }
        }
        if (confs.length > 0) {
            var c: { var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; } = confs[0];
            l.setColor(c.color);
            if (c.intensity != null) {
                var cIntensity: Dynamic;
                cIntensity = c.intensity;
                var var769: Float;
                if (cIntensity == null) {
                    var769 = 0.0;
                } else {
                    var typeof7: Type.ValueType;
                    typeof7 = Type.typeof(cIntensity);
                    switch (typeof7) {
                        case TInt, TFloat:
                            var769 = cast(cIntensity, Float);
                        case TBool:
                            var769 = (cast(cIntensity, Bool) == true ? 1.0 : 0.0);
                        case TClass(var776):
                            if (var776 != hl.types.ArrayBase) {
                                if (var776 != String) {
                                    var769 = 0.0;
                                } else {
                                    var var895: String;
                                    if (cIntensity == null) {
                                        var895 = null;
                                    } else {
                                        var895 = Std.string(cIntensity);
                                    }
                                    var769 = cast(Std.parseInt("0x" + var895.substr(1, 999)), Int);
                                }
                            } else {
                                var var780: Array<Float>;
                                var780 = cIntensity;
                                if (var780.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var793: Float;
                                        var793 = var780[0];
                                        var var802: Float;
                                        if (null == null) {
                                            var802 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var807: Float;
                                            var807 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var807;
                                            var802 = 0.9 + ((Std.int(var807) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var819: Float;
                                        var819 = var793 * var802;
                                        var var834: Float;
                                        if (Type.typeof(var780[0]) == Type.ValueType.TInt) {
                                            var834 = Std.int((var819 > 0.0 ? var819 + 0.5 : (var819 < 0.0 ? var819 - 0.5 : 0.0)));
                                        } else {
                                            var834 = var819;
                                        }
                                        var769 = var834;
                                    } else {
                                        var769 = var780[0];
                                    }
                                } else {
                                    if (false) {
                                        var769 = (var780[0] + var780[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var852: Float;
                                            var852 = var780[0];
                                            var769 = var852 + Math.random() * (var780[1] - var852);
                                        } else {
                                            var var868: Float;
                                            var868 = var780[0];
                                            var var876: Float;
                                            var876 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var876;
                                            var769 = var868 + ((Std.int(var876) & 1073741823) : Int) % 10007 / 10007.0 * (var780[1] - var868);
                                        }
                                    }
                                }
                            }
                        default:
                            var769 = 0.0;
                    }
                }
                l.shader.intensity__ = var769;
            }
            if (c.decayStart != null) {
                var cDecayStart: Null<Float>;
                cDecayStart = c.decayStart;
                var var909: Float;
                if (cDecayStart == null) {
                    var909 = 0.0;
                } else {
                    var typeof8: Type.ValueType;
                    typeof8 = Type.typeof(cDecayStart);
                    switch (typeof8) {
                        case TInt, TFloat:
                            var909 = cast(cDecayStart, Float);
                        case TBool:
                            var909 = (cast(cDecayStart, Bool) == true ? 1.0 : 0.0);
                        case TClass(var917):
                            if (var917 != hl.types.ArrayBase) {
                                if (var917 != String) {
                                    var909 = 0.0;
                                } else {
                                    var var1038: String;
                                    if (cDecayStart == null) {
                                        var1038 = null;
                                    } else {
                                        var1038 = Std.string(cDecayStart);
                                    }
                                    var909 = cast(Std.parseInt("0x" + var1038.substr(1, 999)), Int);
                                }
                            } else {
                                var var921: Array<Float>;
                                var921 = cast cast cDecayStart;
                                if (var921.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var934: Float;
                                        var934 = var921[0];
                                        var var943: Float;
                                        if (null == null) {
                                            var943 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var948: Float;
                                            var948 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var948;
                                            var943 = 0.9 + ((Std.int(var948) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var961: Float;
                                        var961 = var934 * var943;
                                        var var977: Float;
                                        if (Type.typeof(var921[0]) == Type.ValueType.TInt) {
                                            var977 = Std.int((var961 > 0.0 ? var961 + 0.5 : (var961 < 0.0 ? var961 - 0.5 : 0.0)));
                                        } else {
                                            var977 = var961;
                                        }
                                        var909 = var977;
                                    } else {
                                        var909 = var921[0];
                                    }
                                } else {
                                    if (false) {
                                        var909 = (var921[0] + var921[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var995: Float;
                                            var995 = var921[0];
                                            var909 = var995 + Math.random() * (var921[1] - var995);
                                        } else {
                                            var var1011: Float;
                                            var1011 = var921[0];
                                            var var1019: Float;
                                            var1019 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var1019;
                                            var909 = var1011 + ((Std.int(var1019) & 1073741823) : Int) % 10007 / 10007.0 * (var921[1] - var1011);
                                        }
                                    }
                                }
                            }
                        default:
                            var909 = 0.0;
                    }
                }
                l.shader.decayStart__ = var909;
            }
            if (c.decayPower != null) {
                var cDecayPower: Null<Float>;
                cDecayPower = c.decayPower;
                var var1053: Float;
                if (cDecayPower == null) {
                    var1053 = 0.0;
                } else {
                    var typeof9: Type.ValueType;
                    typeof9 = Type.typeof(cDecayPower);
                    switch (typeof9) {
                        case TInt, TFloat:
                            var1053 = cast(cDecayPower, Float);
                        case TBool:
                            var1053 = (cast(cDecayPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var1061):
                            if (var1061 != hl.types.ArrayBase) {
                                if (var1061 != String) {
                                    var1053 = 0.0;
                                } else {
                                    var var1182: String;
                                    if (cDecayPower == null) {
                                        var1182 = null;
                                    } else {
                                        var1182 = Std.string(cDecayPower);
                                    }
                                    var1053 = cast(Std.parseInt("0x" + var1182.substr(1, 999)), Int);
                                }
                            } else {
                                var var1065: Array<Float>;
                                var1065 = cast cast cDecayPower;
                                if (var1065.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var1078: Float;
                                        var1078 = var1065[0];
                                        var var1087: Float;
                                        if (null == null) {
                                            var1087 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var1092: Float;
                                            var1092 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var1092;
                                            var1087 = 0.9 + ((Std.int(var1092) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var1105: Float;
                                        var1105 = var1078 * var1087;
                                        var var1121: Float;
                                        if (Type.typeof(var1065[0]) == Type.ValueType.TInt) {
                                            var1121 = Std.int((var1105 > 0.0 ? var1105 + 0.5 : (var1105 < 0.0 ? var1105 - 0.5 : 0.0)));
                                        } else {
                                            var1121 = var1105;
                                        }
                                        var1053 = var1121;
                                    } else {
                                        var1053 = var1065[0];
                                    }
                                } else {
                                    if (false) {
                                        var1053 = (var1065[0] + var1065[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var1139: Float;
                                            var1139 = var1065[0];
                                            var1053 = var1139 + Math.random() * (var1065[1] - var1139);
                                        } else {
                                            var var1155: Float;
                                            var1155 = var1065[0];
                                            var var1163: Float;
                                            var1163 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var1163;
                                            var1053 = var1155 + ((Std.int(var1163) & 1073741823) : Int) % 10007 / 10007.0 * (var1065[1] - var1155);
                                        }
                                    }
                                }
                            }
                        default:
                            var1053 = 0.0;
                    }
                }
                l.shader.decayPower__ = var1053;
            }
            if (c.radius != null) {
                var cRadius: Dynamic;
                cRadius = c.radius;
                var var1197: Float;
                if (cRadius == null) {
                    var1197 = 0.0;
                } else {
                    var typeof10: Type.ValueType;
                    typeof10 = Type.typeof(cRadius);
                    switch (typeof10) {
                        case TInt, TFloat:
                            var1197 = cast(cRadius, Float);
                        case TBool:
                            var1197 = (cast(cRadius, Bool) == true ? 1.0 : 0.0);
                        case TClass(var1205):
                            if (var1205 != hl.types.ArrayBase) {
                                if (var1205 != String) {
                                    var1197 = 0.0;
                                } else {
                                    var var1326: String;
                                    if (cRadius == null) {
                                        var1326 = null;
                                    } else {
                                        var1326 = Std.string(cRadius);
                                    }
                                    var1197 = cast(Std.parseInt("0x" + var1326.substr(1, 999)), Int);
                                }
                            } else {
                                var var1209: Array<Float>;
                                var1209 = cRadius;
                                if (var1209.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var1222: Float;
                                        var1222 = var1209[0];
                                        var var1231: Float;
                                        if (null == null) {
                                            var1231 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var1236: Float;
                                            var1236 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var1236;
                                            var1231 = 0.9 + ((Std.int(var1236) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var1249: Float;
                                        var1249 = var1222 * var1231;
                                        var var1265: Float;
                                        if (Type.typeof(var1209[0]) == Type.ValueType.TInt) {
                                            var1265 = Std.int((var1249 > 0.0 ? var1249 + 0.5 : (var1249 < 0.0 ? var1249 - 0.5 : 0.0)));
                                        } else {
                                            var1265 = var1249;
                                        }
                                        var1197 = var1265;
                                    } else {
                                        var1197 = var1209[0];
                                    }
                                } else {
                                    if (false) {
                                        var1197 = (var1209[0] + var1209[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var1283: Float;
                                            var1283 = var1209[0];
                                            var1197 = var1283 + Math.random() * (var1209[1] - var1283);
                                        } else {
                                            var var1299: Float;
                                            var1299 = var1209[0];
                                            var var1307: Float;
                                            var1307 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var1307;
                                            var1197 = var1299 + ((Std.int(var1307) & 1073741823) : Int) % 10007 / 10007.0 * (var1209[1] - var1299);
                                        }
                                    }
                                }
                            }
                        default:
                            var1197 = 0.0;
                    }
                }
                l.set_range(var1197);
            }
            if (c.depth != null) {
                var cDepth: Null<Float>;
                cDepth = c.depth;
                var var1341: Float;
                if (cDepth == null) {
                    var1341 = 0.0;
                } else {
                    var typeof11: Type.ValueType;
                    typeof11 = Type.typeof(cDepth);
                    switch (typeof11) {
                        case TInt, TFloat:
                            var1341 = cast(cDepth, Float);
                        case TBool:
                            var1341 = (cast(cDepth, Bool) == true ? 1.0 : 0.0);
                        case TClass(var1349):
                            if (var1349 != hl.types.ArrayBase) {
                                if (var1349 != String) {
                                    var1341 = 0.0;
                                } else {
                                    var var1470: String;
                                    if (cDepth == null) {
                                        var1470 = null;
                                    } else {
                                        var1470 = Std.string(cDepth);
                                    }
                                    var1341 = cast(Std.parseInt("0x" + var1470.substr(1, 999)), Int);
                                }
                            } else {
                                var var1353: Array<Float>;
                                var1353 = cast cast cDepth;
                                if (var1353.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var1366: Float;
                                        var1366 = var1353[0];
                                        var var1375: Float;
                                        if (null == null) {
                                            var1375 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var1380: Float;
                                            var1380 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var1380;
                                            var1375 = 0.9 + ((Std.int(var1380) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var1393: Float;
                                        var1393 = var1366 * var1375;
                                        var var1409: Float;
                                        if (Type.typeof(var1353[0]) == Type.ValueType.TInt) {
                                            var1409 = Std.int((var1393 > 0.0 ? var1393 + 0.5 : (var1393 < 0.0 ? var1393 - 0.5 : 0.0)));
                                        } else {
                                            var1409 = var1393;
                                        }
                                        var1341 = var1409;
                                    } else {
                                        var1341 = var1353[0];
                                    }
                                } else {
                                    if (false) {
                                        var1341 = (var1353[0] + var1353[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var1427: Float;
                                            var1427 = var1353[0];
                                            var1341 = var1427 + Math.random() * (var1353[1] - var1427);
                                        } else {
                                            var var1443: Float;
                                            var1443 = var1353[0];
                                            var var1451: Float;
                                            var1451 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var1451;
                                            var1341 = var1443 + ((Std.int(var1451) & 1073741823) : Int) % 10007 / 10007.0 * (var1353[1] - var1443);
                                        }
                                    }
                                }
                            }
                        default:
                            var1341 = 0.0;
                    }
                }
                l.depth = var1341;
            }
        }
        if (conf.animated) {
            this.animatedLights.push(new AnimatedLight(l));
        }
    }

    public function applyScatterConf(s: Scatterer, kind: String): Void {
        var conf: { var decay: Float; var density: Float; var exposure: Float; var id: String; var weight: Float; } = Data.scatterConf.byId.get(kind);
        s.exposure = conf.exposure;
        s.decay = conf.decay;
        s.weight = conf.weight;
        s.density = conf.density;
    }

    public function reloadRenderConf(): Void {
        this.loadRenderConf(null);
        if (this.layerConfs != null) {
            var obj: { function hasNext(): Bool; function next(): h2d.Drawable; } = this.layerConfs.keys();
            while (obj.hasNext()) {
                var obj1: h2d.Drawable;
                obj1 = obj.next();
                var get2: String;
                get2 = this.layerConfs.get(obj1);
                this.applyLayerConf(obj1, get2);
            }
        }
        if (this.lightConfs != null) {
            var l: { function hasNext(): Bool; function next(): PointLight; } = this.lightConfs.keys();
            while (l.hasNext()) {
                var l1: PointLight;
                l1 = l.next();
                var get3: String;
                get3 = this.lightConfs.get(l1);
                this.applyLightConf(l1, get3);
            }
        }
        if (this.scatterConfs != null) {
            var s: { function hasNext(): Bool; function next(): Scatterer; } = this.scatterConfs.keys();
            while (s.hasNext()) {
                var s1: Scatterer;
                s1 = s.next();
                var get4: String;
                get4 = this.scatterConfs.get(s1);
                this.applyScatterConf(s1, get4);
            }
        }
    }

    public function createLightWalls(): Void {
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
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var var28: Int;
                var var36: Bool;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                    var28 = cx + cy * lmap3.wid;
                    var28 = lmap3.collisions[var28];
                    var28 = var28 & 8;
                    if (var28 != 0) {
                        if (cx < 0 || cx >= lmap3.wid || cy + 1 < 0 || cy + 1 >= lmap3.hei || lmap3.collisions[cx + (cy + 1) * lmap3.wid] & 1 != 0) {
                            var var126: Int;
                            var126 = cy - 1;
                            if (cx >= 0 && cx < lmap3.wid && var126 >= 0 && var126 < lmap3.hei) {
                                var36 = lmap3.collisions[cx + var126 * lmap3.wid] & 512 != 0;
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
                if (opaque) {
                    vl.addStaticWall(cx * 24, py, (cx + 1) * 24, py, mask);
                } else {
                    var rng2: Rand;
                    rng2 = this.rng;
                    var var40: Null<Bool>;
                    var40 = true;
                    if (var40 == null) {
                        var40 = false;
                    }
                    var var157: Float;
                    var157 = (rng2.seed * 16807.0) % 2147483647.0;
                    rng2.seed = var157;
                    var var167: Float;
                    var167 = ((Std.int(var157) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var178: Int;
                    if (cast(var40, Bool)) {
                        var var172: Float;
                        var172 = (rng2.seed * 16807.0) % 2147483647.0;
                        rng2.seed = var172;
                        var178 = ((Std.int(var172) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var178 = 1;
                    }
                    var rng3: Rand;
                    rng3 = this.rng;
                    var var181: Null<Bool>;
                    var181 = true;
                    if (var181 == null) {
                        var181 = false;
                    }
                    var var187: Float;
                    var187 = (rng3.seed * 16807.0) % 2147483647.0;
                    rng3.seed = var187;
                    var var194: Float;
                    var194 = ((Std.int(var187) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var204: Int;
                    if (cast(var181, Bool)) {
                        var var199: Float;
                        var199 = (rng3.seed * 16807.0) % 2147483647.0;
                        rng3.seed = var199;
                        var var35: Int;
                        var35 = Std.int(var199);
                        var35 = var35 & 1073741823;
                        var35 = var35 % 2;
                        var35 *= 2;
                        var35 -= 1;
                        var204 = var35;
                    } else {
                        var204 = 1;
                    }
                    vl.addStaticWall((cx + 0.0 + var167 * var178) * 24.0, py, (cx + 0.16666666666666666 + var194 * var204) * 24.0, py, mask);
                    var rng4: Rand;
                    rng4 = this.rng;
                    var var220: Null<Bool>;
                    var220 = true;
                    if (var220 == null) {
                        var220 = false;
                    }
                    var var226: Float;
                    var226 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var226;
                    var var235: Float;
                    var235 = ((Std.int(var226) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var247: Int;
                    if (cast(var220, Bool)) {
                        var var241: Float;
                        var241 = (rng4.seed * 16807.0) % 2147483647.0;
                        rng4.seed = var241;
                        var247 = ((Std.int(var241) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var247 = 1;
                    }
                    var rng5: Rand;
                    rng5 = this.rng;
                    var var250: Null<Bool>;
                    var250 = true;
                    if (var250 == null) {
                        var250 = false;
                    }
                    var var256: Float;
                    var256 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var256;
                    var var264: Float;
                    var264 = ((Std.int(var256) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var273: Int;
                    if (cast(var250, Bool)) {
                        var var269: Float;
                        var269 = (rng5.seed * 16807.0) % 2147483647.0;
                        rng5.seed = var269;
                        var var54: Int;
                        var54 = Std.int(var269);
                        var54 = var54 & 1073741823;
                        var54 = var54 % 2;
                        var54 *= 2;
                        var54 -= 1;
                        var273 = var54;
                    } else {
                        var273 = 1;
                    }
                    vl.addStaticWall((cx + 0.3333333333333333 + var235 * var247) * 24.0, py, (cx + 0.5 + var264 * var273) * 24.0, py, mask);
                    var rng6: Rand;
                    rng6 = this.rng;
                    var var289: Null<Bool>;
                    var289 = true;
                    if (var289 == null) {
                        var289 = false;
                    }
                    var var295: Float;
                    var295 = (rng6.seed * 16807.0) % 2147483647.0;
                    rng6.seed = var295;
                    var var304: Float;
                    var304 = ((Std.int(var295) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var316: Int;
                    if (cast(var289, Bool)) {
                        var var310: Float;
                        var310 = (rng6.seed * 16807.0) % 2147483647.0;
                        rng6.seed = var310;
                        var316 = ((Std.int(var310) & 1073741823) : Int) % 2 * 2 - 1;
                    } else {
                        var316 = 1;
                    }
                    var rng7: Rand;
                    rng7 = this.rng;
                    var var319: Null<Bool>;
                    var319 = true;
                    if (var319 == null) {
                        var319 = false;
                    }
                    var var325: Float;
                    var325 = (rng7.seed * 16807.0) % 2147483647.0;
                    rng7.seed = var325;
                    var var333: Float;
                    var333 = ((Std.int(var325) & 1073741823) : Int) % 10007 / 10007.0 * 0.06666666666666667;
                    var var342: Int;
                    if (cast(var319, Bool)) {
                        var var338: Float;
                        var338 = (rng7.seed * 16807.0) % 2147483647.0;
                        rng7.seed = var338;
                        var var64: Int;
                        var64 = Std.int(var338);
                        var64 = var64 & 1073741823;
                        var64 = var64 % 2;
                        var64 *= 2;
                        var64 -= 1;
                        var342 = var64;
                    } else {
                        var342 = 1;
                    }
                    vl.addStaticWall((cx + 0.6666666666666666 + var304 * var316) * 24.0, py, (cx + 0.8333333333333334 + var333 * var342) * 24.0, py, mask);
                }
            }
        }
    }

    public function applyGroupLayerConf(group: StaticGeometryGroup, layerKind: String): Void {
        var tileGroup: { function hasNext(): Bool; function next(): h2d.TileGroup; } = group.getTileGroups();
        while (tileGroup.hasNext()) {
            var tileGroup1: h2d.TileGroup = tileGroup.next();
            this.applyLayerConf(tileGroup1, layerKind);
        }
    }

    public function addGroupToScroller(group: StaticGeometryGroup, layerId: Int): Void {
        var tileGroup: { function hasNext(): Bool; function next(): h2d.TileGroup; } = group.getTileGroups();
        while (tileGroup.hasNext()) {
            var tileGroup1: h2d.TileGroup = tileGroup.next();
            this.level.scroller.addChildAt(tileGroup1, layerId);
        }
    }

    public function moveGroupInScroller(group: StaticGeometryGroup, movement: ScrollerMovementDirection): Void {
        var tileGroup: { function hasNext(): Bool; function next(): h2d.TileGroup; } = group.getTileGroups();
        while (tileGroup.hasNext()) {
            var tileGroup1: h2d.TileGroup = tileGroup.next();
            switch (movement) {
                case Over:
                    this.level.scroller.over(tileGroup1);
                case Under:
                    this.level.scroller.under(tileGroup1);
            }
        }
    }

    public function parseDecoZones(): Array<DecoZone> {
        var zones: Array<DecoZone> = ([] : Array<DecoZone>);
        var bgMask: Int = 24;
        var bgReq: Int = 8;
        var lmapHei: Int = this.lmap.hei;
        var cx: Int;
        var ymin: Int;
        var xmin: Int;
        var z: DecoZone;
        for (cy in 0...lmapHei) {
            cx = 0;
            while (true) {
                var lmap6: LevelMap;
                lmap6 = this.lmap;
                if (cx >= this.lmap.wid - 1) {
                    break;
                }
                var lmap7: LevelMap;
                lmap7 = this.lmap;
                var var72: Int;
                if (cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei) {
                    var wid6: Int;
                    wid6 = lmap7.wid;
                    var72 = lmap7.decoGrid[cx + cy * lmap7.wid];
                } else {
                    var72 = 0;
                }
                if (var72 & 180742 == 512) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    var var87: Int;
                    if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                        var wid7: Int;
                        wid7 = lmap2.wid;
                        var87 = lmap2.decoGrid[cx + cy * lmap2.wid];
                    } else {
                        var87 = 0;
                    }
                    var bgWall: Bool;
                    bgWall = var87 & bgMask == bgReq;
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var var101: Int;
                    if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                        var wid8: Int;
                        wid8 = lmap3.wid;
                        var101 = lmap3.decoGrid[cx + cy * lmap3.wid];
                    } else {
                        var101 = 0;
                    }
                    var inv: Bool;
                    inv = var101 & 256 != 0;
                    ymin = cy;
                    xmin = cx;
                    while (true) {
                        var var25: Bool;
                        if (cy + 1 - ymin < 5) {
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            var var120: Int;
                            if (cx >= 0 && cx < lmap4.wid && ymin - 1 >= 0 && ymin - 1 < lmap4.hei) {
                                var wid2: Int;
                                wid2 = lmap4.wid;
                                var120 = lmap4.decoGrid[cx + (ymin - 1) * lmap4.wid];
                            } else {
                                var120 = 0;
                            }
                            var25 = var120 & 180294 == 0;
                        } else {
                            var25 = false;
                        }
                        var var29: Bool;
                        if (var25) {
                            var lmap8: LevelMap;
                            lmap8 = this.lmap;
                            var var139: Int;
                            if (cx >= 0 && cx < lmap8.wid && ymin - 1 >= 0 && ymin - 1 < lmap8.hei) {
                                var wid9: Int;
                                wid9 = lmap8.wid;
                                var139 = lmap8.decoGrid[cx + (ymin - 1) * lmap8.wid];
                            } else {
                                var139 = 0;
                            }
                            var29 = bgWall == (var139 & bgMask == bgReq);
                        } else {
                            var29 = false;
                        }
                        var var163: Bool;
                        if (var29) {
                            var lmap9: LevelMap;
                            lmap9 = this.lmap;
                            var var156: Int;
                            if (cx >= 0 && cx < lmap9.wid && ymin - 1 >= 0 && ymin - 1 < lmap9.hei) {
                                var wid10: Int;
                                wid10 = lmap9.wid;
                                var156 = lmap9.decoGrid[cx + (ymin - 1) * lmap9.wid];
                            } else {
                                var156 = 0;
                            }
                            var163 = inv == (var156 & 256 != 0);
                        } else {
                            var163 = false;
                        }
                        if (!var163) {
                            break;
                        }
                        ymin--;
                    }
                    if (cy + 1 - ymin >= 5) {
                        while (true) {
                            var valid: Bool;
                            valid = true;
                            var var171: Int;
                            var171 = cy + 1;
                            for (y in ymin...var171) {
                                var var225: Bool;
                                if (y == cy) {
                                    var lmap10: LevelMap;
                                    lmap10 = this.lmap;
                                    var var181: Int;
                                    if (cx + 1 >= 0 && cx + 1 < lmap10.wid && y >= 0 && y < lmap10.hei) {
                                        var wid3: Int;
                                        wid3 = lmap10.wid;
                                        var181 = lmap10.decoGrid[cx + 1 + y * lmap10.wid];
                                    } else {
                                        var181 = 0;
                                    }
                                    var var204: Bool;
                                    if (var181 & 180806 == 512) {
                                        var lmap5: LevelMap;
                                        lmap5 = this.lmap;
                                        var var198: Int;
                                        if (cx + 1 >= 0 && cx + 1 < lmap5.wid && y >= 0 && y < lmap5.hei) {
                                            var wid4: Int;
                                            wid4 = lmap5.wid;
                                            var198 = lmap5.decoGrid[cx + 1 + y * lmap5.wid];
                                        } else {
                                            var198 = 0;
                                        }
                                        var204 = bgWall == (var198 & bgMask == bgReq);
                                    } else {
                                        var204 = false;
                                    }
                                    if (var204) {
                                        var lmap11: LevelMap;
                                        lmap11 = this.lmap;
                                        var var217: Int;
                                        if (cx + 1 >= 0 && cx + 1 < lmap11.wid && y >= 0 && y < lmap11.hei) {
                                            var wid11: Int;
                                            wid11 = lmap11.wid;
                                            var217 = lmap11.decoGrid[cx + 1 + y * lmap11.wid];
                                        } else {
                                            var217 = 0;
                                        }
                                        var225 = inv == (var217 & 256 != 0);
                                        valid = var225;
                                    } else {
                                        var225 = false;
                                        valid = false;
                                    }
                                } else {
                                    var lmap12: LevelMap;
                                    lmap12 = this.lmap;
                                    var var238: Int;
                                    if (cx + 1 >= 0 && cx + 1 < lmap12.wid && y >= 0 && y < lmap12.hei) {
                                        var wid12: Int;
                                        wid12 = lmap12.wid;
                                        var238 = lmap12.decoGrid[cx + 1 + y * lmap12.wid];
                                    } else {
                                        var238 = 0;
                                    }
                                    var var263: Bool;
                                    if (var238 & 180294 == 0) {
                                        var lmap13: LevelMap;
                                        lmap13 = this.lmap;
                                        var var257: Int;
                                        if (cx + 1 >= 0 && cx + 1 < lmap13.wid && y >= 0 && y < lmap13.hei) {
                                            var wid13: Int;
                                            wid13 = lmap13.wid;
                                            var257 = lmap13.decoGrid[cx + 1 + y * lmap13.wid];
                                        } else {
                                            var257 = 0;
                                        }
                                        var263 = bgWall == (var257 & bgMask == bgReq);
                                    } else {
                                        var263 = false;
                                    }
                                    if (var263) {
                                        var lmap14: LevelMap;
                                        lmap14 = this.lmap;
                                        var var276: Int;
                                        if (cx + 1 >= 0 && cx + 1 < lmap14.wid && y >= 0 && y < lmap14.hei) {
                                            var wid14: Int;
                                            wid14 = lmap14.wid;
                                            var276 = lmap14.decoGrid[cx + 1 + y * lmap14.wid];
                                        } else {
                                            var276 = 0;
                                        }
                                        var225 = inv == (var276 & 256 != 0);
                                        valid = var225;
                                    } else {
                                        var225 = false;
                                        valid = false;
                                    }
                                }
                                if (!var225) {
                                    break;
                                }
                            }
                            if (!valid) {
                                break;
                            }
                            cx++;
                        }
                        if (cx + 1 - xmin > 2) {
                            z = new DecoZone(null, null, null, null);
                            z.xmin = xmin;
                            z.xmax = cx + 1;
                            z.ymin = ymin;
                            z.ymax = cy + 1;
                            z.hasGround = true;
                            z.fullRect = true;
                            var lmap15: LevelMap;
                            lmap15 = this.lmap;
                            z.init(this.lmap);
                            var lmap16: LevelMap;
                            lmap16 = this.lmap;
                            var var41: DecoFlag;
                            var41 = DecoFlag.Decorated;
                            var zXmin: Int;
                            zXmin = z.xmin;
                            var zYmin: Int;
                            zYmin = z.ymin;
                            var zXmin2: Int;
                            zXmin2 = z.xmin;
                            var var300: Int;
                            var300 = z.xmax - z.xmin;
                            var zYmin2: Int;
                            zYmin2 = z.ymin;
                            var var304: Int;
                            var304 = z.ymax - z.ymin;
                            for (var305 in 0...var304) {
                                for (var42 in 0...var300) {
                                    var wid5: Int;
                                    wid5 = lmap16.wid;
                                    var var309: Int;
                                    var309 = zXmin + var42 + (zYmin + var305) * lmap16.wid;
                                    var decoGrid2: Array<Int>;
                                    decoGrid2 = lmap16.decoGrid;
                                    var var312: Int;
                                    var312 = Type.enumIndex(var41);
                                    decoGrid2[var309] = decoGrid2[var309] | 1 << var312;
                                }
                            }
                            zones.push(z);
                        }
                    }
                }
                cx++;
            }
        }
        Boot.tryRender();
        var start: Int = -1;
        var bgWall1: Null<Bool> = null;
        var inv1: Null<Bool> = null;
        var lmapHei2: Int = this.lmap.hei;
        for (cy in 0...lmapHei2) {
            start = -1;
            bgWall1 = null;
            inv1 = null;
            var lmap17: LevelMap;
            lmap17 = this.lmap;
            var var331: Int;
            var331 = this.lmap.wid - 1;
            for (cx in 0...var331) {
                var lmap18: LevelMap;
                lmap18 = this.lmap;
                var flags: Int;
                if (cx >= 0 && cx < lmap18.wid && cy >= 0 && cy < lmap18.hei) {
                    var wid15: Int;
                    wid15 = lmap18.wid;
                    flags = lmap18.decoGrid[cx + cy * lmap18.wid];
                } else {
                    flags = 0;
                }
                if (flags & 180230 == 0 && flags & 8704 != 0) {
                    var lmap19: LevelMap;
                    lmap19 = this.lmap;
                    var var361: Int;
                    if (cx >= 0 && cx < lmap19.wid && cy >= 0 && cy < lmap19.hei) {
                        var wid16: Int;
                        wid16 = lmap19.wid;
                        var361 = lmap19.decoGrid[cx + cy * lmap19.wid];
                    } else {
                        var361 = 0;
                    }
                    var var52: Null<Bool>;
                    var52 = var361 & bgMask == bgReq;
                    var var384: Bool;
                    if (bgWall1 == var52) {
                        var lmap20: LevelMap;
                        lmap20 = this.lmap;
                        var var376: Int;
                        if (cx >= 0 && cx < lmap20.wid && cy >= 0 && cy < lmap20.hei) {
                            var wid17: Int;
                            wid17 = lmap20.wid;
                            var376 = lmap20.decoGrid[cx + cy * lmap20.wid];
                        } else {
                            var376 = 0;
                        }
                        var384 = inv1 != (var376 & 256 != 0);
                    } else {
                        var384 = true;
                    }
                    if (var384 && start > -1) {
                        var decoZone: DecoZone;
                        decoZone = new DecoZone(null, null, null, null);
                        decoZone.xmin = start;
                        decoZone.xmax = cx;
                        decoZone.hasGround = true;
                        decoZone.ymax = cy + 1;
                        decoZone.ymin = -1;
                        var xmax2: Int;
                        xmax2 = decoZone.xmax;
                        for (var396 in decoZone.xmin...xmax2) {
                            var var397: Int;
                            var397 = decoZone.ymax;
                            while (true) {
                                var397--;
                                var var419: Bool;
                                if (var397 > 0) {
                                    var lmap21: LevelMap;
                                    lmap21 = this.lmap;
                                    var var412: Int;
                                    if (var396 >= 0 && var396 < lmap21.wid && var397 - 1 >= 0 && var397 - 1 < lmap21.hei) {
                                        var wid18: Int;
                                        wid18 = lmap21.wid;
                                        var412 = lmap21.decoGrid[var396 + (var397 - 1) * lmap21.wid];
                                    } else {
                                        var412 = 0;
                                    }
                                    var419 = var412 & 70 == 0;
                                } else {
                                    var419 = false;
                                }
                                if (!var419) {
                                    break;
                                }
                            }
                            if (decoZone.ymin < var397) {
                                decoZone.ymin = var397;
                            }
                        }
                        var ymin2: Int;
                        ymin2 = decoZone.ymin;
                        if (decoZone.ymax - decoZone.ymin >= 5) {
                            var ymax2: Int;
                            ymax2 = decoZone.ymax;
                            decoZone.ymin = decoZone.ymax - 5;
                        }
                        var lmap22: LevelMap;
                        lmap22 = this.lmap;
                        decoZone.init(this.lmap);
                        var lmap23: LevelMap;
                        lmap23 = this.lmap;
                        var var430: DecoFlag;
                        var430 = DecoFlag.Decorated;
                        var xmin2: Int;
                        xmin2 = decoZone.xmin;
                        var ymin3: Int;
                        ymin3 = decoZone.ymin;
                        var xmin3: Int;
                        xmin3 = decoZone.xmin;
                        var var435: Int;
                        var435 = decoZone.xmax - decoZone.xmin;
                        var ymin4: Int;
                        ymin4 = decoZone.ymin;
                        var var439: Int;
                        var439 = decoZone.ymax - decoZone.ymin;
                        for (var440 in 0...var439) {
                            for (var443 in 0...var435) {
                                var wid19: Int;
                                wid19 = lmap23.wid;
                                var var448: Int;
                                var448 = xmin2 + var443 + (ymin3 + var440) * lmap23.wid;
                                var decoGrid3: Array<Int>;
                                decoGrid3 = lmap23.decoGrid;
                                var var451: Int;
                                var451 = Type.enumIndex(var430);
                                decoGrid3[var448] = decoGrid3[var448] | 1 << var451;
                            }
                        }
                        zones.push(decoZone);
                        start = -1;
                        bgWall1 = null;
                    }
                    if (start < 0) {
                        start = cx;
                        var lmap24: LevelMap;
                        lmap24 = this.lmap;
                        var var475: Int;
                        if (cx >= 0 && cx < lmap24.wid && cy >= 0 && cy < lmap24.hei) {
                            var wid20: Int;
                            wid20 = lmap24.wid;
                            var475 = lmap24.decoGrid[cx + cy * lmap24.wid];
                        } else {
                            var475 = 0;
                        }
                        bgWall1 = var475 & bgMask == bgReq;
                        var lmap25: LevelMap;
                        lmap25 = this.lmap;
                        var var492: Int;
                        if (cx >= 0 && cx < lmap25.wid && cy >= 0 && cy < lmap25.hei) {
                            var wid21: Int;
                            wid21 = lmap25.wid;
                            var492 = lmap25.decoGrid[cx + cy * lmap25.wid];
                        } else {
                            var492 = 0;
                        }
                        inv1 = var492 & 256 != 0;
                    }
                } else {
                    if (start > -1) {
                        var decoZone2: DecoZone;
                        decoZone2 = new DecoZone(null, null, null, null);
                        decoZone2.xmin = start;
                        decoZone2.xmax = cx;
                        decoZone2.hasGround = true;
                        decoZone2.ymax = cy + 1;
                        decoZone2.ymin = -1;
                        var xmax3: Int;
                        xmax3 = decoZone2.xmax;
                        for (var513 in decoZone2.xmin...xmax3) {
                            var var514: Int;
                            var514 = decoZone2.ymax;
                            while (true) {
                                var514--;
                                var var536: Bool;
                                if (var514 > 0) {
                                    var lmap26: LevelMap;
                                    lmap26 = this.lmap;
                                    var var529: Int;
                                    if (var513 >= 0 && var513 < lmap26.wid && var514 - 1 >= 0 && var514 - 1 < lmap26.hei) {
                                        var wid22: Int;
                                        wid22 = lmap26.wid;
                                        var529 = lmap26.decoGrid[var513 + (var514 - 1) * lmap26.wid];
                                    } else {
                                        var529 = 0;
                                    }
                                    var536 = var529 & 70 == 0;
                                } else {
                                    var536 = false;
                                }
                                if (!var536) {
                                    break;
                                }
                            }
                            if (decoZone2.ymin < var514) {
                                decoZone2.ymin = var514;
                            }
                        }
                        var ymin5: Int;
                        ymin5 = decoZone2.ymin;
                        if (decoZone2.ymax - decoZone2.ymin >= 5) {
                            var ymax3: Int;
                            ymax3 = decoZone2.ymax;
                            decoZone2.ymin = decoZone2.ymax - 5;
                        }
                        var lmap27: LevelMap;
                        lmap27 = this.lmap;
                        decoZone2.init(this.lmap);
                        var lmap28: LevelMap;
                        lmap28 = this.lmap;
                        var var547: DecoFlag;
                        var547 = DecoFlag.Decorated;
                        var xmin4: Int;
                        xmin4 = decoZone2.xmin;
                        var ymin6: Int;
                        ymin6 = decoZone2.ymin;
                        var xmin5: Int;
                        xmin5 = decoZone2.xmin;
                        var var552: Int;
                        var552 = decoZone2.xmax - decoZone2.xmin;
                        var ymin7: Int;
                        ymin7 = decoZone2.ymin;
                        var var556: Int;
                        var556 = decoZone2.ymax - decoZone2.ymin;
                        for (var557 in 0...var556) {
                            for (var560 in 0...var552) {
                                var wid23: Int;
                                wid23 = lmap28.wid;
                                var var565: Int;
                                var565 = xmin4 + var560 + (ymin6 + var557) * lmap28.wid;
                                var decoGrid4: Array<Int>;
                                decoGrid4 = lmap28.decoGrid;
                                var var568: Int;
                                var568 = Type.enumIndex(var547);
                                decoGrid4[var565] = decoGrid4[var565] | 1 << var568;
                            }
                        }
                        zones.push(decoZone2);
                        start = -1;
                        bgWall1 = null;
                    }
                }
            }
        }
        Boot.tryRender();
        var lmapHei3: Int = this.lmap.hei;
        for (cy in 0...lmapHei3) {
            start = -1;
            bgWall1 = null;
            inv1 = null;
            var lmap29: LevelMap;
            lmap29 = this.lmap;
            var var593: Int;
            var593 = this.lmap.wid - 1;
            for (cx in 0...var593) {
                var lmap30: LevelMap;
                lmap30 = this.lmap;
                var var604: Int;
                if (cx >= 0 && cx < lmap30.wid && cy >= 0 && cy < lmap30.hei) {
                    var wid24: Int;
                    wid24 = lmap30.wid;
                    var604 = lmap30.decoGrid[cx + cy * lmap30.wid];
                } else {
                    var604 = 0;
                }
                if (var604 & 4341766 == 4194304) {
                    var lmap31: LevelMap;
                    lmap31 = this.lmap;
                    var var621: Int;
                    if (cx >= 0 && cx < lmap31.wid && cy >= 0 && cy < lmap31.hei) {
                        var wid25: Int;
                        wid25 = lmap31.wid;
                        var621 = lmap31.decoGrid[cx + cy * lmap31.wid];
                    } else {
                        var621 = 0;
                    }
                    var var627: Null<Bool>;
                    var627 = var621 & bgMask == bgReq;
                    var var647: Bool;
                    if (bgWall1 == var627) {
                        var lmap32: LevelMap;
                        lmap32 = this.lmap;
                        var var638: Int;
                        if (cx >= 0 && cx < lmap32.wid && cy >= 0 && cy < lmap32.hei) {
                            var wid26: Int;
                            wid26 = lmap32.wid;
                            var638 = lmap32.decoGrid[cx + cy * lmap32.wid];
                        } else {
                            var638 = 0;
                        }
                        var647 = inv1 != (var638 & 256 != 0);
                    } else {
                        var647 = true;
                    }
                    if (var647 && start > -1) {
                        var decoZone3: DecoZone;
                        decoZone3 = new DecoZone(null, null, null, null);
                        decoZone3.xmin = start;
                        decoZone3.xmax = cx;
                        decoZone3.hasGround = false;
                        decoZone3.ymin = cy;
                        decoZone3.ymax = 99999;
                        decoZone3.hasGround = false;
                        decoZone3.hasCeiling = true;
                        var xmax4: Int;
                        xmax4 = decoZone3.xmax;
                        for (var660 in decoZone3.xmin...xmax4) {
                            var lmap33: LevelMap;
                            lmap33 = this.lmap;
                            var var680: Bool;
                            if (var660 >= 0 && var660 < lmap33.wid && cy - 1 >= 0 && cy - 1 < lmap33.hei) {
                                var wid27: Int;
                                wid27 = lmap33.wid;
                                var680 = lmap33.collisions[var660 + (cy - 1) * lmap33.wid] & 225 == 1;
                            } else {
                                var680 = true;
                            }
                            var var700: Bool;
                            if (var680) {
                                var lmap34: LevelMap;
                                lmap34 = this.lmap;
                                var var693: Int;
                                if (var660 >= 0 && var660 < lmap34.wid && cy - 1 >= 0 && cy - 1 < lmap34.hei) {
                                    var wid28: Int;
                                    wid28 = lmap34.wid;
                                    var693 = lmap34.decoGrid[var660 + (cy - 1) * lmap34.wid];
                                } else {
                                    var693 = 0;
                                }
                                var700 = var693 & 128 != 0;
                            } else {
                                var700 = true;
                            }
                            if (var700) {
                                decoZone3.hasCeiling = false;
                            }
                            var var702: Int;
                            var702 = decoZone3.ymin;
                            while (true) {
                                var702++;
                                var var723: Bool;
                                if (var702 < this.lmap.hei) {
                                    var lmap35: LevelMap;
                                    lmap35 = this.lmap;
                                    var var716: Int;
                                    if (var660 >= 0 && var660 < lmap35.wid && var702 >= 0 && var702 < lmap35.hei) {
                                        var wid29: Int;
                                        wid29 = lmap35.wid;
                                        var716 = lmap35.decoGrid[var660 + var702 * lmap35.wid];
                                    } else {
                                        var716 = 0;
                                    }
                                    var723 = var716 & 32838 == 0;
                                } else {
                                    var723 = false;
                                }
                                if (!var723) {
                                    break;
                                }
                            }
                            if (var702 < decoZone3.ymax) {
                                decoZone3.ymax = var702;
                            }
                        }
                        var lmap36: LevelMap;
                        lmap36 = this.lmap;
                        decoZone3.init(this.lmap);
                        var lmap37: LevelMap;
                        lmap37 = this.lmap;
                        var var727: DecoFlag;
                        var727 = DecoFlag.Decorated;
                        var xmin6: Int;
                        xmin6 = decoZone3.xmin;
                        var ymin8: Int;
                        ymin8 = decoZone3.ymin;
                        var xmin7: Int;
                        xmin7 = decoZone3.xmin;
                        var var732: Int;
                        var732 = decoZone3.xmax - decoZone3.xmin;
                        var ymin9: Int;
                        ymin9 = decoZone3.ymin;
                        var var736: Int;
                        var736 = decoZone3.ymax - decoZone3.ymin;
                        for (var737 in 0...var736) {
                            for (var740 in 0...var732) {
                                var wid30: Int;
                                wid30 = lmap37.wid;
                                var var745: Int;
                                var745 = xmin6 + var740 + (ymin8 + var737) * lmap37.wid;
                                var decoGrid5: Array<Int>;
                                decoGrid5 = lmap37.decoGrid;
                                var var748: Int;
                                var748 = Type.enumIndex(var727);
                                decoGrid5[var745] = decoGrid5[var745] | 1 << var748;
                            }
                        }
                        zones.push(decoZone3);
                        start = -1;
                        bgWall1 = null;
                    }
                    if (start < 0) {
                        start = cx;
                        var lmap38: LevelMap;
                        lmap38 = this.lmap;
                        var var774: Int;
                        if (cx >= 0 && cx < lmap38.wid && cy >= 0 && cy < lmap38.hei) {
                            var wid31: Int;
                            wid31 = lmap38.wid;
                            var774 = lmap38.decoGrid[cx + cy * lmap38.wid];
                        } else {
                            var774 = 0;
                        }
                        bgWall1 = var774 & bgMask == bgReq;
                        var lmap39: LevelMap;
                        lmap39 = this.lmap;
                        var var791: Int;
                        if (cx >= 0 && cx < lmap39.wid && cy >= 0 && cy < lmap39.hei) {
                            var wid32: Int;
                            wid32 = lmap39.wid;
                            var791 = lmap39.decoGrid[cx + cy * lmap39.wid];
                        } else {
                            var791 = 0;
                        }
                        inv1 = var791 & 256 != 0;
                    }
                } else {
                    if (start > -1) {
                        var decoZone4: DecoZone;
                        decoZone4 = new DecoZone(null, null, null, null);
                        decoZone4.xmin = start;
                        decoZone4.xmax = cx;
                        decoZone4.hasGround = false;
                        decoZone4.ymin = cy;
                        decoZone4.ymax = 99999;
                        decoZone4.hasGround = false;
                        decoZone4.hasCeiling = true;
                        var xmax5: Int;
                        xmax5 = decoZone4.xmax;
                        for (var812 in decoZone4.xmin...xmax5) {
                            var lmap40: LevelMap;
                            lmap40 = this.lmap;
                            var var832: Bool;
                            if (var812 >= 0 && var812 < lmap40.wid && cy - 1 >= 0 && cy - 1 < lmap40.hei) {
                                var wid33: Int;
                                wid33 = lmap40.wid;
                                var832 = lmap40.collisions[var812 + (cy - 1) * lmap40.wid] & 225 == 1;
                            } else {
                                var832 = true;
                            }
                            var var852: Bool;
                            if (var832) {
                                var lmap41: LevelMap;
                                lmap41 = this.lmap;
                                var var845: Int;
                                if (var812 >= 0 && var812 < lmap41.wid && cy - 1 >= 0 && cy - 1 < lmap41.hei) {
                                    var wid34: Int;
                                    wid34 = lmap41.wid;
                                    var845 = lmap41.decoGrid[var812 + (cy - 1) * lmap41.wid];
                                } else {
                                    var845 = 0;
                                }
                                var852 = var845 & 128 != 0;
                            } else {
                                var852 = true;
                            }
                            if (var852) {
                                decoZone4.hasCeiling = false;
                            }
                            var var854: Int;
                            var854 = decoZone4.ymin;
                            while (true) {
                                var854++;
                                var var875: Bool;
                                if (var854 < this.lmap.hei) {
                                    var lmap42: LevelMap;
                                    lmap42 = this.lmap;
                                    var var868: Int;
                                    if (var812 >= 0 && var812 < lmap42.wid && var854 >= 0 && var854 < lmap42.hei) {
                                        var wid35: Int;
                                        wid35 = lmap42.wid;
                                        var868 = lmap42.decoGrid[var812 + var854 * lmap42.wid];
                                    } else {
                                        var868 = 0;
                                    }
                                    var875 = var868 & 32838 == 0;
                                } else {
                                    var875 = false;
                                }
                                if (!var875) {
                                    break;
                                }
                            }
                            if (var854 < decoZone4.ymax) {
                                decoZone4.ymax = var854;
                            }
                        }
                        var lmap43: LevelMap;
                        lmap43 = this.lmap;
                        decoZone4.init(this.lmap);
                        var lmap44: LevelMap;
                        lmap44 = this.lmap;
                        var var879: DecoFlag;
                        var879 = DecoFlag.Decorated;
                        var xmin8: Int;
                        xmin8 = decoZone4.xmin;
                        var ymin10: Int;
                        ymin10 = decoZone4.ymin;
                        var xmin9: Int;
                        xmin9 = decoZone4.xmin;
                        var var884: Int;
                        var884 = decoZone4.xmax - decoZone4.xmin;
                        var ymin11: Int;
                        ymin11 = decoZone4.ymin;
                        var var888: Int;
                        var888 = decoZone4.ymax - decoZone4.ymin;
                        for (var889 in 0...var888) {
                            for (var892 in 0...var884) {
                                var wid36: Int;
                                wid36 = lmap44.wid;
                                var var897: Int;
                                var897 = xmin8 + var892 + (ymin10 + var889) * lmap44.wid;
                                var decoGrid6: Array<Int>;
                                decoGrid6 = lmap44.decoGrid;
                                var var900: Int;
                                var900 = Type.enumIndex(var879);
                                decoGrid6[var897] = decoGrid6[var897] | 1 << var900;
                            }
                        }
                        zones.push(decoZone4);
                        start = -1;
                        bgWall1 = null;
                    }
                }
            }
        }
        Boot.tryRender();
        if (Main.ME.options.debug == null || !cast(Main.ME.options.debug.speedDeco, Bool)) {
            zones = cast zones.concat(this.lmap.listDecoZones(64, 4));
            var freeWallZones: Array<DecoZone> = this.lmap.listDecoZones(8, 4, 147462);
            for (z in freeWallZones) {
                var lmap45: LevelMap;
                lmap45 = this.lmap;
                var var933: DecoFlag;
                var933 = DecoFlag.Decorated;
                var zXmin3: Int;
                zXmin3 = z.xmin;
                var zYmin3: Int;
                zYmin3 = z.ymin;
                var zXmin4: Int;
                zXmin4 = z.xmin;
                var var938: Int;
                var938 = z.xmax - z.xmin;
                var zYmin4: Int;
                zYmin4 = z.ymin;
                var var942: Int;
                var942 = z.ymax - z.ymin;
                for (var943 in 0...var942) {
                    for (var946 in 0...var938) {
                        var wid37: Int;
                        wid37 = lmap45.wid;
                        var var951: Int;
                        var951 = zXmin3 + var946 + (zYmin3 + var943) * lmap45.wid;
                        var decoGrid7: Array<Int>;
                        decoGrid7 = lmap45.decoGrid;
                        var var954: Int;
                        var954 = Type.enumIndex(var933);
                        decoGrid7[var951] = decoGrid7[var951] | 1 << var954;
                    }
                }
            }
            zones = cast zones.concat(freeWallZones);
        }
        return zones;
    }

    public function spawnPirates(): Void {
        if (pr.Game.ME == null || pr.Game.ME.hero == null) {
            return;
        }
        var tier: Int = 100;
        var pirate: en.Mob = en.Mob.create("PirateChief", this.level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, tier);
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> pr.Game.ME.decreasingSlowMo(0.08, 0.3), 0, null);
        gc.cm.__add(__anon_31563, 200, null);
        gc.cm.__add(() -> this.level.fx.petSpawn(pirate, 13382451), 0, null);
        gc.cm.__add(__anon_31565, 700, null);
        gc.cm.__add(() -> pirate.lookAt(this.level.game.hero), 0, null);
        gc.cm.__add(() -> pirate.say("Pirate ?!", null, null, null), 0, null);
        gc.cm.__add(__anon_31568, 100, null);
        gc.cm.__add(() -> pirate.sprScaleX *= -1.0, 0, null);
        gc.cm.__add(() -> pirate.say("Pirate ??", null, null, null), 0, null);
        gc.cm.__add(__anon_31571, 400, null);
        gc.cm.__add(() -> pirate.sprScaleX *= -1.0, 0, null);
        gc.cm.__add(() -> pirate.say("Pirate !!!", null, null, null), 0, null);
        gc.cm.__add(__anon_31574, 500, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        this.delayer.addS(null, () -> pirate.say("Pirate !!!!!", null, null, null), 8.0);
        var delayer2: Delayer = this.delayer;
        var var88: String = null;
        var spawnPirates2: (Void -> Void) = this.spawnPirates;
        var var90: Float = 8.0;
        var var19: Float = 7.0;
        var var20: Float;
        if (null == null) {
            var20 = Math.random();
        } else {
            var20 = (null : () -> Dynamic)();
        }
        delayer2.addS(var88, spawnPirates2, var90 + var19 * var20);
    }

    public function onApplyOptions(): Void {
        var isBgDarkenerVisible: Bool = Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0;
        this.groupBgFilterProps.setVisibility(isBgDarkenerVisible);
        if (isBgDarkenerVisible) {
            this.groupBgFilterProps.setAlpha(Main.ME.options.backgroundDarkenerAlpha);
        }
    }

    public static function __anon_31534(p: __ClosureCtx_17552, tiles: Float, inf: Null<Float>, this_: Int): Void {
        (switch (p) { case __ClosureCtx_17552.Ctx(__param, _, _, _): __param; }).vfill(cast (switch (p) { case __ClosureCtx_17552.Ctx(_, __param, _, _): __param; }), tiles, inf, null, null, (switch (p) { case __ClosureCtx_17552.Ctx(_, _, _, __param): __param; }).rng.random, null, 0.0, (switch (p) { case __ClosureCtx_17552.Ctx(_, _, __param, _): __param; }).fill.scrollY);
    }

    public static function __anon_31563(): Void {
    }

    public static function __anon_31565(): Void {
    }

    public static function __anon_31568(): Void {
    }

    public static function __anon_31571(): Void {
    }

    public static function __anon_31574(): Void {
    }
}
