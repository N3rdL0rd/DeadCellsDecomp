package h3d.pass;

private enum __ClosureCtx_16233 {
    Ctx(arg0: h3d.Camera, arg1: h3d.col.Bounds, arg2: h3d.Matrix);
}

class DirShadowMap extends h3d.pass.Shadows {
    public var customDepth: Bool;
    public var depth: h3d.mat.DepthBuffer;
    public var dshader: h3d.shader.DirShadow;
    public var border: h3d.pass.Border;
    public var mergePass: h3d.pass.ScreenFx;

    public function new(light_: h3d.scene.Light) {
        this.mergePass = new h3d.pass.ScreenFx(new h3d.shader.MinMaxShader(), null);
        super(light_);
        this.lightCamera = new h3d.Camera();
        this.lightCamera.orthoBounds = new h3d.col.Bounds();
        this.shader = this.dshader = new h3d.shader.DirShadow();
        this.border = new h3d.pass.Border(this.size, this.size);
        this.customDepth = h3d.Engine.CURRENT.driver.hasFeature(h3d.impl.Feature.AllocDepthBuffer);
        if (!this.customDepth) {
            this.depth = h3d.mat.DepthBuffer.getDefault();
        }
    }

    public function set_mode(m: h3d.pass.RenderMode): h3d.pass.RenderMode {
        var dshader2: h3d.shader.DirShadow = this.dshader;
        dshader2.constModified = true;
        dshader2.enable__ = m != h3d.pass.RenderMode.None;
        this.mode = m;
        return m;
    }

    public override function set_size(s: Int): Int {
        if (this.border != null && this.size != s) {
            this.border.dispose();
            this.border = new h3d.pass.Border(s, s);
        }
        return super.set_size(s);
    }

    public override function setGlobals(): Void {
        super.setGlobals();
        if (this.mode != h3d.pass.RenderMode.Mixed || this.ctx.computingStatic) {
            var lightCameraOrthoBounds: h3d.col.Bounds = this.lightCamera.orthoBounds;
            lightCameraOrthoBounds.xMin = 1e+20;
            lightCameraOrthoBounds.xMax = -1e+20;
            lightCameraOrthoBounds.yMin = 1e+20;
            lightCameraOrthoBounds.yMax = -1e+20;
            lightCameraOrthoBounds.zMin = 1e+20;
            lightCameraOrthoBounds.zMax = -1e+20;
            this.calcShadowBounds(this.lightCamera);
            this.lightCamera.update();
        }
        var shadowProj: h3d.Matrix = super.getShadowProj();
        this.manager.globals.map.set(this.cameraViewProj_id, shadowProj);
    }

    public function syncShader(texture: h3d.mat.Texture): Void {
        var var5: hxsl.Channel;
        var dshader2: h3d.shader.DirShadow = this.dshader;
        dshader2.constModified = true;
        dshader2.shadowMap__ = texture;
        var dshader3: h3d.shader.DirShadow = this.dshader;
        dshader3.constModified = true;
        if (this.format == h3d.mat.Texture.nativeFormat) {
            var5 = hxsl.Channel.PackedFloat;
        } else {
            var5 = hxsl.Channel.R;
        }
        dshader3.shadowMapChannel__ = var5;
        this.dshader.shadowBias__ = this.bias;
        this.dshader.shadowPower__ = this.power;
        this.dshader.shadowProj__ = super.getShadowProj();
    }

