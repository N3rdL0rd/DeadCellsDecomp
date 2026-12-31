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

class LevelDisp extends Process {
    public var lmap: LevelMap;
    public var level: pr.Level;
    public var parallaxInfo: Array<Rows.LevelParallaxRow>;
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
    public var parallaxes: Array<h2d.Object>;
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

    public function new(p: pr.Level, map: LevelMap, parallaxInfo: Array<Rows.LevelParallaxRow>) {
        this.oneWayLightWallOffset = 0.25;
        this.rendered = false;
        super(p);
        this.level = p;
        this.lmap = map;
        this.parallaxInfo = parallaxInfo;
        this.parallaxes = ([] : Array<h2d.Object>);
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

    public function loadRenderConf(forceBiome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; }): Void {
        var dat: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = (forceBiome != null ? forceBiome : (cast this.lmap.biome));
        var ambientScale: Float = 1.0;
        if (dat.ambientScale != null) {
            ambientScale = cast(dat.ambientScale, Float);
        }
        var datAmbient: Int = dat.ambient;
        var value: Float = ambientScale / 255.0;
        var x: Float = (datAmbient >> 16 & 255) * value;
        var y: Float = (datAmbient >> 8 & 255) * value;
        var z: Float = (datAmbient & 255) * value;
        var varAlpha: Float = (datAmbient >>> 24) * value;
        var scrollerAmbientLight: h3d.Vector = this.level.scroller.ambientLight;
        scrollerAmbientLight.x = x;
        scrollerAmbientLight.y = y;
        scrollerAmbientLight.z = z;
        scrollerAmbientLight.w = (varAlpha = 1.0);
        var scrollerFogColor: h3d.Vector = this.level.scroller.fogColor;
        var n: Int = -16777216 | dat.fog;
        scrollerFogColor.x = (n >> 16 & 255) / 255.0;
        scrollerFogColor.y = (n >> 8 & 255) / 255.0;
        scrollerFogColor.z = (n & 255) / 255.0;
        scrollerFogColor.w = (n >>> 24) / 255.0;
        var scrollerShadowColor: h3d.Vector = this.level.scroller.shadowColor;
        var n2: Int = -16777216 | dat.celShadow;
        scrollerShadowColor.x = (n2 >> 16 & 255) / 255.0;
        scrollerShadowColor.y = (n2 >> 8 & 255) / 255.0;
        scrollerShadowColor.z = (n2 & 255) / 255.0;
        scrollerShadowColor.w = (n2 >>> 24) / 255.0;
        var n3: Int = -16777216 | cast(dat.cloud == null ? 16777215 : dat.cloud, Int);
        this.cloudColor = new h3d.Vector((n3 >> 16 & 255) * 0.00392156862745098, (n3 >> 8 & 255) * 0.00392156862745098, (n3 & 255) * 0.00392156862745098, (n3 >>> 24) * 0.00392156862745098);
        this.level.scroller.fogFactor = dat.fogScale;
        var n4: Int = -16777216 | dat.smoke;
        this.smokeColor = new h3d.Vector((n4 >> 16 & 255) * 0.00392156862745098, (n4 >> 8 & 255) * 0.00392156862745098, (n4 & 255) * 0.00392156862745098, (n4 >>> 24) * 0.00392156862745098);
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
        this.level.scroller.depthScale = cast(110.0, Float);
        if (this.smokeShader != null) {
            this.tgSmoke.removeShader(this.smokeShader);
        }
        var tex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tex.set_wrap(h3d.mat.Data.Wrap.Repeat);
        this.smokeShader = new Foggy(tex);
        (cast this.tgSmoke.addShader(this.smokeShader) : Foggy);
        if (dat.smokeShader != null) {
            var sdat: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; } = dat.smokeShader;
            if (sdat.mode != null) {
                var smokeShader2: Foggy = this.smokeShader;
                smokeShader2.mode = cast(sdat.mode, Int);
            }
            if (sdat.alpha != null) {
                this.smokeShader.alpha = cast(sdat.alpha, Float);
            }
            if (sdat.contrib != null) {
                this.smokeShader.contrib = cast(sdat.contrib, Float);
            }
            if (sdat.power != null) {
                this.smokeShader.power = cast(sdat.power, Float);
            }
            if (sdat.scale != null) {
                this.smokeShader.scale = cast(sdat.scale, Float);
            }
            if (sdat.speed != null) {
                this.smokeShader.speed = cast(sdat.speed, Float);
            }
        }
        if (ui.Console.ME.flags.exists("nofx")) {
            this.smokeShader.alpha = 0.0;
        }
        var smokeColor3: h3d.Vector = this.smokeColor;
        var w2: Float = smokeColor3.w;
        var x2: Float = smokeColor3.x;
        var y2: Float = smokeColor3.y;
        var z2: Float = smokeColor3.z;
        x2 *= 0.33;
        y2 *= 0.33;
        z2 *= 0.33;
        var w2_2: Float = w2 < 0.0 ? 0.0 : (w2 > 1.0 ? 1.0 : w2);
        var n5: Int = Std.int(w2_2 * 255.0 + 0.499) << 24;
        var x2_2: Float = x2 < 0.0 ? 0.0 : (x2 > 1.0 ? 1.0 : x2);
        var n6: Int = n5 | Std.int(x2_2 * 255.0 + 0.499) << 16;
        var y2_2: Float = y2 < 0.0 ? 0.0 : (y2 > 1.0 ? 1.0 : y2);
        var n7: Int = n6 | Std.int(y2_2 * 255.0 + 0.499) << 8;
        var z2_2: Float = z2 < 0.0 ? 0.0 : (z2 > 1.0 ? 1.0 : z2);
        this.biomeFxColor = (n7 | Std.int(z2_2 * 255.0 + 0.499)) & 16777215;
        if (!ui.Console.ME.flags.exists("nofx")) {
            this.loadCamFog(dat);
        }
    }

    public function loadCamFog(dat: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; }): Void {
        if (this.camFog != null) {
            var camFog: h2d.Graphics = this.camFog;
            if (camFog != null && camFog.parent != null) {
                camFog.parent.removeChild(camFog);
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
            t.set_wrap(h3d.mat.Data.Wrap.Repeat);
            var s: CamFog = new CamFog(t);
            this.camFogShader = s;
            var sColor__: h3d.Vector = s.topColor;
            sColor__.x = (topColor >>> 16 & 255) / 255.0;
            sColor__.y = (topColor >>> 8 & 255) / 255.0;
            sColor__.z = (topColor & 255) / 255.0;
            sColor__.w = (topColor >>> 24) / 255.0;
            sColor__ = s.botColor;
            sColor__.x = (botColor >>> 16 & 255) / 255.0;
            sColor__.y = (botColor >>> 8 & 255) / 255.0;
            sColor__.z = (botColor & 255) / 255.0;
            sColor__.w = (botColor >>> 24) / 255.0;
            s.topColor.w = topAlpha;
            s.botColor.w = botAlpha;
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
        var sbAddPropsChildren: Array<h2d.Object> = cast this.sbAddProps.children;
        var length2: Int = sbAddPropsChildren.length;
        var e: h2d.Object;
        for (i in 0...length2) {
            e = sbAddPropsChildren[i];
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        var sbLevelPropsFrontChildren: Array<h2d.Object> = cast this.sbLevelPropsFront.children;
        var length3: Int = sbLevelPropsFrontChildren.length;
        for (i2 in 0...length3) {
            e = sbLevelPropsFrontChildren[i2];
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
        this.parallaxes = ([] : Array<h2d.Object>);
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
        var n: Null<Int> = 0;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.lmap.infos.flagsProps;
        var flag: Bool;
        if (n != null) {
            flag = infosFlagsProps.genFlags & 1 << cast(n, Int) != 0;
        } else {
            if (null != null) {
                flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (flag) {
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
            var n2: Int;
            n2 = i;
            i++;
            if (n2 % 20 == 0) {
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
        var parallaxes: Array<Rows.LevelParallaxRow> = cast this.parallaxInfo.copy();
        parallaxes.reverse();
        for (inf in parallaxes) {
            if (inf.visible) {
                this.renderParallax(inf, null);
            }
        }
    }

    public function getDepthFromInfos(inf: Rows.LevelParallaxRow): Int {
        if (inf.props.customDepth == null) {
            return Const.DP_BACKGROUND;
        }
        switch (cast(inf.props.customDepth, Int)) {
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

    public function getParallaxBounds(inf: Rows.LevelParallaxRow): h2d.col.Bounds {
        return null;
    }

    public function getParallaxScrollMaxY(inf: Rows.LevelParallaxRow): Null<Int> {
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

    public function generateParallax(inf: Rows.LevelParallaxRow): Parallax {
        var none: h2d.BlendMode;
        var bounds: h2d.col.Bounds = this.getParallaxBounds(inf);
        var p: Parallax = this.createBoundedParallax(this.getDepthFromInfos(inf), bounds, inf.scrollX, inf.scrollY);
        var positionBounds: h2d.col.Bounds = (bounds != null ? bounds : this.lmap.bounds);
        p.x = (positionBounds.xMax - positionBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        p.y = (positionBounds.yMax - positionBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int);
        var tile: h2d.Tile = this.level.slib.getTileRandom(inf.tileName, inf.pivotX, inf.pivotY, this.rng.random, null);
        var bitmap2: h2d.Bitmap;
        var bitmap: h2d.Bitmap;
        if (inf.scatter) {
            var scatterer: Scatterer = new Scatterer(p);
            bitmap2 = new h2d.Bitmap(tile, scatterer);
            bitmap = bitmap2;
            this.applyScatterConf(scatterer, this.lmap.biome.scatterConf);
        } else {
            bitmap2 = new h2d.Bitmap(tile, p);
            bitmap = bitmap2;
        }
        if (inf.scaling.type != 0) {
            if (inf.scaling.type == 1) {
                var pVwid: Float;
                pVwid = p.vwid;
                var pBounds: h2d.col.Bounds;
                pBounds = p.bounds;
                bitmap2.scaleX = ((pBounds.xMax - pBounds.xMin - pVwid) * p.scrollX + pVwid) / tile.width;
                var pVhei: Float;
                pVhei = p.vhei;
                var pBounds2: h2d.col.Bounds;
                pBounds2 = p.bounds;
                bitmap2.scaleY = ((pBounds2.yMax - pBounds2.yMin - pVhei) * p.scrollY + pVhei) / tile.height;
            }
            bitmap2.scaleX *= cast((cast(inf.scaling.scaleX, Float) > 0.0 ? inf.scaling.scaleX : cast 1), Float);
            bitmap2.scaleY *= cast((cast(inf.scaling.scaleY, Float) > 0.0 ? inf.scaling.scaleY : cast 1), Float);
        }
        if (inf.props.flipY == true) {
            tile.flipY();
        }
        if (inf.props.flipX == true) {
            tile.flipX();
        }
        if (inf.props.alpha != null) {
            var propsAlpha: Null<Float> = inf.props.alpha;
            bitmap2.alpha = cast(propsAlpha, Float);
        }
        var infBlendMode: Int = inf.blendMode;
        switch ((infBlendMode : SwitchCases.BlendModeCase)) {
            case 0:
                none = h2d.BlendMode.None;
            case 1:
                none = h2d.BlendMode.Alpha;
            case 2:
                none = h2d.BlendMode.Add;
            case 3:
                none = h2d.BlendMode.AlphaAdd;
            case 4:
                none = h2d.BlendMode.SoftAdd;
            case 5:
                none = h2d.BlendMode.Multiply;
            case 6:
                none = h2d.BlendMode.Erase;
            case 7:
                none = h2d.BlendMode.Screen;
            case 8:
                none = h2d.BlendMode.Sub;
            case 9:
                none = h2d.BlendMode.Max;
            case 10:
                none = h2d.BlendMode.Min;
        }
        bitmap2.blendMode = none;
        if (inf.props.normalMap != null && inf.props.normalMap == true) {
            var shader_: NormalMap = new NormalMap(this.level.norm);
            if (cast(inf.props.flipX, Bool)) {
                shader_.scale.x = -1.0;
            }
            (cast bitmap2.addShader(shader_) : NormalMap);
        }
        if (inf.props.angle != null) {
            p.rotation = cast(inf.props.angle, Float) * 0.01745329238;
        }
        if (inf.color != null) {
            var color2: h3d.Vector = bitmap2.color;
            var n: Int = -16777216 | cast(inf.color, Int);
            color2.x = (n >> 16 & 255) / 255.0;
            color2.y = (n >> 8 & 255) / 255.0;
            color2.z = (n & 255) / 255.0;
            color2.w = (n >>> 24) / 255.0;
        }
        var infReflected: Bool = inf.reflected;
        if (inf.isCloud) {
            if (this.cloudShader == null) {
                this.initCloudShader();
            }
            var color3: h3d.Vector = bitmap2.color;
            var cloudColor: h3d.Vector = this.cloudColor;
            color3.x = cloudColor.x;
            color3.y = cloudColor.y;
            color3.z = cloudColor.z;
            color3.w = cloudColor.w;
            (cast bitmap2.addShader(this.cloudShader) : Foggy);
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
            var layer: { var id: String; } = (inf : Data.Level_parallax).layer;
            this.applyLayerConf(bitmap, layer.id);
        }
        return p;
    }

    public function generateParallaxGroup(inf: Rows.LevelParallaxRow): ParallaxGroup {
        var self = this;
        var none: h2d.BlendMode;
        var self: LevelDisp = this;
        var tile3: h2d.Tile;
        var parallaxOnAddCallback: ((Float, Null<Float>, Int) -> Void);
        var parallaxOnAddCallback2: ((Float, Float, Int) -> Void);
        var bounds: h2d.col.Bounds = this.getParallaxBounds(inf);
        var scrollMaxY: Null<Int> = this.getParallaxScrollMaxY(inf);
        var levelSlib: SpriteLib = this.level.slib;
        if (levelSlib.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var p: ParallaxGroup = this.createBoundedParallaxGroup(levelSlib.pages[0], this.getDepthFromInfos(inf), bounds, scrollMaxY, inf.scrollX, inf.scrollY, inf.position.levelX, inf.position.levelY);
        var positionBounds: h2d.col.Bounds = (bounds != null ? bounds : this.lmap.bounds);
        p.x = (positionBounds.xMax - positionBounds.xMin) * inf.position.levelX + cast(inf.position.offsetX, Int);
        p.y = (positionBounds.yMax - positionBounds.yMin) * inf.position.levelY + cast(inf.position.offsetY, Int);

        switch ((inf.blendMode : SwitchCases.BlendModeCase)) {
            case 0:
                none = h2d.BlendMode.None;
            case 1:
                none = h2d.BlendMode.Alpha;
            case 2:
                none = h2d.BlendMode.Add;
            case 3:
                none = h2d.BlendMode.AlphaAdd;
            case 4:
                none = h2d.BlendMode.SoftAdd;
            case 5:
                none = h2d.BlendMode.Multiply;
            case 6:
                none = h2d.BlendMode.Erase;
            case 7:
                none = h2d.BlendMode.Screen;
            case 8:
                none = h2d.BlendMode.Sub;
            case 9:
                none = h2d.BlendMode.Max;
            case 10:
                none = h2d.BlendMode.Min;
        }
        p.blendMode = none;
        if (inf.color != null) {
            var pColor: h3d.Vector = p.color;
            var color: Int = -16777216 | cast(inf.color, Int);
            pColor.x = (color >> 16 & 255) / 255.0;
            pColor.y = (color >> 8 & 255) / 255.0;
            pColor.z = (color & 255) / 255.0;
            pColor.w = (color >>> 24) / 255.0;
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
            var cloudColor: h3d.Vector = this.cloudColor;
            pColor2.x = cloudColor.x;
            pColor2.y = cloudColor.y;
            pColor2.z = cloudColor.z;
            pColor2.w = cloudColor.w;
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
            var layer: { var id: String; } = (inf : Data.Level_parallax).layer;
            this.applyLayerConf(p, layer.id);
        }
        var levelSlib2: SpriteLib = this.level.slib;
        var infTileName: String = inf.tileName;
        var tiles: Array<h2d.Tile> = ([] : Array<h2d.Tile>);
        for (item in (infTileName == null ? levelSlib2.currentGroup : levelSlib2.groups.get(infTileName)).anim) {
            tile3 = self.level.slib.getTile(inf.tileName, item, inf.pivotX, inf.pivotY, null);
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
                parallaxOnAddCallback2 = parallaxOnAddCallback;
                onAdd = parallaxOnAddCallback2;
            }
            this.parallaxHFill(p, tiles, inf, this.rng.random, onAdd, randomAdditionalTile);
        } else {
            if (inf.fill.vfill != 0) {
                this.parallaxVFill(p, tiles, inf, this.rng.random, null);
            }
        }
        return p;
    }

    public function renderParallax(infos: Rows.LevelParallaxRow, parallaxName: String): Void {
        var inf: Rows.LevelParallaxRow = infos;
        if (infos == null && parallaxName != null) {
            var parallaxInfo = this.parallaxInfo;
            var i = 0;
            while (i < parallaxInfo.length) {
                var p = parallaxInfo[i++];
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
        var currentGroup: LibGroup = (infTileName == null ? levelSlib.currentGroup : levelSlib.groups.get(infTileName));
        if (currentGroup == null) {
            var errorMsg: String = 'Parallax layer "${inf.name}": No tile or group of name "${inf.tileName}" found.';
            throw errorMsg;
        }
        if (inf.fill.hfill != 0 || inf.fill.vfill != 0) {
            var generateParallaxGroup: ParallaxGroup = this.generateParallaxGroup(inf);
            this.onAddParallax(inf, null, generateParallaxGroup);
        } else {
            var generateParallax: Parallax = this.generateParallax(inf);
            this.onAddParallax(inf, generateParallax, null);
        }
    }

    public function parallaxHFill(p: ParallaxGroup, tiles: Array<h2d.Tile>, inf: Rows.LevelParallaxRow, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), y: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
	var fromX:Null<Float>;
	if (inf.fill.fromX != null) {
		var pBounds:h2d.col.Bounds = p.bounds;
		var boundsXMin:Float = p.bounds.xMin;
		fromX = boundsXMin + (pBounds.xMax - pBounds.xMin) * cast(inf.fill.fromX, Float);
	} else {
		fromX = null;
	}
	var toX:Null<Float>;
	if (inf.fill.toX != null) {
		var pBounds2:h2d.col.Bounds = p.bounds;
		var boundsXMin2:Float = p.bounds.xMin;
		toX = boundsXMin2 + (pBounds2.xMax - pBounds2.xMin) * cast(inf.fill.toX, Float);
	} else {
		toX = null;
	}
	if (inf.fill.hfill == 1) {
		var density:Null<Float> = cast(inf.fill.densityX, Float) > 0 ? inf.fill.densityX : 1.0;
		p.hfill(tiles, y + cast(inf.fill.offsetY, Float), fromX, toX, density, rng, onAdd, inf.fill.scrollX);
	} else {
		if (inf.fill.hfill == 2) {
			p.hfillRand(tiles, y + cast(inf.fill.offsetY, Float), fromX, toX, cast(inf.fill.minSpaceX, Int), cast(inf.fill.maxSpaceX, Int), rng, onAdd, inf.fill.scrollX, randomAdditionalTile);
		}
	}
}

    public function parallaxVFill(p: ParallaxGroup, tiles: Array<h2d.Tile>, inf: Rows.LevelParallaxRow, rng: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void)): Void {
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

    public function getParallaxOnAddCallback(p: ParallaxGroup, tiles: Array<h2d.Tile>, inf: Rows.LevelParallaxRow): ((Float, Null<Float>, Int) -> Void) {
        return function(x: Float, y: Null<Float>, id: Int): Void {
            p.vfill(cast tiles, x, y, null, null, this.rng.random, null, 0.0, inf.fill.scrollY);
        };
    }

    public function initCloudShader(): Void {
        var tfog: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        tfog.set_wrap(h3d.mat.Data.Wrap.Repeat);
        this.cloudShader = new Foggy(tfog);
    }

    public function onAddParallax(inf: Rows.LevelParallaxRow, p: Parallax, pg: ParallaxGroup): Void {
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
        var n: Int = this.lmap.hei - 1;
        for (cy in 1...n) {
            var n2: Int;
            var wid: Int;
            n2 = this.lmap.wid - 1;
            for (cx in 1...n2) {
                var lmap7: LevelMap;
                lmap7 = this.lmap;
                if (((cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei ? lmap7.collisions[cx + cy * lmap7.wid] & 225 == 1 : true))) {
                    continue;
                }
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var flag: Bool;
                if (((cx - 1 >= 0 && cx - 1 < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.collisions[cx - 1 + cy * lmap2.wid] & 225 == 1 : true))) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    if (cx >= 0 && cx < lmap3.wid && cy - 1 >= 0 && cy - 1 < lmap3.hei) {
                        flag = lmap3.collisions[cx + (cy - 1) * lmap3.wid] & 225 == 1;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = false;
                }
                var flag2: Bool;
                if (flag) {
                    var lmap8: LevelMap;
                    lmap8 = this.lmap;
                    flag2 = ((cx >= 0 && cx < lmap8.wid && cy - 1 >= 0 && cy - 1 < lmap8.hei ? lmap8.decoGrid[cx + (cy - 1) * lmap8.wid] : 0)) & 16384 == 0;
                } else {
                    flag2 = false;
                }
                var flag3: Bool;
                if (flag2) {
                    var lmap9: LevelMap;
                    lmap9 = this.lmap;
                    var n3: Int;
                    n3 = cy - 1;
                    var flag4: Bool;
                    if (cx >= 0 && cx < lmap9.wid && cy - 1 >= 0 && cy - 1 < lmap9.hei) {
                        if (lmap9.collisions[cx + n3 * lmap9.wid] & 8 != 0) {
                            if (((cx >= 0 && cx < lmap9.wid && n3 + 1 >= 0 && n3 + 1 < lmap9.hei ? lmap9.collisions[cx + (n3 + 1) * lmap9.wid] & 1 != 0 : true))) {
                                if (cx >= 0 && cx < lmap9.wid && n3 - 1 >= 0 && n3 - 1 < lmap9.hei) {
                                    flag4 = lmap9.collisions[cx + (n3 - 1) * lmap9.wid] & 512 != 0;
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = true;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = false;
                    }
                    flag3 = !flag4;
                } else {
                    flag3 = false;
                }
                var topLeft: CornerType;
                var type: CornerType;
                if (flag3) {
                    topLeft = CornerType.TopLeft;
                    type = topLeft;
                } else {
                    var lmap10: LevelMap;
                    lmap10 = this.lmap;
                    var flag5: Bool;
                    if (((cx + 1 >= 0 && cx + 1 < lmap10.wid && cy >= 0 && cy < lmap10.hei ? lmap10.collisions[cx + 1 + cy * lmap10.wid] & 225 == 1 : true))) {
                        var lmap4: LevelMap;
                        lmap4 = this.lmap;
                        if (cx >= 0 && cx < lmap4.wid && cy - 1 >= 0 && cy - 1 < lmap4.hei) {
                            flag5 = lmap4.collisions[cx + (cy - 1) * lmap4.wid] & 225 == 1;
                        } else {
                            flag5 = true;
                        }
                    } else {
                        flag5 = false;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var lmap11: LevelMap;
                        lmap11 = this.lmap;
                        flag6 = ((cx >= 0 && cx < lmap11.wid && cy - 1 >= 0 && cy - 1 < lmap11.hei ? lmap11.decoGrid[cx + (cy - 1) * lmap11.wid] : 0)) & 16384 == 0;
                    } else {
                        flag6 = false;
                    }
                    var flag7: Bool;
                    if (flag6) {
                        var lmap12: LevelMap;
                        lmap12 = this.lmap;
                        var n4: Int;
                        n4 = cy - 1;
                        var flag8: Bool;
                        if (cx >= 0 && cx < lmap12.wid && cy - 1 >= 0 && cy - 1 < lmap12.hei) {
                            if (lmap12.collisions[cx + n4 * lmap12.wid] & 8 != 0) {
                                if (((cx >= 0 && cx < lmap12.wid && n4 + 1 >= 0 && n4 + 1 < lmap12.hei ? lmap12.collisions[cx + (n4 + 1) * lmap12.wid] & 1 != 0 : true))) {
                                    flag8 = cx >= 0 && cx < lmap12.wid && n4 - 1 >= 0 && n4 - 1 < lmap12.hei && lmap12.collisions[cx + (n4 - 1) * lmap12.wid] & 512 != 0;
                                } else {
                                    flag8 = true;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = false;
                        }
                        flag7 = !flag8;
                    } else {
                        flag7 = false;
                    }
                    if (flag7) {
                        topLeft = CornerType.TopRight;
                        type = topLeft;
                    } else {
                        var lmap13: LevelMap;
                        lmap13 = this.lmap;
                        var flag9: Bool;
                        if (((cx - 1 >= 0 && cx - 1 < lmap13.wid && cy >= 0 && cy < lmap13.hei ? lmap13.collisions[cx - 1 + cy * lmap13.wid] & 225 == 1 : true))) {
                            var lmap5: LevelMap;
                            lmap5 = this.lmap;
                            if (cx >= 0 && cx < lmap5.wid && cy + 1 >= 0 && cy + 1 < lmap5.hei) {
                                flag9 = lmap5.collisions[cx + (cy + 1) * lmap5.wid] & 225 == 1;
                            } else {
                                flag9 = true;
                            }
                        } else {
                            flag9 = false;
                        }
                        var flag10: Bool;
                        if (flag9) {
                            var lmap14: LevelMap;
                            lmap14 = this.lmap;
                            flag10 = ((cx >= 0 && cx < lmap14.wid && cy + 1 >= 0 && cy + 1 < lmap14.hei ? lmap14.decoGrid[cx + (cy + 1) * lmap14.wid] : 0)) & 16384 == 0;
                        } else {
                            flag10 = false;
                        }
                        if (flag10) {
                            topLeft = CornerType.BotLeft;
                            type = topLeft;
                        } else {
                            var lmap15: LevelMap;
                            lmap15 = this.lmap;
                            var hasCollEq: Bool;
                            if (((cx + 1 >= 0 && cx + 1 < lmap15.wid && cy >= 0 && cy < lmap15.hei ? lmap15.collisions[cx + 1 + cy * lmap15.wid] & 225 == 1 : true))) {
                                hasCollEq = this.lmap.hasCollEq(cx, cy + 1, 225, 1);
                            } else {
                                hasCollEq = false;
                            }
                            var flag11: Bool;
                            if (hasCollEq) {
                                var lmap16: LevelMap;
                                lmap16 = this.lmap;
                                flag11 = ((cx >= 0 && cx < lmap16.wid && cy + 1 >= 0 && cy + 1 < lmap16.hei ? lmap16.decoGrid[cx + (cy + 1) * lmap16.wid] : 0)) & 16384 == 0;
                            } else {
                                flag11 = false;
                            }
                            if (!flag11) {
                                continue;
                            }
                            topLeft = CornerType.BotRight;
                            type = topLeft;
                        }
                    }
                }
                var dx: Int;
                dx = 0;
                var dy: Int;
                dy = 0;
                switch (topLeft) {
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
                    var flag12: Bool;
                    if (!(this.lmap.hasCollEq(tx, cy, 225, 1))) {
                        var lmap18: LevelMap;
                        lmap18 = this.lmap;
                        flag12 = tx < 0 || tx >= lmap18.wid || cy - dy < 0 || cy - dy >= lmap18.hei || lmap18.collisions[tx + (cy - dy) * lmap18.wid] & 225 == 1;
                    } else {
                        flag12 = false;
                    }
                    var flag13: Bool;
                    if (flag12) {
                        var lmap19: LevelMap;
                        lmap19 = this.lmap;
                        var n5: Int;
                        n5 = cy - dy;
                        var flag14: Bool;
                        if (tx >= 0 && tx < lmap19.wid && cy - dy >= 0 && cy - dy < lmap19.hei) {
                            if (lmap19.collisions[tx + n5 * lmap19.wid] & 8 != 0) {
                                if (lmap19.hasColl(tx, n5 + 1)) {
                                    flag14 = tx >= 0 && tx < lmap19.wid && n5 - 1 >= 0 && n5 - 1 < lmap19.hei && lmap19.collisions[tx + (n5 - 1) * lmap19.wid] & 512 != 0;
                                } else {
                                    flag14 = true;
                                }
                            } else {
                                flag14 = false;
                            }
                        } else {
                            flag14 = false;
                        }
                        flag13 = !flag14;
                    } else {
                        flag13 = false;
                    }
                    if (flag13) {
                        var lmap20: LevelMap;
                        lmap20 = this.lmap;
                        valid = ((tx >= 0 && tx < lmap20.wid && cy - dy >= 0 && cy - dy < lmap20.hei ? lmap20.decoGrid[tx + (cy - dy) * lmap20.wid] : 0)) & 16384 == 0;
                    } else {
                        valid = false;
                    }
                    if (!stonePF) {
                        var lmap21: LevelMap;
                        lmap21 = this.lmap;
                        stonePF = ((tx >= 0 && tx < lmap21.wid && cy - 1 >= 0 && cy - 1 < lmap21.hei ? lmap21.decoGrid[tx + (cy - 1) * lmap21.wid] : 0)) & 1048576 != 0;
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
                    if (!(this.lmap.hasCollEq(cx, ty, 225, 1))) {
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
        var m: Marker;
        var n: Int;
        for (m_it in r.getMarkersOfType("DisableDecorator")) {
            m = m_it;
            n = r.y;
            this.disableDecoratorAt((r.x + m.cx), r.y + m.cy, m.width, m.height, m.customId != null && m.customId.indexOf("noStamp", null) > -1);
        }
        var m: Marker;
        for (m_it in r.getMarkersOfType("Examinable")) {
            m = m_it;
            n = r.y;
            n = r.y + m.cy;
            n -= 2;
            var width: Int;
            width = m.width;
            width = m.width + 6;
            var mHeight: Int;
            mHeight = m.height;
            this.disableDecoratorAt((r.x + m.cx) - 3, n, width, m.height + 4);
        }
        var m: Marker;
        for (m_it in r.getMarkersOfType("BreakableGround")) {
            m = m_it;
            n = r.y;
            this.disableDecoratorAt((r.x + m.cx), r.y + m.cy, m.width, m.height);
        }
        m = r.getMarker("SpecialEquipment", null, false);
        if (m != null) {
            if (!(r.rType != "Entrance" && r.rType != "Exit")) {
                this.disableDecoratorAt(r.x + m.cx + (m.width >> 1) - 5, r.y + m.cy + m.height - 5, 10, 5);
            } else {
                this.disableDecoratorAt(r.x + m.cx, r.y + m.cy, m.width, m.height);
            }
        }
        var m: Marker;
        for (m_it in r.getMarkersOfType("ZDoor")) {
            m = m_it;
            var rY: Int;
            rY = r.y;
            this.disableDecoratorAt((r.x + m.cx), r.y + m.cy, m.width, m.height);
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
            al.light.shader.intensity = al.intensity + q1 * 0.1 + q2 * 0.06 + 0.16;
        }
        if (this.camFogShader != null) {
            var camFogShaderCameraPos__: h3d.Vector = this.camFogShader.cameraPos;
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
                var flag: Bool;
                if (bounds == null) {
                    flag = false;
                } else {
                    var xMin: Float;
                    xMin = bounds.xMin;
                    var yMin: Float;
                    yMin = bounds.yMin;
                    flag = !(levelViewport.x + (levelViewport.wid >> 1) + (cast 100) < xMin) && !(xMin + (bounds.xMax - bounds.xMin) < levelViewport.x - (levelViewport.wid >> 1) - (cast 100)) && !(levelViewport.y + (levelViewport.hei >> 1) + (cast 100) < yMin) && !(yMin + (bounds.yMax - bounds.yMin) < levelViewport.y - (levelViewport.hei >> 1) - (cast 100));
                }
                decoSprite.set_visible(flag);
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
        var tgSmoke: h2d.TileGroup = this.tgSmoke;
        if (tgSmoke != null && tgSmoke.parent != null) {
            tgSmoke.parent.removeChild(tgSmoke);
        }
        var sbAddProps: HSpriteBatch = this.sbAddProps;
        if (sbAddProps != null && sbAddProps.parent != null) {
            sbAddProps.parent.removeChild(sbAddProps);
        }
        var sbLevelPropsFront: HSpriteBatch = this.sbLevelPropsFront;
        if (sbLevelPropsFront != null && sbLevelPropsFront.parent != null) {
            sbLevelPropsFront.parent.removeChild(sbLevelPropsFront);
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
                        var decoGrid3: Int = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid] : 0);
                        if (decoGrid3 & cast(abortFlags, Int) != 0) {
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
                        var decoGrid4: Int = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid] : 0);
                        if (decoGrid4 & cast(requiredFlags, Int) == 0) {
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
                        var decoGrid: Array<Int>;
                        decoGrid = lmap4.decoGrid;
                        var wid3: Int;
                        wid3 = lmap4.wid;
                        var n: Int;
                        n = cx + cy * lmap4.wid;
                        var wid2: Int;
                        wid2 = lmap4.wid;
                        decoGrid[n] = lmap4.decoGrid[cx + cy * lmap4.wid] | cast(setFlags, Int);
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
            for (i in 0...firstLine.length) {
                if (i >= secondLine.length) {
                    break;
                }
                var firstPoint: { var x: Int; var y: Int; } = firstLine[i];
                var secondPoint: { var x: Int; var y: Int; } = secondLine[i];
                var iterator2: { function hasNext(): Bool; function next(): { var x: Int; var y: Int; }; } = (cast Bresenham.getFatLine(firstPoint.x, firstPoint.y, secondPoint.x, secondPoint.y, null) : { function iterator(): { function hasNext(): Bool; function next(): { var x: Int; var y: Int; }; }; }).iterator();
                while (iterator2.hasNext()) {
                    var cell: { var x: Int; var y: Int; } = iterator2.next();
                    overlappedCells.push(cell);
                }
            }
            if (abortFlags != null) {
                for (p in overlappedCells) {
                    var lmap2: LevelMap = this.lmap;
                    var pX: Int = p.x;
                    var pY: Int = p.y;
                    var decoGrid3: Int;
                    if (pX >= 0 && pX < lmap2.wid && pY >= 0 && pY < lmap2.hei) {
                        decoGrid3 = lmap2.decoGrid[pX + pY * lmap2.wid];
                    } else {
                        decoGrid3 = 0;
                    }
                    if (decoGrid3 & cast(abortFlags, Int) != 0) {
                        return null;
                    }
                }
            }
            if (requiredFlags != null) {
                for (p in overlappedCells) {
                    var lmap3: LevelMap = this.lmap;
                    var pX2: Int = p.x;
                    var pY2: Int = p.y;
                    var decoGrid4: Int;
                    if (pX2 >= 0 && pX2 < lmap3.wid && pY2 >= 0 && pY2 < lmap3.hei) {
                        decoGrid4 = lmap3.decoGrid[pX2 + pY2 * lmap3.wid];
                    } else {
                        decoGrid4 = 0;
                    }
                    if (decoGrid4 & cast(requiredFlags, Int) == 0) {
                        return null;
                    }
                }
            }
            if (setFlags != null) {
                for (p in overlappedCells) {
                    var lmap4: LevelMap = this.lmap;
                    var pX3: Int = p.x;
                    var pY3: Int = p.y;
                    var decoGrid: Array<Int> = lmap4.decoGrid;
                    var wid2: Int = lmap4.wid;
                    var n: Int = pX3 + pY3 * lmap4.wid;
                    var wid3: Int = lmap4.wid;
                    decoGrid[n] = lmap4.decoGrid[pX3 + pY3 * lmap4.wid] | cast(setFlags, Int);
                }
            }
        }
        var pixelPosX2: Int = Std.int(pixelPosX);
        var pixelPosY2: Int = Std.int(pixelPosY);
        if (t == null) {
            tool.log.LogUtils.logError("Try to add empty tile on tile group.", cast { fileName: "libs/heaps/StaticGeometryGroup.hx", lineNumber: 33, className: "libs.heaps.StaticGeometryGroup", methodName: "addTransform" });
        } else {
            var objectFromTile: h2d.TileGroup = group.getObjectFromTile(t);
            if (objectFromTile != null) {
                objectFromTile.content.addTransform(pixelPosX2, pixelPosY2, 1.0, 1.0, rotationAngle, objectFromTile.curColor, t);
            }
        }
        if (cast(overBgFilter, Bool)) {
            this.addPixelRotatedTile(this.groupBgFilterProps, t, pixelPosX, pixelPosY, setFlags, abortFlags, requiredFlags, rotationAngle, null);
        }
        return t;
    }

    public function hfill(group: StaticGeometryGroup, deck: RandDeck<h2d.Tile>, cx: Int, cy: Int, cwid: Int, density: Float = 1.0): Void {
        var targetWid: Int = cwid * 24;
        var curWid: Int = 0;
        var tiles: Array<{ var t: h2d.Tile; var w: Int; }> = ([] : Array<{ var t: h2d.Tile; var w: Int; }>);
        while (true) {
            var t: h2d.Tile = deck.peek();
            if (targetWid < curWid + t.width) {
                break;
            }
            curWid += t.width;
            var rng: Rand = this.rng;
            var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
            rng.seed = seed;
            tiles.push({ t: (density >= ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 ? deck.pop() : null), w: t.width });
            var lt: { var t: h2d.Tile; var w: Int; };
            lt = tiles[tiles.length - 1];
            if (lt.t != null && lt.t != t) {
                throw "nope";
            }
        }
        var offset: Int = Std.int((targetWid - curWid) * 0.5);
        var tx: Int = cx * 24 + offset;
        var ty: Int = (cy + 1) * 24;
        for (t in tiles) {
            if (t.t != null) {
                group.add(tx, ty, t.t);
            }
            tx += t.w;
        }
    }

    public function addFX(k: String, cx: Int, cy: Int, xr: Float, yr: Float): HSpriteBE {
        var assetsFx: SpriteLib = Assets.fx;
        var sbAddProps: HSpriteBatch = this.sbAddProps;
        var n: Null<Int> = 0;
        var xr2: Null<Float> = xr;
        var yr2: Null<Float> = yr;
        if (yr2 == null) {
            yr2 = 0.0;
        }
        if (xr2 == null) {
            xr2 = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        if (sbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
            sbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sbAddProps, assetsFx, k, n);
        var pivot: SpritePivot = hSpriteBE.pivot;
        pivot.centerFactorX = cast(xr2, Float);
        pivot.centerFactorY = cast(yr2, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        hSpriteBE.updateTile();
        var x: Float = Std.int((cx + xr) * 24.0);
        var y: Int = Std.int((cy + yr) * 24.0);
        hSpriteBE.x = x;
        hSpriteBE.y = y;
        return hSpriteBE;
    }

    public function addLight(x: Float, y: Float, col: Int, radiusCase: Float, intensity: Float, decayStart: Null<Float> = 0.55, animated: Null<Bool> = false): PointLight {
        var l: PointLight = new PointLight(null);
        this.level.scroller.addChildAt(l, Const.DP_ROOM_BACK_FX);
        this.lights.push(l);
        l.x = x;
        l.y = y;
        l.setColor(col);
        l.shader.intensity = intensity;
        l.set_range(radiusCase * 24.0);
        l.shader.decayStart = cast(decayStart, Float);
        l.depth = 0.25;
        if (cast(animated, Bool)) {
            this.animatedLights.push(new AnimatedLight(l));
        }
        return l;
    }

    public function addDecoLight(x: Float, y: Float, kind: String, radius: Float = -1.0): PointLight {
        var l: PointLight = new PointLight(null);
        this.level.scroller.addChildAt(l, Const.DP_ROOM_BACK_FX);
        l.x = x;
        l.y = y;
        this.applyLightConf(l, kind, radius);
        this.lights.push(l);
        return l;
    }

    public function disableDecoratorAt(cx: Int, cy: Int, wid: Int = 1, hei: Int = 1, noStamp: Bool = false): Void {
        var n: Int = cy + hei;
        for (y in cy...n) {
            var n2: Int;
            n2 = cx + wid;
            for (x in cx...n2) {
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                var wid2: Int;
                wid2 = lmap2.wid;
                var n3: Int;
                n3 = x + y * lmap2.wid;
                var decoGrid2: Array<Int>;
                decoGrid2 = lmap2.decoGrid;
                var varrmw: Int;
                varrmw = decoGrid2[n3];
                decoGrid2[n3] = varrmw | 2;
                if (noStamp) {
                    var lmap3: LevelMap;
                    lmap3 = this.lmap;
                    var n4: Int;
                    n4 = x + y * lmap3.wid;
                    var decoGrid3: Array<Int>;
                    decoGrid3 = lmap3.decoGrid;
                    var varrmw: Int;
                    varrmw = decoGrid3[n4];
                    decoGrid3[n4] = varrmw | 8388608;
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
        var confIntensity2: Float;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (confIntensity == null) {
            confIntensity2 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(confIntensity);
            switch (typeof2) {
                case TInt, TFloat:
                    confIntensity2 = cast(confIntensity, Float);
                case TBool:
                    confIntensity2 = (cast(confIntensity, Bool) == true ? 1.0 : 0.0);
                case TClass(var23):
                    if (var23 != hl.types.ArrayBase) {
                        if (var23 != String) {
                            confIntensity2 = 0.0;
                        } else {
                            var confIntensity3: String;
                            if (confIntensity == null) {
                                confIntensity3 = null;
                            } else {
                                confIntensity3 = Std.string(confIntensity);
                            }
                            confIntensity2 = cast(Std.parseInt("0x" + confIntensity3.substr(1, 999)), Int);
                        }
                    } else {
                        var confIntensity4: Array<Float>;
                        confIntensity4 = confIntensity;
                        if (confIntensity4.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var confIntensity5: Float;
                                confIntensity5 = confIntensity4[0];
                                var value: Float;
                                if (rangeRng == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float;
                                    seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float;
                                value2 = confIntensity5 * value;
                                var value3: Float;
                                if (Type.typeof(confIntensity4[0]) == Type.ValueType.TInt) {
                                    value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                                } else {
                                    value3 = value2;
                                }
                                confIntensity2 = value3;
                            } else {
                                confIntensity2 = confIntensity4[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                confIntensity2 = (confIntensity4[0] + confIntensity4[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var confIntensity6: Float;
                                    confIntensity6 = confIntensity4[0];
                                    var rangeUpper: Float = confIntensity4[1];
                                    confIntensity2 = confIntensity6 + Math.random() * (rangeUpper - confIntensity6);
                                } else {
                                    var confIntensity7: Float;
                                    confIntensity7 = confIntensity4[0];
                                    var seed2: Float;
                                    seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    confIntensity2 = confIntensity7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (confIntensity4[1] - confIntensity7);
                                }
                            }
                        }
                    }
                default:
                    confIntensity2 = 0.0;
            }
        }
        l.shader.intensity = confIntensity2;
        var confDecayStart: Dynamic = conf.decayStart;
        var confDecayStart2: Float;
        var rangeRng2: libs.Rand = null;
        var rangeDeterministic2: Bool = false;
        if (confDecayStart == null) {
            confDecayStart2 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(confDecayStart);
            switch (typeof3) {
                case TInt, TFloat:
                    confDecayStart2 = cast(confDecayStart, Float);
                case TBool:
                    confDecayStart2 = (cast(confDecayStart, Bool) == true ? 1.0 : 0.0);
                case TClass(var187):
                    if (var187 != hl.types.ArrayBase) {
                        if (var187 != String) {
                            confDecayStart2 = 0.0;
                        } else {
                            var confDecayStart3: String;
                            if (confDecayStart == null) {
                                confDecayStart3 = null;
                            } else {
                                confDecayStart3 = Std.string(confDecayStart);
                            }
                            confDecayStart2 = cast(Std.parseInt("0x" + confDecayStart3.substr(1, 999)), Int);
                        }
                    } else {
                        var confDecayStart4: Array<Float>;
                        confDecayStart4 = confDecayStart;
                        if (confDecayStart4.length == 1) {
                            if (!rangeDeterministic2 && !Cdb.NO_RANDOM) {
                                var confDecayStart5: Float;
                                confDecayStart5 = confDecayStart4[0];
                                var value4: Float;
                                if (rangeRng2 == null) {
                                    value4 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed3: Float;
                                    seed3 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                    rangeRng2.seed = seed3;
                                    value4 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value5: Float;
                                value5 = confDecayStart5 * value4;
                                var value6: Float;
                                if (Type.typeof(confDecayStart4[0]) == Type.ValueType.TInt) {
                                    value6 = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0)));
                                } else {
                                    value6 = value5;
                                }
                                confDecayStart2 = value6;
                            } else {
                                confDecayStart2 = confDecayStart4[0];
                            }
                        } else {
                            if (rangeDeterministic2) {
                                confDecayStart2 = (confDecayStart4[0] + confDecayStart4[1]) * 0.5;
                            } else {
                                if (rangeRng2 == null) {
                                    var confDecayStart6: Float;
                                    confDecayStart6 = confDecayStart4[0];
                                    var rangeUpper2: Float = confDecayStart4[1];
                                    confDecayStart2 = confDecayStart6 + Math.random() * (rangeUpper2 - confDecayStart6);
                                } else {
                                    var confDecayStart7: Float;
                                    confDecayStart7 = confDecayStart4[0];
                                    var seed4: Float;
                                    seed4 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                    rangeRng2.seed = seed4;
                                    confDecayStart2 = confDecayStart7 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (confDecayStart4[1] - confDecayStart7);
                                }
                            }
                        }
                    }
                default:
                    confDecayStart2 = 0.0;
            }
        }
        l.shader.decayStart = confDecayStart2;
        var confDecayPower: Dynamic = conf.decayPower;
        var confDecayPower2: Float;
        var rangeRng3: libs.Rand = null;
        var rangeDeterministic3: Bool = false;
        if (confDecayPower == null) {
            confDecayPower2 = 0.0;
        } else {
            var typeof4: Type.ValueType = Type.typeof(confDecayPower);
            switch (typeof4) {
                case TInt, TFloat:
                    confDecayPower2 = cast(confDecayPower, Float);
                case TBool:
                    confDecayPower2 = (cast(confDecayPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var330):
                    if (var330 != hl.types.ArrayBase) {
                        if (var330 != String) {
                            confDecayPower2 = 0.0;
                        } else {
                            var confDecayPower3: String;
                            if (confDecayPower == null) {
                                confDecayPower3 = null;
                            } else {
                                confDecayPower3 = Std.string(confDecayPower);
                            }
                            confDecayPower2 = cast(Std.parseInt("0x" + confDecayPower3.substr(1, 999)), Int);
                        }
                    } else {
                        var confDecayPower4: Array<Float>;
                        confDecayPower4 = confDecayPower;
                        if (confDecayPower4.length == 1) {
                            if (!rangeDeterministic3 && !Cdb.NO_RANDOM) {
                                var confDecayPower5: Float;
                                confDecayPower5 = confDecayPower4[0];
                                var value7: Float;
                                if (rangeRng3 == null) {
                                    value7 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed5: Float;
                                    seed5 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                    rangeRng3.seed = seed5;
                                    value7 = 0.9 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value8: Float;
                                value8 = confDecayPower5 * value7;
                                var value9: Float;
                                if (Type.typeof(confDecayPower4[0]) == Type.ValueType.TInt) {
                                    value9 = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0)));
                                } else {
                                    value9 = value8;
                                }
                                confDecayPower2 = value9;
                            } else {
                                confDecayPower2 = confDecayPower4[0];
                            }
                        } else {
                            if (rangeDeterministic3) {
                                confDecayPower2 = (confDecayPower4[0] + confDecayPower4[1]) * 0.5;
                            } else {
                                if (rangeRng3 == null) {
                                    var confDecayPower6: Float;
                                    confDecayPower6 = confDecayPower4[0];
                                    var rangeUpper3: Float = confDecayPower4[1];
                                    confDecayPower2 = confDecayPower6 + Math.random() * (rangeUpper3 - confDecayPower6);
                                } else {
                                    var confDecayPower7: Float;
                                    confDecayPower7 = confDecayPower4[0];
                                    var seed6: Float;
                                    seed6 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                    rangeRng3.seed = seed6;
                                    confDecayPower2 = confDecayPower7 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * (confDecayPower4[1] - confDecayPower7);
                                }
                            }
                        }
                    }
                default:
                    confDecayPower2 = 0.0;
            }
        }
        l.shader.decayPower = confDecayPower2;
        var confRadius: Dynamic = conf.radius;
        var confRadius2: Float;
        var rangeRng4: libs.Rand = null;
        var rangeDeterministic4: Bool = false;
        if (confRadius == null) {
            confRadius2 = 0.0;
        } else {
            var typeof5: Type.ValueType = Type.typeof(confRadius);
            switch (typeof5) {
                case TInt, TFloat:
                    confRadius2 = cast(confRadius, Float);
                case TBool:
                    confRadius2 = (cast(confRadius, Bool) == true ? 1.0 : 0.0);
                case TClass(var473):
                    if (var473 != hl.types.ArrayBase) {
                        if (var473 != String) {
                            confRadius2 = 0.0;
                        } else {
                            var confRadius3: String;
                            if (confRadius == null) {
                                confRadius3 = null;
                            } else {
                                confRadius3 = Std.string(confRadius);
                            }
                            confRadius2 = cast(Std.parseInt("0x" + confRadius3.substr(1, 999)), Int);
                        }
                    } else {
                        var confRadius4: Array<Float>;
                        confRadius4 = confRadius;
                        if (confRadius4.length == 1) {
                            if (!rangeDeterministic4 && !Cdb.NO_RANDOM) {
                                var confRadiu: Float;
                                confRadiu = confRadius4[0];
                                var value10: Float;
                                if (rangeRng4 == null) {
                                    value10 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed7: Float;
                                    seed7 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                    rangeRng4.seed = seed7;
                                    value10 = 0.9 + ((Std.int(seed7) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value11: Float;
                                value11 = confRadiu * value10;
                                var value12: Float;
                                if (Type.typeof(confRadius4[0]) == Type.ValueType.TInt) {
                                    value12 = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0)));
                                } else {
                                    value12 = value11;
                                }
                                confRadius2 = value12;
                            } else {
                                confRadius2 = confRadius4[0];
                            }
                        } else {
                            if (rangeDeterministic4) {
                                confRadius2 = (confRadius4[0] + confRadius4[1]) * 0.5;
                            } else {
                                if (rangeRng4 == null) {
                                    var confRadiu2: Float;
                                    confRadiu2 = confRadius4[0];
                                    var rangeUpper4: Float = confRadius4[1];
                                    confRadius2 = confRadiu2 + Math.random() * (rangeUpper4 - confRadiu2);
                                } else {
                                    var confRadiu3: Float;
                                    confRadiu3 = confRadius4[0];
                                    var seed8: Float;
                                    seed8 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                    rangeRng4.seed = seed8;
                                    confRadius2 = confRadiu3 + ((Std.int(seed8) & 1073741823) : Int) % 10007 / 10007.0 * (confRadius4[1] - confRadiu3);
                                }
                            }
                        }
                    }
                default:
                    confRadius2 = 0.0;
            }
        }
        l.set_range(confRadius2);
        var confDepth: Dynamic = conf.depth;
        var confDepth2: Float;
        var rangeRng5: libs.Rand = null;
        var rangeDeterministic5: Bool = false;
        if (confDepth == null) {
            confDepth2 = 0.0;
        } else {
            var typeof6: Type.ValueType = Type.typeof(confDepth);
            switch (typeof6) {
                case TInt, TFloat:
                    confDepth2 = cast(confDepth, Float);
                case TBool:
                    confDepth2 = (cast(confDepth, Bool) == true ? 1.0 : 0.0);
                case TClass(var614):
                    if (var614 != hl.types.ArrayBase) {
                        if (var614 != String) {
                            confDepth2 = 0.0;
                        } else {
                            var confDepth3: String;
                            if (confDepth == null) {
                                confDepth3 = null;
                            } else {
                                confDepth3 = Std.string(confDepth);
                            }
                            confDepth2 = cast(Std.parseInt("0x" + confDepth3.substr(1, 999)), Int);
                        }
                    } else {
                        var confDepth4: Array<Float>;
                        confDepth4 = confDepth;
                        if (confDepth4.length == 1) {
                            if (!rangeDeterministic5 && !Cdb.NO_RANDOM) {
                                var confDepth5: Float;
                                confDepth5 = confDepth4[0];
                                var value13: Float;
                                if (rangeRng5 == null) {
                                    value13 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed9: Float;
                                    seed9 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                    rangeRng5.seed = seed9;
                                    value13 = 0.9 + ((Std.int(seed9) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value14: Float;
                                value14 = confDepth5 * value13;
                                var value15: Float;
                                if (Type.typeof(confDepth4[0]) == Type.ValueType.TInt) {
                                    value15 = Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0)));
                                } else {
                                    value15 = value14;
                                }
                                confDepth2 = value15;
                            } else {
                                confDepth2 = confDepth4[0];
                            }
                        } else {
                            if (rangeDeterministic5) {
                                confDepth2 = (confDepth4[0] + confDepth4[1]) * 0.5;
                            } else {
                                if (rangeRng5 == null) {
                                    var confDepth6: Float;
                                    confDepth6 = confDepth4[0];
                                    var rangeUpper5: Float = confDepth4[1];
                                    confDepth2 = confDepth6 + Math.random() * (rangeUpper5 - confDepth6);
                                } else {
                                    var confDepth7: Float;
                                    confDepth7 = confDepth4[0];
                                    var seed10: Float;
                                    seed10 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                    rangeRng5.seed = seed10;
                                    confDepth2 = confDepth7 + ((Std.int(seed10) & 1073741823) : Int) % 10007 / 10007.0 * (confDepth4[1] - confDepth7);
                                }
                            }
                        }
                    }
                default:
                    confDepth2 = 0.0;
            }
        }
        l.depth = confDepth2;
        if (conf.disableWallShadows) {
            l.visibilityGroup = 2;
        }
        for (al in this.animatedLights) {
            if (al.light == l) {
                var animatedLights: Array<AnimatedLight>;
                animatedLights = cast this.animatedLights;
                this.animatedLights.remove(al);
                break;
            }
        }
        var confs: Array<{ var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; }> = ([] : Array<{ var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; }>);
        for (lightColor in this.lmap.biome.lightColors) {
            if (lightColor.conf == kind) {
                confs.push(lightColor);
            }
        }
        if (confs.length > 0) {
            var c: { var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; } = confs[0];
            l.setColor(c.color);
            if (c.intensity != null) {
                var cIntensity: Dynamic;
                cIntensity = c.intensity;
                var cIntensity2: Float;
                var rangeRng6: libs.Rand = null;
                var rangeDeterministic6: Bool = false;
                if (cIntensity == null) {
                    cIntensity2 = 0.0;
                } else {
                    var typeof7: Type.ValueType;
                    typeof7 = Type.typeof(cIntensity);
                    switch (typeof7) {
                        case TInt, TFloat:
                            cIntensity2 = cast(cIntensity, Float);
                        case TBool:
                            cIntensity2 = (cast(cIntensity, Bool) == true ? 1.0 : 0.0);
                        case TClass(var776):
                            if (var776 != hl.types.ArrayBase) {
                                if (var776 != String) {
                                    cIntensity2 = 0.0;
                                } else {
                                    var cIntensity3: String;
                                    if (cIntensity == null) {
                                        cIntensity3 = null;
                                    } else {
                                        cIntensity3 = Std.string(cIntensity);
                                    }
                                    cIntensity2 = cast(Std.parseInt("0x" + cIntensity3.substr(1, 999)), Int);
                                }
                            } else {
                                var cIntensity4: Array<Float>;
                                cIntensity4 = cIntensity;
                                if (cIntensity4.length == 1) {
                                    if (!rangeDeterministic6 && !Cdb.NO_RANDOM) {
                                        var cIntensity5: Float;
                                        cIntensity5 = cIntensity4[0];
                                        var value16: Float;
                                        if (rangeRng6 == null) {
                                            value16 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed11: Float;
                                            seed11 = (rangeRng6.seed * 16807.0) % 2147483647.0;
                                            rangeRng6.seed = seed11;
                                            value16 = 0.9 + ((Std.int(seed11) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value17: Float;
                                        value17 = cIntensity5 * value16;
                                        var value18: Float;
                                        if (Type.typeof(cIntensity4[0]) == Type.ValueType.TInt) {
                                            value18 = Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0)));
                                        } else {
                                            value18 = value17;
                                        }
                                        cIntensity2 = value18;
                                    } else {
                                        cIntensity2 = cIntensity4[0];
                                    }
                                } else {
                                    if (rangeDeterministic6) {
                                        cIntensity2 = (cIntensity4[0] + cIntensity4[1]) * 0.5;
                                    } else {
                                        if (rangeRng6 == null) {
                                            var cIntensity6: Float;
                                            cIntensity6 = cIntensity4[0];
                                            var rangeUpper6: Float = cIntensity4[1];
                                            cIntensity2 = cIntensity6 + Math.random() * (rangeUpper6 - cIntensity6);
                                        } else {
                                            var cIntensity7: Float;
                                            cIntensity7 = cIntensity4[0];
                                            var seed12: Float;
                                            seed12 = (rangeRng6.seed * 16807.0) % 2147483647.0;
                                            rangeRng6.seed = seed12;
                                            cIntensity2 = cIntensity7 + ((Std.int(seed12) & 1073741823) : Int) % 10007 / 10007.0 * (cIntensity4[1] - cIntensity7);
                                        }
                                    }
                                }
                            }
                        default:
                            cIntensity2 = 0.0;
                    }
                }
                l.shader.intensity = cIntensity2;
            }
            if (c.decayStart != null) {
                var cDecayStart: Null<Float>;
                cDecayStart = c.decayStart;
                var cDecayStart2: Float;
                var rangeRng7: libs.Rand = null;
                var rangeDeterministic7: Bool = false;
                if (cDecayStart == null) {
                    cDecayStart2 = 0.0;
                } else {
                    var typeof8: Type.ValueType;
                    typeof8 = Type.typeof(cDecayStart);
                    switch (typeof8) {
                        case TInt, TFloat:
                            cDecayStart2 = cast(cDecayStart, Float);
                        case TBool:
                            cDecayStart2 = (cast(cDecayStart, Bool) == true ? 1.0 : 0.0);
                        case TClass(var917):
                            if (var917 != hl.types.ArrayBase) {
                                if (var917 != String) {
                                    cDecayStart2 = 0.0;
                                } else {
                                    var cDecayStart3: String;
                                    if (cDecayStart == null) {
                                        cDecayStart3 = null;
                                    } else {
                                        cDecayStart3 = Std.string(cDecayStart);
                                    }
                                    cDecayStart2 = cast(Std.parseInt("0x" + cDecayStart3.substr(1, 999)), Int);
                                }
                            } else {
                                var cDecayStart4: Array<Float>;
                                cDecayStart4 = cast cast cDecayStart;
                                if (cDecayStart4.length == 1) {
                                    if (!rangeDeterministic7 && !Cdb.NO_RANDOM) {
                                        var cDecayStart5: Float;
                                        cDecayStart5 = cDecayStart4[0];
                                        var value19: Float;
                                        if (rangeRng7 == null) {
                                            value19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed13: Float;
                                            seed13 = (rangeRng7.seed * 16807.0) % 2147483647.0;
                                            rangeRng7.seed = seed13;
                                            value19 = 0.9 + ((Std.int(seed13) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value20: Float;
                                        value20 = cDecayStart5 * value19;
                                        var value21: Float;
                                        if (Type.typeof(cDecayStart4[0]) == Type.ValueType.TInt) {
                                            value21 = Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0)));
                                        } else {
                                            value21 = value20;
                                        }
                                        cDecayStart2 = value21;
                                    } else {
                                        cDecayStart2 = cDecayStart4[0];
                                    }
                                } else {
                                    if (rangeDeterministic7) {
                                        cDecayStart2 = (cDecayStart4[0] + cDecayStart4[1]) * 0.5;
                                    } else {
                                        if (rangeRng7 == null) {
                                            var cDecayStart6: Float;
                                            cDecayStart6 = cDecayStart4[0];
                                            var rangeUpper7: Float = cDecayStart4[1];
                                            cDecayStart2 = cDecayStart6 + Math.random() * (rangeUpper7 - cDecayStart6);
                                        } else {
                                            var cDecayStart7: Float;
                                            cDecayStart7 = cDecayStart4[0];
                                            var seed14: Float;
                                            seed14 = (rangeRng7.seed * 16807.0) % 2147483647.0;
                                            rangeRng7.seed = seed14;
                                            cDecayStart2 = cDecayStart7 + ((Std.int(seed14) & 1073741823) : Int) % 10007 / 10007.0 * (cDecayStart4[1] - cDecayStart7);
                                        }
                                    }
                                }
                            }
                        default:
                            cDecayStart2 = 0.0;
                    }
                }
                l.shader.decayStart = cDecayStart2;
            }
            if (c.decayPower != null) {
                var cDecayPower: Null<Float>;
                cDecayPower = c.decayPower;
                var cDecayPower2: Float;
                var rangeRng8: libs.Rand = null;
                var rangeDeterministic8: Bool = false;
                if (cDecayPower == null) {
                    cDecayPower2 = 0.0;
                } else {
                    var typeof9: Type.ValueType;
                    typeof9 = Type.typeof(cDecayPower);
                    switch (typeof9) {
                        case TInt, TFloat:
                            cDecayPower2 = cast(cDecayPower, Float);
                        case TBool:
                            cDecayPower2 = (cast(cDecayPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(var1061):
                            if (var1061 != hl.types.ArrayBase) {
                                if (var1061 != String) {
                                    cDecayPower2 = 0.0;
                                } else {
                                    var cDecayPower3: String;
                                    if (cDecayPower == null) {
                                        cDecayPower3 = null;
                                    } else {
                                        cDecayPower3 = Std.string(cDecayPower);
                                    }
                                    cDecayPower2 = cast(Std.parseInt("0x" + cDecayPower3.substr(1, 999)), Int);
                                }
                            } else {
                                var cDecayPower4: Array<Float>;
                                cDecayPower4 = cast cast cDecayPower;
                                if (cDecayPower4.length == 1) {
                                    if (!rangeDeterministic8 && !Cdb.NO_RANDOM) {
                                        var cDecayPower5: Float;
                                        cDecayPower5 = cDecayPower4[0];
                                        var value22: Float;
                                        if (rangeRng8 == null) {
                                            value22 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed15: Float;
                                            seed15 = (rangeRng8.seed * 16807.0) % 2147483647.0;
                                            rangeRng8.seed = seed15;
                                            value22 = 0.9 + ((Std.int(seed15) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value23: Float;
                                        value23 = cDecayPower5 * value22;
                                        var value24: Float;
                                        if (Type.typeof(cDecayPower4[0]) == Type.ValueType.TInt) {
                                            value24 = Std.int((value23 > 0.0 ? value23 + 0.5 : (value23 < 0.0 ? value23 - 0.5 : 0.0)));
                                        } else {
                                            value24 = value23;
                                        }
                                        cDecayPower2 = value24;
                                    } else {
                                        cDecayPower2 = cDecayPower4[0];
                                    }
                                } else {
                                    if (rangeDeterministic8) {
                                        cDecayPower2 = (cDecayPower4[0] + cDecayPower4[1]) * 0.5;
                                    } else {
                                        if (rangeRng8 == null) {
                                            var cDecayPower6: Float;
                                            cDecayPower6 = cDecayPower4[0];
                                            var rangeUpper8: Float = cDecayPower4[1];
                                            cDecayPower2 = cDecayPower6 + Math.random() * (rangeUpper8 - cDecayPower6);
                                        } else {
                                            var cDecayPower7: Float;
                                            cDecayPower7 = cDecayPower4[0];
                                            var seed16: Float;
                                            seed16 = (rangeRng8.seed * 16807.0) % 2147483647.0;
                                            rangeRng8.seed = seed16;
                                            cDecayPower2 = cDecayPower7 + ((Std.int(seed16) & 1073741823) : Int) % 10007 / 10007.0 * (cDecayPower4[1] - cDecayPower7);
                                        }
                                    }
                                }
                            }
                        default:
                            cDecayPower2 = 0.0;
                    }
                }
                l.shader.decayPower = cDecayPower2;
            }
            if (c.radius != null) {
                var cRadius: Dynamic;
                cRadius = c.radius;
                var cRadius2: Float;
                var rangeRng9: libs.Rand = null;
                var rangeDeterministic9: Bool = false;
                if (cRadius == null) {
                    cRadius2 = 0.0;
                } else {
                    var typeof10: Type.ValueType;
                    typeof10 = Type.typeof(cRadius);
                    switch (typeof10) {
                        case TInt, TFloat:
                            cRadius2 = cast(cRadius, Float);
                        case TBool:
                            cRadius2 = (cast(cRadius, Bool) == true ? 1.0 : 0.0);
                        case TClass(var1205):
                            if (var1205 != hl.types.ArrayBase) {
                                if (var1205 != String) {
                                    cRadius2 = 0.0;
                                } else {
                                    var cRadius3: String;
                                    if (cRadius == null) {
                                        cRadius3 = null;
                                    } else {
                                        cRadius3 = Std.string(cRadius);
                                    }
                                    cRadius2 = cast(Std.parseInt("0x" + cRadius3.substr(1, 999)), Int);
                                }
                            } else {
                                var cRadius4: Array<Float>;
                                cRadius4 = cRadius;
                                if (cRadius4.length == 1) {
                                    if (!rangeDeterministic9 && !Cdb.NO_RANDOM) {
                                        var cRadiu: Float;
                                        cRadiu = cRadius4[0];
                                        var value25: Float;
                                        if (rangeRng9 == null) {
                                            value25 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed17: Float;
                                            seed17 = (rangeRng9.seed * 16807.0) % 2147483647.0;
                                            rangeRng9.seed = seed17;
                                            value25 = 0.9 + ((Std.int(seed17) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value26: Float;
                                        value26 = cRadiu * value25;
                                        var value27: Float;
                                        if (Type.typeof(cRadius4[0]) == Type.ValueType.TInt) {
                                            value27 = Std.int((value26 > 0.0 ? value26 + 0.5 : (value26 < 0.0 ? value26 - 0.5 : 0.0)));
                                        } else {
                                            value27 = value26;
                                        }
                                        cRadius2 = value27;
                                    } else {
                                        cRadius2 = cRadius4[0];
                                    }
                                } else {
                                    if (rangeDeterministic9) {
                                        cRadius2 = (cRadius4[0] + cRadius4[1]) * 0.5;
                                    } else {
                                        if (rangeRng9 == null) {
                                            var cRadiu2: Float;
                                            cRadiu2 = cRadius4[0];
                                            var rangeUpper9: Float = cRadius4[1];
                                            cRadius2 = cRadiu2 + Math.random() * (rangeUpper9 - cRadiu2);
                                        } else {
                                            var cRadiu3: Float;
                                            cRadiu3 = cRadius4[0];
                                            var seed18: Float;
                                            seed18 = (rangeRng9.seed * 16807.0) % 2147483647.0;
                                            rangeRng9.seed = seed18;
                                            cRadius2 = cRadiu3 + ((Std.int(seed18) & 1073741823) : Int) % 10007 / 10007.0 * (cRadius4[1] - cRadiu3);
                                        }
                                    }
                                }
                            }
                        default:
                            cRadius2 = 0.0;
                    }
                }
                l.set_range(cRadius2);
            }
            if (c.depth != null) {
                var cDepth: Null<Float>;
                cDepth = c.depth;
                var cDepth2: Float;
                var rangeRng10: libs.Rand = null;
                var rangeDeterministic10: Bool = false;
                if (cDepth == null) {
                    cDepth2 = 0.0;
                } else {
                    var typeof11: Type.ValueType;
                    typeof11 = Type.typeof(cDepth);
                    switch (typeof11) {
                        case TInt, TFloat:
                            cDepth2 = cast(cDepth, Float);
                        case TBool:
                            cDepth2 = (cast(cDepth, Bool) == true ? 1.0 : 0.0);
                        case TClass(var1349):
                            if (var1349 != hl.types.ArrayBase) {
                                if (var1349 != String) {
                                    cDepth2 = 0.0;
                                } else {
                                    var cDepth3: String;
                                    if (cDepth == null) {
                                        cDepth3 = null;
                                    } else {
                                        cDepth3 = Std.string(cDepth);
                                    }
                                    cDepth2 = cast(Std.parseInt("0x" + cDepth3.substr(1, 999)), Int);
                                }
                            } else {
                                var cDepth4: Array<Float>;
                                cDepth4 = cast cast cDepth;
                                if (cDepth4.length == 1) {
                                    if (!rangeDeterministic10 && !Cdb.NO_RANDOM) {
                                        var cDepth5: Float;
                                        cDepth5 = cDepth4[0];
                                        var value28: Float;
                                        if (rangeRng10 == null) {
                                            value28 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed19: Float;
                                            seed19 = (rangeRng10.seed * 16807.0) % 2147483647.0;
                                            rangeRng10.seed = seed19;
                                            value28 = 0.9 + ((Std.int(seed19) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value29: Float;
                                        value29 = cDepth5 * value28;
                                        var value30: Float;
                                        if (Type.typeof(cDepth4[0]) == Type.ValueType.TInt) {
                                            value30 = Std.int((value29 > 0.0 ? value29 + 0.5 : (value29 < 0.0 ? value29 - 0.5 : 0.0)));
                                        } else {
                                            value30 = value29;
                                        }
                                        cDepth2 = value30;
                                    } else {
                                        cDepth2 = cDepth4[0];
                                    }
                                } else {
                                    if (rangeDeterministic10) {
                                        cDepth2 = (cDepth4[0] + cDepth4[1]) * 0.5;
                                    } else {
                                        if (rangeRng10 == null) {
                                            var cDepth6: Float;
                                            cDepth6 = cDepth4[0];
                                            var rangeUpper10: Float = cDepth4[1];
                                            cDepth2 = cDepth6 + Math.random() * (rangeUpper10 - cDepth6);
                                        } else {
                                            var cDepth7: Float;
                                            cDepth7 = cDepth4[0];
                                            var seed20: Float;
                                            seed20 = (rangeRng10.seed * 16807.0) % 2147483647.0;
                                            rangeRng10.seed = seed20;
                                            cDepth2 = cDepth7 + ((Std.int(seed20) & 1073741823) : Int) % 10007 / 10007.0 * (cDepth4[1] - cDepth7);
                                        }
                                    }
                                }
                            }
                        default:
                            cDepth2 = 0.0;
                    }
                }
                l.depth = cDepth2;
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
        var self = this;
        var vl: Visibility = this.level.scroller.lightVisibility;
        for (p in this.lmap.getCollisionPolygons()) {
            for (s in p.getEdges()) {
                vl.addStaticWall(s.a.x * 24, s.a.y * 24, s.b.x * 24, s.b.y * 24);
            }
        }
        var opaque: Bool = this.lmap.biome.oneWayOpaque;
        var mask: Int = -3;
        for (cy in 0...this.lmap.hei) {
            var py: Float;
            py = (cy + this.oneWayLightWallOffset) * 24.0;
            for (cx in 0...this.lmap.wid) {
                var lmap3: LevelMap;
                lmap3 = this.lmap;
                var flag: Bool;
                if (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei) {
                    if (lmap3.collisions[cx + cy * lmap3.wid] & 8 != 0) {
                        if (lmap3.hasColl(cx, cy + 1)) {
                            var n: Int;
                            n = cy - 1;
                            flag = (cx >= 0 && cx < lmap3.wid && n >= 0 && n < lmap3.hei ? lmap3.collisions[cx + n * lmap3.wid] & 512 != 0 : false);
                        } else {
                            flag = true;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                if (!flag) {
                    continue;
                }
                var lmap2: LevelMap;
                lmap2 = this.lmap;
                if (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei) {
                    if (lmap2.collisions[cx + cy * lmap2.wid] & 32 != 0) {
                        continue;
                    }
                }
                if (opaque) {
                    vl.addStaticWall(cx * 24, py, (cx + 1) * 24, py, mask);
                } else {
                    vl.addStaticWall((cx + 0.0 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, (cx + 0.16666666666666666 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, mask);
                    vl.addStaticWall((cx + 0.3333333333333333 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, (cx + 0.5 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, mask);
                    vl.addStaticWall((cx + 0.6666666666666666 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, (cx + 0.8333333333333334 + self.rng.range(0.0, 0.06666666666666667, true)) * 24.0, py, mask);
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
        var self = this;    var zones: Array<DecoZone> = ([] : Array<DecoZone>);
        var bgMask: Int = 24;
        var bgReq: Int = 8;
        for (cy in 0...this.lmap.hei){
            var cx=0;
            while (cx < this.lmap.wid - 1) {
                var lmap7: LevelMap = this.lmap;
                if ((cx >= 0 && cx < lmap7.wid && cy >= 0 && cy < lmap7.hei ? lmap7.decoGrid[cx + cy * lmap7.wid]:0) & 180742 == 512) {
                    var lmap2: LevelMap = this.lmap;
                    var bgWall: Bool = (cx >= 0 && cx < lmap2.wid && cy >= 0 && cy < lmap2.hei ? lmap2.decoGrid[cx + cy * lmap2.wid]:0) & bgMask == bgReq;
                    var lmap3: LevelMap = this.lmap;
                    var inv: Bool = (cx >= 0 && cx < lmap3.wid && cy >= 0 && cy < lmap3.hei ? lmap3.decoGrid[cx + cy * lmap3.wid]:0) & 256 != 0;
                    var ymin = cy;
                    var xmin = cx;
                    while (true) {
                        var flag: Bool;
                        if (cy + 1 - ymin < 5) {
                            var lmap4: LevelMap = this.lmap;
                            var adj = ymin - 1;
                            flag = (cx >= 0 && cx < lmap4.wid && adj >= 0 && adj < lmap4.hei ? lmap4.decoGrid[cx + (adj) * lmap4.wid]:0) & 180294 == 0;
                        } else {
                            flag = false;
                        }
                        var flag2: Bool;
                        if (flag) {
                            var lmap8: LevelMap = this.lmap;
                            var adj = ymin - 1;
                            flag2 = bgWall == ((cx >= 0 && cx < lmap8.wid && adj >= 0 && adj < lmap8.hei ? lmap8.decoGrid[cx + (adj) * lmap8.wid]:0) & bgMask == bgReq);
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var lmap9: LevelMap = this.lmap;
                            var adj = ymin - 1;
                            flag3 = inv == ((cx >= 0 && cx < lmap9.wid && adj >= 0 && adj < lmap9.hei ? lmap9.decoGrid[cx + (adj) * lmap9.wid]:0) & 256 != 0);
                        } else {
                            flag3 = false;
                        }
                        if (!flag3) {
                            break;
                        }
                        ymin--;
                    }
                    if (cy + 1 - ymin >= 5) {
                        while (true) {
                            var valid: Bool = true;
                            for (y in ymin...(cy+1)) {
                                if (y == cy) {
                                    var lmap10: LevelMap = this.lmap;
                                    var adj = cx + 1;var n:Int = adj >= 0 && adj < lmap10.wid && y >= 0 && y < lmap10.hei ? lmap10.decoGrid[adj + y * lmap10.wid]:0;
                                    var flag4: Bool;
                                    if (n & 180806 == 512) {
                                        var lmap5: LevelMap = this.lmap;
                                        var adj = cx + 1;
                                        flag4 = bgWall == ((adj >= 0 && adj < lmap5.wid && y >= 0 && y < lmap5.hei ? lmap5.decoGrid[adj + y * lmap5.wid]:0) & bgMask == bgReq);
                                    } else {
                                        flag4 = false;
                                    }
                                    if (flag4) {
                                        var lmap11: LevelMap = this.lmap;
                                        var adj = cx + 1;
                                        valid = inv == ((adj >= 0 && adj < lmap11.wid && y >= 0 && y < lmap11.hei ? lmap11.decoGrid[adj + y * lmap11.wid]:0) & 256 != 0);
                                    } else {
                                        valid = false;
                                    }
                                } else {
                                    var lmap12: LevelMap = this.lmap;
                                    var adj = cx + 1;var n2:Int = adj >= 0 && adj < lmap12.wid && y >= 0 && y < lmap12.hei ? lmap12.decoGrid[adj + y * lmap12.wid]:0;
                                    var flag5: Bool;
                                    if (n2 & 180294 == 0) {
                                        var lmap13: LevelMap = this.lmap;
                                        var adj = cx + 1;
                                        flag5 = bgWall == ((adj >= 0 && adj < lmap13.wid && y >= 0 && y < lmap13.hei ? lmap13.decoGrid[adj + y * lmap13.wid]:0) & bgMask == bgReq);
                                    } else {
                                        flag5 = false;
                                    }
                                    if (flag5) {
                                        var lmap14: LevelMap = this.lmap;
                                        var adj = cx + 1;
                                        valid = inv == ((adj >= 0 && adj < lmap14.wid && y >= 0 && y < lmap14.hei ? lmap14.decoGrid[adj + y * lmap14.wid]:0) & 256 != 0);
                                    } else {
                                        valid = false;
                                    }
                                }
                                if (!valid) {
                                    break;
                                }
                            }
                            if (!valid) {
                                break;
                            }
                            cx++;
                        }
                        if (cx + 1 - xmin > 2) {
                            var z = new DecoZone(null, null, null, null);
                            z.xmin = xmin;
                            z.xmax = cx + 1;
                            z.ymin = ymin;
                            z.ymax = cy + 1;
                            z.hasGround = true;
                            z.fullRect = true;
                            z.init(this.lmap);
                            var lmap16: LevelMap = this.lmap;
                            var decorated: DecoFlag = DecoFlag.Decorated;
                            var zXmin: Int = z.xmin;
                            var zYmin: Int = z.ymin;
                            var n3: Int = z.xmax - z.xmin;
                            for (i in 0...z.ymax - z.ymin) {
                                for (i2 in 0...n3) {
                                    var n4: Int = zXmin + i2 + (zYmin + i) * lmap16.wid;
                                    var decoGrid2: Array<Int> = lmap16.decoGrid;
                                    var mask = 1 << Type.enumIndex(decorated);
                                    var oldFlags = decoGrid2[n4];
                                    decoGrid2[n4] = oldFlags | mask;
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
        var bgWall1:Null<Bool> = null;
        var inv1:Null<Bool> = null;
        for (cy in 0...this.lmap.hei) {
            start = -1;
            bgWall1 = null;
            inv1 = null;
            for (cx in 0...this.lmap.wid - 1) {
                var lmap18: LevelMap = this.lmap;
                var flags:Int = cx >= 0 && cx < lmap18.wid && cy >= 0 && cy < lmap18.hei ? lmap18.decoGrid[cx + cy * lmap18.wid]:0;
                if (flags & 180230 == 0 && flags & 8704 != 0) {
                    var lmap19: LevelMap = this.lmap;
                    var flag6: Null<Bool> = (cx >= 0 && cx < lmap19.wid && cy >= 0 && cy < lmap19.hei ? lmap19.decoGrid[cx + cy * lmap19.wid]:0) & bgMask == bgReq;
                    var flag7: Bool;
                    if (bgWall1 == flag6) {
                        var lmap20: LevelMap = this.lmap;
                        flag7 = inv1 != ((cx >= 0 && cx < lmap20.wid && cy >= 0 && cy < lmap20.hei ? lmap20.decoGrid[cx + cy * lmap20.wid]:0) & 256 != 0);
                    } else {
                        flag7 = true;
                    }
                    if (flag7 && start > -1) {
                        var decoZone: DecoZone = new DecoZone(null, null, null, null);
                        decoZone.xmin = start;
                        decoZone.xmax = cx;
                        decoZone.hasGround = true;
                        decoZone.ymax = cy + 1;
                        decoZone.ymin = -1;
                        for (i3 in decoZone.xmin...decoZone.xmax) {
                            var ymax: Int = decoZone.ymax;
                            while (true) {
                                ymax--;
                                var flag8: Bool;
                                if (ymax > 0) {
                                    var lmap21: LevelMap = self.lmap;
                                    var adj = ymax - 1;
                                    flag8 = (i3 >= 0 && i3 < lmap21.wid && adj >= 0 && adj < lmap21.hei ? lmap21.decoGrid[i3 + (adj) * lmap21.wid]:0) & 70 == 0;
                                } else {
                                    flag8 = false;
                                }
                                if (!flag8) {
                                    break;
                                }
                            }
                            if (decoZone.ymin < ymax) {
                                decoZone.ymin = ymax;
                            }
                        }
                        if (decoZone.ymax - decoZone.ymin >= 5) {
                            decoZone.ymin = decoZone.ymax - 5;
                        }
                        decoZone.init(self.lmap);
                        var lmap23: LevelMap = self.lmap;
                        var decorated2: DecoFlag = DecoFlag.Decorated;
                        var xmin2: Int = decoZone.xmin;
                        var ymin3: Int = decoZone.ymin;
                        var n5: Int = decoZone.xmax - decoZone.xmin;
                        for (i4 in 0...decoZone.ymax - decoZone.ymin) {
                            for (i5 in 0...n5) {
                                var n6: Int = xmin2 + i5 + (ymin3 + i4) * lmap23.wid;
                                var decoGrid3: Array<Int> = lmap23.decoGrid;
                                var mask = 1 << Type.enumIndex(decorated2);
                                var oldFlags = decoGrid3[n6];
                                decoGrid3[n6] = oldFlags | mask;
                            }
                        }
                        zones.push(decoZone);
                        start = -1;
                        bgWall1 = null;
                    }
                    if (start < 0) {
                        start = cx;
                        var lmap24: LevelMap = this.lmap;
                        bgWall1 = (cx >= 0 && cx < lmap24.wid && cy >= 0 && cy < lmap24.hei ? lmap24.decoGrid[cx + cy * lmap24.wid]:0) & bgMask == bgReq;
                        var lmap25: LevelMap = this.lmap;
                        inv1 = (cx >= 0 && cx < lmap25.wid && cy >= 0 && cy < lmap25.hei ? lmap25.decoGrid[cx + cy * lmap25.wid]:0) & 256 != 0;
                    }
                } else {
                    if (start > -1) {
                        var decoZone2: DecoZone = new DecoZone(null, null, null, null);
                        decoZone2.xmin = start;
                        decoZone2.xmax = cx;
                        decoZone2.hasGround = true;
                        decoZone2.ymax = cy + 1;
                        decoZone2.ymin = -1;
                        for (i6 in decoZone2.xmin...decoZone2.xmax) {
                            var ymax2: Int = decoZone2.ymax;
                            while (true) {
                                ymax2--;
                                var flag9: Bool;
                                if (ymax2 > 0) {
                                    var lmap26: LevelMap = self.lmap;
                                    var adj = ymax2 - 1;
                                    flag9 = (i6 >= 0 && i6 < lmap26.wid && adj >= 0 && adj < lmap26.hei ? lmap26.decoGrid[i6 + (adj) * lmap26.wid]:0) & 70 == 0;
                                } else {
                                    flag9 = false;
                                }
                                if (!flag9) {
                                    break;
                                }
                            }
                            if (decoZone2.ymin < ymax2) {
                                decoZone2.ymin = ymax2;
                            }
                        }
                        if (decoZone2.ymax - decoZone2.ymin >= 5) {
                            decoZone2.ymin = decoZone2.ymax - 5;
                        }
                        decoZone2.init(self.lmap);
                        var lmap28: LevelMap = self.lmap;
                        var decorated3: DecoFlag = DecoFlag.Decorated;
                        var xmin4: Int = decoZone2.xmin;
                        var ymin6: Int = decoZone2.ymin;
                        var n7: Int = decoZone2.xmax - decoZone2.xmin;
                        for (i7 in 0...decoZone2.ymax - decoZone2.ymin) {
                            for (i8 in 0...n7) {
                                var n8: Int = xmin4 + i8 + (ymin6 + i7) * lmap28.wid;
                                var decoGrid4: Array<Int> = lmap28.decoGrid;
                                var mask = 1 << Type.enumIndex(decorated3);
                                var oldFlags = decoGrid4[n8];
                                decoGrid4[n8] = oldFlags | mask;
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
        for (cy in 0...this.lmap.hei) {
            start = -1;
            bgWall1 = null;
            inv1 = null;
            for (cx in 0...this.lmap.wid - 1) {
                var lmap30: LevelMap = this.lmap;
                if ((cx >= 0 && cx < lmap30.wid && cy >= 0 && cy < lmap30.hei ? lmap30.decoGrid[cx + cy * lmap30.wid]:0) & 4341766 == 4194304) {
                    var lmap31: LevelMap = this.lmap;
                    var flag10: Null<Bool> = (cx >= 0 && cx < lmap31.wid && cy >= 0 && cy < lmap31.hei ? lmap31.decoGrid[cx + cy * lmap31.wid]:0) & bgMask == bgReq;
                    var flag11: Bool;
                    if (bgWall1 == flag10) {
                        var lmap32: LevelMap = this.lmap;
                        flag11 = inv1 != ((cx >= 0 && cx < lmap32.wid && cy >= 0 && cy < lmap32.hei ? lmap32.decoGrid[cx + cy * lmap32.wid]:0) & 256 != 0);
                    } else {
                        flag11 = true;
                    }
                    if (flag11 && start > -1) {
                        var decoZone3: DecoZone = new DecoZone(null, null, null, null);
                        decoZone3.xmin = start;
                        decoZone3.xmax = cx;
                        decoZone3.hasGround = false;
                        decoZone3.ymin = cy;
                        decoZone3.ymax = 99999;
                        decoZone3.hasGround = false;
                        decoZone3.hasCeiling = true;
                        for (i9 in decoZone3.xmin...decoZone3.xmax) {
                            var lmap33: LevelMap = self.lmap;
                            var flag12: Bool;
                            var prevY = cy-1;                        if (i9 >= 0 && i9 < lmap33.wid && prevY >= 0 && prevY < lmap33.hei) {
                                flag12 = lmap33.collisions[i9 + (prevY) * lmap33.wid] & 225 == 1;
                            } else {
                                flag12 = true;
                            }
                            var flag13: Bool;
                            if (flag12) {
                                var lmap34: LevelMap = self.lmap;
                                var adj = cy - 1;
                                flag13 = (i9 >= 0 && i9 < lmap34.wid && adj >= 0 && adj < lmap34.hei ? lmap34.decoGrid[i9 + (adj) * lmap34.wid]:0) & 128 != 0;
                            } else {
                                flag13 = true;
                            }
                            if (flag13) {
                                decoZone3.hasCeiling = false;
                            }
                            var ymin2: Int = decoZone3.ymin;
                            while (true) {
                                ymin2++;
                                var flag14: Bool;
                                if (ymin2 < self.lmap.hei) {
                                    var lmap35: LevelMap = self.lmap;
                                    flag14 = (i9 >= 0 && i9 < lmap35.wid && ymin2 >= 0 && ymin2 < lmap35.hei ? lmap35.decoGrid[i9 + ymin2 * lmap35.wid]:0) & 32838 == 0;
                                } else {
                                    flag14 = false;
                                }
                                if (!flag14) {
                                    break;
                                }
                            }
                            if (ymin2 < decoZone3.ymax) {
                                decoZone3.ymax = ymin2;
                            }
                        }
                        decoZone3.init(self.lmap);
                        var lmap37: LevelMap = self.lmap;
                        var decorated4: DecoFlag = DecoFlag.Decorated;
                        var xmin6: Int = decoZone3.xmin;
                        var ymin8: Int = decoZone3.ymin;
                        var n9: Int = decoZone3.xmax - decoZone3.xmin;
                        for (i10 in 0...decoZone3.ymax - decoZone3.ymin) {
                            for (i11 in 0...n9) {
                                var n10: Int = xmin6 + i11 + (ymin8 + i10) * lmap37.wid;
                                var decoGrid5: Array<Int> = lmap37.decoGrid;
                                var mask = 1 << Type.enumIndex(decorated4);
                                var oldFlags = decoGrid5[n10];
                                decoGrid5[n10] = oldFlags | mask;
                            }
                        }
                        zones.push(decoZone3);
                        start = -1;
                        bgWall1 = null;
                    }
                    if (start < 0) {
                        start = cx;
                        var lmap38: LevelMap = this.lmap;
                        bgWall1 = (cx >= 0 && cx < lmap38.wid && cy >= 0 && cy < lmap38.hei ? lmap38.decoGrid[cx + cy * lmap38.wid]:0) & bgMask == bgReq;
                        var lmap39: LevelMap = this.lmap;
                        inv1 = (cx >= 0 && cx < lmap39.wid && cy >= 0 && cy < lmap39.hei ? lmap39.decoGrid[cx + cy * lmap39.wid]:0) & 256 != 0;
                    }
                } else {
                    if (start > -1) {
                        var decoZone4: DecoZone = new DecoZone(null, null, null, null);
                        decoZone4.xmin = start;
                        decoZone4.xmax = cx;
                        decoZone4.hasGround = false;
                        decoZone4.ymin = cy;
                        decoZone4.ymax = 99999;
                        decoZone4.hasGround = false;
                        decoZone4.hasCeiling = true;
                        for (i12 in decoZone4.xmin...decoZone4.xmax) {
                            var lmap40: LevelMap = self.lmap;
                            var flag15: Bool;
                            var prevY = cy-1;                        if (i12 >= 0 && i12 < lmap40.wid && prevY >= 0 && prevY < lmap40.hei) {
                                flag15 = lmap40.collisions[i12 + (prevY) * lmap40.wid] & 225 == 1;
                            } else {
                                flag15 = true;
                            }
                            var flag16: Bool;
                            if (flag15) {
                                var lmap41: LevelMap = self.lmap;
                                var adj = cy - 1;
                                flag16 = (i12 >= 0 && i12 < lmap41.wid && adj >= 0 && adj < lmap41.hei ? lmap41.decoGrid[i12 + (adj) * lmap41.wid]:0) & 128 != 0;
                            } else {
                                flag16 = true;
                            }
                            if (flag16) {
                                decoZone4.hasCeiling = false;
                            }
                            var ymin4: Int = decoZone4.ymin;
                            while (true) {
                                ymin4++;
                                var flag17: Bool;
                                if (ymin4 < self.lmap.hei) {
                                    var lmap42: LevelMap = self.lmap;
                                    flag17 = (i12 >= 0 && i12 < lmap42.wid && ymin4 >= 0 && ymin4 < lmap42.hei ? lmap42.decoGrid[i12 + ymin4 * lmap42.wid]:0) & 32838 == 0;
                                } else {
                                    flag17 = false;
                                }
                                if (!flag17) {
                                    break;
                                }
                            }
                            if (ymin4 < decoZone4.ymax) {
                                decoZone4.ymax = ymin4;
                            }
                        }
                        decoZone4.init(self.lmap);
                        var lmap44: LevelMap = self.lmap;
                        var decorated5: DecoFlag = DecoFlag.Decorated;
                        var xmin8: Int = decoZone4.xmin;
                        var ymin10: Int = decoZone4.ymin;
                        var n11: Int = decoZone4.xmax - decoZone4.xmin;
                        for (i13 in 0...decoZone4.ymax - decoZone4.ymin) {
                            for (i14 in 0...n11) {
                                var n12: Int = xmin8 + i14 + (ymin10 + i13) * lmap44.wid;
                                var decoGrid6: Array<Int> = lmap44.decoGrid;
                                var mask = 1 << Type.enumIndex(decorated5);
                                var oldFlags = decoGrid6[n12];
                                decoGrid6[n12] = oldFlags | mask;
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
                var lmap45: LevelMap = this.lmap;
                var decorated6: DecoFlag = DecoFlag.Decorated;
                var zXmin3: Int = z.xmin;
                var zYmin3: Int = z.ymin;
                var n13: Int = z.xmax - z.xmin;
                for (i15 in 0...z.ymax - z.ymin) {
                    for (i16 in 0...n13) {
                        var n14: Int = zXmin3 + i16 + (zYmin3 + i15) * lmap45.wid;
                        var decoGrid7: Array<Int> = lmap45.decoGrid;
                        var mask = 1 << Type.enumIndex(decorated6);
                        var oldFlags = decoGrid7[n14];
                        decoGrid7[n14] = oldFlags | mask;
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
        gc.cm.__add(function(): Void { }, 200, null);
        gc.cm.__add(() -> this.level.fx.petSpawn(pirate, 13382451), 0, null);
        gc.cm.__add(function(): Void { }, 700, null);
        gc.cm.__add(() -> pirate.lookAt(this.level.game.hero), 0, null);
        gc.cm.__add(() -> pirate.say("Pirate ?!", null, null, null), 0, null);
        gc.cm.__add(function(): Void { }, 100, null);
        gc.cm.__add(function(): Void { pirate.sprScaleX *= -1.0; }, 0, null);
        gc.cm.__add(() -> pirate.say("Pirate ??", null, null, null), 0, null);
        gc.cm.__add(function(): Void { }, 400, null);
        gc.cm.__add(function(): Void { pirate.sprScaleX *= -1.0; }, 0, null);
        gc.cm.__add(() -> pirate.say("Pirate !!!", null, null, null), 0, null);
        gc.cm.__add(function(): Void { }, 500, null);
        gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        this.delayer.addS(null, () -> pirate.say("Pirate !!!!!", null, null, null), 8.0);
        var rand:(Void -> Float) = null;
        this.delayer.addS(null, this.spawnPirates, 8.0 + 7.0 * (rand == null ? Math.random() : rand()));
    }

    public function onApplyOptions(): Void {
        var isBgDarkenerVisible: Bool = Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0;
        this.groupBgFilterProps.setVisibility(isBgDarkenerVisible);
        if (isBgDarkenerVisible) {
            this.groupBgFilterProps.setAlpha(Main.ME.options.backgroundDarkenerAlpha);
        }
    }
}
