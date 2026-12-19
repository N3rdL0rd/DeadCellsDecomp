package h3d.impl;

class GlDriver extends h3d.impl.Driver {
    public static var TFILTERS: Array<Array<Array<Int>>> = [[[9728, 9728], [9729, 9729]], [[9728, 9984], [9729, 9985]], [[9728, 9986], [9729, 9987]]];
    public static var TWRAP: Array<Int> = [33071, 10497];
    public static var FACES: Array<Int> = [0, 1028, 1029, 1032];
    public static var BLEND: Array<Int> = [1, 0, 770, 768, 772, 774, 771, 769, 773, 775, 32769, 32771, 32770, 32772, 776];
    public static var COMPARE: Array<Int> = [519, 512, 514, 517, 516, 518, 513, 515];
    public static var STENCIL_OP: Array<Int> = [7680, 0, 7681, 7682, 34055, 7683, 34056, 5386];
    public static var OP: Array<Int> = [32774, 32778, 32779, 32775, 32776];
    public static var CUBE_FACES: Array<Int> = [34069, 34070, 34071, 34072, 34073, 34074];
    public static var CBUFFERS: hl.Bytes = (__anon_37943)();

    public var commonVA: Null<Int>;
    public var commonFB: Null<Int>;
    public var curAttribs: Int;
    public var curShader: CompiledProgram;
    public var curBuffer: h3d.Buffer;
    public var curIndexBuffer: { @:optional var b: Null<Int>; var is32: Bool; };
    public var curMatBits: Int;
    public var curStOpBits: Int;
    public var curStMaskBits: Int;
    public var curStEnabled: Bool;
    public var defStencil: hxd.impl.Serializable.Stencil;
    public var programs: haxe.ds.IntMap<CompiledProgram>;
    public var frame: Int;
    public var lastActiveIndex: Int;
    public var curColorMask: Int;
    public var currentDivisor: Array<Int>;
    public var bufferWidth: Int;
    public var bufferHeight: Int;
    public var curTarget: h3d.mat.Texture;
    public var curTargets: Array<h3d.mat.Texture>;
    public var numTargets: Int;
    public var curTargetLayer: Int;
    public var curTargetMip: Int;
    public var debug: Bool;
    public var boundTextures: Array<{ var bind: Int; var bits: Int; var height: Int; var internalFmt: Int; var pixelFmt: Int; @:optional var t: Null<Int>; var width: Int; }>;
    public var glES: Float;
    public var shaderVersion: Null<Int>;
    public var firstShader: Bool;
    public var rightHanded: Bool;
    public var hasMultiIndirect: Bool;
    public var drawMode: Int;
    public var defaultDepth: h3d.mat.DepthBuffer;
    public var streamKeep: Array<{ var b: hl.Bytes; var f: Int; }>;
    public var streamBytes: hl.Bytes;
    public var streamLen: Int;
    public var streamPos: Int;

    public function new(antiAlias: Int = 0) {
        var v: String;
        this.streamKeep = ([] : Array<{ var b: hl.Bytes; var f: Int; }>);
        this.hasMultiIndirect = false;
        this.rightHanded = false;
        this.firstShader = true;
        this.glES = -1.0;
        this.boundTextures = ([] : Array<{ var bind: Int; var bits: Int; var height: Int; var internalFmt: Int; var pixelFmt: Int; @:optional var t: Null<Int>; var width: Int; }>);
        this.curTargets = ([] : Array<h3d.mat.Texture>);
        var var9: Array<Int> = ([] : Array<Int>);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        var9.push(0);
        this.currentDivisor = var9;
        this.curColorMask = -1;
        this.lastActiveIndex = 0;
        this.curStEnabled = false;
        this.curStMaskBits = -1;
        this.curStOpBits = -1;
        this.curMatBits = -1;
        this.curAttribs = 0;
        this.commonFB = Native.n30603_gl_create_framebuffer();
        this.programs = new haxe.ds.IntMap<CompiledProgram>();
        this.defStencil = new hxd.impl.Serializable.Stencil();
        this.hasMultiIndirect = Native.n30604_gl_get_config_parameter(0) > 0;
        var parameter: Dynamic = sdl.GL.getParameter(7938);
        if (parameter == null) {
            v = null;
        } else {
            v = Std.string(parameter);
        }
        var reg: EReg = new EReg("ES ([0-9]+\\.[0-9]+)", "");
        if (reg.match(v)) {
            this.glES = Std.parseFloat(reg.matched(1));
        }
        if (this.glES < 0.0) {
            this.commonVA = Native.n30605_gl_create_vertex_array();
            Native.n30606_gl_bind_vertex_array(this.commonVA);
        }
        reg = new EReg("[0-9]+\\.[0-9]+", "");
        var parameter2: Dynamic = sdl.GL.getParameter(35724);
        if (parameter2 == null) {
            v = null;
        } else {
            v = Std.string(parameter2);
        }
        if (reg.match(v)) {
            this.shaderVersion = Math.round(Std.parseFloat(reg.matched(0)) * 100.0);
        }
        this.drawMode = 4;
        Native.n30607_gl_enable(34895);
        Native.n30608_gl_pixel_storei(3333, 1);
        Native.n30608_gl_pixel_storei(3317, 1);
        Native.n30609_gl_finish();
    }

    public override function setRenderFlag(r: h3d.impl.RenderFlag, value: Int): Void {
        this.rightHanded = value > 0;
    }

    public override function setDebug(d: Bool): Void {
        this.debug = d;
    }

    public override function begin(frame: Int): Void {
        this.frame = frame;
        this.resetStream();
        Native.n30610_gl_use_program(null);
        this.curShader = null;
        this.curBuffer = null;
    }

    public function getDriverName(details: Bool): String {
        var render: String;
        var parameter: Dynamic = sdl.GL.getParameter(7937);
        if (parameter == null) {
            render = null;
        } else {
            render = Std.string(parameter);
        }
        if (details) {
            render = render + " GLv" + Std.string(sdl.GL.getParameter(7938));
        } else {
            var shift2: Dynamic = render.split("/").shift();
            render = shift2;
        }
        return "OpenGL " + render;
    }

    public function compileShader(glout: hxsl.GlslOut, shader_: hxsl.RuntimeShader.RuntimeShaderData): CompiledShader {
        var line: String;
        var var39: String;
        var var53: String;
        var type: Int = (shader_.vertex ? 35633 : 35632);
        var s: Null<Int> = Native.n30625_gl_create_shader(type);
        if (shader_.code == null) {
            shader_.code = glout.run(shader_.data);
            shader_.data.funs = null;
        }
        Native.n30626_gl_shader_source(s, shader_.code);
        Native.n30627_gl_compile_shader(s);
        var log: String = sdl.GL.getShaderInfoLog(s);
        if (Native.n30629_gl_get_shader_parameter(s, 35713) != 1) {
            log = sdl.GL.getShaderInfoLog(s);
            var lid: Null<Int> = Std.parseInt(log.substr(9, null));
            if (lid == null) {
                line = null;
            } else {
                line = shader_.code.split("\n")[cast(lid, Int) - 1];
            }
            if (line == null) {
                line = "";
            } else {
                var39 = "(" + StringTools.trim(line);
                line = var39 + ")";
            }
            var codeLines: Array<String> = shader_.code.split("\n");
            var codeLinesLength: Int = codeLines.length;
            for (i in 0...codeLinesLength) {
                var53 = (i + 1) + "\t" + codeLines[i];
                codeLines[i] = var53;
            }
            throw "An error occurred compiling the shaders: " + log + line + "\n\n" + codeLines.join("\n");
        }
        return new CompiledShader(s, shader_.vertex, shader_);
    }