    public override function draw(passes: h3d.pass.Object): h3d.pass.Object {
        var texture: h3d.mat.Texture;
        var ct: h3d.Vector;
        var slight: h3d.scene.Light;
        var ldir: h3d.Vector;
        var var29: h3d.Vector;
        var var74: h3d.Vector;
        var var82: h3d.Vector;
        var var83: Float;
        var var31: Float;
        var var86: h3d.Vector;
        var var87: Float;
        var var88: Float;
        var var91: h3d.Vector;
        var var92: Float;
        var var93: Float;
        var var96: h3d.Vector;
        var merge: h3d.mat.Texture;
        var staticTexture2: h3d.mat.Texture;
        var var9: Bool;
        if (!this.ctx.computingStatic) {
            var var5: Int = Type.enumIndex(this.mode);
            switch (var5) {
                case 0:
                    return passes;
                case 1, 3:
                    if (this.staticTexture != null) {
                        staticTexture2 = this.staticTexture;
                        var9 = staticTexture2.t == null && staticTexture2.realloc == null;
                    } else {
                        var9 = true;
                    }
                    if (var9) {
                        this.staticTexture = h3d.mat.Texture.fromColor(16777215, null, null);
                    }
                    if (this.mode == h3d.pass.RenderMode.Static) {
                        this.syncShader(this.staticTexture);
                        return passes;
                    }
                    passes = super.filterPasses(passes);
                    texture = this.ctx.textures.allocTarget("shadowMap", this.size, this.size, false, this.format, null);
                    if (this.customDepth && (this.depth == null || this.depth.width != this.size || this.depth.height != this.size || this.depth.isDisposed())) {
                        if (this.depth != null) {
                            this.depth.dispose();
                        }
                        this.depth = new h3d.mat.DepthBuffer(this.size, this.size, null);
                    }
                    texture.depthBuffer = this.depth;
                    if (this.mode != h3d.pass.RenderMode.Mixed || this.ctx.computingStatic) {
                        ct = this.ctx.camera.target;
                        if (this.light == null) {
                            slight = this.ctx.lightSystem.shadowLight;
                        } else {
                            slight = this.light;
                        }
                        if (slight == null) {
                            ldir = null;
                        } else {
                            ldir = slight.getShadowDirection();
                        }
                        if (ldir == null) {
                            var29 = this.lightCamera.target;
                            var29.x = 0.0;
                            var29.y = 0.0;
                            var29.z = -1.0;
                            var29.w = 1.0;
                        } else {
                            var74 = this.lightCamera.target;
                            var74.x = ldir.x;
                            var74.y = ldir.y;
                            var74.z = ldir.z;
                            var74.w = 1.0;
                            this.lightCamera.target.normalize();
                        }
                        var82 = this.lightCamera.target;
                        var83 = var82.x;
                        var31 = ct.x;
                        var82.x = var83 + var31;
                        var86 = this.lightCamera.target;
                        var87 = var86.y;
                        var88 = ct.y;
                        var86.y = var87 + var88;
                        var91 = this.lightCamera.target;
                        var92 = var91.z;
                        var93 = ct.z;
                        var91.z = var92 + var93;
                        var96 = this.lightCamera.pos;
                        var96.x = ct.x;
                        var96.y = ct.y;
                        var96.z = ct.z;
                        var96.w = ct.w;
                        this.lightCamera.update();
                    }
                    this.ctx.engine.pushTarget(texture);
                    this.ctx.engine.clear(16777215, cast 1, null);
                    passes = super.draw(passes);
                    if (this.border != null) {
                        this.border.render();
                    }
                    this.ctx.engine.popTarget();
                    if (this.mode == h3d.pass.RenderMode.Mixed && !this.ctx.computingStatic) {
                        merge = this.ctx.textures.allocTarget("shadowMap", this.size, this.size, false, this.format, null);
                        (cast this.mergePass.shader : h3d.shader.MinMaxShader).texA__ = texture;
                        (cast this.mergePass.shader : h3d.shader.MinMaxShader).texB__ = this.staticTexture;
                        this.ctx.engine.pushTarget(merge);
                        this.mergePass.render();
                        this.ctx.engine.popTarget();
                        texture = merge;
                    }
                    if (this.blur.radius > 0.0 && (this.mode != h3d.pass.RenderMode.Mixed || !this.ctx.computingStatic)) {
                        this.blur.apply(this.ctx, texture, null);
                    }
                    this.syncShader(texture);
                    return passes;
                case 2:
                    passes = super.filterPasses(passes);
                    texture = this.ctx.textures.allocTarget("shadowMap", this.size, this.size, false, this.format, null);
                    if (this.customDepth && (this.depth == null || this.depth.width != this.size || this.depth.height != this.size || this.depth.isDisposed())) {
                        if (this.depth != null) {
                            this.depth.dispose();
                        }
                        this.depth = new h3d.mat.DepthBuffer(this.size, this.size, null);
                    }
                    texture.depthBuffer = this.depth;
                    if (this.mode != h3d.pass.RenderMode.Mixed || this.ctx.computingStatic) {
                        ct = this.ctx.camera.target;
                        if (this.light == null) {
                            slight = this.ctx.lightSystem.shadowLight;
                        } else {
                            slight = this.light;
                        }
                        if (slight == null) {
                            ldir = null;
                        } else {
                            ldir = slight.getShadowDirection();
                        }
                        if (ldir == null) {
                            var29 = this.lightCamera.target;
                            var29.x = 0.0;
                            var29.y = 0.0;
                            var29.z = -1.0;
                            var29.w = 1.0;
                        } else {
                            var74 = this.lightCamera.target;
                            var74.x = ldir.x;
                            var74.y = ldir.y;
                            var74.z = ldir.z;
                            var74.w = 1.0;
                            this.lightCamera.target.normalize();
                        }
                        var82 = this.lightCamera.target;
                        var83 = var82.x;
                        var31 = ct.x;
                        var82.x = var83 + var31;
                        var86 = this.lightCamera.target;
                        var87 = var86.y;
                        var88 = ct.y;
                        var86.y = var87 + var88;
                        var91 = this.lightCamera.target;
                        var92 = var91.z;
                        var93 = ct.z;
                        var91.z = var92 + var93;
                        var96 = this.lightCamera.pos;
                        var96.x = ct.x;
                        var96.y = ct.y;
                        var96.z = ct.z;
                        var96.w = ct.w;
                        this.lightCamera.update();
                    }
                    this.ctx.engine.pushTarget(texture);
                    this.ctx.engine.clear(16777215, cast 1, null);
                    passes = super.draw(passes);
                    if (this.border != null) {
                        this.border.render();
                    }
                    this.ctx.engine.popTarget();
                    if (this.mode == h3d.pass.RenderMode.Mixed && !this.ctx.computingStatic) {
                        merge = this.ctx.textures.allocTarget("shadowMap", this.size, this.size, false, this.format, null);
                        (cast this.mergePass.shader : h3d.shader.MinMaxShader).texA__ = texture;
                        (cast this.mergePass.shader : h3d.shader.MinMaxShader).texB__ = this.staticTexture;
                        this.ctx.engine.pushTarget(merge);
                        this.mergePass.render();
                        this.ctx.engine.popTarget();
                        texture = merge;
                    }
                    if (this.blur.radius > 0.0 && (this.mode != h3d.pass.RenderMode.Mixed || !this.ctx.computingStatic)) {
                        this.blur.apply(this.ctx, texture, null);
                    }
                    this.syncShader(texture);
                    return passes;
                default:
                    passes = super.filterPasses(passes);
                    texture = this.ctx.textures.allocTarget("shadowMap", this.size, this.size, false, this.format, null);
                    if (this.customDepth && (this.depth == null || this.depth.width != this.size || this.depth.height != this.size || this.depth.isDisposed())) {
                        if (this.depth != null) {
                            this.depth.dispose();
                        }
                        this.depth = new h3d.mat.DepthBuffer(this.size, this.size, null);
                    }
                    texture.depthBuffer = this.depth;
                    if (this.mode != h3d.pass.RenderMode.Mixed || this.ctx.computingStatic) {
                        ct = this.ctx.camera.target;
                        if (this.light == null) {
                            slight = this.ctx.lightSystem.shadowLight;
                        } else {
                            slight = this.light;
                        }
                        if (slight == null) {
                            ldir = null;
                        } else {
                            ldir = slight.getShadowDirection();
                        }
                        if (ldir == null) {
                            var29 = this.lightCamera.target;
                            var29.x = 0.0;
                            var29.y = 0.0;
                            var29.z = -1.0;
                            var29.w = 1.0;
                        } else {
                            var74 = this.lightCamera.target;
                            var74.x = ldir.x;
                            var74.y = ldir.y;
                            var74.z = ldir.z;
                            var74.w = 1.0;
                            this.lightCamera.target.normalize();
                        }
                        var82 = this.lightCamera.target;
                        var83 = var82.x;
                        var31 = ct.x;
                        var82.x = var83 + var31;
                        var86 = this.lightCamera.target;
                        var87 = var86.y;
                        var88 = ct.y;
                        var86.y = var87 + var88;
                        var91 = this.lightCamera.target;
                        var92 = var91.z;
                        var93 = ct.z;
                        var91.z = var92 + var93;
                        var96 = this.lightCamera.pos;
                        var96.x = ct.x;
                        var96.y = ct.y;
                        var96.z = ct.z;
                        var96.w = ct.w;
                        this.lightCamera.update();
                    }
                    this.ctx.engine.pushTarget(texture);
                    this.ctx.engine.clear(16777215, cast 1, null);
                    passes = super.draw(passes);
                    if (this.border != null) {
                        this.border.render();
                    }
                    this.ctx.engine.popTarget();
                    if (this.mode == h3d.pass.RenderMode.Mixed && !this.ctx.computingStatic) {
                        merge = this.ctx.textures.allocTarget("shadowMap", this.size, this.size, false, this.format, null);
                        (cast this.mergePass.shader : h3d.shader.MinMaxShader).texA__ = texture;
                        (cast this.mergePass.shader : h3d.shader.MinMaxShader).texB__ = this.staticTexture;
                        this.ctx.engine.pushTarget(merge);
                        this.mergePass.render();
                        this.ctx.engine.popTarget();
                        texture = merge;
                    }
                    if (this.blur.radius > 0.0 && (this.mode != h3d.pass.RenderMode.Mixed || !this.ctx.computingStatic)) {
                        this.blur.apply(this.ctx, texture, null);
                    }
                    this.syncShader(texture);
                    return passes;
            }
        }
        passes = super.filterPasses(passes);
        texture = this.ctx.textures.allocTarget("shadowMap", this.size, this.size, false, this.format, null);
        if (this.customDepth && (this.depth == null || this.depth.width != this.size || this.depth.height != this.size || this.depth.isDisposed())) {
            if (this.depth != null) {
                this.depth.dispose();
            }
            this.depth = new h3d.mat.DepthBuffer(this.size, this.size, null);
        }
        texture.depthBuffer = this.depth;
        if (this.mode != h3d.pass.RenderMode.Mixed || this.ctx.computingStatic) {
            ct = this.ctx.camera.target;
            if (this.light == null) {
                slight = this.ctx.lightSystem.shadowLight;
            } else {
                slight = this.light;
            }
            if (slight == null) {
                ldir = null;
            } else {
                ldir = slight.getShadowDirection();
            }
            if (ldir == null) {
                var29 = this.lightCamera.target;
                var29.x = 0.0;
                var29.y = 0.0;
                var29.z = -1.0;
                var29.w = 1.0;
            } else {
                var74 = this.lightCamera.target;
                var74.x = ldir.x;
                var74.y = ldir.y;
                var74.z = ldir.z;
                var74.w = 1.0;
                this.lightCamera.target.normalize();
            }
            var82 = this.lightCamera.target;
            var83 = var82.x;
            var31 = ct.x;
            var82.x = var83 + var31;
            var86 = this.lightCamera.target;
            var87 = var86.y;
            var88 = ct.y;
            var86.y = var87 + var88;
            var91 = this.lightCamera.target;
            var92 = var91.z;
            var93 = ct.z;
            var91.z = var92 + var93;
            var96 = this.lightCamera.pos;
            var96.x = ct.x;
            var96.y = ct.y;
            var96.z = ct.z;
            var96.w = ct.w;
            this.lightCamera.update();
        }
        this.ctx.engine.pushTarget(texture);
        this.ctx.engine.clear(16777215, cast 1, null);
        passes = super.draw(passes);
        if (this.border != null) {
            this.border.render();
        }
        this.ctx.engine.popTarget();
        if (this.mode == h3d.pass.RenderMode.Mixed && !this.ctx.computingStatic) {
            merge = this.ctx.textures.allocTarget("shadowMap", this.size, this.size, false, this.format, null);
            (cast this.mergePass.shader : h3d.shader.MinMaxShader).texA__ = texture;
            (cast this.mergePass.shader : h3d.shader.MinMaxShader).texB__ = this.staticTexture;
            this.ctx.engine.pushTarget(merge);
            this.mergePass.render();
            this.ctx.engine.popTarget();
            texture = merge;
        }
        if (this.blur.radius > 0.0 && (this.mode != h3d.pass.RenderMode.Mixed || !this.ctx.computingStatic)) {
            this.blur.apply(this.ctx, texture, null);
        }
        this.syncShader(texture);
        return passes;
    }

