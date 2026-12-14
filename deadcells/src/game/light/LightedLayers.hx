// This file has been completely decompiled.
package light;

import level.GameplayMod;
import level.LevelMap;
import light.BlendFilter;
import light.DarknessRemover;
import light.DepthMap;
import light.Light;
import light.PointLight;
import light.Scatterer;
import light.SplatterCont;
import light.TopFx;
import light.Visibility;
import light.Water;
import shader.Base2d;
import shader.CombineLight;
import shader.Darkness;
import shader.DebugDepth;
import shader.Displacement;
import shader.LightningMask;
import shader.PostProcessing;
import shader.Scatter;

class LightedLayers extends h2d.Layers {
    public static var CLEAR_DEPTH: Null<Float> = 1.0;
    public static var CLEAR_COLOR_0: Null<Int> = 0;
    public static var CLEAR_COLOR_1: Null<Int> = -1;
    public static var CLEAR_COLOR_BLACK: Null<Int> = -16777216;
    public static var CLEAR_COLOR_DISPLACE: Null<Int> = -8355840;

    public var depthScale: Dynamic;
    public var ambientLight: h3d.Vector;
    public var dirLightVec: h3d.Vector;
    public var shadowColor: h3d.Vector;
    public var backgroundColor: Null<Int>;
    public var reflectFarY: Float;
    public var reflectNearY: Float;
    public var reflectedDefaultY: Float;
    public var hasReflect: Bool;
    public var hasReflectBg: Bool;
    public var drawingBackground: Bool;
    public var fogColor: h3d.Vector;
    public var fogFactor: Float;
    public var blur: Int;
    public var chromaticAberration: Float;
    public var glitchAmount: Float;
    public var vhsHShift: Float;
    public var desatAmount: Float;
    public var desatKeepColor: h3d.Vector;
    public var flipX: Bool;
    public var flipY: Bool;
    public var vignetteAmount: Float;
    public var vignetteIsAnimated: Bool;
    public var lightningAmount: Float;
    public var lightningShadowIntensity: Float;
    public var lightningPos: tool.FPoint;
    public var decalAlpha: Float;
    public var decalA: h3d.Vector;
    public var decalB: h3d.Vector;
    public var decalC: h3d.Vector;
    public var decalD: h3d.Vector;
    public var croppingRatio: Float;
    public var croppingStep: Float;
    public var croppingWidthFactor: Float;
    public var croppingHeightFactor: Float;
    public var deferredMask: Int;
    public var deferreds: DeferredList;
    public var enableLights: Bool;
    public var lightFactor: Float;
    public var captureCount: Int;
    public var captureFrameRTs: Bool;
    public var level: pr.Level;
    public var ctx: h2d.RenderContext;
    public var depthBuffer: h3d.mat.DepthBuffer;
    public var depthMap: DepthMap;
    public var needRebuildDepthMap: Bool;
    public var blendFilter: BlendFilter;
    public var defaultState: ContextState;
    public var lightState: ContextState;
    public var bgState: ContextState;
    public var opaqueState: ContextState;
    public var transpState: ContextState;
    public var normalState: ContextState;
    public var lightGBufferId: Int;
    public var lightAmbientId: Int;
    public var lightDepthScaleId: Int;
    public var lightDirVectorId: Int;
    public var lightShadowColId: Int;
    public var reflectPlaneId: Int;
    public var reflectPlane: h3d.Vector;
    public var reflectDepthId: Int;
    public var reflectColorId: Int;
    public var reflectBgColorId: Int;
    public var reflectedDefaultId: Int;
    public var commonBlurPass: h3d.pass.Blur;
    public var glowBlurPass: h3d.pass.Blur;
    public var postBlurPass: h3d.pass.Blur;
    public var lightCombine: h3d.pass.ScreenFx;
    public var displaceFx: h3d.pass.ScreenFx;
    public var scatterFx: h3d.pass.ScreenFx;
    public var postProcessing: h3d.pass.ScreenFx;
    public var debugDepth: h3d.pass.ScreenFx;
    public var darknessFx: h3d.pass.ScreenFx;
    public var lightningMaskFx: h3d.pass.ScreenFx;
    public var tmpPoint: h2d.col.Point;
    public var rtFree: Array<h3d.mat.Texture>;
    public var rtFreeIdx: Int;
    public var glitchNoise: h3d.mat.Texture;
    public var noiseTex: h3d.mat.Texture;
    public var smokeMask: h3d.mat.Texture;
    public var lightVisibility: Visibility;
    public var minScale: Float;
    public var opaqueTargets: Array<Dynamic>;
    public var opaqueReflectedTargets: Array<Dynamic>;
    public var transparentTargets: Array<Dynamic>;
    public var transparentReflectedTargets: Array<Dynamic>;
    public var tileOutput: h2d.Tile;
    public var maxWid: Int;
    public var maxHei: Int;

