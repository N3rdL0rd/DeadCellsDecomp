package h3d.pass;

class ShaderManager {
    public static var STRICT: Bool = true;

    public var globals: hxsl.Globals;
    public var shaderCache: hxsl.Flatten.Cache;
    public var currentOutput: hxsl.ShaderList;

    public function new(output: Array<hxsl.Output>) {
        this.shaderCache = hxsl.Flatten.Cache.get();
        this.globals = new hxsl.Globals();
        this.currentOutput = new hxsl.ShaderList(null, null);
        this.setOutput(output);
    }

    public function setOutput(output: Array<hxsl.Output>): Void {
        if (output == null) {
            output = [hxsl.Output.Value("output.color", null)];
        }
        this.currentOutput.s = this.shaderCache.getLinkShader(output);
    }

    public function fillRec(v: Dynamic, type: hxsl.Type, out: Array<Single>, pos: Int): Int {
        var var54: Int;
        var var61: Int;
        var var68: Int;
        var m: h3d.Matrix;
        var vv: CrashlinkStructs.Rec179;
        var fillRec3: Int;
        var len: Int;
        var t: hxsl.Type;
        var v2: Array<Dynamic>;
        var size: Int;
        var n: Dynamic;
        var fillRec2: Int;
        var v3: Array<Float>;
        var count: Int;
        var var28: Int;
        var v4: Dynamic;
        var var458: Int;
        var var459: Int;
        var var463: Int;
        var var470: Int;
        var var477: Int;
        var var484: Int;
        var var491: Int;
        var var498: Int;
        var var505: Int;
        var var512: Int;
        var var519: Int;
        var var526: Int;
        var var533: Int;
        var var540: Int;
        var var403: Int;
        var var410: Int;
        var var417: Int;
        var var424: Int;
        var fillRec4: Int;
        var fillRec5: Int;
        switch (type) {
            case TInt:
                out[pos] = v;
                return 1;
            case TFloat:
                out[pos] = v;
                return 1;
            case TVec(enumParam561, _):
                var n1: Int = enumParam561;
                var v1: h3d.Vector = v;
                var var42: Int = pos;
                pos++;
                out[var42] = v1.x;
                var var47: Int = pos;
                pos++;
                out[var47] = v1.y;
                switch (enumParam561) {
                    case 3:
                        var54 = pos;
                        pos++;
                        out[var54] = v1.z;
                    case 4:
                        var61 = pos;
                        pos++;
                        out[var61] = v1.z;
                        var68 = pos;
                        pos++;
                        out[var68] = v1.w;
                }
                return enumParam561;
            case TMat3:
                m = v;
                var var75: Int = pos;
                pos++;
                out[var75] = m._11;
                var var82: Int = pos;
                pos++;
                out[var82] = m._21;
                var var89: Int = pos;
                pos++;
                out[var89] = m._31;
                var var96: Int = pos;
                pos++;
                out[var96] = (0 : Single);
                var var103: Int = pos;
                pos++;
                out[var103] = m._12;
                var var110: Int = pos;
                pos++;
                out[var110] = m._22;
                var var117: Int = pos;
                pos++;
                out[var117] = m._32;
                var var124: Int = pos;
                pos++;
                out[var124] = (0 : Single);
                var var131: Int = pos;
                pos++;
                out[var131] = m._13;
                var var138: Int = pos;
                pos++;
                out[var138] = m._23;
                var var145: Int = pos;
                pos++;
                out[var145] = m._33;
                var var152: Int = pos;
                pos++;
                out[var152] = (0 : Single);
                return 12;
            case TMat4:
                m = v;
                var var160: Int = pos;
                pos++;
                out[var160] = m._11;
                var var167: Int = pos;
                pos++;
                out[var167] = m._21;
                var var174: Int = pos;
                pos++;
                out[var174] = m._31;
                var var181: Int = pos;
                pos++;
                out[var181] = m._41;
                var var188: Int = pos;
                pos++;
                out[var188] = m._12;
                var var195: Int = pos;
                pos++;
                out[var195] = m._22;
                var var202: Int = pos;
                pos++;
                out[var202] = m._32;
                var var209: Int = pos;
                pos++;
                out[var209] = m._42;
                var var216: Int = pos;
                pos++;
                out[var216] = m._13;
                var var223: Int = pos;
                pos++;
                out[var223] = m._23;
                var var230: Int = pos;
                pos++;
                out[var230] = m._33;
                var var237: Int = pos;
                pos++;
                out[var237] = m._43;
                var var244: Int = pos;
                pos++;
                out[var244] = m._14;
                var var251: Int = pos;
                pos++;
                out[var251] = m._24;
                var var258: Int = pos;
                pos++;
                out[var258] = m._34;
                var var265: Int = pos;
                pos++;
                out[var265] = m._44;
                return 16;
            case TMat3x4:
                m = v;
                var var273: Int = pos;
                pos++;
                out[var273] = m._11;
                var var280: Int = pos;
                pos++;
                out[var280] = m._21;
                var var287: Int = pos;
                pos++;
                out[var287] = m._31;
                var var294: Int = pos;
                pos++;
                out[var294] = m._41;
                var var301: Int = pos;
                pos++;
                out[var301] = m._12;
                var var308: Int = pos;
                pos++;
                out[var308] = m._22;
                var var315: Int = pos;
                pos++;
                out[var315] = m._32;
                var var322: Int = pos;
                pos++;
                out[var322] = m._42;
                var var329: Int = pos;
                pos++;
                out[var329] = m._13;
                var var336: Int = pos;
                pos++;
                out[var336] = m._23;
                var var343: Int = pos;
                pos++;
                out[var343] = m._33;
                var var350: Int = pos;
                pos++;
                out[var350] = m._43;
                return 12;
            case TStruct(vl):
                var tot: Int = 0;
                var var358: Int = 0;
                while (true) {
                    if (var358 >= vl.length) {
                        break;
                    }
                    vv = vl[var358];
                    var358++;
                    fillRec3 = this.fillRec(Reflect.field(v, vv.name), vv.type, out, pos + tot);
                    tot += fillRec3;
                }
                return tot;
            case TArray(var365, var24):
                switch (var365) {
                    case TFloat:
                        switch (var24) {
                            case SConst(enumParam564):
                                len = enumParam564;
                                v3 = v;
                                size = 0;
                                if (v3.length < enumParam564) {
                                    count = v3.length;
                                } else {
                                    count = enumParam564;
                                }
                                for (i in 0...count) {
                                    var28 = pos;
                                    pos++;
                                    out[var28] = v3[i];
                                }
                                return enumParam564;
                            default:
                        }
                        throw "assert " + Std.string(type);
                    case TVec(_, _):
                    case TMat3x4:
                        switch (var24) {
                            case SConst(enumParam565):
                                len = enumParam565;
                                v4 = v;
                                var458 = 0;
                                var459 = enumParam565;
                            default:
                                throw "assert " + Std.string(type);
                        }
                        for (i1 in var458...var459) {
                            m = v4[i1];
                            if (m == null) {
                                break;
                            }
                            var463 = pos;
                            pos++;
                            out[var463] = m._11;
                            var470 = pos;
                            pos++;
                            out[var470] = m._21;
                            var477 = pos;
                            pos++;
                            out[var477] = m._31;
                            var484 = pos;
                            pos++;
                            out[var484] = m._41;
                            var491 = pos;
                            pos++;
                            out[var491] = m._12;
                            var498 = pos;
                            pos++;
                            out[var498] = m._22;
                            var505 = pos;
                            pos++;
                            out[var505] = m._32;
                            var512 = pos;
                            pos++;
                            out[var512] = m._42;
                            var519 = pos;
                            pos++;
                            out[var519] = m._13;
                            var526 = pos;
                            pos++;
                            out[var526] = m._23;
                            var533 = pos;
                            pos++;
                            out[var533] = m._33;
                            var540 = pos;
                            pos++;
                            out[var540] = m._43;
                        }
                        return len * 12;
                    default:
                        switch (var24) {
                            case SConst(enumParam563):
                                len = enumParam563;
                                t = var365;
                                v2 = v;
                                size = 0;
                                for (i in 0...enumParam563) {
                                    n = v2[i];
                                    if (n == null) {
                                        break;
                                    }
                                    fillRec2 = this.fillRec(n, t, out, pos);
                                    size = fillRec2;
                                    pos += size;
                                }
                                return len * size;
                            default:
                        }
                        throw "assert " + Std.string(type);
                }
                if ((Type.enumParameters(var365)[0] : Int) == 4) {
                    if (Type.enumIndex((Type.enumParameters(var365)[1] : hxsl.VecType)) == 1) {
                        switch (var24) {
                            case SConst(enumParam567):
                                len = enumParam567;
                                v4 = v;
                                for (i1 in 0...enumParam567) {
                                    n = v4[i1];
                                    if (n == null) {
                                        break;
                                    }
                                    var403 = pos;
                                    pos++;
                                    out[var403] = n.x;
                                    var410 = pos;
                                    pos++;
                                    out[var410] = n.y;
                                    var417 = pos;
                                    pos++;
                                    out[var417] = n.z;
                                    var424 = pos;
                                    pos++;
                                    out[var424] = n.w;
                                }
                                return enumParam567 * 4;
                            default:
                        }
                        throw "assert " + Std.string(type);
                    }
                    switch (var24) {
                        case SConst(enumParam566):
                            len = enumParam566;
                            t = var365;
                            v2 = v;
                            size = 0;
                            for (i in 0...enumParam566) {
                                n = v2[i];
                                if (n == null) {
                                    break;
                                }
                                fillRec4 = this.fillRec(n, t, out, pos);
                                size = fillRec4;
                                pos += size;
                            }
                            return len * size;
                        default:
                    }
                    throw "assert " + Std.string(type);
                }
                switch (var24) {
                    case SConst(enumParam562):
                        len = enumParam562;
                        t = var365;
                        v2 = v;
                        size = 0;
                        for (i in 0...enumParam562) {
                            n = v2[i];
                            if (n == null) {
                                break;
                            }
                            fillRec5 = this.fillRec(n, t, out, pos);
                            size = fillRec5;
                            pos += size;
                        }
                        return len * size;
                    default:
                }
                throw "assert " + Std.string(type);
            default:
                throw "assert " + Std.string(type);
        }
    }