    public dynamic function calcShadowBounds(camera: h3d.Camera): Void {
        var cameraMcam: h3d.Matrix;
        var var21: Float;
        var var28: Float;
        var var22: Float;
        var var31: Float;
        var var33: Float;
        var var35: Float;
        var var37: Float;
        var var39: Float;
        var var41: Float;
        var var42: Float;
        var var23: Float;
        var var45: Float;
        var var47: Float;
        var var49: Float;
        var var51: Float;
        var var53: Float;
        var var55: Float;
        var var56: Float;
        var var24: Float;
        var var59: Float;
        var var61: Float;
        var var63: Float;
        var var65: Float;
        var var67: Float;
        var var69: Float;
        var var70: Float;
        var var25: Float;
        var var73: Float;
        var var75: Float;
        var var77: Float;
        var var79: Float;
        var var81: Float;
        var ptX: Float;
        var ptY: Float;
        var ptZ: Float;
        var bounds: h3d.col.Bounds = camera.orthoBounds;
        var mtmp: h3d.Matrix = new h3d.Matrix();
        this.ctx.scene.iterVisibleMeshes((__anon_30791).bind(__ClosureCtx_16233.Ctx(camera, bounds, mtmp), _));
        if (this.mode == h3d.pass.RenderMode.Dynamic) {
            var cameraBounds: h3d.col.Bounds = new h3d.col.Bounds();
            for (pt in this.ctx.camera.getFrustumCorners()) {
                cameraMcam = camera.mcam;
                var21 = cameraMcam._11;
                var28 = pt.x * cameraMcam._11;
                var22 = cameraMcam._21;
                var31 = var28 + pt.y * cameraMcam._21;
                var33 = cameraMcam._31;
                var35 = var31 + pt.z * cameraMcam._31;
                var37 = cameraMcam._41;
                var39 = var35 + pt.w * cameraMcam._41;
                var41 = cameraMcam._12;
                var42 = pt.x * cameraMcam._12;
                var23 = cameraMcam._22;
                var45 = var42 + pt.y * cameraMcam._22;
                var47 = cameraMcam._32;
                var49 = var45 + pt.z * cameraMcam._32;
                var51 = cameraMcam._42;
                var53 = var49 + pt.w * cameraMcam._42;
                var55 = cameraMcam._13;
                var56 = pt.x * cameraMcam._13;
                var24 = cameraMcam._23;
                var59 = var56 + pt.y * cameraMcam._23;
                var61 = cameraMcam._33;
                var63 = var59 + pt.z * cameraMcam._33;
                var65 = cameraMcam._43;
                var67 = var63 + pt.w * cameraMcam._43;
                var69 = cameraMcam._14;
                var70 = pt.x * cameraMcam._14;
                var25 = cameraMcam._24;
                var73 = var70 + pt.y * cameraMcam._24;
                var75 = cameraMcam._34;
                var77 = var73 + pt.z * cameraMcam._34;
                var79 = cameraMcam._44;
                var81 = var77 + pt.w * cameraMcam._44;
                pt.x = var39;
                pt.y = var53;
                pt.z = var67;
                pt.w = var81;
                ptX = pt.x;
                ptY = pt.y;
                ptZ = pt.z;
                if (ptX < cameraBounds.xMin) {
                    cameraBounds.xMin = ptX;
                }
                if (cameraBounds.xMax < ptX) {
                    cameraBounds.xMax = ptX;
                }
                if (ptY < cameraBounds.yMin) {
                    cameraBounds.yMin = ptY;
                }
                if (cameraBounds.yMax < ptY) {
                    cameraBounds.yMax = ptY;
                }
                if (ptZ < cameraBounds.zMin) {
                    cameraBounds.zMin = ptZ;
                }
                if (cameraBounds.zMax < ptZ) {
                    cameraBounds.zMax = ptZ;
                }
            }
            cameraBounds.zMin = bounds.zMin;
            bounds.intersection(bounds, cameraBounds);
        }
        bounds.scaleCenter(1.01);
    }