    public function initShader(p: CompiledProgram, s: CompiledShader, shader_: hxsl.RuntimeShader.RuntimeShaderData): Void {
        var var22: Bool;
        var prefix: String = (s.vertex ? "vertex" : "fragment");
        s.globals = Native.n30630_gl_get_uniform_location(p.p, prefix + "Globals");
        s.params = Native.n30630_gl_get_uniform_location(p.p, prefix + "Params");
        s.textures = ([] : Array<{ var mode: Int; @:optional var t: hxsl.Type; @:optional var u: Null<Int>; }>);
        var index: Int = 0;
        var curT: hxsl.Type = null;
        var mode: Int = 0;
        var name: String = "";
        var t: hxsl.RuntimeShader.AllocParam = shader_.textures;
        while (t != null) {
            var tt: hxsl.Type = t.type;
            switch (tt) {
                case TChannel(_):
                    var22 = true;
                default:
                    var22 = false;
            }
            if (var22) {
                tt = hxsl.Type.TSampler2D;
            }
            if (tt != curT) {
                curT = tt;
                switch (tt) {
                    case TSampler2D:
                        mode = 3553;
                        name = "Textures";
                    case TSampler2DArray:
                        mode = 35866;
                        name = "TexturesArray";
                    case TSamplerCube:
                        mode = 34067;
                        name = "TexturesCube";
                    default:
                        throw "Unsupported texture type " + Std.string(tt);
                }
                index = 0;
            }
            var sTextures: Array<{ var mode: Int; @:optional var t: hxsl.Type; @:optional var u: Null<Int>; }> = cast s.textures;
            var pP: Null<Int> = p.p;
            var var52: String = prefix + name + "[";
            var var54: String = Std.string(index);
            var var55: String = var52 + var54;
            var var57: String = var55 + "]";
            var var58: Null<Int> = Native.n30630_gl_get_uniform_location(pP, var57);
            sTextures.push({ u: var58, t: curT, mode: mode });
            index++;
            t = t.next;
        }
        if (shader_.bufferCount > 0) {
            var var27: Array<Int> = ([] : Array<Int>);
            var shader_BufferCount: Int = shader_.bufferCount;
            for (i in 0...shader_BufferCount) {
                var27.push(Native.n30631_gl_get_uniform_block_index(p.p, "uniform_buffer" + i));
            }
            s.buffers = var27;
            var shader_BufferCount2: Int = shader_.bufferCount;
            for (i in 0...shader_BufferCount2) {
                Native.n30632_gl_uniform_block_binding(p.p, s.buffers[i], i);
            }
        }
    }

    public override function selectShader(shader_: hxsl.RuntimeShader): Bool {
        var outCount: Int;
        var pP: Null<Int>;
        var var49: Int;
        var var24: String;
        var var85: Int;
        var t: Int;
        var vType: hxsl.Type;
        var size: Int;
        var n: Int;
        var pP2: Null<Int>;
        var var138: String;
        var index: Int;
        var a: CompiledAttribute;
        var var2: Dynamic = this.programs.get(shader_.id);
        var p: CompiledProgram = var2;
        if (p == null) {
            p = new CompiledProgram();
            var glout: hxsl.GlslOut = new hxsl.GlslOut();
            glout.glES = this.glES;
            glout.version = this.shaderVersion;
            p.vertex = this.compileShader(glout, shader_.vertex);
            p.fragment = this.compileShader(glout, shader_.fragment);
            p.p = Native.n30633_gl_create_program();
            if (this.glES < 0.0) {
                outCount = 0;
                for (v in shader_.fragment.data.vars) {
                    if (Type.enumIndex(v.kind) == 5) {
                        pP = p.p;
                        var49 = outCount;
                        outCount++;
                        if (glout.varNames.exists(v.id)) {
                            var2 = glout.varNames.get(v.id);
                            var24 = var2;
                        } else {
                            var24 = v.name;
                        }
                        Native.n30634_gl_bind_frag_data_location(pP, var49, var24);
                    }
                }
            }
            Native.n30635_gl_attach_shader(p.p, p.vertex.s);
            Native.n30635_gl_attach_shader(p.p, p.fragment.s);
            var log: String = null;
            try {
                Native.n30636_gl_link_program(p.p);
                var2 = Native.n30637_gl_get_program_parameter(p.p, 35714);
                if (var2 != 1) {
                    log = sdl.GL.getProgramInfoLog(p.p);
                }
            } catch (var2:Dynamic) {
                throw 'Shader linkage error: ${Std.string(var2)} (${this.getDriverName(false)})';
            }
            Native.n30639_gl_delete_shader(p.vertex.s);
            Native.n30639_gl_delete_shader(p.fragment.s);
            if (log != null) {
                if (log == "" && cast(this.shaderVersion, Int) > 130 && this.firstShader) {
                    var85 = (cast(this.shaderVersion, Int) : Int) - 10;
                    this.shaderVersion = var85;
                    return this.selectShader(shader_);
                }
                throw 'Program linkage failure: $log\nVertex=\n${glout.run(shader_.vertex.data)}\n\nFragment=\n${glout.run(shader_.fragment.data)}';
            }
            this.firstShader = false;
            this.initShader(p, p.vertex, shader_.vertex);
            this.initShader(p, p.fragment, shader_.fragment);
            p.attribNames = ([] : Array<String>);
            p.attribs = ([] : Array<CompiledAttribute>);
            p.stride = 0;
            for (v in shader_.vertex.data.vars) {
                if (Type.enumIndex(v.kind) == 1) {
                    t = 5126;
                    vType = v.type;
                    switch (vType) {
                        case TFloat:
                            size = 1;
                        case TVec(enumParam187, _):
                            n = enumParam187;
                            size = enumParam187;
                        case TBytes(enumParam188):
                            n = enumParam188;
                            t = 5120;
                            size = enumParam188;
                        default:
                            throw "assert " + Std.string(v.type);
                    }
                    pP2 = p.p;
                    if (glout.varNames.exists(v.id)) {
                        var138 = glout.varNames.get(v.id);
                    } else {
                        var138 = v.name;
                    }
                    index = Native.n30640_gl_get_attrib_location(pP2, var138);
                    if (index < 0) {
                        p.stride += size;
                    } else {
                        a = new CompiledAttribute();
                        a.type = t;
                        a.size = size;
                        a.index = index;
                        a.offset = p.stride;
                        a.divisor = 0;
                        if (v.qualifiers != null) {
                            for (q in (cast v.qualifiers : Array<hxsl.VarQualifier>)) {
                                switch ((q : hxsl.VarQualifier)) {
                                    case PerInstance(enumParam189):
                                        n = enumParam189;
                                        a.divisor = enumParam189;
                                    default:
                                }
                            }
                        }
                        p.attribs.push(a);
                        p.attribNames.push(v.name);
                        p.stride += size;
                    }
                }
            }
            this.programs.set(shader_.id, p);
        }
        if (this.curShader == p) {
            return false;
        }
        Native.n30610_gl_use_program(p.p);
        var attribsLength: Int = p.attribs.length;
        for (i in this.curAttribs...attribsLength) {
            Native.n30641_gl_enable_vertex_attrib_array(i);
            this.curAttribs++;
        }
        while (true) {
            if (p.attribs.length >= this.curAttribs) {
                break;
            }
            Native.n30642_gl_disable_vertex_attrib_array((this.curAttribs = this.curAttribs - 1));
        }
        this.curShader = p;
        this.curBuffer = null;
        var boundTexturesLength: Int = this.boundTextures.length;
        for (i in 0...boundTexturesLength) {
            this.boundTextures[i] = null;
        }
        return true;
    }

