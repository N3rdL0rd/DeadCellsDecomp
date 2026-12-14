package h3d.pass;

class Default extends h3d.pass.Base {
    public var manager: h3d.pass.ShaderManager;
    public var cachedBuffer: h3d.shader.Buffers;
    public var shaderCount: Int;
    public var textureCount: Int;
    public var shaderIdMap: Array<Int>;
    public var textureIdMap: Array<Int>;
    public var sortPasses: Bool;
    public var cameraView_id: Int;
    public var cameraNear_id: Int;
    public var cameraFar_id: Int;
    public var cameraProj_id: Int;
    public var cameraPos_id: Int;
    public var cameraProjDiag_id: Int;
    public var cameraProjFlip_id: Int;
    public var cameraViewProj_id: Int;
    public var cameraInverseViewProj_id: Int;
    public var globalTime_id: Int;
    public var pixelSize_id: Int;
    public var globalModelView_id: Int;
    public var globalModelViewInverse_id: Int;

    public function new(name: String) {
        this.sortPasses = true;
        this.textureCount = 1;
        this.shaderCount = 1;
        super(name);
        this.manager = new h3d.pass.ShaderManager(cast this.getOutputs());
        this.shaderIdMap = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.textureIdMap = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        this.initGlobals();
    }

    public function getOutputs(): Array<hxsl.Output> {
        return [hxsl.Output.Value("output.color", null)];
    }

    public function processShaders(p: h3d.pass.Object, shaders: hxsl.ShaderList): hxsl.ShaderList {
        var p1: hxsl.ShaderList = this.ctx.extraShaders;
        while (p1 != null) {
            var p1S: hxsl.Shader = p1.s;
            var allocShaderList2: hxsl.ShaderList = this.ctx.allocShaderList(p1.s, shaders);
            shaders = allocShaderList2;
            p1 = p1.next;
        }
        return shaders;
    }

    public function setupShaders(passes: h3d.pass.Object): Void {
        var t: hxsl.RuntimeShader.AllocParam;
        var get2: Dynamic;
        var tType: hxsl.Type;
        var var27: Bool;
        var var22: Dynamic;
        var t1: h3d.mat.Texture;
        var var53: Int;
        var paramValue: Dynamic;
        var var66: Int;
        var p: h3d.pass.Object = passes;
        var lightInit: Bool = false;
        while (p != null) {
            var pPass: hxd.impl.Serializable.Pass = p.pass;
            var shaders: hxsl.ShaderList = p.pass.getShadersRec();
            shaders = this.processShaders(p, shaders);
            if (p.pass.enableLights && this.ctx.lightSystem != null) {
                if (!lightInit) {
                    this.ctx.lightSystem.initGlobals(this.manager.globals);
                    lightInit = true;
                }
                shaders = this.ctx.lightSystem.computeLight(p.obj, shaders);
            }
            p.shader = this.manager.compileShaders(shaders);
            p.shaders = shaders;
            var pShader: hxsl.RuntimeShader = p.shader;
            t = p.shader.fragment.textures;
            if (t == null) {
                p.texture = 0;
            } else {
                var manager2: h3d.pass.ShaderManager = this.manager;
                if (t.perObjectGlobal != null) {
                    get2 = manager2.globals.map.get(t.perObjectGlobal.gid);
                    if (get2 == null) {
                        throw 'Missing global value ${t.perObjectGlobal.path} for shader ${manager2.shaderInfo(shaders, t.perObjectGlobal.path)}';
                    }
                    tType = t.type;
                    switch (tType) {
                        case TChannel(_):
                            var27 = true;
                        default:
                            var27 = false;
                    }
                    if (var27) {
                        var22 = (get2 : Dynamic).texture;
                    } else {
                        var22 = get2;
                    }
                    t1 = var22;
                } else {
                    var53 = t.instance;
                    while (true) {
                        var53--;
                        if (var53 <= 0) {
                            break;
                        }
                        shaders = shaders.next;
                    }
                    paramValue = shaders.s.getParamValue(t.index);
                    if (paramValue == null && false) {
                        throw 'Missing param value ${Std.string(shaders.s)}.${t.name}';
                    }
                    t1 = paramValue;
                }
                if (t1 == null) {
                    var66 = 0;
                } else {
                    var66 = t1.id;
                }
                p.texture = var66;
            }
            p = p.next;
        }
    }

    public function uploadParams(): Void {
        this.manager.fillParams(this.cachedBuffer, this.ctx.drawPass.shader, this.ctx.drawPass.shaders);
        this.ctx.engine.uploadShaderBuffers(this.cachedBuffer, 1);
        this.ctx.engine.uploadShaderBuffers(this.cachedBuffer, 2);
    }