    public function shaderInfo(shaders: hxsl.ShaderList, path: String): String {
        var name: String = path.split(".").pop();
        while (shaders != null) {
            var shadersS: hxsl.Shader = shaders.s;
            var inst: hxsl.SharedShader.ShaderInstance = shaders.s.instance;
            for (v in inst.shader.vars) {
                if (v.name == name) {
                    return shaders.s.toString();
                }
            }
            shaders = shaders.next;
        }
        return "(not found)";
    }

    public function fillGlobals(buf: h3d.shader.Buffers, s: hxsl.RuntimeShader): Void {
        var pos2: Int;
        var next2: hxsl.RuntimeShader.AllocGlobal;
        var pos4: Int;
        var next3: hxsl.RuntimeShader.AllocGlobal;
        var bufVertex: h3d.shader.Buffers.ShaderBuffers = buf.vertex;
        var sVertex: hxsl.RuntimeShader.RuntimeShaderData = s.vertex;
        var var7: hxsl.RuntimeShader.AllocGlobal = sVertex.globals;
        while (var7 != null) {
            var globalsMap: haxe.ds.IntMap<Dynamic> = this.globals.map;
            var gid2: Int = var7.gid;
            var get2: Dynamic = globalsMap.get(var7.gid);
            if (get2 == null) {
                if (var7.path == "__consts__") {
                    pos2 = var7.pos;
                    this.fillRec(sVertex.consts, var7.type, bufVertex.globals, var7.pos);
                    next2 = var7.next;
                    var7 = var7.next;
                    continue;
                }
                throw "Missing global value " + var7.path;
            }
            var pos3: Int = var7.pos;
            this.fillRec(get2, var7.type, bufVertex.globals, var7.pos);
            var7 = var7.next;
        }
        var bufFragment: h3d.shader.Buffers.ShaderBuffers = buf.fragment;
        var sFragment: hxsl.RuntimeShader.RuntimeShaderData = s.fragment;
        var var30: hxsl.RuntimeShader.AllocGlobal = sFragment.globals;
        while (var30 != null) {
            var globalsMap2: haxe.ds.IntMap<Dynamic> = this.globals.map;
            var gid3: Int = var30.gid;
            var get3: Dynamic = globalsMap2.get(var30.gid);
            if (get3 == null) {
                if (var30.path == "__consts__") {
                    pos4 = var30.pos;
                    this.fillRec(sFragment.consts, var30.type, bufFragment.globals, var30.pos);
                    next3 = var30.next;
                    var30 = var30.next;
                    continue;
                }
                throw "Missing global value " + var30.path;
            }
            var pos5: Int = var30.pos;
            this.fillRec(get3, var30.type, bufFragment.globals, var30.pos);
            var30 = var30.next;
        }
    }