    public override function uploadShaderBuffers(buf: h3d.shader.Buffers, which: Int): Void {
        this.uploadBuffer(this.curShader.vertex, buf.vertex, which);
        this.uploadBuffer(this.curShader.fragment, buf.fragment, which);
    }

    public function uploadBuffer(s: CompiledShader, buf: h3d.shader.Buffers.ShaderBuffers, which: Int): Void {
        var sGlobals: Null<Int>;
        var globalsBytes: hl.Bytes;
        var var54: Int;
        var var58: Int;
        var var63: hl.Bytes;
        var sParams: Null<Int>;
        var paramsBytes: hl.Bytes;
        var var75: Int;
        var var81: Int;
        var var88: hl.Bytes;
        var t: h3d.mat.Texture;
        var pt: { var mode: Int; @:optional var t: hxsl.Type; @:optional var u: Null<Int>; };
        var var103: Int;
        var color: Int;
        var idx: Int;
        var mode: Int;
        var mip: Int;
        var filter: Int;
        var wrap: Int;
        var bits: Int;
        var flags: Array<Int>;
        var w: Int;
        var buffersLength: Int;
        switch (which) {
            case 0:
                if (s.globals != null) {
                    sGlobals = s.globals;
                    globalsBytes = (@:privateAccess (cast buf.globals : hl.types.ArrayBytes<Single>).bytes);
                    var54 = s.shader.globalsSize * 16;
                    var58 = this.streamPos + var54 + 7 & -8;
                    if (this.streamLen < var58) {
                        this.expandStream(var58);
                    }
                    this.streamBytes.blit(this.streamPos, globalsBytes, 0, var54);
                    var63 = this.streamBytes.offset(this.streamPos);
                    this.streamPos = var58;
                    Native.n30643_gl_uniform4fv(sGlobals, var63, 0, s.shader.globalsSize * 4);
                }
            case 1:
                if (s.params != null) {
                    sParams = s.params;
                    paramsBytes = (@:privateAccess (cast buf.params : hl.types.ArrayBytes<Single>).bytes);
                    var75 = s.shader.paramsSize * 16;
                    var81 = this.streamPos + var75 + 7 & -8;
                    if (this.streamLen < var81) {
                        this.expandStream(var81);
                    }
                    this.streamBytes.blit(this.streamPos, paramsBytes, 0, var75);
                    var88 = this.streamBytes.offset(this.streamPos);
                    this.streamPos = var81;
                    Native.n30643_gl_uniform4fv(sParams, var88, 0, s.shader.paramsSize * 4);
                }
            case 2:
                var tcount: Int = s.textures.length;
                var texturesLength: Int = s.textures.length;
                for (i in 0...texturesLength) {
                    t = buf.tex[i];
                    pt = s.textures[i];
                    if (t == null || t.t == null && t.realloc == null) {
                        var103 = Type.enumIndex(pt.t);
                        switch (var103) {
                            case 10:
                                color = h3d.mat.Defaults.loadingTextureColor;
                                t = h3d.mat.Texture.fromColor(color, (color >>> 24) / 255.0, null);
                            case 12:
                                t = h3d.mat.Texture.defaultCubeTexture();
                            default:
                                throw "Missing texture";
                        }
                    }
                    if (t != null && t.t == null && t.realloc != null) {
                        t.alloc();
                        t.realloc();
                    }
                    t.lastFrame = this.frame;
                    if (pt.u == null) {
                        continue;
                    }
                    if (s.vertex) {
                        idx = i;
                    } else {
                        idx = this.curShader.vertex.textures.length + i;
                    }
                    mode = this.getBindType(t);
                    if (this.boundTextures[idx] != t.t) {
                        this.boundTextures[idx] = t.t;
                        if (mode != pt.mode) {
                            throw 'Texture format mismatch: ${Std.string(t)} should be ${Std.string(pt.t)}';
                        }
                        Native.n30646_gl_active_texture(33984 + idx);
                        Native.n30647_gl_uniform1i(pt.u, idx);
                        Native.n30648_gl_bind_texture(mode, t.t.t);
                        this.lastActiveIndex = idx;
                    }
                    mip = Type.enumIndex(t.mipMap);
                    filter = Type.enumIndex(t.filter);
                    wrap = Type.enumIndex(t.wrap);
                    bits = mip | filter << 3 | wrap << 6;
                    if (bits != t.t.bits) {
                        t.t.bits = bits;
                        flags = h3d.impl.GlDriver.TFILTERS[mip][filter];
                        Native.n30649_gl_tex_parameteri(mode, 10240, flags[0]);
                        Native.n30649_gl_tex_parameteri(mode, 10241, flags[1]);
                        w = h3d.impl.GlDriver.TWRAP[wrap];
                        Native.n30649_gl_tex_parameteri(mode, 10242, w);
                        Native.n30649_gl_tex_parameteri(mode, 10243, w);
                    }
                }
            case 3:
                if (s.buffers != null) {
                    buffersLength = s.buffers.length;
                    for (i in 0...buffersLength) {
                        Native.n30650_gl_bind_buffer_base(35345, i, buf.buffers[i].buffer.vbuf.b);
                    }
                }
        }
    }

    public override function selectMaterial(pass: hxd.impl.Serializable.Pass): Void {
        var bits: Int = pass.bits;
        if ((this.curTarget == null) == this.rightHanded) {
            var var8: Int = Type.enumIndex(pass.culling);
            switch (var8) {
                case 1:
                    bits = bits & -4 | 2;
                case 2:
                    bits = bits & -4 | 1;
            }
        }
        this.selectMaterialBits(bits);
        if (this.curColorMask != pass.colorMask) {
            var m: Int = pass.colorMask;
            Native.n30651_gl_color_mask(m & 1 != 0, m & 2 != 0, m & 4 != 0, m & 8 != 0);
            this.curColorMask = m;
        }
        var s: hxd.impl.Serializable.Stencil = this.defStencil;
        if (pass.stencil == null) {
            if (this.curStEnabled) {
                Native.n30652_gl_disable(2960);
                this.curStEnabled = false;
            }
        } else {
            s = pass.stencil;
            if (!this.curStEnabled) {
                Native.n30607_gl_enable(2960);
                this.curStEnabled = true;
            }
        }
        this.selectStencilBits(s.opBits, s.maskBits);
    }