    public function drawObject(p: h3d.pass.Object): Void {
        this.ctx.drawPass = p;
        this.ctx.engine.selectMaterial(p.pass);
        p.obj.draw(this.ctx);
    }

    public override function draw(passes: h3d.pass.Object): h3d.pass.Object {
        var var80: Int;
        var var84: h3d.pass.Object;
        var var85: h3d.pass.Object;
        var var26: Int;
        var var86: h3d.pass.Object;
        var var88: Int;
        var var89: Int;
        var next2: h3d.pass.Object;
        var var90: Int;
        var var94: h3d.pass.Object;
        var next3: h3d.pass.Object;
        var var111: Int;
        var var113: Int;
        var var33: Bool;
        var next4: h3d.pass.Object;
        var next5: h3d.pass.Object;
        var buffers: h3d.shader.Buffers;
        var pShader3: hxsl.RuntimeShader;
        for (g in this.ctx.sharedGlobals) {
            this.manager.globals.map.set(g.gid, g.value);
        }
        this.setGlobals();
        this.setupShaders(passes);
        var p: h3d.pass.Object = passes;
        var shaderStart: Int = this.shaderCount;
        var textureStart: Int = this.textureCount;
        while (p != null) {
            var pShader: hxsl.RuntimeShader = p.shader;
            if (this.shaderIdMap[p.shader.id] < shaderStart) {
                var shaderIdMap2: Array<Int> = this.shaderIdMap;
                var shaderId: Int = p.shader.id;
                var shaderCount2: Int = this.shaderCount;
                this.shaderCount = shaderCount2 + 1;
                shaderIdMap2[shaderId] = shaderCount2;
            }
            if (this.textureIdMap[p.texture] < textureStart) {
                var textureIdMap2: Array<Int> = this.textureIdMap;
                var pTexture: Int = p.texture;
                var textureCount2: Int = this.textureCount;
                this.textureCount = textureCount2 + 1;
                textureIdMap2[pTexture] = textureCount2;
            }
            p = p.next;
        }
        if (this.sortPasses) {
            var var79: h3d.pass.Object = passes;
            if (passes == null) {
                passes = null;
            } else {
                var80 = 1;
                while (true) {
                    var84 = var79;
                    var79 = null;
                    var85 = null;
                    var26 = 0;
                    while (var84 != null) {
                        var26++;
                        var86 = var84;
                        var88 = 0;
                        var89 = 0;
                        while (var89 < var80) {
                            var89++;
                            var88++;
                            next2 = var86.next;
                            var86 = next2;
                            if (next2 == null) {
                                break;
                            }
                        }
                        var90 = var80;
                        while (var88 > 0 || var90 > 0 && var86 != null) {
                            if (var88 == 0) {
                                var94 = var86;
                                next3 = var86.next;
                                var86 = var86.next;
                                var90--;
                            } else {
                                if (var90 != 0 && var86 != null) {
                                    var111 = this.shaderIdMap[var84.shader.id] - this.shaderIdMap[var86.shader.id];
                                    if (var111 != 0) {
                                        var113 = var111;
                                    } else {
                                        var113 = this.textureIdMap[var84.texture] - this.textureIdMap[var86.texture];
                                    }
                                    var33 = var113 <= 0;
                                } else {
                                    var33 = true;
                                }
                                if (var33) {
                                    var94 = var84;
                                    next4 = var84.next;
                                    var84 = var84.next;
                                    var88--;
                                } else {
                                    var94 = var86;
                                    next5 = var86.next;
                                    var86 = var86.next;
                                    var90--;
                                }
                            }
                            if (var85 != null) {
                                var85.next = var94;
                            } else {
                                var79 = var94;
                            }
                            var85 = var94;
                        }
                        var84 = var86;
                    }
                    var85.next = null;
                    if (var26 <= 1) {
                        break;
                    }
                    var80 *= 2;
                }
                passes = var79;
            }
        }
        this.ctx.uploadParams = this.uploadParams;
        p = passes;
        var buf: h3d.shader.Buffers = this.cachedBuffer;
        var prevShader: hxsl.RuntimeShader = null;
        var drawTri: Int = 0;
        var drawCalls: Int = 0;
        var shaderSwitches: Int = 0;
        if (this.ctx.engine.driver.logEnable) {
            drawTri = this.ctx.engine.drawTriangles;
            drawCalls = this.ctx.engine.drawCalls;
            shaderSwitches = this.ctx.engine.shaderSwitches;
        }
        while (p != null) {
            var pObj: hxd.impl.Serializable.Object = p.obj;
            this.manager.globals.map.set(this.globalModelView_id, p.obj.absPos);
            var pShader2: hxsl.RuntimeShader = p.shader;
            if (p.shader.globals.exists(this.globalModelViewInverse_id)) {
                var invPos: h3d.Matrix = p.obj.getInvPos();
                this.manager.globals.map.set(this.globalModelViewInverse_id, invPos);
            }
            if (prevShader != p.shader) {
                prevShader = p.shader;
                this.ctx.engine.selectShader(p.shader);
                if (buf == null) {
                    buffers = new h3d.shader.Buffers(p.shader);
                    this.cachedBuffer = buffers;
                    buf = buffers;
                } else {
                    pShader3 = p.shader;
                    buf.vertex.grow(pShader3.vertex);
                    buf.fragment.grow(pShader3.fragment);
                }
                this.manager.fillGlobals(buf, p.shader);
                this.ctx.engine.uploadShaderBuffers(buf, 0);
            }
            if (!p.pass.dynamicParameters) {
                this.manager.fillParams(buf, p.shader, p.shaders);
                this.ctx.engine.uploadShaderBuffers(buf, 1);
                this.ctx.engine.uploadShaderBuffers(buf, 2);
                this.ctx.engine.uploadShaderBuffers(buf, 3);
            }
            this.drawObject(p);
            p = p.next;
        }
        var ctx2: h3d.scene.RenderContext = this.ctx;
        ctx2.cachedPos = 0;
        ctx2.drawPass = null;
        return passes;
    }

