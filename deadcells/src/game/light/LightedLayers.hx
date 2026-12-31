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
    public var lightCombine: h3d.pass.ScreenFx<CombineLight>;
    public var displaceFx: h3d.pass.ScreenFx<Displacement>;
    public var scatterFx: h3d.pass.ScreenFx<Scatter>;
    public var postProcessing: h3d.pass.ScreenFx<PostProcessing>;
    public var debugDepth: h3d.pass.ScreenFx<DebugDepth>;
    public var darknessFx: h3d.pass.ScreenFx<Darkness>;
    public var lightningMaskFx: h3d.pass.ScreenFx<LightningMask>;
    public var tmpPoint: h2d.col.Point;
    public var rtFree: Array<h3d.mat.Texture>;
    public var rtFreeIdx: Int;
    public var glitchNoise: h3d.mat.Texture;
    public var noiseTex: h3d.mat.Texture;
    public var smokeMask: h3d.mat.Texture;
    public var lightVisibility: Visibility;
    public var minScale: Float;
    public var opaqueTargets: Array<h3d.mat.Texture>;
    public var opaqueReflectedTargets: Array<h3d.mat.Texture>;
    public var transparentTargets: Array<h3d.mat.Texture>;
    public var transparentReflectedTargets: Array<h3d.mat.Texture>;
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
        this.bgState.depthTest = h3d.mat.Data.Compare.LessEqual;
        this.opaqueState = new ContextState(opaqueTargetsOutput);
        this.opaqueState.front2back = true;
        this.opaqueState.blendFilter = BlendFilter.OnlyOpaque;
        this.opaqueState.killAlpha = true;
        this.opaqueState.depthWrite = true;
        this.opaqueState.depthTest = h3d.mat.Data.Compare.LessEqual;
        this.lightState = new ContextState([hxsl.Output.Value("preOutput.laccu", null)]);
        this.lightState.front2back = false;
        this.lightState.blendFilter = BlendFilter.All;
        this.lightState.killAlpha = false;
        this.lightState.depthWrite = false;
        this.lightState.depthTest = h3d.mat.Data.Compare.LessEqual;
        this.transpState = new ContextState(transpTargetsOutput);
        this.transpState.front2back = false;
        this.transpState.blendFilter = BlendFilter.OnlyTransp;
        this.transpState.killAlpha = false;
        this.transpState.depthWrite = false;
        this.transpState.depthTest = h3d.mat.Data.Compare.LessEqual;
        this.normalState = new ContextState(null);
        this.normalState.front2back = false;
        this.normalState.blendFilter = BlendFilter.All;
        this.normalState.killAlpha = false;
        this.normalState.depthWrite = false;
        this.normalState.depthTest = h3d.mat.Data.Compare.LessEqual;
        this.blendFilter = BlendFilter.All;
        this.deferreds = new DeferredList();
        var t: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
        this.lightCombine = new h3d.pass.ScreenFx(new CombineLight(t), null);
        this.displaceFx = new h3d.pass.ScreenFx(new Displacement(), null);
        this.scatterFx = new h3d.pass.ScreenFx(new Scatter(), null);
        this.debugDepth = new h3d.pass.ScreenFx(new DebugDepth(), null);
        this.lightningMaskFx = new h3d.pass.ScreenFx(new LightningMask(), null);
        t = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("darknessCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        t.set_wrap(h3d.mat.Data.Wrap.Repeat);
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
        var rtFree: Array<h3d.mat.Texture> = ([] : Array<h3d.mat.Texture>);
        rtFree[31] = cast null;
        this.rtFree = rtFree;
        if (!h3d.Engine.CURRENT.driver.hasFeature(h3d.impl.Driver.Feature.MultipleRenderTargets)) {
            throw "no mrt";
        }
        var initTargetsArray: ((Array<h3d.mat.Texture>, Int) -> Void) = function(targetArray: Array<h3d.mat.Texture>, count: Int): Void {
            var i: Int = 0;
            while (i < count) {
                i++;
                targetArray.push(null);
            }
        };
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
        var owner = this;
        var renderW: Int = (rWid == width ? rWid + 2 : rWid + 8);
        var renderH: Int = (rHei == height ? rHei + 2 : rHei + 8);
        var renderY: Int = -1;
        this.captureCount = 0;
        for (i in 0...this.rtFree.length) {
            this.rtFree[i] = null;
        }
        this.rtFreeIdx = 0;
        var texture: h3d.mat.Texture;
        texture =     if (this.rtFreeIdx > 0) {
            this.rtFree[--this.rtFreeIdx];
        } else {
            this.ctx.textures.allocTarget(null, width, height, false, null, null);
        };
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        texture.depthBuffer = this.depthBuffer;
        var colorSillu: h3d.mat.Texture = texture;
        var lightData: h3d.mat.Texture;
        lightData =     if (this.rtFreeIdx > 0) {
            this.rtFree[--this.rtFreeIdx];
        } else {
            this.ctx.textures.allocTarget(null, width, height, false, null, null);
        };
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        lightData.depthBuffer = this.depthBuffer;
        var glowColor: h3d.mat.Texture;
        glowColor =     if (this.rtFreeIdx > 0) {
            this.rtFree[--this.rtFreeIdx];
        } else {
            this.ctx.textures.allocTarget(null, width, height, false, null, null);
        };
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        glowColor.depthBuffer = this.depthBuffer;
        var depth: h3d.mat.Texture;
        depth =     if (this.rtFreeIdx > 0) {
            this.rtFree[--this.rtFreeIdx];
        } else {
            this.ctx.textures.allocTarget(null, width, height, false, null, null);
        };
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        depth.depthBuffer = this.depthBuffer;
        var rdepth: h3d.mat.Texture;
        if (this.hasReflect) {
            var texture2: h3d.mat.Texture;
            texture2 =         if (this.rtFreeIdx > 0) {
                this.rtFree[--this.rtFreeIdx];
            } else {
                this.ctx.textures.allocTarget(null, width, height, false, null, null);
            };
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            texture2.depthBuffer = this.depthBuffer;
            rdepth = texture2;
        } else {
            rdepth = null;
        }
        var rbg: h3d.mat.Texture;
        if (this.hasReflect && this.hasReflectBg) {
            var texture3: h3d.mat.Texture;
            texture3 =         if (this.rtFreeIdx > 0) {
                this.rtFree[--this.rtFreeIdx];
            } else {
                this.ctx.textures.allocTarget(null, width, height, false, null, null);
            };
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            texture3.depthBuffer = this.depthBuffer;
            rbg = texture3;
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
            owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
            super.drawRec(this.ctx);
            var ctx2: h2d.RenderContext = this.ctx;
            ctx2.hasRenderZone = false;
            ctx2.engine.setRenderZone();
            this.ctx.popTarget(this.captureFrameRTs);
            h3d.pass.Copy.run(colorSillu, rbg, h2d.BlendMode.None, null);
            if (this.captureFrameRTs) {
                this.saveRenderTarget(colorSillu, "water_reflect_sourceBG");
            }
        }
        this.setState(this.opaqueState);
        var ctx3: h2d.RenderContext = this.ctx;
        var opaqueReflectedTargets: Array<h3d.mat.Texture> = (this.hasReflect ? this.opaqueReflectedTargets : this.opaqueTargets);
        RenderContextExtender.pushTargets(ctx3, cast opaqueReflectedTargets, xmin, ymin, width, height);
        owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
        super.drawRec(this.ctx);
        var ctx4: h2d.RenderContext = this.ctx;
        ctx4.hasRenderZone = false;
        ctx4.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(colorSillu, "unlit");
            this.saveRenderTarget(glowColor, "opaqueGlow");
            this.saveRenderTarget(lightData, "normals");
            this.saveRenderTarget(depth, "depth");
        }
        if (this.lightningPos != null) {
            RecoveredField.read(this.lightningMaskFx.shader,(null:LightningMask)).mask = depth;
            RecoveredField.read(this.lightningMaskFx.shader,(null:LightningMask)).effectIntensity = this.lightningAmount;
            RecoveredField.read(this.lightningMaskFx.shader,(null:LightningMask)).shadowIntensity = this.lightningShadowIntensity;
            var lightPos__2: h3d.Vector = RecoveredField.read(this.lightningMaskFx.shader,(null:LightningMask)).lightPos;
            lightPos__2.x = this.lightningPos.x;
            lightPos__2.y = this.lightningPos.y;
            lightPos__2.z = 0.0;
            lightPos__2.w = 1.0;
            var newOutput1: h3d.mat.Texture;
            newOutput1 =         if (this.rtFreeIdx > 0) {
                this.rtFree[--this.rtFreeIdx];
            } else {
                this.ctx.textures.allocTarget(null, width, height, false, null, null);
            };
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            newOutput1.depthBuffer = this.depthBuffer;
            colorSillu.set_filter(h3d.mat.Data.Filter.Nearest);
            RecoveredField.read(this.lightningMaskFx.shader,(null:LightningMask)).texture = colorSillu;
            this.ctx.pushTarget(newOutput1, xmin, ymin, width, height);
            owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
            this.lightningMaskFx.render();
            var ctx5: h2d.RenderContext = this.ctx;
            ctx5.hasRenderZone = false;
            ctx5.engine.setRenderZone();
            this.ctx.popTarget(this.captureFrameRTs);
            this.releaseRenderTarget(colorSillu);
            colorSillu = newOutput1;
            if (this.captureFrameRTs) {
                this.saveRenderTarget(newOutput1, "rim_output");
            }
        }
        this.setState(this.lightState);
        var lightAccu: h3d.mat.Texture = this.ctx.textures.allocTarget(null, width, height, false, hxd.PixelFormat.RGBA16F, null);
        lightAccu.depthBuffer = this.depthBuffer;
        lightData.set_filter(h3d.mat.Data.Filter.Nearest);
        this.ctx.pushTarget(lightAccu, xmin, ymin, width, height);
        owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
        this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_BLACK, null, null);
        this.renderDeferred(Light.GROUP);
        var ctx6: h2d.RenderContext = this.ctx;
        ctx6.hasRenderZone = false;
        ctx6.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(lightAccu, "lightAccu");
        }
        var splatters: h3d.mat.Texture;
        splatters =     if (this.rtFreeIdx > 0) {
            this.rtFree[--this.rtFreeIdx];
        } else {
            this.ctx.textures.allocTarget(null, width, height, false, null, null);
        };
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        splatters.depthBuffer = this.depthBuffer;
        this.setState(this.normalState);
        this.ctx.pushTarget(splatters, xmin, ymin, width, height);
        owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
        this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_0, null, null);
        this.renderDeferred(SplatterCont.GROUP);
        var ctx7: h2d.RenderContext = this.ctx;
        ctx7.hasRenderZone = false;
        ctx7.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(splatters, "splatters");
        }
        var texture4: h3d.mat.Texture;
        texture4 =     if (this.rtFreeIdx > 0) {
            this.rtFree[--this.rtFreeIdx];
        } else {
            this.ctx.textures.allocTarget(null, width, height, false, null, null);
        };
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        texture4.depthBuffer = this.depthBuffer;
        var output: h3d.mat.Texture = texture4;
        colorSillu.set_filter(h3d.mat.Data.Filter.Nearest);
        lightData.set_filter(h3d.mat.Data.Filter.Nearest);
        lightAccu.set_filter(h3d.mat.Data.Filter.Nearest);
        splatters.set_filter(h3d.mat.Data.Filter.Nearest);
        this.ctx.pushTarget(output, xmin, ymin, width, height);
        owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
        var s: CombineLight = RecoveredField.read(this.lightCombine.shader,(null:CombineLight));
        s.colorTex = colorSillu;
        s.depthTex = lightData;
        s.lightTex = lightAccu;
        s.splatterTex = splatters;
        s.time = this.level.game.ftime / hxd.Timer.wantedFPS;
        s.ambient = this.ambientLight;
        s.enableLights = this.enableLights;
        s.lightFactor = this.lightFactor;
        var sViewport__: h3d.Vector = s.viewport;
        sViewport__.x = xmin;
        sViewport__.y = ymin;
        sViewport__.z = width;
        sViewport__.w = height;
        s.fogScale = this.fogFactor;
        var sFogColor__: h3d.Vector = s.fogColor;
        var fogColor: h3d.Vector = this.fogColor;
        sFogColor__.x = fogColor.x;
        sFogColor__.y = fogColor.y;
        sFogColor__.z = fogColor.z;
        sFogColor__.w = fogColor.w;
        this.lightCombine.render();
        var ctx8: h2d.RenderContext = this.ctx;
        ctx8.hasRenderZone = false;
        ctx8.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        var captureFrameRTs: Bool = this.captureFrameRTs;
        if (captureFrameRTs) {
            this.saveRenderTarget(output, "lightCombined");
        }
        this.releaseRenderTarget(colorSillu);
        this.releaseRenderTarget(splatters);
        this.setState(this.transpState);
        var levelMap: LevelMap = this.level.map;
        var rpGen: Null<Int> = null;
        var rpLoot: Null<Int> = null;
        var n: Null<Int> = 3;
        var rpMeta: Null<Int> = null;
        var rpVisual: Null<Int> = null;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        if (rpGen != null) {
            captureFrameRTs = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
        } else {
            if (rpLoot != null) {
                captureFrameRTs = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
            } else {
                if (n != null) {
                    captureFrameRTs = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (rpMeta != null) {
                        captureFrameRTs = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                    } else {
                        if (rpVisual != null) {
                            captureFrameRTs = infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                        } else {
                            captureFrameRTs = true;
                        }
                    }
                }
            }
        }
        if (captureFrameRTs || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            var t: h3d.mat.Texture;
            t =         if (this.rtFreeIdx > 0) {
                this.rtFree[--this.rtFreeIdx];
            } else {
                this.ctx.textures.allocTarget(null, width, height, false, null, null);
            };
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            t.depthBuffer = this.depthBuffer;
            t.set_filter(h3d.mat.Data.Filter.Linear);
            this.ctx.pushTarget(t, xmin, ymin, width, height);
            owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
            this.ctx.engine.clear(LightedLayers.CLEAR_COLOR_BLACK, null, null);
            this.renderDeferred(DarknessRemover.GROUP);
            var ctx9: h2d.RenderContext = this.ctx;
            ctx9.hasRenderZone = false;
            ctx9.engine.setRenderZone();
            this.ctx.popTarget(this.captureFrameRTs);
            if (this.captureFrameRTs) {
                this.saveRenderTarget(t, "darkness");
            }
            var newOutput =         if (this.rtFreeIdx > 0) {
                this.rtFree[--this.rtFreeIdx];
            } else {
                this.ctx.textures.allocTarget(null, width, height, false, null, null);
            };
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            newOutput.depthBuffer = this.depthBuffer;
            output.set_filter(h3d.mat.Data.Filter.Nearest);
            RecoveredField.read(this.darknessFx.shader,(null:Darkness)).srcTex = output;
            RecoveredField.read(this.darknessFx.shader,(null:Darkness)).bplTex = t;
            RecoveredField.read(this.darknessFx.shader,(null:Darkness)).time = this.level.game.ftime / hxd.Timer.wantedFPS;
            var viewport__2: h3d.Vector = RecoveredField.read(this.darknessFx.shader,(null:Darkness)).viewport;
            viewport__2.x = xmin;
            viewport__2.y = ymin;
            viewport__2.z = width;
            viewport__2.w = height;
            RecoveredField.read(this.darknessFx.shader,(null:Darkness)).depthTex = lightData;
            this.ctx.pushTarget(newOutput, xmin, ymin, width, height);
            owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
            this.darknessFx.render();
            var ctx10: h2d.RenderContext = this.ctx;
            ctx10.hasRenderZone = false;
            ctx10.engine.setRenderZone();
            this.ctx.popTarget(true);
            this.releaseRenderTarget(output);
            this.releaseRenderTarget(t);
            output = newOutput;
        }
        if (this.captureFrameRTs) {
            this.saveRenderTarget(output, "output_darkness");
        }
        this.releaseRenderTarget(lightData);
        var texture5: h3d.mat.Texture;
        texture5 =     if (this.rtFreeIdx > 0) {
            this.rtFree[--this.rtFreeIdx];
        } else {
            this.ctx.textures.allocTarget(null, width, height, false, null, null);
        };
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        texture5.depthBuffer = this.depthBuffer;
        var lscatocc: h3d.mat.Texture = texture5;
        var texture6: h3d.mat.Texture;
        texture6 =     if (this.rtFreeIdx > 0) {
            this.rtFree[--this.rtFreeIdx];
        } else {
            this.ctx.textures.allocTarget(null, width, height, false, null, null);
        };
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        texture6.depthBuffer = this.depthBuffer;
        var displace: h3d.mat.Texture = texture6;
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
        var transparentReflectedTargets: Array<h3d.mat.Texture> = (this.hasReflect ? this.transparentReflectedTargets : this.transparentTargets);
        RenderContextExtender.pushTargets(ctx11, cast transparentReflectedTargets, xmin, ymin, width, height);
        owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
        super.drawRec(this.ctx);
        var ctx12: h2d.RenderContext = this.ctx;
        ctx12.hasRenderZone = false;
        ctx12.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(output, "alpha_output");
        }
        glowColor.set_filter(h3d.mat.Data.Filter.Linear);
        this.glowBlurPass.apply(this.ctx, glowColor, null);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(glowColor, "glow_blurred");
        }
        h3d.pass.Copy.run(glowColor, output, h2d.BlendMode.Add, null);
        this.setState(this.normalState);
        if (this.hasReflect) {
            var newOutput =         if (this.rtFreeIdx > 0) {
                this.rtFree[--this.rtFreeIdx];
            } else {
                this.ctx.textures.allocTarget(null, width, height, false, null, null);
            };
            if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                    this.depthBuffer.dispose();
                }
                this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
            }
            newOutput.depthBuffer = this.depthBuffer;
            h3d.pass.Copy.run(output, newOutput, null, null);
            this.ctx.manager.globals.map.set(this.reflectDepthId, rdepth);
            rdepth.set_filter(h3d.mat.Data.Filter.Nearest);
            this.ctx.manager.globals.map.set(this.reflectColorId, output);
            output.set_filter(h3d.mat.Data.Filter.Nearest);
            if (this.hasReflectBg) {
                this.ctx.manager.globals.map.set(this.reflectBgColorId, rbg);
                rbg.set_filter(h3d.mat.Data.Filter.Nearest);
            } else {
                this.ctx.manager.globals.map.set(this.reflectBgColorId, output);
            }
            this.ctx.pushTarget(newOutput, xmin, ymin, width, height);
            owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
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
        var transparentReflectedTargets2: Array<h3d.mat.Texture> = (this.hasReflect ? this.transparentReflectedTargets : this.transparentTargets);
        RenderContextExtender.pushTargets(ctx14, cast transparentReflectedTargets2, xmin, ymin, width, height);
        owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
        this.renderDeferred(TopFx.GROUP);
        var ctx15: h2d.RenderContext = this.ctx;
        ctx15.hasRenderZone = false;
        ctx15.engine.setRenderZone();
        this.ctx.popTarget(this.captureFrameRTs);
        if (this.captureFrameRTs) {
            this.saveRenderTarget(output, "topfx_output");
            this.saveRenderTarget(texture6, "displace");
            this.saveRenderTarget(glowColor, "glow");
            this.saveRenderTarget(texture5, "lscatocc");
        }
        this.releaseRenderTarget(glowColor);
        this.setState(this.normalState);
        var nlscats: Int = 0;
        {    var deferredsFirst: DeferredSprite = this.deferreds.first;
            var group: Int = Scatterer.GROUP;
            var n2: Int;
            var deferredSprite: DeferredSprite;
            if (deferredsFirst == null) {
                deferredSprite = null;
            } else {
                var deferredsFirst2: DeferredSprite = deferredsFirst;
                var deferredsFirst3: DeferredSprite = null;
                while (deferredsFirst2 != null) {
                    n2 = deferredsFirst2.groups & group;
                    if (n2 != 0) {
                        deferredsFirst3 = deferredsFirst2;
                        break;
                    }
                    deferredsFirst2 = deferredsFirst2.next;
                }
                deferredSprite = deferredsFirst3;
            }
            while (deferredSprite != null) {
                var s3: DeferredSprite = deferredSprite;
                var next: DeferredSprite = deferredSprite.next;
                if (next == null) {
                    deferredSprite = null;
                } else {
                    var next3: DeferredSprite = next;
                    var next4: DeferredSprite = null;
                    while (next3 != null) {
                        n2 = next3.groups & group;
                        if (n2 != 0) {
                            next4 = next3;
                            break;
                        }
                        next3 = next3.next;
                    }
                    deferredSprite = next4;
                }
                var tex: h3d.mat.Texture;
                tex =         if (this.rtFreeIdx > 0) {
                    this.rtFree[--this.rtFreeIdx];
                } else {
                    this.ctx.textures.allocTarget(null, width, height, false, null, null);
                };
                if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
                    if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                        this.depthBuffer.dispose();
                    }
                    this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
                }
                tex.depthBuffer=this.depthBuffer;
                var ctx17: h2d.RenderContext = this.ctx;
                var tmp1: h3d.mat.Texture = ctx17.textures.allocTarget(null, width >> 1, height >> 1, false, null, null);
                var ctx18: h2d.RenderContext = this.ctx;
                var tmp2: h3d.mat.Texture = ctx18.textures.allocTarget(null, width >> 1, height >> 1, false, null, null);
                tex.set_filter(lscatocc.set_filter(tmp1.set_filter(tmp2.set_filter(h3d.mat.Data.Filter.Linear)))); var s1:Scatterer=Std.downcast(s3,Scatterer);
                this.ctx.pushTarget(tex, xmin, ymin, width, height);
                var value:Float;
                owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
                var ctx19: h2d.RenderContext = this.ctx;
                var ctxEngine: h3d.Engine = ctx19.engine;
                ctxEngine.clear(s1.skyColor,null,null);
                var ctx20: h2d.RenderContext = this.ctx;
                s1.drawRec(ctx20);
                var ctx21: h2d.RenderContext = this.ctx;
                ctx21.hasRenderZone = false;
                var engine2: h3d.Engine = ctx21.engine;
                engine2.setRenderZone();
                this.ctx.popTarget(this.captureFrameRTs);h3d.pass.Copy.run(tex,tmp1,h2d.BlendMode.None,null); h3d.pass.Copy.run(lscatocc,tmp1,h2d.BlendMode.Multiply,null);
                this.commonBlurPass.apply(this.ctx, tmp1, null);
                if (this.captureFrameRTs) {
                    this.saveRenderTarget(tmp1, "scatter_source");
                }
                var scatterFx2: h3d.pass.ScreenFx<Scatter> = this.scatterFx;
                var shader_: Scatter = RecoveredField.read(scatterFx2.shader,(null:Scatter));
                shader_.texture = tmp1;
                var s1Exposure: Float = s1.exposure;
                shader_.exposure = s1Exposure;
                var s1Decay: Float = s1.decay;
                shader_.decay = s1Decay;
                var s1Weight: Float = s1.weight;
                shader_.weight = s1Weight;
                var s1Density: Float = s1.density;
                shader_.density = s1Density;
                var tmpPoint: h2d.col.Point = this.tmpPoint;
                tmpPoint.x=s1.absX+s1.offsetX;tmpPoint.y=s1.absY+s1.offsetY;this.calcFilterPos(this.tmpPoint);
                var shader_LightPos__: h3d.Vector = shader_.lightPos;
                shader_LightPos__.x=(this.tmpPoint.x-xmin)/width;shader_LightPos__.y=(this.tmpPoint.y-ymin)/height;
                shader_LightPos__.z = 0.0;
                shader_LightPos__.w = 1.0;
                var ctx23: h2d.RenderContext = this.ctx;
                ctx23.pushTarget(tmp2, xmin, ymin, width, height);
                owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
                var scatterFx3: h3d.pass.ScreenFx<Scatter> = this.scatterFx;
                scatterFx3.render();
                var ctx24: h2d.RenderContext = this.ctx;
                ctx24.hasRenderZone = false;
                var engine3: h3d.Engine = ctx24.engine;
                engine3.setRenderZone();
                this.ctx.popTarget(this.captureFrameRTs);
                if (this.captureFrameRTs) {
                    this.saveRenderTarget(tmp2, "scatter_processed");
                }
                var add: h2d.BlendMode = h2d.BlendMode.Add;
                h3d.pass.Copy.run(tmp2, output, add, null);
                this.releaseRenderTarget(tex);
                if (this.captureFrameRTs) {
                    this.saveRenderTarget(output, "scatter_combined");
                }
                nlscats++;
            }}
        this.releaseRenderTarget(lscatocc);
        displace.set_filter(h3d.mat.Data.Filter.Nearest);
        RecoveredField.read(this.displaceFx.shader,(null:Displacement)).normalMap = displace;
        var displacement__2: h3d.Vector = RecoveredField.read(this.displaceFx.shader,(null:Displacement)).displacement;
        displacement__2.x = 6.0 / width;
        displacement__2.y = 6.0 / height;
        displacement__2.z = 0.0;
        displacement__2.w = 1.0;
        var newOutput =     if (this.rtFreeIdx > 0) {
            this.rtFree[--this.rtFreeIdx];
        } else {
            this.ctx.textures.allocTarget(null, width, height, false, null, null);
        };
        if (this.depthBuffer == null || this.depthBuffer.width != width || this.depthBuffer.height != height || this.depthBuffer.isDisposed()) {
            if (this.depthBuffer != null && !this.depthBuffer.isDisposed()) {
                this.depthBuffer.dispose();
            }
            this.depthBuffer = new h3d.mat.DepthBuffer(width, height, null);
        }
        newOutput.depthBuffer = this.depthBuffer;
        output.set_filter(h3d.mat.Data.Filter.Nearest);
        RecoveredField.read(this.displaceFx.shader,(null:Displacement)).texture = output;
        this.ctx.pushTarget(newOutput, xmin, ymin, width, height);
        owner.ctx.setRenderZone(-1.0 * owner.matD, renderY * owner.matD, renderW * owner.matD, renderH * owner.matD);
        this.displaceFx.render();
        var ctx25: h2d.RenderContext = this.ctx;
        ctx25.hasRenderZone = false;
        ctx25.engine.setRenderZone();
        this.ctx.popTarget(true);
        this.releaseRenderTarget(output);
        output = newOutput;
        this.releaseRenderTarget(displace);
        var s2: PostProcessing = RecoveredField.read(this.postProcessing.shader,(null:PostProcessing));
        s2.enableChromaticAberration = this.chromaticAberration > 1e-05;
        s2.enableDesaturation = this.desatAmount > 1e-05;
        s2.enableGlitch = this.glitchAmount > 1e-05;
        {var enableVhs:Bool = this.level.game.cd.fastCheck.exists(247463936) || this.vhsHShift > 1e-05;
            s2.enableVhs = enableVhs;}
        s2.enableDecal = this.decalAlpha > 0.0;
        s2.enableCropping = this.croppingRatio > 0.0;
        s2.enableFlipX = this.flipX;
        s2.enableFlipY = this.flipY;
        s2.enableVignette = this.vignetteAmount > 0.0;
        if (s2.enableChromaticAberration || s2.enableDesaturation || s2.enableDecal || s2.enableGlitch || s2.enableVhs || s2.enableCropping || s2.enableFlipX || s2.enableFlipY || s2.enableVignette) {
            output.set_filter(h3d.mat.Data.Filter.Nearest);
            s2.time = this.level.game.ftime / hxd.Timer.wantedFPS;
            s2.maxUV.x = rWid / this.maxWid;
            s2.maxUV.y = rHei / this.maxHei;
            s2.texture = output;
            s2.caAmount = this.chromaticAberration / height;
            s2.desatAmount = this.desatAmount;
            var s2DesatKeepColor__: h3d.Vector = s2.desatKeepColor;
            var desatKeepColor: h3d.Vector = this.desatKeepColor;
            s2DesatKeepColor__.x = desatKeepColor.x;
            s2DesatKeepColor__.y = desatKeepColor.y;
            s2DesatKeepColor__.z = desatKeepColor.z;
            s2DesatKeepColor__.w = desatKeepColor.w;
            var s2InputScale__: h3d.Vector = s2.inputScale;
            s2InputScale__.x = 1.0 / width;
            s2InputScale__.y = 1.0 / height;
            s2InputScale__.z = 0.0;
            s2InputScale__.w = 1.0;
            s2.decalAlpha = this.decalAlpha;
            var s2DecalA__: h3d.Vector = s2.decalA;
            var decalA2: h3d.Vector = this.decalA;
            s2DecalA__.x = decalA2.x;
            s2DecalA__.y = decalA2.y;
            s2DecalA__.z = decalA2.z;
            s2DecalA__.w = decalA2.w;
            var s2DecalB__: h3d.Vector = s2.decalB;
            var decalB2: h3d.Vector = this.decalB;
            s2DecalB__.x = decalB2.x;
            s2DecalB__.y = decalB2.y;
            s2DecalB__.z = decalB2.z;
            s2DecalB__.w = decalB2.w;
            var s2DecalC__: h3d.Vector = s2.decalC;
            var decalC2: h3d.Vector = this.decalC;
            s2DecalC__.x = decalC2.x;
            s2DecalC__.y = decalC2.y;
            s2DecalC__.z = decalC2.z;
            s2DecalC__.w = decalC2.w;
            var s2DecalD__: h3d.Vector = s2.decalD;
            var decalD2: h3d.Vector = this.decalD;
            s2DecalD__.x = decalD2.x;
            s2DecalD__.y = decalD2.y;
            s2DecalD__.z = decalD2.z;
            s2DecalD__.w = decalD2.w;
            if (s2.enableGlitch) {
                if (this.glitchNoise == null) {
                    this.glitchNoise = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbNoise.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                    this.glitchNoise.set_wrap(h3d.mat.Data.Wrap.Repeat);
                    this.glitchNoise.set_filter(h3d.mat.Data.Filter.Nearest);
                }
                s2.glitchTexture = this.glitchNoise;
                s2.glitchAmount = this.glitchAmount;
                var s2GlitchScale__: h3d.Vector = s2.glitchScale;
                s2GlitchScale__.x = 1.0 / this.glitchNoise.width;
                s2GlitchScale__.y = 1.0 / this.glitchNoise.height;
                s2GlitchScale__.z = 0.0;
                s2GlitchScale__.w = 1.0;
            }
            if (s2.enableVhs) {
                s2.vShiftScale = (this.level.game.cd.fastCheck.exists(247463936) ? 5.0 : 0.0);
                s2.hShiftScale = (((this.level.game.cd.fastCheck.exists(247463936) ? 0.8 : this.vhsHShift)) : Float);
                if (this.noiseTex == null) {
                    this.noiseTex = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbNoise.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                    this.noiseTex.set_wrap(h3d.mat.Data.Wrap.Repeat);
                    this.noiseTex.set_filter(h3d.mat.Data.Filter.Nearest);
                }
                s2.noiseTexture = this.noiseTex;
            }
            if (s2.enableCropping) {
                s2.croppingStep = this.croppingStep;
                s2.croppingRatio = this.croppingRatio;
                s2.croppingWidthFactor = this.croppingWidthFactor;
                s2.croppingHeightFactor = this.croppingHeightFactor;
            }
            if (s2.enableVignette) {
                if (this.smokeMask == null) {
                    this.smokeMask = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("smokeMask.jpg", hxd.res.Image); }) : hxd.res.Image).toTexture();
                    this.smokeMask.set_wrap(h3d.mat.Data.Wrap.Repeat);
                    this.smokeMask.set_filter(h3d.mat.Data.Filter.Nearest);
                }
                s2.vignetteAmount = this.vignetteAmount;
                s2.vignetteDeadArea = 0.5;
                s2.vignetteMaxArea = cast 0;
                var invScale=0.00392156862745098;            s2.vignetteColor = new h3d.Vector(33.0 * invScale, 117.0 * invScale, 212.0 * invScale, 0.0 * invScale);
                s2.vignetteTexture = this.smokeMask;
                s2.vignetteIsAnimated = (this.vignetteIsAnimated ? 1.0 : 0.0);
            }
            var newOutput =         if (this.rtFreeIdx > 0) {
                this.rtFree[--this.rtFreeIdx];
            } else {
                this.ctx.textures.allocTarget(null, width, height, false, null, null);
            };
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
        output.set_filter(h3d.mat.Data.Filter.Nearest);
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

    public override function addChildAt(s: h2d.Object, pos: Int): Void {
        super.addChildAt(s, pos);
        s.setParentContainer(this);
        this.needRebuildDepthMap = true;
    }

    public override function contentChanged(s: h2d.Object): Void {
        super.contentChanged(s);
        this.needRebuildDepthMap = true;
    }

    public override function under(obj: h2d.Object): Void {
        super.under(obj);
        this.needRebuildDepthMap = true;
    }

    public override function over(obj: h2d.Object): Void {
        super.over(obj);
        this.needRebuildDepthMap = true;
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        this.ctx = ctx;
        this.defaultState.manager = ctx.manager;
        var value: Float = this.absX / this.matA + 1.0;
        var n: Int;
        if (value > 0.0) {
            var n2: Int = Std.int(value + 0.5);
            n = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value < 0.0) {
                var n3: Int;
                n3 = Std.int(value - 0.5);
                n = (n3 < value ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        var xmin: Int = -n;
        var value2: Float = this.absY / this.matD + 1.0;
        var n4: Int;
        if (value2 > 0.0) {
            var n5: Int = Std.int(value2 + 0.5);
            n4 = (n5 < value2 ? n5 + 1 : n5);
        } else {
            if (value2 < 0.0) {
                var n6: Int;
                n6 = Std.int(value2 - 0.5);
                n4 = (n6 < value2 ? n6 + 1 : n6);
            } else {
                n4 = 0;
            }
        }
        var ymin: Int = -n4;
        var value3: Float = ctx.curWidth / this.matA + 2.0;
        var width: Int;
        if (value3 > 0.0) {
            var n7: Int = Std.int(value3 + 0.5);
            width = (n7 < value3 ? n7 + 1 : n7);
        } else {
            if (value3 < 0.0) {
                var n8: Int;
                n8 = Std.int(value3 - 0.5);
                width = (n8 < value3 ? n8 + 1 : n8);
            } else {
                width = 0;
            }
        }
        var value4: Float = ctx.curHeight / this.matD + 2.0;
        var height: Int;
        if (value4 > 0.0) {
            var n9: Int = Std.int(value4 + 0.5);
            height = (n9 < value4 ? n9 + 1 : n9);
        } else {
            if (value4 < 0.0) {
                var n10: Int;
                n10 = Std.int(value4 - 0.5);
                height = (n10 < value4 ? n10 + 1 : n10);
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
        var oldF: h2d.Object = ctx.inFilter;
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
        var value5: Float = ctx.curWidth / Math.min(this.minScale, this.matA) + 2.0;
        var maxWidth: Int;
        if (value5 > 0.0) {
            var n11: Int = Std.int(value5 + 0.5);
            maxWidth = (n11 < value5 ? n11 + 1 : n11);
        } else {
            if (value5 < 0.0) {
                var n12: Int;
                n12 = Std.int(value5 - 0.5);
                maxWidth = (n12 < value5 ? n12 + 1 : n12);
            } else {
                maxWidth = 0;
            }
        }
        var value6: Float = ctx.curHeight / Math.min(this.minScale, this.matD) + 2.0;
        var maxHeight: Int;
        if (value6 > 0.0) {
            var n13: Int = Std.int(value6 + 0.5);
            maxHeight = (n13 < value6 ? n13 + 1 : n13);
        } else {
            if (value6 < 0.0) {
                var n14: Int;
                n14 = Std.int(value6 - 0.5);
                maxHeight = (n14 < value6 ? n14 + 1 : n14);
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
        var ctx: h2d.RenderContext = this.ctx;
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
        ctxBaseShader.isRelative = true;
        var ctxBaseShader2: h3d.shader.Base2d = this.ctx.baseShader;
        ctxBaseShader2.killAlpha = state.killAlpha;
        this.ctx.baseShaderList.next = null;
        this.ctx.initShaders(this.ctx.baseShaderList);
    }

    public function onBeginDraw(obj: h2d.Drawable): Bool {
        var res: Bool;
        switch (this.blendFilter) {
            case light.BlendFilter.OnlyOpaque:
                res = obj.blendMode == h2d.BlendMode.None && !this.drawingBackground;
            case light.BlendFilter.OnlyTransp:
                res = obj.blendMode != h2d.BlendMode.None;
            case light.BlendFilter.OnlyBg:
                res = obj.blendMode == h2d.BlendMode.None && this.drawingBackground;
            case light.BlendFilter.All:
                res = true;
        }
        if (!res) {
            return false;
        }
        var ctxBaseShader: h3d.shader.Base2d = this.ctx.baseShader;
        var baseShader: Base2d = Std.downcast(ctxBaseShader, Base2d);
        baseShader.displaceOcc = (obj.blendMode == h2d.BlendMode.Alpha ? 1.0 : 0.0);
        baseShader.depthValue = this.depthMap.getLayerDepth(obj);
        baseShader.zValue__ = this.depthMap.getObjectDepth(obj);
        return true;
    }

    public function renderDeferred(mask: Int): Void {
        var oldMask: Int = this.deferredMask;
        this.deferredMask = mask;
        var deferredsFirst: DeferredSprite = this.deferreds.first;
        var deferredSprite: DeferredSprite;
        if (deferredsFirst == null) {
            deferredSprite = null;
        } else {
            var deferredsFirst2: DeferredSprite = deferredsFirst;
            var deferredsFirst3: DeferredSprite = null;
            while (deferredsFirst2 != null) {
                var groups2: Int;
                groups2 = deferredsFirst2.groups;
                if (deferredsFirst2.groups & mask != 0) {
                    deferredsFirst3 = deferredsFirst2;
                    break;
                }
                deferredsFirst2 = deferredsFirst2.next;
            }
            deferredSprite = deferredsFirst3;
        }
        while (deferredSprite != null) {
            var s: DeferredSprite = deferredSprite;
            var sNext: DeferredSprite;
            sNext = s.next;
            if (sNext == null) {
                deferredSprite = null;
            } else {
                var sNext2: DeferredSprite = sNext;
                var sNext3: DeferredSprite = null;
                while (sNext2 != null) {
                    var groups3: Int;
                    groups3 = sNext2.groups;
                    if (sNext2.groups & mask != 0) {
                        sNext3 = sNext2;
                        break;
                    }
                    sNext2 = sNext2.next;
                }
                deferredSprite = sNext3;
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
        this.rtFree[this.rtFreeIdx++] = t;
    }

    public function saveRenderTarget(rt: h3d.mat.Texture, name: String): Void {
        var path: String = Sys.getCwd();
        if (!sys.FileSystem.exists(path + "capture")) {
            sys.FileSystem.createDirectory(path + "capture");
        }
        name = StringTools.lpad(Std.string(this.captureCount++), "0", 2) + "_" + name;
        var str: String = path + "capture/" + name;
        path = str + ".png";
        var pixels: hxd.Pixels = rt.capturePixels();
        if (pixels.bytesPerPixel == 4) {
            var pixelsHeight: Int = pixels.height;
            for (y in 0...pixelsHeight) {
                var pixelsWidth: Int;
                pixelsWidth = pixels.width;
                for (x in 0...pixelsWidth) {
                    var p: Int;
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
}

class DeferredSprite extends h2d.Object {
    public var next: DeferredSprite;
    public var lightedLayers: LightedLayers;
    public var groups: Int;
    public var culled: Bool;

    public function new(p: h2d.Object) {
        this.groups = -1;
        super(p);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        this.lightedLayers = null;
        var p: h2d.Object = this;
        while (true) {
            if (!p.visible) {
                return;
            }
            var lr: LightedLayers = Std.downcast(p, LightedLayers);
            if (lr != null) {
                this.lightedLayers = lr;
                break;
            }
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
    public var depthTest: h3d.mat.Data.Compare;
    public var killAlpha: Bool;

    public function new(outputs: Array<hxsl.Output>) {
        this.front2back = false;
        this.blendFilter = BlendFilter.All;
        this.depthWrite = false;
        this.depthTest = h3d.mat.Data.Compare.Always;
        this.killAlpha = false;
        if (outputs != null) {
            this.manager = new h3d.pass.ShaderManager(outputs);
        }
    }
}

class RenderContextExtender {
    public static function pushTargets(ctx: h2d.RenderContext, ts: Array<h3d.mat.Texture>, startX: Int = 0, startY: Int = 0, width: Int = -1, height: Int = -1): Void {
        ctx.engine.pushTargets(ts);
        ctx.initShaders(ctx.baseShaderList);
        var t: h3d.mat.Texture = ts[0];
        if (width < 0) {
            width = (t == null ? ctx.scene.width : t.width);
        }
        if (height < 0) {
            height = (t == null ? ctx.scene.height : t.height);
        }
        var v: h3d.Vector = ctx.baseShader.halfPixelInverse__;
        v.x = 0.5 / (t == null ? ctx.engine.width : t.width);
        v.y = 0.5 / (t == null ? ctx.engine.height : t.height);
        v.z = 0.0;
        v.w = 1.0;
        var vp: h3d.Vector = ctx.baseShader.viewport;
        vp.x = -width * 0.5 - startX;
        vp.y = -height * 0.5 - startY;
        vp.z = 2.0 / width;
        vp.w = -2.0 * ctx.targetFlipY / height;
        ctx.targetsStackIndex++;
        if (ctx.targetsStack.length < ctx.targetsStackIndex) {
            ctx.targetsStack.push({ t: t, x: startX, y: startY, w: width, h: height, hasRZ: ctx.hasRenderZone, rzX: ctx.renderX, rzY: ctx.renderY, rzW: ctx.renderW, rzH: ctx.renderH });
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