    public function new(level_: pr.Level, hasReflect: Bool = false) {
        this.minScale = 1.0;
        this.captureCount = 0;
        this.lightFactor = 1.0;
        this.deferredMask = 0;
        this.croppingHeightFactor = 1.0;
        this.croppingWidthFactor = 1.0;
        this.lightningShadowIntensity = 0.55;
        this.drawingBackground = false;
        this.hasReflectBg = false;
        this.hasReflect = false;
        this.reflectedDefaultY = 0.0;
        this.reflectNearY = 0.0;
        this.reflectFarY = 0.0;
        this.depthScale = 96.0;
        super(null);
        this.level = level_;
        this.hasReflect = hasReflect;
        this.depthMap = new DepthMap(Const.DP_MAX);
        this.needRebuildDepthMap = false;
        this.lightVisibility = new Visibility();
        this.enableLights = true;
        this.backgroundColor = -16777216;
        this.ambientLight = new h3d.Vector(0.5, 0.5, 0.5);
        this.dirLightVec = new h3d.Vector(cast -1, cast 1, cast -1);
        this.fogColor = new h3d.Vector();
        this.fogFactor = 0.0;
        this.shadowColor = new h3d.Vector(0.4, 0.4, 0.5);
        this.dirLightVec.normalize();
        this.lightGBufferId = cast(hxsl.Globals.allocID("light.gbuffer"), Int);
        this.lightAmbientId = cast(hxsl.Globals.allocID("light.ambient"), Int);
        this.lightDepthScaleId = cast(hxsl.Globals.allocID("light.depthScale"), Int);
        this.lightDirVectorId = cast(hxsl.Globals.allocID("light.dirVec"), Int);
        this.lightShadowColId = cast(hxsl.Globals.allocID("light.shadowColor"), Int);
        this.reflectPlaneId = cast(hxsl.Globals.allocID("reflectPlane"), Int);
        this.reflectedDefaultId = cast(hxsl.Globals.allocID("reflectedDefault"), Int);
        this.reflectDepthId = cast(hxsl.Globals.allocID("reflect.depth"), Int);
        this.reflectColorId = cast(hxsl.Globals.allocID("reflect.color"), Int);
        this.reflectBgColorId = cast(hxsl.Globals.allocID("reflect.bgColor"), Int);
        this.defaultState = new ContextState(null);
        var opaqueTargetsOutput: Array<hxsl.Output> = [hxsl.Output.Value("preOutput.colsil", null), hxsl.Output.Value("preOutput.glow", null), hxsl.Output.Value("preOutput.nrmldp", null), hxsl.Output.Value("preOutput.depth", null)];
        var transpTargetsOutput: Array<hxsl.Output> = [hxsl.Output.Value("output.color", null), hxsl.Output.Value("preOutput.displace", null), hxsl.Output.Value("preOutput.glow", null), hxsl.Output.Value("preOutput.lsocc", null)];
        if (hasReflect) {
            opaqueTargetsOutput.push(hxsl.Output.Value("preOutput.rdepth", null));
            transpTargetsOutput.push(hxsl.Output.Value("preOutput.rdepth", null));
        }
        this.bgState = new ContextState(opaqueTargetsOutput);
        this.bgState.front2back = true;
        this.bgState.blendFilter = BlendFilter.OnlyBg;
        this.bgState.killAlpha = true;
        this.bgState.depthWrite = true;
        this.bgState.depthTest = h3d.mat.Compare.LessEqual;
        this.opaqueState = new ContextState(opaqueTargetsOutput);
        this.opaqueState.front2back = true;
        this.opaqueState.blendFilter = BlendFilter.OnlyOpaque;
        this.opaqueState.killAlpha = true;
        this.opaqueState.depthWrite = true;
        this.opaqueState.depthTest = h3d.mat.Compare.LessEqual;
        this.lightState = new ContextState([hxsl.Output.Value("preOutput.laccu", null)]);
        this.lightState.front2back = false;
        this.lightState.blendFilter = BlendFilter.All;
        this.lightState.killAlpha = false;
        this.lightState.depthWrite = false;
        this.lightState.depthTest = h3d.mat.Compare.LessEqual;
        this.transpState = new ContextState(transpTargetsOutput);
        this.transpState.front2back = false;
        this.transpState.blendFilter = BlendFilter.OnlyTransp;
        this.transpState.killAlpha = false;
        this.transpState.depthWrite = false;
        this.transpState.depthTest = h3d.mat.Compare.LessEqual;
        this.normalState = new ContextState(null);
        this.normalState.front2back = false;
        this.normalState.blendFilter = BlendFilter.All;
        this.normalState.killAlpha = false;
        this.normalState.depthWrite = false;
        this.normalState.depthTest = h3d.mat.Compare.LessEqual;
        this.blendFilter = BlendFilter.All;
        this.deferreds = new DeferredList();
        var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        this.lightCombine = new h3d.pass.ScreenFx(new CombineLight(t), null);
        this.displaceFx = new h3d.pass.ScreenFx(new Displacement(), null);
        this.scatterFx = new h3d.pass.ScreenFx(new Scatter(), null);
        this.debugDepth = new h3d.pass.ScreenFx(new DebugDepth(), null);
        this.lightningMaskFx = new h3d.pass.ScreenFx(new LightningMask(), null);
        t = (cast hxd.Res.get_loader().loadCache("darknessCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Wrap.Repeat);
        this.darknessFx = new h3d.pass.ScreenFx(new Darkness(t), null);
        this.postProcessing = new h3d.pass.ScreenFx(new PostProcessing(), null);
        this.glowBlurPass = new h3d.pass.Blur(cast 4, 1.8, cast 0, cast 1);
        this.commonBlurPass = new h3d.pass.Blur();
        this.reflectPlane = new h3d.Vector();
        this.tmpPoint = new h2d.col.Point();
        this.chromaticAberration = 0.0;
        this.desatAmount = 0.0;
        this.glitchAmount = 0.0;
        this.lightningAmount = 0.0;
        this.vhsHShift = 0.0;
        this.desatKeepColor = new h3d.Vector(255.0 * 0.00392156862745098, 0.0 * 0.00392156862745098, 0.0 * 0.00392156862745098, 0.0 * 0.00392156862745098);
        this.decalAlpha = 0.0;
        this.decalA = new h3d.Vector();
        this.decalB = new h3d.Vector();
        this.decalC = new h3d.Vector();
        this.decalD = new h3d.Vector();
        var var311: Array<h3d.mat.Texture> = ([] : Array<h3d.mat.Texture>);
        var311[31] = cast null;
        this.rtFree = var311;
        if (!h3d.Engine.CURRENT.driver.hasFeature(h3d.impl.Feature.MultipleRenderTargets)) {
            throw "no mrt";
        }
        var initTargetsArray: ((Array<Dynamic>, Int) -> Void) = __anon_33717;
        this.opaqueTargets = new Array();
        this.opaqueReflectedTargets = new Array();
        this.transparentTargets = new Array();
        this.transparentReflectedTargets = new Array();
        initTargetsArray(this.opaqueTargets, 4);
        initTargetsArray(this.opaqueReflectedTargets, 5);
        initTargetsArray(this.transparentTargets, 4);
        initTargetsArray(this.transparentReflectedTargets, 5);
        this.tileOutput = h2d.Tile.fromColor(0, null, null, null, null);
    }

    public function set_blur(v: Int): Int {
        if (v > 0) {
            this.postBlurPass = new h3d.pass.Blur(8.0 * Math.min(5.0, v), 1.0, 0.3, cast 1);
        } else {
            this.postBlurPass = null;
        }
        this.blur = v;
        return v;
    }

    public function render(xmin: Int, ymin: Int, width: Int, height: Int, rWid: Int, rHei: Int): h2d.Tile {
        var var223: h3d.mat.Texture;
        var lightData: h3d.mat.Texture;
        var glowColor: h3d.mat.Texture;
        var depth: h3d.mat.Texture;
        var rtFree6: Array<h3d.mat.Texture>;
        var var37: h3d.mat.Texture;
        var rdepth: h3d.mat.Texture;
        var rtFree7: Array<h3d.mat.Texture>;
        var var312: h3d.mat.Texture;
        var rbg: h3d.mat.Texture;
        var var467: Array<Dynamic>;
        var rtFree8: Array<h3d.mat.Texture>;
        var newOutput1: h3d.mat.Texture;
        var splatters: h3d.mat.Texture;
        var var99: h3d.mat.Texture;
        var rtFree11: Array<h3d.mat.Texture>;
        var t: h3d.mat.Texture;
        var rtFree12: Array<h3d.mat.Texture>;
        var newOutput: h3d.mat.Texture;
        var var108: h3d.mat.Texture;
        var var130: h3d.mat.Texture;
        var var893: Array<Dynamic>;
        var rtFree15: Array<h3d.mat.Texture>;
        var var987: Array<Dynamic>;
        var var175: DeferredSprite;
        var var179: Int;
        var tex: h3d.mat.Texture;
        var s1: Scatterer;
        var s2GlitchScale__: h3d.Vector;
        var var1280: Float;
        var rtFree18: Array<h3d.mat.Texture>;
        var var1325: Int;
        var renderW: Int = (rWid == width ? rWid + 2 : rWid + 8);
        var renderH: Int = (rHei == height ? rHei + 2 : rHei + 8);
        var renderY: Int = -1;
        this.captureCount = 0;
        var rtFreeLength: Int = this.rtFree.length;
        for (i in 0...rtFreeLength) {
            this.rtFree[i] = null;
        }
        this.rtFreeIdx = 0;
        var var12: Int = this.rtFreeIdx;
        if (var12 > 0) {
            var rtFree2: Array<h3d.mat.Texture> = cast this.rtFree;
            var12 = this.rtFreeIdx - 1;
            this.rtFreeIdx = var12;
            var223 = rtFree2[var12];
        } else {
            var223 = this.ctx.textures.allocTarget(null, width, height, false, null, null);
        }
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        var223.depthBuffer = this.depthBuffer;
        var colorSillu: h3d.mat.Texture = var223;
        var12 = this.rtFreeIdx;
        if (var12 > 0) {
            var rtFree3: Array<h3d.mat.Texture> = cast this.rtFree;
            var12 = this.rtFreeIdx - 1;
            this.rtFreeIdx = var12;
            lightData = rtFree3[var12];
        } else {
            lightData = this.ctx.textures.allocTarget(null, width, height, false, null, null);
        }
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        lightData.depthBuffer = this.depthBuffer;
        var12 = this.rtFreeIdx;
        if (var12 > 0) {
            var rtFree4: Array<h3d.mat.Texture> = cast this.rtFree;
            var12 = this.rtFreeIdx - 1;
            this.rtFreeIdx = var12;
            glowColor = rtFree4[var12];
        } else {
            glowColor = this.ctx.textures.allocTarget(null, width, height, false, null, null);
        }
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        glowColor.depthBuffer = this.depthBuffer;
        var12 = this.rtFreeIdx;
        if (var12 > 0) {
            var rtFree5: Array<h3d.mat.Texture> = cast this.rtFree;
            var12 = this.rtFreeIdx - 1;
            this.rtFreeIdx = var12;
            depth = rtFree5[var12];
        } else {
            depth = this.ctx.textures.allocTarget(null, width, height, false, null, null);
        }
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        depth.depthBuffer = this.depthBuffer;
        if (this.hasReflect) {
            var12 = this.rtFreeIdx;
            if (var12 > 0) {
                rtFree6 = cast this.rtFree;
                var12 = this.rtFreeIdx - 1;
                this.rtFreeIdx = var12;
                var37 = rtFree6[var12];
            } else {
                var37 = this.ctx.textures.allocTarget(null, width, height, false, null, null);
            }
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            var37.depthBuffer = this.depthBuffer;
            rdepth = var37;
        } else {
            rdepth = null;
        }
        if (this.hasReflect && this.hasReflectBg) {
            var12 = this.rtFreeIdx;
            if (var12 > 0) {
                rtFree7 = cast this.rtFree;
                var12 = this.rtFreeIdx - 1;
                this.rtFreeIdx = var12;
                var312 = rtFree7[var12];
            } else {
                var312 = this.ctx.textures.allocTarget(null, width, height, false, null, null);
            }
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            var312.depthBuffer = this.depthBuffer;
            rbg = var312;
        } else {
            rbg = null;
        }
        this.opaqueTargets[0] = colorSillu;
        this.opaqueTargets[1] = glowColor;
        this.opaqueTargets[2] = lightData;
        this.opaqueTargets[3] = depth;
        this.opaqueReflectedTargets[0] = colorSillu;
        this.opaqueReflectedTargets[1] = glowColor;
        this.opaqueReflectedTargets[2] = lightData;
        this.opaqueReflectedTargets[3] = depth;
        this.opaqueReflectedTargets[4] = rdepth;
        this.ctx.manager.globals.map.set(this.lightGBufferId, lightData);
        this.ctx.manager.globals.map.set(this.lightDepthScaleId, this.depthScale);
        this.ctx.manager.globals.map.set(this.lightAmbientId, this.ambientLight);
        this.ctx.manager.globals.map.set(this.lightDirVectorId, this.dirLightVec);
        this.ctx.manager.globals.map.set(this.lightShadowColId, this.shadowColor);
        if (this.hasReflect) {
            this.reflectPlane.x = this.reflectFarY;
            this.reflectPlane.y = this.reflectNearY;
            this.reflectPlane.z = -(this.reflectFarY - ymin - height * 0.5) * 2.0 / height;
            this.reflectPlane.w = -(this.reflectNearY - ymin - height * 0.5) * 2.0 / height;
            this.ctx.manager.globals.map.set(this.reflectPlaneId, this.reflectPlane);
            this.ctx.manager.globals.map.set(this.reflectedDefaultId, (this.reflectNearY - this.reflectedDefaultY) / (this.reflectNearY - this.reflectFarY));
        }
        this.deferredMask = Scatterer.GROUP;
        this.setState(this.opaqueState);
        this.ctx.engine.pushTarget(colorSillu);
        this.ctx.engine.setRenderZone(0, renderY, rWid + 2, rHei + 2);
        this.ctx.engine.clear(Boot.ME.engine.backgroundColor, LightedLayers.CLEAR_DEPTH, null);
        this.ctx.engine.popTarget();
        this.ctx.engine.pushTarget(depth);
        this.ctx.engine.clear(null, LightedLayers.CLEAR_DEPTH, null);
        this.ctx.engine.popTarget();
        if (this.hasReflect) {
            this.ctx.engine.pushTarget(glowColor);
            this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_0, null, null);
            this.ctx.engine.popTarget();
            this.ctx.engine.pushTarget(rdepth);
            this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_1, null, null);
            this.ctx.engine.popTarget();
        }
        if (this.hasReflect && this.hasReflectBg) {
            this.setState(this.bgState);
            RenderContextExtender.pushTargets(this.ctx, cast this.opaqueReflectedTargets, xmin, ymin, width, height);
            this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
            super.drawRec(this.ctx);
            var ctx2: h2d.RenderContext = this.ctx;
            ctx2.hasRenderZone = false;
            ctx2.engine.setRenderZone();
            this.ctx.popTarget(this.captureFrameRTs);
            h3d.pass.Copy.run(var223, rbg, h2d.BlendMode.None, null);
            if (this.captureFrameRTs) {
                this.saveRenderTarget(var223, "water_reflect_sourceBG");
            }
        }
        this.setState(this.opaqueState);
        var ctx3: h2d.RenderContext = this.ctx;
        if (this.hasReflect) {
            var467 = this.opaqueReflectedTargets;
        } else {
            var467 = this.opaqueTargets;
        }
        RenderContextExtender.pushTargets(ctx3, cast var467, xmin, ymin, width, height);
        this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
        super.drawRec(this.ctx);
        var ctx4: h2d.RenderContext = this.ctx;
        ctx4.hasRenderZone = false;
        ctx4.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(var223, "unlit");
            this.saveRenderTarget(glowColor, "opaqueGlow");
            this.saveRenderTarget(lightData, "normals");
            this.saveRenderTarget(depth, "depth");
        }
        if (this.lightningPos != null) {
            (cast this.lightningMaskFx.shader : LightningMask).mask__ = depth;
            (cast this.lightningMaskFx.shader : LightningMask).effectIntensity__ = this.lightningAmount;
            (cast this.lightningMaskFx.shader : LightningMask).shadowIntensity__ = this.lightningShadowIntensity;
            var lightPos__2: h3d.Vector = (cast this.lightningMaskFx.shader : LightningMask).lightPos__;
            lightPos__2.x = this.lightningPos.x;
            lightPos__2.y = this.lightningPos.y;
            lightPos__2.z = 0.0;
            lightPos__2.w = 1.0;
            var var76: Int = this.rtFreeIdx;
            if (var76 > 0) {
                rtFree8 = cast this.rtFree;
                var76 = this.rtFreeIdx - 1;
                this.rtFreeIdx = var76;
                newOutput1 = rtFree8[var76];
            } else {
                newOutput1 = this.ctx.textures.allocTarget(null, width, height, false, null, null);
            }
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            newOutput1.depthBuffer = this.depthBuffer;
            var223.set_filter(h3d.mat.Filter.Nearest);
            (cast this.lightningMaskFx.shader : LightningMask).texture__ = var223;
            this.ctx.pushTarget(newOutput1, xmin, ymin, width, height);
            this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
            this.lightningMaskFx.render();
            var ctx5: h2d.RenderContext = this.ctx;
            ctx5.hasRenderZone = false;
            ctx5.engine.setRenderZone();
            this.ctx.popTarget(this.captureFrameRTs);
            this.releaseRenderTarget(var223);
            colorSillu = newOutput1;
            if (this.captureFrameRTs) {
                this.saveRenderTarget(newOutput1, "rim_output");
            }
        }
        this.setState(this.lightState);
        var lightAccu: h3d.mat.Texture = this.ctx.textures.allocTarget(null, width, height, false, hxd.PixelFormat.RGBA16F, null);
        lightAccu.depthBuffer = this.depthBuffer;
        lightData.set_filter(h3d.mat.Filter.Nearest);
        this.ctx.pushTarget(lightAccu, xmin, ymin, width, height);
        this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
        this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_BLACK, null, null);
        this.renderDeferred(Light.GROUP);
        var ctx6: h2d.RenderContext = this.ctx;
        ctx6.hasRenderZone = false;
        ctx6.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(lightAccu, "lightAccu");
        }
        var var93: Int = this.rtFreeIdx;
        if (var93 > 0) {
            var rtFree9: Array<h3d.mat.Texture> = cast this.rtFree;
            var93 = this.rtFreeIdx - 1;
            this.rtFreeIdx = var93;
            splatters = rtFree9[var93];
        } else {
            splatters = this.ctx.textures.allocTarget(null, width, height, false, null, null);
        }
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        splatters.depthBuffer = this.depthBuffer;
        this.setState(this.normalState);
        this.ctx.pushTarget(splatters, xmin, ymin, width, height);
        this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
        this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_0, null, null);
        this.renderDeferred(SplatterCont.GROUP);
        var ctx7: h2d.RenderContext = this.ctx;
        ctx7.hasRenderZone = false;
        ctx7.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(splatters, "splatters");
        }
        var var102: Int = this.rtFreeIdx;
        if (var102 > 0) {
            var rtFree10: Array<h3d.mat.Texture> = cast this.rtFree;
            var102 = this.rtFreeIdx - 1;
            this.rtFreeIdx = var102;
            var99 = rtFree10[var102];
        } else {
            var99 = this.ctx.textures.allocTarget(null, width, height, false, null, null);
        }
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        var99.depthBuffer = this.depthBuffer;
        var output: h3d.mat.Texture = var99;
        colorSillu.set_filter(h3d.mat.Filter.Nearest);
        lightData.set_filter(h3d.mat.Filter.Nearest);
        lightAccu.set_filter(h3d.mat.Filter.Nearest);
        splatters.set_filter(h3d.mat.Filter.Nearest);
        this.ctx.pushTarget(output, xmin, ymin, width, height);
        this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
        var s: CombineLight = (cast this.lightCombine.shader : CombineLight);
        s.colorTex__ = colorSillu;
        s.depthTex__ = lightData;
        s.lightTex__ = lightAccu;
        s.splatterTex__ = splatters;
        s.time__ = this.level.game.ftime / hxd.Timer.wantedFPS;
        s.ambient__ = this.ambientLight;
        s.constModified = true;
        s.enableLights__ = this.enableLights;
        s.lightFactor__ = this.lightFactor;
        var sViewport__: h3d.Vector = s.viewport__;
        sViewport__.x = xmin;
        sViewport__.y = ymin;
        sViewport__.z = width;
        sViewport__.w = height;
        s.fogScale__ = this.fogFactor;
        var sFogColor__: h3d.Vector = s.fogColor__;
        var fogColor2: h3d.Vector = this.fogColor;
        sFogColor__.x = fogColor2.x;
        sFogColor__.y = fogColor2.y;
        sFogColor__.z = fogColor2.z;
        sFogColor__.w = fogColor2.w;
        this.lightCombine.render();
        var ctx8: h2d.RenderContext = this.ctx;
        ctx8.hasRenderZone = false;
        ctx8.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        var var116: Bool = this.captureFrameRTs;
        if (var116) {
            this.saveRenderTarget(var99, "lightCombined");
        }
        this.releaseRenderTarget(colorSillu);
        this.releaseRenderTarget(splatters);
        this.setState(this.transpState);
        var levelMap: LevelMap = this.level.map;
        var var118: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        if (null != null) {
            var116 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var116 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var118 != null) {
                    var116 = infosFlagsProps.gameplayFlags & 1 << cast(var118, Int) != 0;
                } else {
                    if (null != null) {
                        var116 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var116 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var116 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            var var111: Int = this.rtFreeIdx;
            if (var111 > 0) {
                rtFree11 = cast this.rtFree;
                var111 = this.rtFreeIdx - 1;
                this.rtFreeIdx = var111;
                t = rtFree11[var111];
            } else {
                t = this.ctx.textures.allocTarget(null, width, height, false, null, null);
            }
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            t.depthBuffer = this.depthBuffer;
            t.set_filter(h3d.mat.Filter.Linear);
            this.ctx.pushTarget(t, xmin, ymin, width, height);
            this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
            this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_BLACK, null, null);
            this.renderDeferred(DarknessRemover.GROUP);
            var ctx9: h2d.RenderContext = this.ctx;
            ctx9.hasRenderZone = false;
            ctx9.engine.setRenderZone();
            this.ctx.popTarget(this.captureFrameRTs);
            if (this.captureFrameRTs) {
                this.saveRenderTarget(t, "darkness");
            }
            var var132: Int = this.rtFreeIdx;
            if (var132 > 0) {
                rtFree12 = cast this.rtFree;
                var132 = this.rtFreeIdx - 1;
                this.rtFreeIdx = var132;
                newOutput = rtFree12[var132];
            } else {
                newOutput = this.ctx.textures.allocTarget(null, width, height, false, null, null);
            }
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            newOutput.depthBuffer = this.depthBuffer;
            var99.set_filter(h3d.mat.Filter.Nearest);
            (cast this.darknessFx.shader : Darkness).srcTex__ = var99;
            (cast this.darknessFx.shader : Darkness).bplTex__ = t;
            (cast this.darknessFx.shader : Darkness).time__ = this.level.game.ftime / hxd.Timer.wantedFPS;
            var viewport__2: h3d.Vector = (cast this.darknessFx.shader : Darkness).viewport__;
            viewport__2.x = xmin;
            viewport__2.y = ymin;
            viewport__2.z = width;
            viewport__2.w = height;
            (cast this.darknessFx.shader : Darkness).depthTex__ = lightData;
            this.ctx.pushTarget(newOutput, xmin, ymin, width, height);
            this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
            this.darknessFx.render();
            var ctx10: h2d.RenderContext = this.ctx;
            ctx10.hasRenderZone = false;
            ctx10.engine.setRenderZone();
            this.ctx.popTarget(true);
            this.releaseRenderTarget(var99);
            this.releaseRenderTarget(t);
            output = newOutput;
        }
        if (this.captureFrameRTs) {
            this.saveRenderTarget(output, "output_darkness");
        }
        this.releaseRenderTarget(lightData);
        var var143: Int = this.rtFreeIdx;
        if (var143 > 0) {
            var rtFree13: Array<h3d.mat.Texture> = cast this.rtFree;
            var143 = this.rtFreeIdx - 1;
            this.rtFreeIdx = var143;
            var108 = rtFree13[var143];
        } else {
            var108 = this.ctx.textures.allocTarget(null, width, height, false, null, null);
        }
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        var108.depthBuffer = this.depthBuffer;
        var lscatocc: h3d.mat.Texture = var108;
        var143 = this.rtFreeIdx;
        if (var143 > 0) {
            var rtFree14: Array<h3d.mat.Texture> = cast this.rtFree;
            var143 = this.rtFreeIdx - 1;
            this.rtFreeIdx = var143;
            var130 = rtFree14[var143];
        } else {
            var130 = this.ctx.textures.allocTarget(null, width, height, false, null, null);
        }
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        var130.depthBuffer = this.depthBuffer;
        var displace: h3d.mat.Texture = var130;
        this.transparentTargets[0] = output;
        this.transparentTargets[1] = displace;
        this.transparentTargets[2] = glowColor;
        this.transparentTargets[3] = lscatocc;
        this.transparentReflectedTargets[0] = output;
        this.transparentReflectedTargets[1] = displace;
        this.transparentReflectedTargets[2] = glowColor;
        this.transparentReflectedTargets[3] = lscatocc;
        this.transparentReflectedTargets[4] = rdepth;
        this.ctx.engine.pushTarget(lscatocc);
        this.ctx.engine.setRenderZone(0, renderY, rWid + 2, rHei + 2);
        this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_1, null, null);
        this.ctx.engine.popTarget();
        this.ctx.engine.pushTarget(displace);
        this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_DISPLACE, null, null);
        this.ctx.engine.popTarget();
        var ctx11: h2d.RenderContext = this.ctx;
        if (this.hasReflect) {
            var893 = this.transparentReflectedTargets;
        } else {
            var893 = this.transparentTargets;
        }
        RenderContextExtender.pushTargets(ctx11, cast var893, xmin, ymin, width, height);
        this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
        super.drawRec(this.ctx);
        var ctx12: h2d.RenderContext = this.ctx;
        ctx12.hasRenderZone = false;
        ctx12.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(output, "alpha_output");
        }
        glowColor.set_filter(h3d.mat.Filter.Linear);
        this.glowBlurPass.apply(this.ctx, glowColor, null);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(glowColor, "glow_blurred");
        }
        h3d.pass.Copy.run(glowColor, output, h2d.BlendMode.Add, null);
        this.setState(this.normalState);
        if (this.hasReflect) {
            var var154: Int = this.rtFreeIdx;
            if (var154 > 0) {
                rtFree15 = cast this.rtFree;
                var154 = this.rtFreeIdx - 1;
                this.rtFreeIdx = var154;
                newOutput = rtFree15[var154];
            } else {
                newOutput = this.ctx.textures.allocTarget(null, width, height, false, null, null);
            }
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            newOutput.depthBuffer = this.depthBuffer;
            h3d.pass.Copy.run(output, newOutput, null, null);
            this.ctx.manager.globals.map.set(this.reflectDepthId, rdepth);
            rdepth.set_filter(h3d.mat.Filter.Nearest);
            this.ctx.manager.globals.map.set(this.reflectColorId, output);
            output.set_filter(h3d.mat.Filter.Nearest);
            if (this.hasReflectBg) {
                this.ctx.manager.globals.map.set(this.reflectBgColorId, rbg);
                rbg.set_filter(h3d.mat.Filter.Nearest);
            } else {
                this.ctx.manager.globals.map.set(this.reflectBgColorId, output);
            }
            this.ctx.pushTarget(newOutput, xmin, ymin, width, height);
            this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
            this.renderDeferred(Water.GROUP);
            var ctx13: h2d.RenderContext = this.ctx;
            ctx13.hasRenderZone = false;
            ctx13.engine.setRenderZone();
            this.ctx.popTarget();
            this.releaseRenderTarget(output);
            output = newOutput;
            this.transparentReflectedTargets[0] = newOutput;
            this.transparentTargets[0] = newOutput;
            if (this.captureFrameRTs) {
                this.saveRenderTarget(rdepth, "water_reflect_sourceDepth");
                this.saveRenderTarget(newOutput, "water_reflect_result");
            }
        }
        this.setState(this.transpState);
        var ctx14: h2d.RenderContext = this.ctx;
        if (this.hasReflect) {
            var987 = this.transparentReflectedTargets;
        } else {
            var987 = this.transparentTargets;
        }
        RenderContextExtender.pushTargets(ctx14, cast var987, xmin, ymin, width, height);
        this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
        this.renderDeferred(TopFx.GROUP);
        var ctx15: h2d.RenderContext = this.ctx;
        ctx15.hasRenderZone = false;
        ctx15.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(output, "topfx_output");
            this.saveRenderTarget(var130, "displace");
            this.saveRenderTarget(glowColor, "glow");
            this.saveRenderTarget(var108, "lscatocc");
        }
        this.releaseRenderTarget(glowColor);
        this.setState(this.normalState);
        var nlscats: Int = 0;
        var deferredsFirst: DeferredSprite = this.deferreds.first;
        var var174: Int = Scatterer.GROUP;
        if (deferredsFirst == null) {
            var175 = null;
        } else {
            var var1010: DeferredSprite = deferredsFirst;
            var var177: DeferredSprite = null;
            while (var1010 != null) {
                var179 = var1010.groups;
                var179 = var1010.groups & var174;
                if (var179 != 0) {
                    var177 = var1010;
                    break;
                }
                var1010 = var1010.next;
            }
            var175 = var177;
        }
        while (var175 != null) {
            var s3: DeferredSprite = var175;
            var next2: DeferredSprite = var175.next;
            if (next2 == null) {
                var175 = null;
            } else {
                var var1013: DeferredSprite = next2;
                var var181: DeferredSprite = null;
                while (var1013 != null) {
                    var179 = var1013.groups;
                    var179 = var1013.groups & var174;
                    if (var179 != 0) {
                        var181 = var1013;
                        break;
                    }
                    var1013 = var1013.next;
                }
                var175 = var181;
            }
            var179 = this.rtFreeIdx;
            if (var179 > 0) {
                var rtFree16: Array<h3d.mat.Texture> = cast this.rtFree;
                var179 = this.rtFreeIdx;
                var179 = this.rtFreeIdx - 1;
                this.rtFreeIdx = var179;
                tex = rtFree16[var179];
            } else {
                var ctx16: h2d.RenderContext = this.ctx;
                tex = this.ctx.textures.allocTarget(null, width, height, false, null, null);
            }
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            var depthBuffer2: h3d.mat.DepthBuffer = this.depthBuffer;
            tex.depthBuffer = this.depthBuffer;
            var ctx17: h2d.RenderContext = this.ctx;
            var tmp1: h3d.mat.Texture = this.ctx.textures.allocTarget(null, width >> 1, height >> 1, false, null, null);
            var ctx18: h2d.RenderContext = this.ctx;
            var tmp2: h3d.mat.Texture = this.ctx.textures.allocTarget(null, width >> 1, height >> 1, false, null, null);
            var var1045: h3d.mat.Filter = h3d.mat.Filter.Linear;
            var filter: h3d.mat.Filter = tmp2.set_filter(var1045);
            var filter2: h3d.mat.Filter = tmp1.set_filter(filter);
            var filter3: h3d.mat.Filter = lscatocc.set_filter(filter2);
            tex.set_filter(filter3);
            var var188: Bool = Std.is(s3, Scatterer);
            if (var188) {
                s1 = (cast s3 : Scatterer);
            } else {
                s1 = null;
            }
            this.ctx.pushTarget(tex, xmin, ymin, width, height);
            var var48: Float = this.matD;
            var var1058: Float = -1.0 * var48;
            var48 = renderY;
            var var49: Float = this.matD;
            var48 *= var49;
            var49 = renderW;
            var var68: Float = this.matD;
            var49 *= var68;
            var68 = renderH;
            var matD2: Float = this.matD;
            var68 *= this.matD;
            this.ctx.setRenderZone(var1058, var48, var49, var68);
            var ctx19: h2d.RenderContext = this.ctx;
            var ctxEngine: h3d.Engine = this.ctx.engine;
            var s1SkyColor: Int = s1.skyColor;
            ctxEngine.clear(s1.skyColor, null, null);
            var ctx20: h2d.RenderContext = this.ctx;
            s1.drawRec(this.ctx);
            var ctx21: h2d.RenderContext = this.ctx;
            ctx21.hasRenderZone = false;
            var engine2: h3d.Engine = ctx21.engine;
            ctx21.engine.setRenderZone();
            var188 = this.captureFrameRTs;
            this.ctx.popTarget(var188);
            var var1074: h2d.BlendMode = h2d.BlendMode.None;
            h3d.pass.Copy.run(tex, tmp1, var1074, null);
            var var1076: h2d.BlendMode = h2d.BlendMode.Multiply;
            h3d.pass.Copy.run(lscatocc, tmp1, var1076, null);
            var ctx22: h2d.RenderContext = this.ctx;
            this.commonBlurPass.apply(this.ctx, tmp1, null);
            if (this.captureFrameRTs) {
                this.saveRenderTarget(tmp1, "scatter_source");
            }
            var scatterFx2: h3d.pass.ScreenFx = this.scatterFx;
            var shader_: Scatter = (cast this.scatterFx.shader : Scatter);
            shader_.texture__ = tmp1;
            var s1Exposure: Float = s1.exposure;
            shader_.exposure__ = s1.exposure;
            var s1Decay: Float = s1.decay;
            shader_.decay__ = s1.decay;
            var s1Weight: Float = s1.weight;
            shader_.weight__ = s1.weight;
            var s1Density: Float = s1.density;
            shader_.density__ = s1.density;
            var tmpPoint2: h2d.col.Point = this.tmpPoint;
            var48 = s1.offsetX;
            tmpPoint2.x = s1.absX + var48;
            var48 = s1.offsetY;
            tmpPoint2.y = s1.absY + var48;
            var tmpPoint3: h2d.col.Point = this.tmpPoint;
            this.calcFilterPos(this.tmpPoint);
            var shader_LightPos__: h3d.Vector = shader_.lightPos__;
            var tmpPoint4: h2d.col.Point = this.tmpPoint;
            var tmpPointX: Float = this.tmpPoint.x;
            var48 = xmin;
            var var1095: Float = tmpPointX - var48;
            var48 = width;
            shader_LightPos__.x = var1095 / var48;
            var tmpPoint5: h2d.col.Point = this.tmpPoint;
            var tmpPointY: Float = this.tmpPoint.y;
            var48 = ymin;
            var var1099: Float = tmpPointY - var48;
            var48 = height;
            shader_LightPos__.y = var1099 / var48;
            shader_LightPos__.z = 0.0;
            shader_LightPos__.w = 1.0;
            var ctx23: h2d.RenderContext = this.ctx;
            this.ctx.pushTarget(tmp2, xmin, ymin, width, height);
            var48 = this.matD;
            var var1110: Float = -1.0 * var48;
            var48 = renderY;
            var49 = this.matD;
            var48 *= var49;
            var49 = renderW;
            var68 = this.matD;
            var49 *= var68;
            var68 = renderH;
            var matD3: Float = this.matD;
            var68 *= this.matD;
            this.ctx.setRenderZone(var1110, var48, var49, var68);
            var scatterFx3: h3d.pass.ScreenFx = this.scatterFx;
            this.scatterFx.render();
            var ctx24: h2d.RenderContext = this.ctx;
            ctx24.hasRenderZone = false;
            var engine3: h3d.Engine = ctx24.engine;
            ctx24.engine.setRenderZone();
            var captureFrameRTs2: Bool = this.captureFrameRTs;
            this.ctx.popTarget(this.captureFrameRTs);
            if (this.captureFrameRTs) {
                this.saveRenderTarget(tmp2, "scatter_processed");
            }
            var var1122: h2d.BlendMode = h2d.BlendMode.Add;
            h3d.pass.Copy.run(tmp2, output, var1122, null);
            this.releaseRenderTarget(tex);
            if (this.captureFrameRTs) {
                this.saveRenderTarget(output, "scatter_combined");
            }
            nlscats++;
        }
        this.releaseRenderTarget(lscatocc);
        displace.set_filter(h3d.mat.Filter.Nearest);
        (cast this.displaceFx.shader : Displacement).normalMap__ = displace;
        var displacement__2: h3d.Vector = (cast this.displaceFx.shader : Displacement).displacement__;
        displacement__2.x = 6.0 / width;
        displacement__2.y = 6.0 / height;
        displacement__2.z = 0.0;
        displacement__2.w = 1.0;
        var174 = this.rtFreeIdx;
        if (var174 > 0) {
            var rtFree17: Array<h3d.mat.Texture> = cast this.rtFree;
            var174 = this.rtFreeIdx - 1;
            this.rtFreeIdx = var174;
            newOutput = rtFree17[var174];
        } else {
            newOutput = this.ctx.textures.allocTarget(null, width, height, false, null, null);
        }
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        newOutput.depthBuffer = this.depthBuffer;
        output.set_filter(h3d.mat.Filter.Nearest);
        (cast this.displaceFx.shader : Displacement).texture__ = output;
        this.ctx.pushTarget(newOutput, xmin, ymin, width, height);
        this.ctx.setRenderZone(-1.0 * this.matD, renderY * this.matD, renderW * this.matD, renderH * this.matD);
        this.displaceFx.render();
        var ctx25: h2d.RenderContext = this.ctx;
        ctx25.hasRenderZone = false;
        ctx25.engine.setRenderZone();
        this.ctx.popTarget(true);
        this.releaseRenderTarget(output);
        output = newOutput;
        this.releaseRenderTarget(displace);
        var s2: PostProcessing = (cast this.postProcessing.shader : PostProcessing);
        s2.constModified = true;
        s2.enableChromaticAberration__ = this.chromaticAberration > 1e-05;
        s2.constModified = true;
        s2.enableDesaturation__ = this.desatAmount > 1e-05;
        s2.constModified = true;
        s2.enableGlitch__ = this.glitchAmount > 1e-05;
        var var205: Bool = this.level.game.cd.fastCheck.exists(247463936);
        var205 = var205 || this.vhsHShift > 1e-05;
        s2.constModified = true;
        s2.enableVhs__ = var205;
        s2.constModified = true;
        s2.enableDecal__ = this.decalAlpha > 0.0;
        s2.constModified = true;
        s2.enableCropping__ = this.croppingRatio > 0.0;
        s2.constModified = true;
        s2.enableFlipX__ = this.flipX;
        s2.constModified = true;
        s2.enableFlipY__ = this.flipY;
        s2.constModified = true;
        s2.enableVignette__ = this.vignetteAmount > 0.0;
        if (s2.enableChromaticAberration__ || s2.enableDesaturation__ || s2.enableDecal__ || s2.enableGlitch__ || s2.enableVhs__ || s2.enableCropping__ || s2.enableFlipX__ || s2.enableFlipY__ || s2.enableVignette__) {
            output.set_filter(h3d.mat.Filter.Nearest);
            s2.time__ = this.level.game.ftime / hxd.Timer.wantedFPS;
            s2.maxUV__.x = rWid / this.maxWid;
            s2.maxUV__.y = rHei / this.maxHei;
            s2.texture__ = output;
            s2.caAmount__ = this.chromaticAberration / height;
            s2.desatAmount__ = this.desatAmount;
            var s2DesatKeepColor__: h3d.Vector = s2.desatKeepColor__;
            var desatKeepColor2: h3d.Vector = this.desatKeepColor;
            s2DesatKeepColor__.x = desatKeepColor2.x;
            s2DesatKeepColor__.y = desatKeepColor2.y;
            s2DesatKeepColor__.z = desatKeepColor2.z;
            s2DesatKeepColor__.w = desatKeepColor2.w;
            var s2InputScale__: h3d.Vector = s2.inputScale__;
            s2InputScale__.x = 1.0 / width;
            s2InputScale__.y = 1.0 / height;
            s2InputScale__.z = 0.0;
            s2InputScale__.w = 1.0;
            s2.decalAlpha__ = this.decalAlpha;
            var s2DecalA__: h3d.Vector = s2.decalA__;
            var decalA2: h3d.Vector = this.decalA;
            s2DecalA__.x = decalA2.x;
            s2DecalA__.y = decalA2.y;
            s2DecalA__.z = decalA2.z;
            s2DecalA__.w = decalA2.w;
            var s2DecalB__: h3d.Vector = s2.decalB__;
            var decalB2: h3d.Vector = this.decalB;
            s2DecalB__.x = decalB2.x;
            s2DecalB__.y = decalB2.y;
            s2DecalB__.z = decalB2.z;
            s2DecalB__.w = decalB2.w;
            var s2DecalC__: h3d.Vector = s2.decalC__;
            var decalC2: h3d.Vector = this.decalC;
            s2DecalC__.x = decalC2.x;
            s2DecalC__.y = decalC2.y;
            s2DecalC__.z = decalC2.z;
            s2DecalC__.w = decalC2.w;
            var s2DecalD__: h3d.Vector = s2.decalD__;
            var decalD2: h3d.Vector = this.decalD;
            s2DecalD__.x = decalD2.x;
            s2DecalD__.y = decalD2.y;
            s2DecalD__.z = decalD2.z;
            s2DecalD__.w = decalD2.w;
            if (s2.enableGlitch__) {
                if (this.glitchNoise == null) {
                    this.glitchNoise = (cast hxd.Res.get_loader().loadCache("rgbNoise.png", hxd.res.Image) : hxd.res.Image).toTexture();
                    this.glitchNoise.set_wrap(h3d.mat.Wrap.Repeat);
                    this.glitchNoise.set_filter(h3d.mat.Filter.Nearest);
                }
                s2.glitchTexture__ = this.glitchNoise;
                s2.glitchAmount__ = this.glitchAmount;
                s2GlitchScale__ = s2.glitchScale__;
                s2GlitchScale__.x = 1.0 / this.glitchNoise.width;
                s2GlitchScale__.y = 1.0 / this.glitchNoise.height;
                s2GlitchScale__.z = 0.0;
                s2GlitchScale__.w = 1.0;
            }
            if (s2.enableVhs__) {
                s2.vShiftScale__ = (this.level.game.cd.fastCheck.exists(247463936) ? 5.0 : 0.0);
                if (this.level.game.cd.fastCheck.exists(247463936)) {
                    var1280 = 0.8;
                } else {
                    var1280 = this.vhsHShift;
                }
                s2.hShiftScale__ = var1280;
                if (this.noiseTex == null) {
                    this.noiseTex = (cast hxd.Res.get_loader().loadCache("rgbNoise.png", hxd.res.Image) : hxd.res.Image).toTexture();
                    this.noiseTex.set_wrap(h3d.mat.Wrap.Repeat);
                    this.noiseTex.set_filter(h3d.mat.Filter.Nearest);
                }
                s2.noiseTexture__ = this.noiseTex;
            }
            if (s2.enableCropping__) {
                s2.croppingStep__ = this.croppingStep;
                s2.croppingRatio__ = this.croppingRatio;
                s2.croppingWidthFactor__ = this.croppingWidthFactor;
                s2.croppingHeightFactor__ = this.croppingHeightFactor;
            }
            if (s2.enableVignette__) {
                if (this.smokeMask == null) {
                    this.smokeMask = (cast hxd.Res.get_loader().loadCache("smokeMask.jpg", hxd.res.Image) : hxd.res.Image).toTexture();
                    this.smokeMask.set_wrap(h3d.mat.Wrap.Repeat);
                    this.smokeMask.set_filter(h3d.mat.Filter.Nearest);
                }
                s2.vignetteAmount__ = this.vignetteAmount;
                s2.vignetteDeadArea__ = 0.5;
                s2.vignetteMaxArea__ = cast 0;
                s2.vignetteColor__ = new h3d.Vector(33.0 * 0.00392156862745098, 117.0 * 0.00392156862745098, 212.0 * 0.00392156862745098, 0.0 * 0.00392156862745098);
                s2.vignetteTexture__ = this.smokeMask;
                s2.vignetteIsAnimated__ = (this.vignetteIsAnimated ? 1.0 : 0.0);
            }
            if (this.rtFreeIdx > 0) {
                rtFree18 = cast this.rtFree;
                var1325 = this.rtFreeIdx - 1;
                this.rtFreeIdx = var1325;
                newOutput = rtFree18[var1325];
            } else {
                newOutput = this.ctx.textures.allocTarget(null, width, height, false, null, null);
            }
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            newOutput.depthBuffer = this.depthBuffer;
            this.ctx.engine.pushTarget(newOutput);
            this.postProcessing.render();
            this.ctx.engine.popTarget();
            this.releaseRenderTarget(output);
            output = newOutput;
        }
        if (this.postBlurPass != null) {
            this.postBlurPass.apply(this.ctx, output, null);
        }
        if (this.captureFrameRTs) {
            this.saveRenderTarget(output, "final");
        }
        this.setState(this.defaultState);
        output.set_filter(h3d.mat.Filter.Nearest);
        this.captureFrameRTs = false;
        this.tileOutput.setTexture(output);
        this.tileOutput.width = width;
        this.tileOutput.height = height;
        return this.tileOutput;
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        PointLight.nupdated = 0;
        PointLight.nvisible = 0;
        this.deferreds.first = null;
        super.sync(ctx);
        if (this.needRebuildDepthMap) {
            this.depthMap.build(this, this.layerCount);
            this.needRebuildDepthMap = false;
        }
        this.lightVisibility.postUpdate();
    }

    public override function addChildAt(s: h2d.Object<Dynamic>, pos: Int): Void {
        super.addChildAt(s, pos);
        s.setParentContainer(this);
        this.needRebuildDepthMap = true;
    }

    public override function contentChanged(s: h2d.Object<Dynamic>): Void {
        super.contentChanged(s);
        this.needRebuildDepthMap = true;
    }

    public override function under(obj: h2d.Object<Dynamic>): Void {
        super.under(obj);
        this.needRebuildDepthMap = true;
    }

    public override function over(obj: h2d.Object<Dynamic>): Void {
        super.over(obj);
        this.needRebuildDepthMap = true;
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        var var9: Int;
        var var62: Int;
        var var76: Int;
        var var80: Int;
        var width: Int;
        var var98: Int;
        var height: Int;
        var var117: Int;
        var maxWidth: Int;
        var var158: Int;
        var maxHeight: Int;
        var var179: Int;
        this.ctx = ctx;
        this.defaultState.manager = ctx.manager;
        var var55: Float = this.absX / this.matA + 1.0;
        if (var55 > 0.0) {
            var var8: Int = Std.int(var55 + 0.5);
            var9 = (var8 < var55 ? var8 + 1 : var8);
        } else {
            if (var55 < 0.0) {
                var62 = Std.int(var55 - 0.5);
                var9 = (var62 < var55 ? var62 + 1 : var62);
            } else {
                var9 = 0;
            }
        }
        var xmin: Int = -var9;
        var var71: Float = this.absY / this.matD + 1.0;
        if (var71 > 0.0) {
            var var74: Int = Std.int(var71 + 0.5);
            var76 = (var74 < var71 ? var74 + 1 : var74);
        } else {
            if (var71 < 0.0) {
                var80 = Std.int(var71 - 0.5);
                var76 = (var80 < var71 ? var80 + 1 : var80);
            } else {
                var76 = 0;
            }
        }
        var ymin: Int = -var76;
        var var90: Float = ctx.curWidth / this.matA + 2.0;
        if (var90 > 0.0) {
            var var93: Int = Std.int(var90 + 0.5);
            width = (var93 < var90 ? var93 + 1 : var93);
        } else {
            if (var90 < 0.0) {
                var98 = Std.int(var90 - 0.5);
                width = (var98 < var90 ? var98 + 1 : var98);
            } else {
                width = 0;
            }
        }
        var var108: Float = ctx.curHeight / this.matD + 2.0;
        if (var108 > 0.0) {
            var var111: Int = Std.int(var108 + 0.5);
            height = (var111 < var108 ? var111 + 1 : var111);
        } else {
            if (var108 < 0.0) {
                var117 = Std.int(var108 - 0.5);
                height = (var117 < var108 ? var117 + 1 : var117);
            } else {
                height = 0;
            }
        }
        var oldBD: ((h2d.Drawable) -> Bool) = ctx.onBeginDraw;
        var oldAlpha: Float = ctx.globalAlpha;
        var shader_: h3d.shader.Base2d = ctx.baseShader;
        var shader_FilterMatrixA__: h3d.Vector = shader_.filterMatrixA__;
        var x3: Float = shader_FilterMatrixA__.x;
        var y2: Float = shader_FilterMatrixA__.y;
        var z2: Float = shader_FilterMatrixA__.z;
        var w2: Float = shader_FilterMatrixA__.w;
        var shader_FilterMatrixB__: h3d.Vector = shader_.filterMatrixB__;
        var x2: Float = shader_FilterMatrixB__.x;
        var y3: Float = shader_FilterMatrixB__.y;
        var z3: Float = shader_FilterMatrixB__.z;
        var w3: Float = shader_FilterMatrixB__.w;
        var oldF: h2d.Object<Dynamic> = ctx.inFilter;
        var invDet: Float = 1.0 / (this.matA * this.matD - this.matB * this.matC);
        var invA: Float = this.matD * invDet;
        var invB: Float = -this.matB * invDet;
        var invC: Float = -this.matC * invDet;
        var invD: Float = this.matA * invDet;
        var invX: Float = -(this.absX * invA + this.absY * invC);
        var invY: Float = -(this.absX * invB + this.absY * invD);
        var shader_FilterMatrixA__2: h3d.Vector = shader_.filterMatrixA__;
        shader_FilterMatrixA__2.x = invA;
        shader_FilterMatrixA__2.y = invC;
        shader_FilterMatrixA__2.z = invX;
        shader_FilterMatrixA__2.w = 1.0;
        var shader_FilterMatrixB__2: h3d.Vector = shader_.filterMatrixB__;
        shader_FilterMatrixB__2.x = invB;
        shader_FilterMatrixB__2.y = invD;
        shader_FilterMatrixB__2.z = invY;
        shader_FilterMatrixB__2.w = 1.0;
        ctx.globalAlpha = 1.0;
        ctx.onBeginDraw = this.onBeginDraw;
        ctx.inFilter = this;
        var var148: Float = ctx.curWidth / Math.min(this.minScale, this.matA) + 2.0;
        if (var148 > 0.0) {
            var var152: Int = Std.int(var148 + 0.5);
            maxWidth = (var152 < var148 ? var152 + 1 : var152);
        } else {
            if (var148 < 0.0) {
                var158 = Std.int(var148 - 0.5);
                maxWidth = (var158 < var148 ? var158 + 1 : var158);
            } else {
                maxWidth = 0;
            }
        }
        var var169: Float = ctx.curHeight / Math.min(this.minScale, this.matD) + 2.0;
        if (var169 > 0.0) {
            var var173: Int = Std.int(var169 + 0.5);
            maxHeight = (var173 < var169 ? var173 + 1 : var173);
        } else {
            if (var169 < 0.0) {
                var179 = Std.int(var169 - 0.5);
                maxHeight = (var179 < var169 ? var179 + 1 : var179);
            } else {
                maxHeight = 0;
            }
        }
        if (this.maxWid < maxWidth) {
            this.maxWid = maxWidth;
        }
        if (this.maxHei < maxHeight) {
            this.maxHei = maxHeight;
        }
        var finalTile: h2d.Tile = this.render(xmin, ymin, this.maxWid, this.maxHei, width, height);
        finalTile.dx = xmin;
        finalTile.dy = ymin;
        var shader_FilterMatrixA__3: h3d.Vector = shader_.filterMatrixA__;
        shader_FilterMatrixA__3.x = x3;
        shader_FilterMatrixA__3.y = y2;
        shader_FilterMatrixA__3.z = z2;
        shader_FilterMatrixA__3.w = w2;
        var shader_FilterMatrixB__3: h3d.Vector = shader_.filterMatrixB__;
        shader_FilterMatrixB__3.x = x2;
        shader_FilterMatrixB__3.y = y3;
        shader_FilterMatrixB__3.z = z3;
        shader_FilterMatrixB__3.w = w3;
        ctx.globalAlpha = oldAlpha * this.alpha;
        ctx.onBeginDraw = oldBD;
        ctx.inFilter = oldF;
        if (h2d.Object.nullDrawable == null) {
            h2d.Object.nullDrawable = new h2d.Drawable(null);
        }
        h2d.Object.nullDrawable.blendMode = h2d.BlendMode.None;
        super.emitTile(ctx, finalTile);
        h2d.Object.nullDrawable.blendMode = h2d.BlendMode.Alpha;
    }

    public function setState(state: ContextState): Void {
        var ctx2: h2d.RenderContext = this.ctx;
        if (state.manager != null) {
            state.manager.globals = this.ctx.manager.globals;
            this.ctx.manager = state.manager;
        } else {
            this.ctx.manager = this.defaultState.manager;
        }
        this.blendFilter = state.blendFilter;
        this.ctx.front2back = state.front2back;
        this.ctx.killAlpha = state.killAlpha;
        this.ctx.pass.depth(state.depthWrite, state.depthTest);
        var ctxBaseShader: h3d.shader.Base2d = this.ctx.baseShader;
        ctxBaseShader.constModified = true;
        ctxBaseShader.isRelative__ = true;
        var ctxBaseShader2: h3d.shader.Base2d = this.ctx.baseShader;
        ctxBaseShader2.constModified = true;
        ctxBaseShader2.killAlpha__ = state.killAlpha;
        this.ctx.baseShaderList.next = null;
        this.ctx.initShaders(this.ctx.baseShaderList);
    }

    public function onBeginDraw(obj: h2d.Drawable): Bool {
        var res: Bool = false;
        var var2: Int = Type.enumIndex(this.blendFilter);
        switch (var2) {
            case 0:
                res = obj.blendMode == h2d.BlendMode.None && !this.drawingBackground;
            case 1:
                res = obj.blendMode != h2d.BlendMode.None;
            case 2:
                res = obj.blendMode == h2d.BlendMode.None && this.drawingBackground;
            case 3:
                res = true;
        }
        if (!res) {
            return false;
        }
        var ctxBaseShader: h3d.shader.Base2d = this.ctx.baseShader;
        var baseShader: Base2d = Std.downcast(ctxBaseShader, Base2d);
        baseShader.displaceOcc__ = (obj.blendMode == h2d.BlendMode.Alpha ? 1.0 : 0.0);
        baseShader.depthValue__ = this.depthMap.getLayerDepth(obj);
        baseShader.zValue__ = this.depthMap.getObjectDepth(obj);
        return true;
    }

    public function renderDeferred(mask: Int): Void {
        var var7: DeferredSprite;
        var groups2: Int;
        var sNext: DeferredSprite;
        var groups3: Int;
        var oldMask: Int = this.deferredMask;
        this.deferredMask = mask;
        var deferredsFirst: DeferredSprite = this.deferreds.first;
        if (deferredsFirst == null) {
            var7 = null;
        } else {
            var var16: DeferredSprite = deferredsFirst;
            var var9: DeferredSprite = null;
            while (var16 != null) {
                groups2 = var16.groups;
                if (var16.groups & mask != 0) {
                    var9 = var16;
                    break;
                }
                var16 = var16.next;
            }
            var7 = var9;
        }
        while (var7 != null) {
            var s: DeferredSprite = var7;
            sNext = s.next;
            if (sNext == null) {
                var7 = null;
            } else {
                var var20: DeferredSprite = sNext;
                var var13: DeferredSprite = null;
                while (var20 != null) {
                    groups3 = var20.groups;
                    if (var20.groups & mask != 0) {
                        var13 = var20;
                        break;
                    }
                    var20 = var20.next;
                }
                var7 = var13;
            }
            s.drawRec(this.ctx);
        }
        this.deferredMask = oldMask;
    }

    public function calcFilterPos(p: h2d.col.Point): Void {
        var f1: h3d.Vector = this.ctx.baseShader.filterMatrixA__;
        var f2: h3d.Vector = this.ctx.baseShader.filterMatrixB__;
        var viewX: Float = p.x * f1.x + p.y * f1.y + f1.z;
        var viewY: Float = p.x * f2.x + p.y * f2.y + f2.z;
        p.x = viewX;
        p.y = viewY;
    }

    public function releaseRenderTarget(t: h3d.mat.Texture): Void {
        var rtFree2: Array<h3d.mat.Texture> = cast this.rtFree;
        var rtFreeIdx2: Int = this.rtFreeIdx;
        this.rtFreeIdx = rtFreeIdx2 + 1;
        rtFree2[rtFreeIdx2] = t;
    }

    public function saveRenderTarget(rt: h3d.mat.Texture, name: String): Void {
        var pixelsWidth: Int;
        var p: Int;
        var path: String = Sys.getCwd();
        if (!sys.FileSystem.exists(path + "capture")) {
            sys.FileSystem.createDirectory(path + "capture");
        }
        var captureCount2: Int = this.captureCount;
        this.captureCount = captureCount2 + 1;
        name = StringTools.lpad(Std.string(captureCount2), "0", 2) + "_" + name;
        var var34: String = path + "capture/" + name;
        path = var34 + ".png";
        var pixels: hxd.Pixels = rt.capturePixels();
        if (pixels.bytesPerPixel == 4) {
            var pixelsHeight: Int = pixels.height;
            for (y in 0...pixelsHeight) {
                pixelsWidth = pixels.width;
                for (x in 0...pixelsWidth) {
                    p = pixels.getPixel(x, y);
                    pixels.setPixel(x, y, p | -16777216);
                }
            }
            hxd.File.saveBytes(path, pixels.toPNG(null));
        }
    }

    public function clean(): Void {
        super.removeChildren();
        this.depthMap.clear();
        if (this.depthBuffer != null) {
            this.depthBuffer.dispose();
        }
        this.depthBuffer = null;
    }

    public static function __anon_33717(targetArray: Array<Dynamic>, count: Int): Void {
        var i: Int = 0;
        while (i < count) {
            i++;
            targetArray.push(null);
        }
    }
}