    public function initGlobals(): Void {
        this.cameraView_id = cast(hxsl.Globals.allocID("camera.view"), Int);
        this.cameraNear_id = cast(hxsl.Globals.allocID("camera.zNear"), Int);
        this.cameraFar_id = cast(hxsl.Globals.allocID("camera.zFar"), Int);
        this.cameraProj_id = cast(hxsl.Globals.allocID("camera.proj"), Int);
        this.cameraPos_id = cast(hxsl.Globals.allocID("camera.position"), Int);
        this.cameraProjDiag_id = cast(hxsl.Globals.allocID("camera.projDiag"), Int);
        this.cameraProjFlip_id = cast(hxsl.Globals.allocID("camera.projFlip"), Int);
        this.cameraViewProj_id = cast(hxsl.Globals.allocID("camera.viewProj"), Int);
        this.cameraInverseViewProj_id = cast(hxsl.Globals.allocID("camera.inverseViewProj"), Int);
        this.globalTime_id = cast(hxsl.Globals.allocID("global.time"), Int);
        this.pixelSize_id = cast(hxsl.Globals.allocID("global.pixelSize"), Int);
        this.globalModelView_id = cast(hxsl.Globals.allocID("global.modelView"), Int);
        this.globalModelViewInverse_id = cast(hxsl.Globals.allocID("global.modelViewInverse"), Int);
    }

    public function setGlobals(): Void {
        this.manager.globals.map.set(this.cameraView_id, this.ctx.camera.mcam);
        this.manager.globals.map.set(this.cameraNear_id, this.ctx.camera.zNear);
        this.manager.globals.map.set(this.cameraFar_id, this.ctx.camera.zFar);
        this.manager.globals.map.set(this.cameraProj_id, this.ctx.camera.mproj);
        this.manager.globals.map.set(this.cameraPos_id, this.ctx.camera.pos);
        var vector: h3d.Vector = new h3d.Vector(this.ctx.camera.mproj._11, this.ctx.camera.mproj._22, this.ctx.camera.mproj._33, this.ctx.camera.mproj._44);
        this.manager.globals.map.set(this.cameraProjDiag_id, vector);
        var var19: Float = (this.ctx.engine.driver.hasFeature(h3d.impl.Feature.BottomLeftCoords) && this.ctx.engine.getCurrentTarget() != null ? -1.0 : 1.0);
        this.manager.globals.map.set(this.cameraProjFlip_id, var19);
        this.manager.globals.map.set(this.cameraViewProj_id, this.ctx.camera.m);
        var inverseViewProj: h3d.Matrix = this.ctx.camera.getInverseViewProj();
        this.manager.globals.map.set(this.cameraInverseViewProj_id, inverseViewProj);
        this.manager.globals.map.set(this.globalTime_id, this.ctx.time);
        var vector2: h3d.Vector = new h3d.Vector(2.0 / this.ctx.engine.width, 2.0 / this.ctx.engine.height);
        this.manager.globals.map.set(this.pixelSize_id, vector2);
    }
}