    public function selectMaterialBits(bits: Int): Void {
        var diff: Int = bits ^ this.curMatBits;
        if (this.curMatBits < 0) {
            diff = -1;
        }
        if (diff == 0) {
            return;
        }
        var wireframe: Bool = bits & 268435456 != 0;
        if (wireframe) {
            Native.n30653_gl_polygon_mode(1032, 6913);
            bits = bits & -4;
            diff = diff | 3;
        } else {
            Native.n30653_gl_polygon_mode(1032, 6914);
        }
        if (diff & 3 != 0) {
            var cull: Int = bits & 3;
            if (cull == 0) {
                Native.n30652_gl_disable(2884);
            } else {
                if (this.curMatBits < 0 || this.curMatBits & 3 == 0) {
                    Native.n30607_gl_enable(2884);
                }
                Native.n30654_gl_cull_face(h3d.impl.GlDriver.FACES[cull]);
            }
        }
        if (diff & 4194240 != 0) {
            var var54: Int = bits >> 6 & 15;
            var cdst: Int = bits >> 10 & 15;
            var asrc: Int = bits >> 14 & 15;
            var adst: Int = bits >> 18 & 15;
            if (var54 == asrc && cdst == adst) {
                if (var54 == 0 && cdst == 1) {
                    Native.n30652_gl_disable(3042);
                } else {
                    if (this.curMatBits < 0 || this.curMatBits >> 6 & 15 == 0 && this.curMatBits >> 10 & 15 == 1) {
                        Native.n30607_gl_enable(3042);
                    }
                    Native.n30655_gl_blend_func(h3d.impl.GlDriver.BLEND[var54], h3d.impl.GlDriver.BLEND[cdst]);
                }
            } else {
                if (this.curMatBits < 0 || this.curMatBits >> 6 & 15 == 0 && this.curMatBits >> 10 & 15 == 1) {
                    Native.n30607_gl_enable(3042);
                }
                Native.n30656_gl_blend_func_separate(h3d.impl.GlDriver.BLEND[var54], h3d.impl.GlDriver.BLEND[cdst], h3d.impl.GlDriver.BLEND[asrc], h3d.impl.GlDriver.BLEND[adst]);
            }
        }
        if (diff & 264241152 != 0) {
            var var139: Int = bits >> 22 & 7;
            var var143: Int = bits >> 25 & 7;
            if (var139 == bits >> 25 & 7) {
                Native.n30657_gl_blend_equation(h3d.impl.GlDriver.OP[var139]);
            } else {
                Native.n30658_gl_blend_equation_separate(h3d.impl.GlDriver.OP[var139], h3d.impl.GlDriver.OP[var143]);
            }
        }
        if (diff & 4 != 0) {
            Native.n30659_gl_depth_mask(bits >> 2 & 1 != 0);
        }
        if (diff & 56 != 0) {
            var var179: Int = bits >> 3 & 7;
            if (bits >> 3 & 7 == 0) {
                Native.n30652_gl_disable(2929);
            } else {
                if (this.curMatBits < 0 || this.curMatBits >> 3 & 7 == 0) {
                    Native.n30607_gl_enable(2929);
                }
                Native.n30660_gl_depth_func(h3d.impl.GlDriver.COMPARE[var179]);
            }
        }
        this.curMatBits = bits;
    }

    public function selectStencilBits(opBits: Int, maskBits: Int): Void {
        var diffOp: Int = opBits ^ this.curStOpBits;
        var diffMask: Int = maskBits ^ this.curStMaskBits;
        if (diffOp | diffMask == 0) {
            return;
        }
        if (diffOp & 4088 != 0) {
            Native.n30661_gl_stencil_op_separate(h3d.impl.GlDriver.FACES[2], h3d.impl.GlDriver.STENCIL_OP[opBits >> 6 & 7], h3d.impl.GlDriver.STENCIL_OP[opBits >> 9 & 7], h3d.impl.GlDriver.STENCIL_OP[opBits >> 3 & 7]);
        }
        if (diffOp & 16744448 != 0) {
            Native.n30661_gl_stencil_op_separate(h3d.impl.GlDriver.FACES[1], h3d.impl.GlDriver.STENCIL_OP[opBits >> 18 & 7], h3d.impl.GlDriver.STENCIL_OP[opBits >> 21 & 7], h3d.impl.GlDriver.STENCIL_OP[opBits >> 15 & 7]);
        }
        if (diffOp & 7 | (diffMask & 16711935) != 0) {
            Native.n30662_gl_stencil_func_separate(h3d.impl.GlDriver.FACES[2], h3d.impl.GlDriver.COMPARE[opBits & 7], maskBits >> 16 & 255, maskBits & 255);
        }
        if (diffOp & 28672 | (diffMask & 16711935) != 0) {
            Native.n30662_gl_stencil_func_separate(h3d.impl.GlDriver.FACES[1], h3d.impl.GlDriver.COMPARE[opBits >> 12 & 7], maskBits >> 16 & 255, maskBits & 255);
        }
        if (diffMask & 65280 != 0) {
            var w: Int = maskBits >> 8 & 255;
            Native.n30663_gl_stencil_mask_separate(h3d.impl.GlDriver.FACES[2], w);
            Native.n30663_gl_stencil_mask_separate(h3d.impl.GlDriver.FACES[1], w);
        }
        this.curStOpBits = opBits;
        this.curStMaskBits = maskBits;
    }

    public override function clear(color: h3d.Vector, depth: Null<Float>, stencil: Null<Int>): Void {
        var bits: Int = 0;
        if (color != null) {
            Native.n30651_gl_color_mask(true, true, true, true);
            this.curColorMask = 15;
            if (this.curTarget != null && this.curTarget.isSRGB()) {
                Native.n30664_gl_clear_color(Math.pow(color.x, 0.45454545454545453), Math.pow(color.y, 0.45454545454545453), Math.pow(color.z, 0.45454545454545453), color.w);
            } else {
                Native.n30664_gl_clear_color(color.x, color.y, color.z, color.w);
            }
            bits = bits | 16384;
        }
        if (depth != null) {
            Native.n30659_gl_depth_mask(true);
            if (this.curMatBits >= 0) {
                this.curMatBits = this.curMatBits | 4;
            }
            Native.n30665_gl_clear_depth(cast(depth, Float));
            bits = bits | 256;
        }
        if (stencil != null) {
            this.selectStencilBits(this.defStencil.opBits, this.defStencil.maskBits);
            Native.n30666_gl_clear_stencil(cast(stencil, Int));
            bits = bits | 1024;
        }
        if (bits != 0) {
            Native.n30667_gl_clear(bits);
        }
        if (this.curTarget != null) {
            var curTarget2: h3d.mat.Texture = this.curTarget;
            curTarget2.flags = curTarget2.flags | 256;
        }
    }

    public override function resize(width: Int, height: Int): Void {
        this.bufferWidth = width;
        this.bufferHeight = height;
        Native.n30668_gl_viewport(0, 0, width, height);
        if (this.defaultDepth != null) {
            this.disposeDepthBuffer(this.defaultDepth);
            this.defaultDepth.width = this.bufferWidth;
            this.defaultDepth.height = this.bufferHeight;
            this.defaultDepth.b = this.allocDepthBuffer(this.defaultDepth);
        }
    }