class DeferredSprite extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var next: DeferredSprite;
    public var lightedLayers: LightedLayers;
    public var groups: Int;
    public var culled: Bool;

    public function new(p: h2d.Object<Dynamic>) {
        this.groups = -1;
        super(p);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        var lr: LightedLayers;
        super.sync(ctx);
        this.lightedLayers = null;
        var p: h2d.Object<Dynamic> = this;
        while (true) {
            if (!p.visible) {
                return;
            }
            var check: Bool = Std.is(p, LightedLayers);
            if (check) {
                lr = (cast p : LightedLayers);
            } else {
                lr = null;
            }
            if (lr != null) {
                this.lightedLayers = lr;
                break;
            }
            var pParent: h2d.Object<Dynamic> = p.parent;
            p = p.parent;
            if (p == null) {
                break;
            }
        }
        this.culled = this.lightedLayers == null || this.cull(ctx);
        if (!this.culled) {
            var lightedLayersDeferreds: DeferredList = this.lightedLayers.deferreds;
            this.next = null;
            if (lightedLayersDeferreds.first == null) {
                lightedLayersDeferreds.first = this;
                lightedLayersDeferreds.last = lightedLayersDeferreds.first;
            } else {
                lightedLayersDeferreds.last.next = this;
            }
            lightedLayersDeferreds.last = this;
        }
    }

    public function cull(ctx: h2d.RenderContext): Bool {
        return false;
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        if (this.lightedLayers == null) {
            return;
        }
        if (this.lightedLayers.deferredMask & this.groups != 0) {
            super.drawRec(ctx);
        }
    }
}