    public static function __anon_30791(camera: __ClosureCtx_16233, bounds: h3d.scene.Mesh): Void {
        if (bounds.primitive != null && bounds.material.castShadows) {
            var b: h3d.col.Bounds = bounds.primitive.getBounds();
            if (b.xMax < b.xMin) {
                return;
            }
            var absPos: h3d.Matrix = bounds.getAbsPos();
            (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; }).multiply3x4(absPos, (switch (camera) { case __ClosureCtx_16233.Ctx(__param, _, _): __param; }).mcam);
            var bXMin: Float = b.xMin;
            var bYMin: Float = b.yMin;
            var bZMin: Float = b.zMin;
            var var54: Float = bXMin * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._11 + bYMin * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._21 + bZMin * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._31 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._41;
            var var67: Float = bXMin * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._12 + bYMin * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._22 + bZMin * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._32 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._42;
            var var80: Float = bXMin * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._13 + bYMin * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._23 + bZMin * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._33 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._43;
            if (var54 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin = var54;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax < var54) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax = var54;
            }
            if (var67 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin = var67;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax < var67) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax = var67;
            }
            if (var80 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin = var80;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax < var80) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax = var80;
            }
            var bXMin2: Float = b.xMin;
            var bYMin2: Float = b.yMin;
            var bZMax: Float = b.zMax;
            var var114: Float = bXMin2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._11 + bYMin2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._21 + bZMax * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._31 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._41;
            var var127: Float = bXMin2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._12 + bYMin2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._22 + bZMax * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._32 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._42;
            var var140: Float = bXMin2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._13 + bYMin2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._23 + bZMax * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._33 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._43;
            if (var114 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin = var114;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax < var114) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax = var114;
            }
            if (var127 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin = var127;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax < var127) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax = var127;
            }
            if (var140 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin = var140;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax < var140) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax = var140;
            }
            var bXMin3: Float = b.xMin;
            var bYMax: Float = b.yMax;
            var bZMin2: Float = b.zMin;
            var var175: Float = bXMin3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._11 + bYMax * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._21 + bZMin2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._31 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._41;
            var var188: Float = bXMin3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._12 + bYMax * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._22 + bZMin2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._32 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._42;
            var var201: Float = bXMin3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._13 + bYMax * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._23 + bZMin2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._33 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._43;
            if (var175 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin = var175;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax < var175) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax = var175;
            }
            if (var188 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin = var188;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax < var188) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax = var188;
            }
            if (var201 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin = var201;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax < var201) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax = var201;
            }
            var bXMin4: Float = b.xMin;
            var bYMax2: Float = b.yMax;
            var bZMax2: Float = b.zMax;
            var var236: Float = bXMin4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._11 + bYMax2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._21 + bZMax2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._31 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._41;
            var var249: Float = bXMin4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._12 + bYMax2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._22 + bZMax2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._32 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._42;
            var var262: Float = bXMin4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._13 + bYMax2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._23 + bZMax2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._33 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._43;
            if (var236 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin = var236;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax < var236) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax = var236;
            }
            if (var249 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin = var249;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax < var249) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax = var249;
            }
            if (var262 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin = var262;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax < var262) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax = var262;
            }
            var bXMax: Float = b.xMax;
            var bYMin3: Float = b.yMin;
            var bZMin3: Float = b.zMin;
            var var297: Float = bXMax * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._11 + bYMin3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._21 + bZMin3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._31 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._41;
            var var310: Float = bXMax * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._12 + bYMin3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._22 + bZMin3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._32 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._42;
            var var323: Float = bXMax * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._13 + bYMin3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._23 + bZMin3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._33 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._43;
            if (var297 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin = var297;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax < var297) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax = var297;
            }
            if (var310 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin = var310;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax < var310) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax = var310;
            }
            if (var323 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin = var323;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax < var323) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax = var323;
            }
            var bXMax2: Float = b.xMax;
            var bYMin4: Float = b.yMin;
            var bZMax3: Float = b.zMax;
            var var358: Float = bXMax2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._11 + bYMin4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._21 + bZMax3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._31 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._41;
            var var371: Float = bXMax2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._12 + bYMin4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._22 + bZMax3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._32 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._42;
            var var384: Float = bXMax2 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._13 + bYMin4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._23 + bZMax3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._33 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._43;
            if (var358 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin = var358;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax < var358) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax = var358;
            }
            if (var371 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin = var371;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax < var371) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax = var371;
            }
            if (var384 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin = var384;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax < var384) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax = var384;
            }
            var bXMax3: Float = b.xMax;
            var bYMax3: Float = b.yMax;
            var bZMin4: Float = b.zMin;
            var var419: Float = bXMax3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._11 + bYMax3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._21 + bZMin4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._31 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._41;
            var var432: Float = bXMax3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._12 + bYMax3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._22 + bZMin4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._32 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._42;
            var var445: Float = bXMax3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._13 + bYMax3 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._23 + bZMin4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._33 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._43;
            if (var419 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin = var419;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax < var419) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax = var419;
            }
            if (var432 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin = var432;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax < var432) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax = var432;
            }
            if (var445 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin = var445;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax < var445) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax = var445;
            }
            var bXMax4: Float = b.xMax;
            var bYMax4: Float = b.yMax;
            var bZMax4: Float = b.zMax;
            var var480: Float = bXMax4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._11 + bYMax4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._21 + bZMax4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._31 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._41;
            var var493: Float = bXMax4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._12 + bYMax4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._22 + bZMax4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._32 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._42;
            var var506: Float = bXMax4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._13 + bYMax4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._23 + bZMax4 * (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._33 + (switch (camera) { case __ClosureCtx_16233.Ctx(_, _, __param): __param; })._43;
            if (var480 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMin = var480;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax < var480) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).xMax = var480;
            }
            if (var493 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMin = var493;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax < var493) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).yMax = var493;
            }
            if (var506 < (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMin = var506;
            }
            if ((switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax < var506) {
                (switch (camera) { case __ClosureCtx_16233.Ctx(_, __param, _): __param; }).zMax = var506;
            }
            return;
        }
    }
}