    public function getChannels(t: { var bind: Int; var bits: Int; var height: Int; var internalFmt: Int; var pixelFmt: Int; @:optional var t: Null<Int>; var width: Int; }): Int {
        var tInternalFmt: Int = t.internalFmt;
        if (tInternalFmt != 6407) {
            if (tInternalFmt != 6408) {
                if (tInternalFmt != 32856) {
                    if (tInternalFmt != 32857) {
                        if (tInternalFmt != 6403 && tInternalFmt != 33321 && tInternalFmt != 33325 && tInternalFmt != 33326) {
                            if (tInternalFmt != 33319 && tInternalFmt != 33323 && tInternalFmt != 33327 && tInternalFmt != 33328) {
                                if (tInternalFmt != 34837 && tInternalFmt != 34843) {
                                    if (tInternalFmt != 35898) {
                                        if (tInternalFmt != 35904 && tInternalFmt != 35905) {
                                            if (tInternalFmt != 34836 && tInternalFmt != 34842 && tInternalFmt != 35906 && tInternalFmt != 35907) {
                                                throw "Invalid format " + t.internalFmt;
                                            }
                                            return 6408;
                                        }
                                        return 6407;
                                    }
                                    return 6407;
                                } else {
                                    return 6407;
                                }
                            } else {
                                return 33319;
                            }
                        } else {
                            return 6403;
                        }
                    } else {
                        return 6408;
                    }
                } else {
                    return 32993;
                }
            } else {
                return 6408;
            }
        }
        return 6407;
    }

    public override function isSupportedFormat(fmt: hxd.PixelFormat): Bool {
        switch (fmt) {
            case RGBA:
                return true;
            case RGBA16F, RGBA32F:
                return this.hasFeature(h3d.impl.Feature.FloatTextures);
            case R8, R16F, R32F, RG8, RG16F, RG32F, RGB8, RGB16F, RGB32F, RGB10A2, RG11B10UF:
                return true;
            case SRGB, SRGB_ALPHA:
                return this.hasFeature(h3d.impl.Feature.SRGBTextures);
            default:
                return false;
        }
    }

    public function getBindType(t: h3d.mat.Texture): Int {
        var isCube: Bool = t.flags & 2 != 0;
        var isArray: Bool = t.flags & 2048 != 0;
        if (isCube) {
            return 34067;
        }
        return (isArray ? 35866 : 3553);
    }

    public override function allocTexture(t: h3d.mat.Texture): { var bind: Int; var bits: Int; var height: Int; var internalFmt: Int; var pixelFmt: Int; @:optional var t: Null<Int>; var width: Int; } {
        var var85: Int;
        var var27: Bool;
        var var114: Int;
        var var139: Int;
        Native.n30669_gl_get_error();
        var tt: Null<Int> = Native.n30670_gl_create_texture();
        var bind: Int = this.getBindType(t);
        var tt1: { var bind: Int; var bits: Int; var height: Int; var internalFmt: Int; var pixelFmt: Int; @:optional var t: Null<Int>; var width: Int; } = { t: tt, width: t.width, height: t.height, internalFmt: 6408, pixelFmt: 5121, bits: -1, bind: bind };
        var var33: Int = Type.enumIndex(t.format);
        switch (var33) {
            case 1:
                tt1.internalFmt = 32856;
            case 2:
            case 3:
                if (this.hasFeature(h3d.impl.Feature.FloatTextures)) {
                    tt1.pixelFmt = 5131;
                    tt1.internalFmt = 34842;
                } else {
                    throw "Unsupported texture format " + Std.string(t.format);
                }
            case 4:
                if (this.hasFeature(h3d.impl.Feature.FloatTextures)) {
                    tt1.internalFmt = 34836;
                    tt1.pixelFmt = 5126;
                } else {
                    throw "Unsupported texture format " + Std.string(t.format);
                }
            case 5:
                tt1.internalFmt = 33321;
            case 6:
                tt1.internalFmt = 33325;
                tt1.pixelFmt = 5131;
            case 7:
                tt1.internalFmt = 33326;
                tt1.pixelFmt = 5126;
            case 8:
                tt1.internalFmt = 33323;
            case 9:
                tt1.internalFmt = 33327;
                tt1.pixelFmt = 5131;
            case 10:
                tt1.internalFmt = 33328;
                tt1.pixelFmt = 5126;
            case 11:
                tt1.internalFmt = 6407;
            case 12:
                tt1.internalFmt = 34843;
                tt1.pixelFmt = 5131;
            case 13:
                tt1.internalFmt = 34837;
                tt1.pixelFmt = 5126;
            case 14:
                tt1.internalFmt = 35905;
            case 15:
                tt1.internalFmt = 35907;
            case 16:
                tt1.internalFmt = 32857;
                tt1.pixelFmt = 33640;
            case 17:
                tt1.internalFmt = 35898;
                tt1.pixelFmt = 35899;
            default:
                throw "Unsupported texture format " + Std.string(t.format);
        }
        t.lastFrame = this.frame;
        t.flags = t.flags & -257;
        Native.n30648_gl_bind_texture(bind, tt1.t);
        var outOfMem: Bool = false;
        if (t.flags & 2 != 0) {
            for (i in 0...6) {
                Native.n30671_gl_tex_image2d(h3d.impl.GlDriver.CUBE_FACES[i], 0, tt1.internalFmt, tt1.width, tt1.height, 0, this.getChannels(tt1), tt1.pixelFmt, null);
                var85 = Native.n30669_gl_get_error();
                if (var85 == 1285) {
                    outOfMem = true;
                    var27 = true;
                } else {
                    if (var85 != 0) {
                        throw 'Failed to alloc texture ${Std.string(t.format)}(error $var85)';
                    }
                    var27 = false;
                }
                if (var27) {
                    break;
                }
            }
        } else {
            if (t.flags & 2048 != 0) {
                Native.n30672_gl_tex_image3d(35866, 0, tt1.internalFmt, tt1.width, tt1.height, t.get_layerCount(), 0, this.getChannels(tt1), tt1.pixelFmt, null);
                var114 = Native.n30669_gl_get_error();
                switch (var114) {
                    case 1285:
                        outOfMem = true;
                    case 0:
                    default:
                        throw 'Failed to alloc texture ${Std.string(t.format)}(error $var114)';
                }
            } else {
                Native.n30671_gl_tex_image2d(bind, 0, tt1.internalFmt, tt1.width, tt1.height, 0, this.getChannels(tt1), tt1.pixelFmt, null);
                var139 = Native.n30669_gl_get_error();
                switch (var139) {
                    case 1285:
                        outOfMem = true;
                    case 0:
                    default:
                        throw 'Failed to alloc texture ${Std.string(t.format)}(error $var139)';
                }
            }
        }
        this.restoreBind();
        if (outOfMem) {
            Native.n30673_gl_delete_texture(tt1.t);
            return null;
        }
        return tt1;
    }