class ContextState {
    public var manager: h3d.pass.ShaderManager;
    public var front2back: Bool;
    public var blendFilter: BlendFilter;
    public var depthWrite: Bool;
    public var depthTest: h3d.mat.Compare;
    public var killAlpha: Bool;

    public function new(outputs: Array<Dynamic>) {
        this.front2back = false;
        this.blendFilter = BlendFilter.All;
        this.depthWrite = false;
        this.depthTest = h3d.mat.Compare.Always;
        this.killAlpha = false;
        if (outputs != null) {
            this.manager = new h3d.pass.ShaderManager(cast outputs);
        }
    }
}

class RenderContextExtender {
    public static function pushTargets(ctx: h2d.RenderContext, ts: Array<h3d.mat.Texture>, startX: Int = 0, startY: Int = 0, width: Int = -1, height: Int = -1): Void {
        var var27: Int;
        var var30: Int;
        var var32: Int;
        var var36: Int;
        ctx.engine.pushTargets(ts);
        ctx.initShaders(ctx.baseShaderList);
        var t: h3d.mat.Texture = ts[0];
        if (width < 0) {
            if (t == null) {
                var27 = ctx.scene.width;
            } else {
                var27 = t.width;
            }
            width = var27;
        }
        if (height < 0) {
            if (t == null) {
                var30 = ctx.scene.height;
            } else {
                var30 = t.height;
            }
            height = var30;
        }
        var baseShaderHalfPixelInverse__: h3d.Vector = ctx.baseShader.halfPixelInverse__;
        if (t == null) {
            var32 = ctx.engine.width;
        } else {
            var32 = t.width;
        }
        baseShaderHalfPixelInverse__.x = 0.5 / var32;
        if (t == null) {
            var36 = ctx.engine.height;
        } else {
            var36 = t.height;
        }
        baseShaderHalfPixelInverse__.y = 0.5 / var36;
        baseShaderHalfPixelInverse__.z = 0.0;
        baseShaderHalfPixelInverse__.w = 1.0;
        var baseShaderViewport__: h3d.Vector = ctx.baseShader.viewport__;
        baseShaderViewport__.x = -width * 0.5 - startX;
        baseShaderViewport__.y = -height * 0.5 - startY;
        baseShaderViewport__.z = 2.0 / width;
        baseShaderViewport__.w = -2.0 * ctx.targetFlipY / height;
        ctx.targetsStackIndex++;
        if (ctx.targetsStack.length < ctx.targetsStackIndex) {
            ctx.targetsStack.push(cast { t: t, x: startX, y: startY, w: width, h: height, hasRZ: ctx.hasRenderZone, rzX: ctx.renderX, rzY: ctx.renderY, rzW: ctx.renderW, rzH: ctx.renderH });
        } else {
            var o: { var h: Int; var hasRZ: Bool; var rzH: Float; var rzW: Float; var rzX: Float; var rzY: Float; var t: h3d.mat.Texture; var w: Int; var x: Int; var y: Int; } = ctx.targetsStack[ctx.targetsStackIndex - 1];
            o.t = t;
            o.x = startX;
            o.y = startY;
            o.w = width;
            o.h = height;
            o.hasRZ = ctx.hasRenderZone;
            o.rzX = ctx.renderX;
            o.rzY = ctx.renderY;
            o.rzW = ctx.renderW;
            o.rzH = ctx.renderH;
        }
        ctx.curX = startX;
        ctx.curY = startY;
        ctx.curWidth = width;
        ctx.curHeight = height;
        if (ctx.hasRenderZone) {
            ctx.hasRenderZone = false;
            ctx.engine.setRenderZone();
        }
    }
}

@:native("light._LightedLayers.DeferredList")
class DeferredList {
    public var first: DeferredSprite;
    public var last: DeferredSprite;

    public function new() {
        this.first = null;
    }
}