    public function fillParams(buf: h3d.shader.Buffers, s: hxsl.RuntimeShader, shaders: hxsl.ShaderList): Void {
        var get2: Dynamic;
        var type2: hxsl.Type;
        var var30: Bool;
        var var31: Dynamic;
        var var27: Dynamic;
        var var59: hxsl.ShaderList;
        var var60: Int;
        var paramValue: Dynamic;
        var var103: Bool;
        var var104: Dynamic;
        var var105: Dynamic;
        var var147: Bool;
        var var148: Dynamic;
        var var39: h3d.Buffer;
        var get5: Dynamic;
        var type5: hxsl.Type;
        var var210: Bool;
        var var211: Dynamic;
        var var212: Dynamic;
        var var213: hxsl.ShaderList;
        var var214: Int;
        var sParamValue3: Dynamic;
        var var260: Bool;
        var var261: Dynamic;
        var var262: Dynamic;
        var var307: Bool;
        var var308: Dynamic;
        var var309: h3d.Buffer;
        var bufVertex: h3d.shader.Buffers.ShaderBuffers = buf.vertex;
        var sVertex: hxsl.RuntimeShader.RuntimeShaderData = s.vertex;
        var var8: hxsl.RuntimeShader.AllocParam = sVertex.params;
        while (var8 != null) {
            if (var8.type == hxsl.Type.TFloat && var8.perObjectGlobal == null) {
                var var13: hxsl.ShaderList = shaders;
                var var14: Int = var8.instance;
                while (true) {
                    var14--;
                    if (var14 <= 0) {
                        break;
                    }
                    var13 = var13.next;
                }
                var params2: Array<Single> = bufVertex.params;
                var pos2: Int = var8.pos;
                var index2: Int = var8.index;
                var paramFloatValue: Float = var13.s.getParamFloatValue(var8.index);
                params2[pos2] = paramFloatValue;
                var8 = var8.next;
            } else {
                if (var8.perObjectGlobal != null) {
                    get2 = this.globals.map.get(var8.perObjectGlobal.gid);
                    if (get2 == null) {
                        throw 'Missing global value ${var8.perObjectGlobal.path} for shader ${this.shaderInfo(shaders, var8.perObjectGlobal.path)}';
                    }
                    type2 = var8.type;
                    switch (type2) {
                        case TChannel(_):
                            var30 = true;
                        default:
                            var30 = false;
                    }
                    if (var30) {
                        var31 = (get2 : Dynamic).texture;
                    } else {
                        var31 = get2;
                    }
                    var27 = var31;
                } else {
                    var59 = shaders;
                    var60 = var8.instance;
                    while (true) {
                        var60--;
                        if (var60 <= 0) {
                            break;
                        }
                        var59 = var59.next;
                    }
                    paramValue = var59.s.getParamValue(var8.index);
                    if (paramValue == null && !false) {
                        throw 'Missing param value ${Std.string(var59.s)}.${var8.name}';
                    }
                    var27 = paramValue;
                }
                var pos3: Int = var8.pos;
                this.fillRec(var27, var8.type, bufVertex.params, var8.pos);
                var8 = var8.next;
            }
        }
        var var79: Int = 0;
        var var80: hxsl.RuntimeShader.AllocParam = sVertex.textures;
        while (var80 != null) {
            var tex2: Array<Dynamic> = bufVertex.tex;
            var var81: Int = var79;
            var79++;
            var var82: Bool = h3d.pass.ShaderManager.STRICT;
            if (var80.perObjectGlobal != null) {
                var get3: Dynamic = this.globals.map.get(var80.perObjectGlobal.gid);
                if (get3 == null) {
                    throw 'Missing global value ${var80.perObjectGlobal.path} for shader ${this.shaderInfo(shaders, var80.perObjectGlobal.path)}';
                }
                var type3: hxsl.Type = var80.type;
                switch (type3) {
                    case TChannel(_):
                        var103 = true;
                    default:
                        var103 = false;
                }
                if (var103) {
                    var104 = (get3 : Dynamic).texture;
                } else {
                    var104 = get3;
                }
                var105 = var104;
            } else {
                var var106: hxsl.ShaderList = shaders;
                var var107: Int = var80.instance;
                while (true) {
                    var107--;
                    if (var107 <= 0) {
                        break;
                    }
                    var106 = var106.next;
                }
                var sParamValue: Dynamic = var106.s.getParamValue(var80.index);
                if (sParamValue == null && !!var82) {
                    throw 'Missing param value ${Std.string(var106.s)}.${var80.name}';
                }
                var105 = sParamValue;
            }
            tex2[var81] = var105;
            var80 = var80.next;
        }
        var var122: hxsl.RuntimeShader.AllocParam = sVertex.buffers;
        var var123: Int = 0;
        while (var122 != null) {
            var var125: Bool = h3d.pass.ShaderManager.STRICT;
            if (var122.perObjectGlobal != null) {
                var get4: Dynamic = this.globals.map.get(var122.perObjectGlobal.gid);
                if (get4 == null) {
                    throw 'Missing global value ${var122.perObjectGlobal.path} for shader ${this.shaderInfo(shaders, var122.perObjectGlobal.path)}';
                }
                var type4: hxsl.Type = var122.type;
                switch (type4) {
                    case TChannel(_):
                        var147 = true;
                    default:
                        var147 = false;
                }
                if (var147) {
                    var148 = (get4 : Dynamic).texture;
                } else {
                    var148 = get4;
                }
                var39 = var148;
            } else {
                var var149: hxsl.ShaderList = shaders;
                var var150: Int = var122.instance;
                while (true) {
                    var150--;
                    if (var150 <= 0) {
                        break;
                    }
                    var149 = var149.next;
                }
                var sParamValue2: Dynamic = var149.s.getParamValue(var122.index);
                if (sParamValue2 == null && !!var125) {
                    throw 'Missing param value ${Std.string(var149.s)}.${var122.name}';
                }
                var39 = sParamValue2;
            }
            var buffers2: Array<Dynamic> = bufVertex.buffers;
            var var165: Int = var123;
            var123++;
            buffers2[var165] = var39;
            var122 = var122.next;
        }
        var bufFragment: h3d.shader.Buffers.ShaderBuffers = buf.fragment;
        var sFragment: hxsl.RuntimeShader.RuntimeShaderData = s.fragment;
        var var170: hxsl.RuntimeShader.AllocParam = sFragment.params;
        while (var170 != null) {
            if (var170.type == hxsl.Type.TFloat && var170.perObjectGlobal == null) {
                var var174: hxsl.ShaderList = shaders;
                var var175: Int = var170.instance;
                while (true) {
                    var175--;
                    if (var175 <= 0) {
                        break;
                    }
                    var174 = var174.next;
                }
                var params3: Array<Single> = bufFragment.params;
                var pos4: Int = var170.pos;
                var index3: Int = var170.index;
                var sParamFloatValue: Float = var174.s.getParamFloatValue(var170.index);
                params3[pos4] = sParamFloatValue;
                var170 = var170.next;
            } else {
                if (var170.perObjectGlobal != null) {
                    get5 = this.globals.map.get(var170.perObjectGlobal.gid);
                    if (get5 == null) {
                        throw 'Missing global value ${var170.perObjectGlobal.path} for shader ${this.shaderInfo(shaders, var170.perObjectGlobal.path)}';
                    }
                    type5 = var170.type;
                    switch (type5) {
                        case TChannel(_):
                            var210 = true;
                        default:
                            var210 = false;
                    }
                    if (var210) {
                        var211 = (get5 : Dynamic).texture;
                    } else {
                        var211 = get5;
                    }
                    var212 = var211;
                } else {
                    var213 = shaders;
                    var214 = var170.instance;
                    while (true) {
                        var214--;
                        if (var214 <= 0) {
                            break;
                        }
                        var213 = var213.next;
                    }
                    sParamValue3 = var213.s.getParamValue(var170.index);
                    if (sParamValue3 == null && !false) {
                        throw 'Missing param value ${Std.string(var213.s)}.${var170.name}';
                    }
                    var212 = sParamValue3;
                }
                var pos5: Int = var170.pos;
                this.fillRec(var212, var170.type, bufFragment.params, var170.pos);
                var170 = var170.next;
            }
        }
        var var233: Int = 0;
        var var234: hxsl.RuntimeShader.AllocParam = sFragment.textures;
        while (var234 != null) {
            var tex3: Array<Dynamic> = bufFragment.tex;
            var var236: Int = var233;
            var233++;
            var var238: Bool = h3d.pass.ShaderManager.STRICT;
            if (var234.perObjectGlobal != null) {
                var get6: Dynamic = this.globals.map.get(var234.perObjectGlobal.gid);
                if (get6 == null) {
                    throw 'Missing global value ${var234.perObjectGlobal.path} for shader ${this.shaderInfo(shaders, var234.perObjectGlobal.path)}';
                }
                var type6: hxsl.Type = var234.type;
                switch (type6) {
                    case TChannel(_):
                        var260 = true;
                    default:
                        var260 = false;
                }
                if (var260) {
                    var261 = (get6 : Dynamic).texture;
                } else {
                    var261 = get6;
                }
                var262 = var261;
            } else {
                var var263: hxsl.ShaderList = shaders;
                var var264: Int = var234.instance;
                while (true) {
                    var264--;
                    if (var264 <= 0) {
                        break;
                    }
                    var263 = var263.next;
                }
                var sParamValue4: Dynamic = var263.s.getParamValue(var234.index);
                if (sParamValue4 == null && !!var238) {
                    throw 'Missing param value ${Std.string(var263.s)}.${var234.name}';
                }
                var262 = sParamValue4;
            }
            tex3[var236] = var262;
            var234 = var234.next;
        }
        var var282: hxsl.RuntimeShader.AllocParam = sFragment.buffers;
        var var283: Int = 0;
        while (var282 != null) {
            var var285: Bool = h3d.pass.ShaderManager.STRICT;
            if (var282.perObjectGlobal != null) {
                var get7: Dynamic = this.globals.map.get(var282.perObjectGlobal.gid);
                if (get7 == null) {
                    throw 'Missing global value ${var282.perObjectGlobal.path} for shader ${this.shaderInfo(shaders, var282.perObjectGlobal.path)}';
                }
                var type7: hxsl.Type = var282.type;
                switch (type7) {
                    case TChannel(_):
                        var307 = true;
                    default:
                        var307 = false;
                }
                if (var307) {
                    var308 = (get7 : Dynamic).texture;
                } else {
                    var308 = get7;
                }
                var309 = var308;
            } else {
                var var310: hxsl.ShaderList = shaders;
                var var311: Int = var282.instance;
                while (true) {
                    var311--;
                    if (var311 <= 0) {
                        break;
                    }
                    var310 = var310.next;
                }
                var sParamValue5: Dynamic = var310.s.getParamValue(var282.index);
                if (sParamValue5 == null && !!var285) {
                    throw 'Missing param value ${Std.string(var310.s)}.${var282.name}';
                }
                var309 = sParamValue5;
            }
            var buffers3: Array<Dynamic> = bufFragment.buffers;
            var var326: Int = var283;
            var283++;
            buffers3[var326] = var309;
            var282 = var282.next;
        }
    }

    public function compileShaders(shaders: hxsl.ShaderList): hxsl.RuntimeShader {
        this.globals.maxChannels = 0;
        var var4: hxsl.ShaderList = shaders;
        while (var4 != null) {
            var s: hxsl.Shader = var4.s;
            var next2: hxsl.ShaderList = var4.next;
            var4 = var4.next;
            s.updateConstants(this.globals);
        }
        this.currentOutput.next = shaders;
        var s1: hxsl.RuntimeShader = this.shaderCache.link(this.currentOutput);
        this.currentOutput.next = null;
        return s1;
    }
}