    public function restoreBind(): Void {
        var t: { var bind: Int; var bits: Int; var height: Int; var internalFmt: Int; var pixelFmt: Int; @:optional var t: Null<Int>; var width: Int; } = this.boundTextures[this.lastActiveIndex];
        if (t == null) {
            Native.n30648_gl_bind_texture(3553, null);
        } else {
            Native.n30648_gl_bind_texture(t.bind, t.t);
        }
    }

    public override function allocDepthBuffer(b: h3d.mat.DepthBuffer): { @:optional var r: Null<Int>; } {
        var r: Null<Int> = Native.n30674_gl_create_renderbuffer();
        if (b.format == null) {
            b.format = h3d.mat.DepthFormat.Depth24Stencil8;
        }
        var var5: Int = Type.enumIndex(b.format);
        var var51: Int = switch (var5) {
            case 0: 33189;
            case 1: 33190;
            case 2: 34041;
            default: var5;
        }
        Native.n30675_gl_bind_renderbuffer(36161, r);
        Native.n30676_gl_renderbuffer_storage(36161, var51, b.width, b.height);
        Native.n30675_gl_bind_renderbuffer(36161, null);
        return { r: r };
    }

    public override function disposeDepthBuffer(b: h3d.mat.DepthBuffer): Void {
        if (b.b != null && b.b.r != null) {
            Native.n30677_gl_delete_renderbuffer(b.b.r);
            b.b = null;
        }
    }

    public override function getDefaultDepthBuffer(): h3d.mat.DepthBuffer {
        if (this.defaultDepth != null) {
            return this.defaultDepth;
        }
        this.defaultDepth = new h3d.mat.DepthBuffer(0, 0, null);
        this.defaultDepth.width = this.bufferWidth;
        this.defaultDepth.height = this.bufferHeight;
        this.defaultDepth.b = this.allocDepthBuffer(this.defaultDepth);
        return this.defaultDepth;
    }

    public override function allocVertexes(m: h3d.impl.ManagedBuffer): { @:optional var b: Null<Int>; var stride: Int; } {
        Native.n30669_gl_get_error();
        var b: Null<Int> = Native.n30678_gl_create_buffer();
        Native.n30679_gl_bind_buffer(34962, b);
        if (m.size * m.stride == 0) {
            throw "assert";
        }
        Native.n30680_gl_buffer_data_size(34962, m.size * m.stride * 4, (m.flags & 1 != 0 ? 35048 : 35044));
        var outOfMem: Bool = Native.n30669_gl_get_error() == 1285;
        Native.n30679_gl_bind_buffer(34962, null);
        if (outOfMem) {
            Native.n30681_gl_delete_buffer(b);
            return null;
        }
        return { b: b, stride: m.stride };
    }

    public override function allocIndexes(count: Int, is32: Bool): { @:optional var b: Null<Int>; var is32: Bool; } {
        Native.n30669_gl_get_error();
        var b: Null<Int> = Native.n30678_gl_create_buffer();
        var size: Int = (is32 ? 4 : 2);
        Native.n30679_gl_bind_buffer(34963, b);
        Native.n30680_gl_buffer_data_size(34963, count * size, 35044);
        var outOfMem: Bool = Native.n30669_gl_get_error() == 1285;
        Native.n30679_gl_bind_buffer(34963, null);
        this.curIndexBuffer = null;
        if (outOfMem) {
            Native.n30681_gl_delete_buffer(b);
            return null;
        }
        return { b: b, is32: is32 };
    }

    public override function disposeTexture(t: h3d.mat.Texture): Void {
        var tt: { var bind: Int; var bits: Int; var height: Int; var internalFmt: Int; var pixelFmt: Int; @:optional var t: Null<Int>; var width: Int; } = t.t;
        if (tt == null) {
            return;
        }
        t.t = null;
        var boundTexturesLength: Int = this.boundTextures.length;
        for (i in 0...boundTexturesLength) {
            if (this.boundTextures[i] == tt) {
                this.boundTextures[i] = null;
            }
        }
        Native.n30673_gl_delete_texture(tt.t);
    }

    public override function disposeIndexes(i: { @:optional var b: Null<Int>; var is32: Bool; }): Void {
        Native.n30681_gl_delete_buffer(i.b);
    }

    public override function disposeVertexes(v: { @:optional var b: Null<Int>; var stride: Int; }): Void {
        Native.n30681_gl_delete_buffer(v.b);
    }

    public override function generateMipMaps(t: h3d.mat.Texture): Void {
        var bind: Int = this.getBindType(t);
        Native.n30648_gl_bind_texture(bind, t.t.t);
        Native.n30682_gl_generate_mipmap(bind);
        this.restoreBind();
    }

    public override function uploadTextureBitmap(t: h3d.mat.Texture, bmp: hxd.BitmapData, mipLevel: Int, side: Int): Void {
        var pixels: hxd.Pixels = bmp.getPixels();
        this.uploadTexturePixels(t, pixels, mipLevel, side);
        pixels.dispose();
    }

    public function expandStream(needed: Int): Void {
        var newLen: Int;
        Native.n30609_gl_finish();
        var streamPos2: Int = this.streamPos;
        if (needed >> 1 < streamPos2 && needed > 16777216) {
            needed -= this.streamPos;
            this.streamPos = 0;
            if (needed < this.streamLen) {
                return;
            }
        }
        if (this.streamLen == 0) {
            newLen = 65536;
        } else {
            newLen = this.streamLen;
        }
        while (newLen < needed) {
            newLen = newLen * 3 >> 1;
        }
        var newBytes: hl.Bytes = new hl.Bytes(newLen);
        if (this.streamPos > 0) {
            newBytes.blit(0, this.streamBytes, 0, this.streamPos);
        }
        this.streamLen = newLen;
        if (this.streamBytes != null) {
            this.streamKeep.push(cast { f: this.frame, b: this.streamBytes });
        }
        this.streamBytes = newBytes;
    }

    public function resetStream(): Void {
        this.streamPos = 0;
        while (this.streamKeep.length > 0) {
            if (this.streamKeep[0].f >= this.frame - 1) {
                break;
            }
            this.streamKeep.shift();
        }
    }

    public override function uploadTexturePixels(t: h3d.mat.Texture, pixels: hxd.Pixels, mipLevel: Int, side: Int): Void {
        var face: Int;
        var var45: hl.Bytes;
        var cubic: Bool = t.flags & 2 != 0;
        var bind: Int = this.getBindType(t);
        if (t.flags & 2048 != 0) {
            throw "TODO:texImage3D";
        }
        if (cubic) {
            face = h3d.impl.GlDriver.CUBE_FACES[side];
        } else {
            face = 3553;
        }
        Native.n30648_gl_bind_texture(bind, t.t.t);
        pixels.convert(t.format);
        pixels.setFlip(false);
        var tInternalFmt: Int = t.t.internalFmt;
        var pixelsWidth: Int = pixels.width;
        var pixelsHeight: Int = pixels.height;
        var channels: Int = this.getChannels(t.t);
        var tPixelFmt: Int = t.t.pixelFmt;
        var pixelsBytes: haxe.io.Bytes = pixels.bytes;
        var bytesDataImpl: haxe.io.BytesData = new haxe.io.BytesData((@:privateAccess pixelsBytes.b), pixelsBytes.length);
        if (bytesDataImpl == null) {
            var45 = null;
        } else {
            var45 = bytesDataImpl.bytes;
        }
        var pixelsOffset: Int = pixels.offset;
        var var49: Int = pixels.width * pixels.height * pixels.bytesPerPixel;
        var var53: Int = this.streamPos + var49 + 7 & -8;
        if (this.streamLen < var53) {
            this.expandStream(var53);
        }
        this.streamBytes.blit(this.streamPos, var45, pixelsOffset, var49);
        var var57: hl.Bytes = this.streamBytes.offset(this.streamPos);
        this.streamPos = var53;
        Native.n30671_gl_tex_image2d(face, mipLevel, tInternalFmt, pixelsWidth, pixelsHeight, 0, channels, tPixelFmt, var57);
        this.restoreBind();
    }

    public override function uploadVertexBuffer(v: { @:optional var b: Null<Int>; var stride: Int; }, startVertex: Int, vertexCount: Int, buf: Array<Single>, bufPos: Int): Void {
        var stride: Int = v.stride;
        Native.n30679_gl_bind_buffer(34962, v.b);
        var data: hl.Bytes = (@:privateAccess (cast buf : hl.types.ArrayBytes<Single>).bytes);
        var var20: Int = vertexCount * stride * 4;
        var var24: Int = this.streamPos + vertexCount * stride * 4 + 7 & -8;
        if (this.streamLen < var24) {
            this.expandStream(var24);
        }
        this.streamBytes.blit(this.streamPos, data, bufPos * 4, var20);
        var var29: hl.Bytes = this.streamBytes.offset(this.streamPos);
        this.streamPos = var24;
        Native.n30683_gl_buffer_sub_data(34962, startVertex * stride * 4, var29, bufPos * 4 * 0, vertexCount * stride * 4);
        Native.n30679_gl_bind_buffer(34962, null);
    }

    public override function uploadIndexBuffer(i: { @:optional var b: Null<Int>; var is32: Bool; }, startIndice: Int, indiceCount: Int, buf: Array<hl.UI16>, bufPos: Int): Void {
        var bits: Int = (i.is32 ? 2 : 1);
        Native.n30679_gl_bind_buffer(34963, i.b);
        var data: hl.Bytes = (@:privateAccess (cast buf : hl.types.ArrayBytes<hl.UI16>).bytes);
        var var20: Int = indiceCount << bits;
        var var23: Int = this.streamPos + (indiceCount << bits) + 7 & -8;
        if (this.streamLen < var23) {
            this.expandStream(var23);
        }
        this.streamBytes.blit(this.streamPos, data, bufPos << bits, var20);
        var var28: hl.Bytes = this.streamBytes.offset(this.streamPos);
        this.streamPos = var23;
        Native.n30683_gl_buffer_sub_data(34963, startIndice << bits, var28, (bufPos << bits) * 0, indiceCount << bits);
        Native.n30679_gl_bind_buffer(34963, null);
        this.curIndexBuffer = null;
    }

    public override function selectBuffer(v: h3d.Buffer): Void {
        var a: CompiledAttribute;
        var pos: Int;
        var s: String;
        var var121: Int;
        var aIndex: Int;
        if (v == this.curBuffer) {
            return;
        }
        if (this.curBuffer != null && v.buffer == this.curBuffer.buffer) {
            var var8: Bool = v.buffer.flags & 16 != 0;
            var var42: Int = this.curBuffer.flags & 16;
            if (var8 == (var42 != 0)) {
                this.curBuffer = v;
                return;
            }
        }
        if (this.curShader == null) {
            throw "No shader selected";
        }
        this.curBuffer = v;
        var m: { @:optional var b: Null<Int>; var stride: Int; } = v.buffer.vbuf;
        if (m.stride < this.curShader.stride) {
            throw 'Buffer stride (${m.stride}) and shader stride (${this.curShader.stride}) mismatch';
        }
        Native.n30679_gl_bind_buffer(34962, m.b);
        if (v.flags & 16 != 0) {
            for (a in this.curShader.attribs) {
                pos = a.offset;
                Native.n30684_gl_vertex_attrib_pointer(a.index, a.size, a.type, false, m.stride * 4, pos * 4);
                if (this.currentDivisor[a.index] != a.divisor) {
                    this.currentDivisor[a.index] = a.divisor;
                    Native.n30685_gl_vertex_attrib_divisor(a.index, a.divisor);
                }
            }
        } else {
            var offset: Int = 8;
            var attribsLength: Int = this.curShader.attribs.length;
            for (i in 0...attribsLength) {
                a = this.curShader.attribs[i];
                s = this.curShader.attribNames[i];
                switch (s) {
                    case "normal":
                        if (m.stride < 6) {
                            throw "Buffer is missing NORMAL data, set it to RAW format ?";
                        }
                        pos = 3;
                    case "position":
                        pos = 0;
                    case "uv":
                        if (m.stride < 8) {
                            throw "Buffer is missing UV data, set it to RAW format ?";
                        }
                        pos = 6;
                    default:
                        pos = offset;
                        var121 = offset + a.size;
                        offset = var121;
                        if (m.stride < var121) {
                            throw "Buffer is missing '" + s + "' data, set it to RAW format ?";
                        }
                }
                Native.n30684_gl_vertex_attrib_pointer(a.index, a.size, a.type, false, m.stride * 4, pos * 4);
                aIndex = a.index;
                if (this.currentDivisor[a.index] != a.divisor) {
                    this.currentDivisor[a.index] = a.divisor;
                    Native.n30685_gl_vertex_attrib_divisor(a.index, a.divisor);
                }
            }
        }
    }

    public override function draw(ibuf: { @:optional var b: Null<Int>; var is32: Bool; }, startIndex: Int, ntriangles: Int): Void {
        if (ibuf != this.curIndexBuffer) {
            this.curIndexBuffer = ibuf;
            Native.n30679_gl_bind_buffer(34963, ibuf.b);
        }
        if (ibuf.is32) {
            Native.n30686_gl_draw_elements(this.drawMode, ntriangles * 3, 5125, startIndex * 4);
        } else {
            Native.n30686_gl_draw_elements(this.drawMode, ntriangles * 3, 5123, startIndex * 2);
        }
    }

    public override function end(): Void {
    }

    public override function present(): Void {
        hxd.Window.inst.window.present();
    }

    public override function isDisposed(): Bool {
        return Native.n30687_gl_is_context_lost();
    }

    public override function setRenderZone(x: Int, y: Int, width: Int, height: Int): Void {
        if (x == 0 && y == 0 && width < 0 && height < 0) {
            Native.n30652_gl_disable(3089);
        } else {
            Native.n30607_gl_enable(3089);
            if (this.curTarget == null) {
                y = this.bufferHeight - (y + height);
            }
            Native.n30688_gl_scissor(x, y, width, height);
        }
    }

    public function setDrawBuffers(k: Int): Void {
        Native.n30689_gl_draw_buffers(k, h3d.impl.GlDriver.CBUFFERS);
    }

    public function unbindTargets(): Void {
        var var14: Int;
        if (this.curTarget != null && this.numTargets > 1) {
            while (this.numTargets > 1) {
                var14 = this.numTargets - 1;
                this.numTargets = var14;
                Native.n30690_gl_framebuffer_texture2d(36160, 36064 + var14, 3553, null, 0);
                this.curTargets[this.numTargets] = null;
            }
            this.setDrawBuffers(1);
        }
    }

    public override function capturePixels(tex: h3d.mat.Texture, layer: Int, mipLevel: Int): hxd.Pixels {
        var old: h3d.mat.Texture = this.curTarget;
        var oldCount: Int = this.numTargets;
        var oldLayer: Int = this.curTargetLayer;
        var oldMip: Int = this.curTargetMip;
        if (oldCount > 1) {
            this.numTargets = 1;
            for (i in 1...oldCount) {
                if (this.curTargets[i] == tex) {
                    Native.n30690_gl_framebuffer_texture2d(36160, 36064 + i, 3553, null, 0);
                }
            }
        }
        this.setRenderTarget(tex, layer, mipLevel);
        var pixels: hxd.Pixels = hxd.Pixels.alloc(tex.width >> mipLevel, tex.height >> mipLevel, tex.format);
        this.captureRenderBuffer(pixels);
        this.setRenderTarget(old, oldLayer, oldMip);
        if (oldCount > 1) {
            for (i in 1...oldCount) {
                if (this.curTargets[i] == tex) {
                    Native.n30690_gl_framebuffer_texture2d(36160, 36064 + i, 3553, tex.t.t, 0);
                }
            }
            this.setDrawBuffers(oldCount);
            this.numTargets = oldCount;
        }
        return pixels;
    }

    public override function setRenderTarget(tex: h3d.mat.Texture, layer: Int = 0, mipLevel: Int = 0): Void {
        var var65: Int;
        var var82: Null<Int>;
        this.unbindTargets();
        this.curTarget = tex;
        if (tex == null) {
            Native.n30691_gl_bind_framebuffer(36160, null);
            Native.n30668_gl_viewport(0, 0, this.bufferWidth, this.bufferHeight);
            return;
        }
        if (tex.depthBuffer != null && (tex.depthBuffer.width != tex.width || tex.depthBuffer.height != tex.height)) {
            throw "Invalid depth buffer size : does not match render target size";
        }
        if (this.glES == 1.0 && mipLevel > 0) {
            throw "Cannot render to mipLevel in WebGL1, use upload() instead";
        }
        if (tex.t == null) {
            tex.alloc();
        }
        if (tex.flags & 4 != 0 && tex.flags & 256 == 0) {
            var bind: Int = this.getBindType(tex);
            Native.n30648_gl_bind_texture(bind, tex.t.t);
            Native.n30682_gl_generate_mipmap(bind);
            this.restoreBind();
        }
        tex.flags = tex.flags | 256;
        tex.lastFrame = this.frame;
        this.curTargetLayer = layer;
        this.curTargetMip = mipLevel;
        Native.n30691_gl_bind_framebuffer(36160, this.commonFB);
        if (tex.flags & 2048 != 0) {
            Native.n30692_gl_framebuffer_texture_layer(36160, 36064, tex.t.t, mipLevel, layer);
        } else {
            if (tex.flags & 2 != 0) {
                var65 = h3d.impl.GlDriver.CUBE_FACES[layer];
            } else {
                var65 = 3553;
            }
            Native.n30690_gl_framebuffer_texture2d(36160, 36064, var65, tex.t.t, mipLevel);
        }
        if (tex.depthBuffer != null) {
            Native.n30693_gl_framebuffer_renderbuffer(36160, 36096, 36161, tex.depthBuffer.b.r);
            if (tex.depthBuffer.hasStencil()) {
                var82 = tex.depthBuffer.b.r;
            } else {
                var82 = null;
            }
            Native.n30693_gl_framebuffer_renderbuffer(36160, 36128, 36161, var82);
        } else {
            Native.n30693_gl_framebuffer_renderbuffer(36160, 36096, 36161, null);
            Native.n30693_gl_framebuffer_renderbuffer(36160, 36128, 36161, null);
        }
        Native.n30668_gl_viewport(0, 0, tex.width >> mipLevel, tex.height >> mipLevel);
        var boundTexturesLength: Int = this.boundTextures.length;
        for (i in 0...boundTexturesLength) {
            this.boundTextures[i] = null;
        }
    }

    public override function setRenderTargets(textures: Array<Dynamic>): Void {
        var tex: h3d.mat.Texture;
        this.unbindTargets();
        this.setRenderTarget(textures[0]);
        if (textures.length < 2) {
            return;
        }
        this.numTargets = textures.length;
        var texturesLength: Int = textures.length;
        for (i in 1...texturesLength) {
            tex = textures[i];
            if (tex.t == null) {
                tex.alloc();
            }
            Native.n30690_gl_framebuffer_texture2d(36160, 36064 + i, 3553, tex.t.t, 0);
            this.curTargets[i] = tex;
            tex.lastFrame = this.frame;
            tex.flags = tex.flags | 256;
        }
        this.setDrawBuffers(textures.length);
    }

    public override function init(onCreate: ((Bool) -> Void), forceSoftware: Bool = false): Void {
        haxe.Timer.delay(() -> onCreate(false), 1);
    }

    public override function hasFeature(f: h3d.impl.Feature): Bool {
        return true;
    }

    public function captureRenderBuffer(pixels: hxd.Pixels): Void {
        if (this.curTarget == null) {
            throw "Can't capture main render buffer in GL";
        }
        Native.n30669_gl_get_error();
        var buffer: hl.Bytes = (@:privateAccess pixels.bytes.b);
        Native.n30695_gl_read_pixels(0, 0, pixels.width, pixels.height, this.getChannels(this.curTarget.t), this.curTarget.t.pixelFmt, buffer);
        var error: Int = Native.n30669_gl_get_error();
        if (error != 0) {
            throw "Failed to capture pixels (error " + error + ")";
        }
        pixels.set_innerFormat(this.curTarget.format);
    }

    public static function __anon_37943(): hl.Bytes {
        var var0: Array<Int> = ([] : Array<Int>);
        for (i in 0...32) {
            var0.push(36064 + i);
        }
        return (@:privateAccess (cast var0 : hl.types.ArrayBytes<Int>).bytes);
    }
}

private class CompiledShader {
    public var s: Null<Int>;
    public var vertex: Bool;
    public var globals: Null<Int>;
    public var params: Null<Int>;
    public var textures: Array<{ var mode: Int; @:optional var t: hxsl.Type; @:optional var u: Null<Int>; }>;
    public var buffers: Array<Int>;
    public var shader: hxsl.RuntimeShader.RuntimeShaderData;

    public function new(s: Null<Int>, vertex: Bool, shader_: hxsl.RuntimeShader.RuntimeShaderData) {
        this.s = s;
        this.vertex = vertex;
        this.shader = shader_;
    }
}

private class CompiledAttribute {
    public var index: Int;
    public var type: Int;
    public var size: Int;
    public var offset: Int;
    public var divisor: Int;

    public function new() {
    }
}

private class CompiledProgram {
    public var p: Null<Int>;
    public var vertex: CompiledShader;
    public var fragment: CompiledShader;
    public var stride: Int;
    public var attribNames: Array<String>;
    public var attribs: Array<CompiledAttribute>;

    public function new() {
    }
}
