package hxsl;

class GlslOut {
    public static var KWD_LIST: Array<Dynamic> = ["input", "output", "discard", "dvec2", "dvec3", "dvec4", "hvec2", "hvec3", "hvec4", "fvec2", "fvec3", "fvec4", "int", "float", "bool", "long", "short", "double", "half", "fixed", "unsigned", "superp", "lowp", "mediump", "highp", "precision", "invariant", "discard", "struct", "asm", "union", "template", "this", "packed", "goto", "sizeof", "namespace", "noline", "volatile", "external", "flat", "input", "output", "out", "attribute", "const", "uniform", "varying", "inout", "void"];
    public static var KWDS: haxe.ds.StringMap<Dynamic> = (__anon_37948)();
    public static var GLOBALS: haxe.ds.EnumValueMap<Dynamic,String> = cast (__anon_37949)();
    public static var MAT34: String = "struct _mat3x4 { vec4 a; vec4 b; vec4 c; };";

    public var buf: StringBuf;
    public var exprIds: Int;
    public var exprValues: Array<String>;
    public var locals: haxe.ds.IntMap<Dynamic>;
    public var decls: Array<String>;
    public var isVertex: Bool;
    public var allNames: haxe.ds.StringMap<Int>;
    public var outIndexes: haxe.ds.IntMap<Int>;
    public var intelDriverFix: Bool;
    public var uniformBuffer: Int;
    public var outIndex: Int;
    public var varNames: haxe.ds.IntMap<String>;
    public var glES: Null<Float>;
    public var version: Null<Int>;

    public function new() {
        this.outIndex = 0;
        this.uniformBuffer = 0;
        this.exprIds = 0;
        this.varNames = new haxe.ds.IntMap<String>();
        this.allNames = new haxe.ds.StringMap<Int>();
    }

    public function decl(s: String): Void {
        for (d in this.decls) {
            if (d == s) {
                return;
            }
        }
        if (s.charCodeAt(0) == 35) {
            this.decls.unshift(s);
        } else {
            this.decls.push(s);
        }
    }

    public function addType(t: hxsl.Type): Void {
        var n: Int;
        var v: CrashlinkStructs.Rec179;
        var varName2: String;
        switch (t) {
            case TVoid:
                this.buf.add("void");
            case TInt:
                this.buf.add("int");
            case TBool:
                this.buf.add("bool");
            case TFloat:
                this.buf.add("float");
            case TString:
                this.buf.add("string");
            case TVec(size1, k):
                switch (k) {
                    case VInt:
                        this.buf.add("i");
                    case VFloat:
                    case VBool:
                        this.buf.add("b");
                }
                this.buf.add("vec");
                this.buf.add(size1);
            case TMat3:
                this.buf.add("mat3");
            case TMat4:
                this.buf.add("mat4");
            case TMat3x4:
                this.decl(hxsl.GlslOut.MAT34);
                this.buf.add("_mat3x4");
            case TBytes(enumParam91):
                n = enumParam91;
                this.buf.add("vec");
                this.buf.add(enumParam91);
            case TSampler2D:
                this.buf.add("sampler2D");
            case TSampler2DArray:
                this.buf.add("sampler2DArray");
                if (this.glES != null) {
                    this.decl("precision lowp sampler2DArray;");
                }
            case TSamplerCube:
                this.buf.add("samplerCube");
            case TStruct(vl):
                this.buf.add("struct { ");
                var var56: Int = 0;
                while (true) {
                    if (var56 >= vl.length) {
                        break;
                    }
                    v = vl[var56];
                    var56++;
                    this.addVar(v);
                    this.buf.add(";");
                }
                this.buf.add(" }");
            case TFun(_):
                this.buf.add("function");
            case TArray(_, size):
                t = (std.Type.enumParameters(t)[0] : hxsl.Type);
                this.addType(t);
                this.buf.add("[");
                switch (size) {
                    case SConst(v1):
                        if (v1 == 1) {
                            if (this.intelDriverFix) {
                                this.buf.add(2);
                            } else {
                                this.buf.add(v1);
                            }
                        } else {
                            this.buf.add(v1);
                        }
                    case SVar(enumParam93):
                        v = enumParam93;
                        varName2 = this.varName(enumParam93);
                        this.buf.add(varName2);
                }
                this.buf.add("]");
            case TBuffer(_, _):
                throw "assert";
            case TChannel(enumParam92):
                n = enumParam92;
                this.buf.add("channel" + enumParam92);
        }
    }

    public function addVar(v: CrashlinkStructs.Rec179): Void {
        var size: hxsl.SizeDecl;
        var t: hxsl.Type;
        var varName3: String;
        var vType: hxsl.Type = v.type;
        switch (vType) {
            case TArray(enumParam48, enumParam47):
                size = enumParam47;
                t = enumParam48;
                var old: hxsl.Type = v.type;
                v.type = enumParam48;
                this.addVar(v);
                v.type = old;
                this.buf.add("[");
                switch (enumParam47) {
                    case SConst(n):
                        if (n == 1) {
                            if (this.intelDriverFix) {
                                this.buf.add(2);
                            } else {
                                this.buf.add(n);
                            }
                        } else {
                            this.buf.add(n);
                        }
                    case SVar(v1):
                        varName3 = this.varName(v1);
                        this.buf.add(varName3);
                }
                this.buf.add("]");
            case TBuffer(enumParam50, enumParam49):
                size = enumParam49;
                t = enumParam50;
                var buf2: StringBuf = this.buf;
                var uniformBuffer2: Int = this.uniformBuffer;
                this.uniformBuffer = uniformBuffer2 + 1;
                buf2.add("uniform_buffer" + uniformBuffer2);
                this.buf.add(" { ");
                v.type = hxsl.Type.TArray(t, size);
                this.addVar(v);
                v.type = hxsl.Type.TBuffer(t, size);
                this.buf.add("; }");
            default:
                this.addType(v.type);
                this.buf.add(" ");
                var varName2: String = this.varName(v);
                this.buf.add(varName2);
        }
    }

    public function addValue(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, tabs: String): Void {
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TBlock(el):
                var exprIds2: Int = this.exprIds;
                this.exprIds = exprIds2 + 1;
                var name: String = "val" + exprIds2;
                var tmp: StringBuf = this.buf;
                this.buf = new StringBuf();
                this.addType(e.t);
                this.buf.add(" ");
                this.buf.add(name);
                this.buf.add("(void)");
                var el2: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = cast el.copy();
                var last: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = el2[el2.length - 1];
                var var37: Int = el2.length - 1;
                el2[var37] = { e: hxsl.TExprDef.TReturn(last), t: e.t, p: last.p };
                var e2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { t: hxsl.Type.TVoid, e: hxsl.TExprDef.TBlock(el2), p: e.p };
                this.addExpr(e2, "");
                this.exprValues.push(this.buf.toString());
                this.buf = tmp;
                this.buf.add(name);
                this.buf.add("()");
            case TIf(econd, eif, eelse):
                this.buf.add("( ");
                this.addValue(econd, tabs);
                this.buf.add(" ) ? ");
                this.addValue(eif, tabs);
                this.buf.add(" : ");
                this.addValue(eelse, tabs);
            case TMeta(_, _, enumParam64):
                e = enumParam64;
                this.addValue(enumParam64, tabs);
            default:
                this.addExpr(e, tabs);
        }
    }

    public function addBlock(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, tabs: String): Void {
        this.addExpr(e, tabs);
    }

    public function getFunName(g: hxsl.TGlobal, args: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>, rt: hxsl.Type): String {
        switch (g) {
            case Mod:
                if (rt == hxsl.Type.TInt && this.glES != null) {
                    this.decl("int _imod( int x, int y ) { return int(mod(float(x),float(y))); }");
                    return "_imod";
                }
            case Texture:
                var t2: hxsl.Type = args[0].t;
                switch (t2) {
                    case TSampler2D, TSampler2DArray:
                        if (this.glES != null && cast(this.glES, Float) <= 2.0) {
                            return "texture2D";
                        }
                    case TSamplerCube:
                        if (this.glES != null && cast(this.glES, Float) <= 2.0) {
                            return "textureCube";
                        }
                    case TChannel(_):
                        if (this.glES != null && cast(this.glES, Float) <= 2.0) {
                            return "texture2D";
                        }
                    default:
                }
            case TextureLod:
                var t3: hxsl.Type = args[0].t;
                switch (t3) {
                    case TSampler2D, TSampler2DArray:
                        if (this.glES != null && cast(this.glES, Float) <= 2.0) {
                            this.decl("#extension GL_EXT_shader_texture_lod : enable");
                            return "texture2DLodEXT";
                        }
                    case TSamplerCube:
                        if (this.glES != null && cast(this.glES, Float) <= 2.0) {
                            this.decl("#extension GL_EXT_shader_texture_lod : enable");
                            return "textureCubeLodEXT";
                        }
                    case TChannel(_):
                        if (this.glES != null && cast(this.glES, Float) <= 2.0) {
                            this.decl("#extension GL_EXT_shader_texture_lod : enable");
                            return "texture2DLodEXT";
                        }
                    default:
                }
            case Mat3:
                if (args[0].t == hxsl.Type.TMat3x4) {
                    this.decl(hxsl.GlslOut.MAT34);
                    this.decl("mat3 _mat3( _mat3x4 v ) { return mat3(v.a.xyz,v.b.xyz,v.c.xyz); }");
                    return "_mat3";
                }
            case Mat3x4:
                this.decl(hxsl.GlslOut.MAT34);
            case Pack:
                this.decl("vec4 pack( float v ) { vec4 color = fract(v * vec4(1, 255, 255.*255., 255.*255.*255.)); return color - color.yzww * vec4(1. / 255., 1. / 255., 1. / 255., 0.); }");
            case Unpack:
                this.decl("float unpack( vec4 color ) { return dot(color,vec4(1., 1. / 255., 1. / (255. * 255.), 1. / (255. * 255. * 255.))); }");
            case PackNormal:
                this.decl("vec4 packNormal( vec3 v ) { return vec4((v + vec3(1.)) * vec3(0.5),1.); }");
            case UnpackNormal:
                this.decl("vec3 unpackNormal( vec4 v ) { return normalize((v.xyz - vec3(0.5)) * vec3(2.)); }");
            case ScreenToUv:
                this.decl("vec2 screenToUv( vec2 v ) { return v * vec2(0.5,-0.5) + vec2(0.5,0.5); }");
            case UvToScreen:
                this.decl("vec2 uvToScreen( vec2 v ) { return v * vec2(2.,-2.) + vec2(-1., 1.); }");
            case DFdx, DFdy, Fwidth:
                this.decl("#extension GL_OES_standard_derivatives:enable");
            default:
        }
        return hxsl.GlslOut.GLOBALS.get(g);
    }

    public function addExpr(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, tabs: String): Void {
        var v12: Int;
        var str: String;
        var v11: String;
        var v: CrashlinkStructs.Rec179;
        var g: hxsl.TGlobal;
        var el: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var buf2: StringBuf;
        var e2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var e1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var opStr2: String;
        var opStr6: String;
        var opStr3: String;
        var var12: Bool;
        var opStr4: String;
        var opStr5: String;
        var opStr7: String;
        var n: Int;
        var var154: String;
        var opStr8: String;
        var opStr9: String;
        var var192: String;
        var opStr10: String;
        var opStr11: String;
        var var230: String;
        var opStr12: String;
        var opStr13: String;
        var var268: String;
        var opStr14: String;
        var opStr15: String;
        var var306: String;
        var opStr16: String;
        var opStr17: String;
        var var344: String;
        var opStr18: String;
        var var374: Bool;
        var opStr19: String;
        var var396: Int;
        var opStr20: String;
        var opStr24: String;
        var opStr21: String;
        var var418: Bool;
        var opStr22: String;
        var opStr23: String;
        var var456: Bool;
        var opStr25: String;
        var var13: Dynamic = null;
        var varName3: String;
        var args: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var v1E4: hxsl.TExprDef;
        var funName3: String;
        var first: Bool;
        var var560: Int;
        var v1E: hxsl.TExprDef;
        var funName: String;
        var var524: Int;
        var v1E3: hxsl.TExprDef;
        var funName2: String;
        var var542: Int;
        var var573: Int;
        var r: hxsl.Component;
        var regsLength: Int;
        var var598: Int;
        var loop: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TConst(c):
                switch (c) {
                    case CNull:
                        this.buf.add("null");
                    case CBool(b):
                        this.buf.add(b);
                    case CInt(enumParam727):
                        v12 = enumParam727;
                        this.buf.add(enumParam727);
                    case CFloat(f):
                        str = "" + f;
                        this.buf.add(str);
                        if (str.indexOf(".", null) == -1 && str.indexOf("e", null) == -1) {
                            this.buf.add(".");
                        }
                    case CString(enumParam728):
                        v11 = enumParam728;
                        this.buf.add("\"" + enumParam728 + "\"");
                }
            case TVar(enumParam709):
                v = enumParam709;
                var varName2: String = this.varName(enumParam709);
                this.buf.add(varName2);
            case TGlobal(enumParam710):
                g = enumParam710;
                var get2: String = hxsl.GlslOut.GLOBALS.get(enumParam710);
                this.buf.add(get2);
            case TParenthesis(enumParam711):
                e = enumParam711;
                this.buf.add("(");
                this.addValue(enumParam711, tabs);
                this.buf.add(")");
            case TBlock(enumParam712):
                el = cast enumParam712;
                this.buf.add("{\n");
                var t2: String = tabs + "\t";
                var var78: Int = 0;
                while (true) {
                    if (var78 >= el.length) {
                        break;
                    }
                    e = el[var78];
                    var78++;
                    buf2 = this.buf;
                    this.buf.add(t2);
                    this.addExpr(e, t2);
                    this.newLine(e);
                }
                this.buf.add(tabs);
                this.buf.add("}");
            case TBinop(op, enumParam714, enumParam713):
                e2 = enumParam713;
                e1 = enumParam714;
                var e2T: hxsl.Type = e2.t;
                var e1T: hxsl.Type = e1.t;
                switch (op) {
                    case OpMult:
                        switch (e1T) {
                            case TVec(enumParam730, enumParam731):
                                if (enumParam730 == 3) {
                                    if (std.Type.enumIndex(enumParam731) == 1) {
                                        switch (e2T) {
                                            case TMat3x4:
                                                this.decl(hxsl.GlslOut.MAT34);
                                                this.decl("vec3 m3x4mult( vec3 v, _mat3x4 m) { vec4 ve = vec4(v,1.0); return vec3(dot(m.a,ve),dot(m.b,ve),dot(m.c,ve)); }");
                                                switch (op) {
                                                    case OpAssignOp(_):
                                                        var12 = true;
                                                    default:
                                                        var12 = false;
                                                }
                                                if (var12) {
                                                    this.addValue(enumParam714, tabs);
                                                    this.buf.add(" = ");
                                                }
                                                this.buf.add("m3x4mult(");
                                                this.addValue(e1, tabs);
                                                this.buf.add(",");
                                                this.addValue(e2, tabs);
                                                this.buf.add(")");
                                            default:
                                                this.addValue(enumParam714, tabs);
                                                this.buf.add(" ");
                                                opStr3 = hxsl.Printer.opStr(op);
                                                this.buf.add(opStr3);
                                                this.buf.add(" ");
                                                this.addValue(e2, tabs);
                                        }
                                    } else {
                                        this.addValue(enumParam714, tabs);
                                        this.buf.add(" ");
                                        opStr4 = hxsl.Printer.opStr(op);
                                        this.buf.add(opStr4);
                                        this.buf.add(" ");
                                        this.addValue(e2, tabs);
                                    }
                                } else {
                                    this.addValue(enumParam714, tabs);
                                    this.buf.add(" ");
                                    opStr5 = hxsl.Printer.opStr(op);
                                    this.buf.add(opStr5);
                                    this.buf.add(" ");
                                    this.addValue(e2, tabs);
                                }
                            default:
                                this.addValue(enumParam714, tabs);
                                this.buf.add(" ");
                                opStr6 = hxsl.Printer.opStr(op);
                                this.buf.add(opStr6);
                                this.buf.add(" ");
                                this.addValue(e2, tabs);
                        }
                    case OpEq:
                        if (std.Type.enumIndex(e1T) == 5) {
                            (std.Type.enumParameters(e1T)[1] : hxsl.VecType);
                            switch (e2T) {
                                case TVec(_, _):
                                    n = (std.Type.enumParameters(e1T)[0] : Int);
                                    this.buf.add("vec" + n + "(");
                                    switch (op) {
                                        case OpEq:
                                            var154 = "equal";
                                        case OpNotEq:
                                            var154 = "notEqual";
                                        case OpGt:
                                            var154 = "greaterThan";
                                        case OpGte:
                                            var154 = "greaterThanEqual";
                                        case OpLt:
                                            var154 = "lessThan";
                                        case OpLte:
                                            var154 = "lessThanEqual";
                                        default:
                                            throw "assert";
                                    }
                                    this.buf.add(var154);
                                    this.buf.add("(");
                                    this.addValue(e1, tabs);
                                    this.buf.add(",");
                                    this.addValue(e2, tabs);
                                    this.buf.add("))");
                                default:
                                    this.addValue(enumParam714, tabs);
                                    this.buf.add(" ");
                                    opStr7 = hxsl.Printer.opStr(op);
                                    this.buf.add(opStr7);
                                    this.buf.add(" ");
                                    this.addValue(e2, tabs);
                            }
                        } else {
                            this.addValue(enumParam714, tabs);
                            this.buf.add(" ");
                            opStr8 = hxsl.Printer.opStr(op);
                            this.buf.add(opStr8);
                            this.buf.add(" ");
                            this.addValue(e2, tabs);
                        }
                    case OpNotEq:
                        if (std.Type.enumIndex(e1T) == 5) {
                            (std.Type.enumParameters(e1T)[1] : hxsl.VecType);
                            switch (e2T) {
                                case TVec(_, _):
                                    n = (std.Type.enumParameters(e1T)[0] : Int);
                                    this.buf.add("vec" + n + "(");
                                    switch (op) {
                                        case OpEq:
                                            var192 = "equal";
                                        case OpNotEq:
                                            var192 = "notEqual";
                                        case OpGt:
                                            var192 = "greaterThan";
                                        case OpGte:
                                            var192 = "greaterThanEqual";
                                        case OpLt:
                                            var192 = "lessThan";
                                        case OpLte:
                                            var192 = "lessThanEqual";
                                        default:
                                            throw "assert";
                                    }
                                    this.buf.add(var192);
                                    this.buf.add("(");
                                    this.addValue(e1, tabs);
                                    this.buf.add(",");
                                    this.addValue(e2, tabs);
                                    this.buf.add("))");
                                default:
                                    this.addValue(enumParam714, tabs);
                                    this.buf.add(" ");
                                    opStr9 = hxsl.Printer.opStr(op);
                                    this.buf.add(opStr9);
                                    this.buf.add(" ");
                                    this.addValue(e2, tabs);
                            }
                        } else {
                            this.addValue(enumParam714, tabs);
                            this.buf.add(" ");
                            opStr10 = hxsl.Printer.opStr(op);
                            this.buf.add(opStr10);
                            this.buf.add(" ");
                            this.addValue(e2, tabs);
                        }
                    case OpGt:
                        if (std.Type.enumIndex(e1T) == 5) {
                            (std.Type.enumParameters(e1T)[1] : hxsl.VecType);
                            switch (e2T) {
                                case TVec(_, _):
                                    n = (std.Type.enumParameters(e1T)[0] : Int);
                                    this.buf.add("vec" + n + "(");
                                    switch (op) {
                                        case OpEq:
                                            var230 = "equal";
                                        case OpNotEq:
                                            var230 = "notEqual";
                                        case OpGt:
                                            var230 = "greaterThan";
                                        case OpGte:
                                            var230 = "greaterThanEqual";
                                        case OpLt:
                                            var230 = "lessThan";
                                        case OpLte:
                                            var230 = "lessThanEqual";
                                        default:
                                            throw "assert";
                                    }
                                    this.buf.add(var230);
                                    this.buf.add("(");
                                    this.addValue(e1, tabs);
                                    this.buf.add(",");
                                    this.addValue(e2, tabs);
                                    this.buf.add("))");
                                default:
                                    this.addValue(enumParam714, tabs);
                                    this.buf.add(" ");
                                    opStr11 = hxsl.Printer.opStr(op);
                                    this.buf.add(opStr11);
                                    this.buf.add(" ");
                                    this.addValue(e2, tabs);
                            }
                        } else {
                            this.addValue(enumParam714, tabs);
                            this.buf.add(" ");
                            opStr12 = hxsl.Printer.opStr(op);
                            this.buf.add(opStr12);
                            this.buf.add(" ");
                            this.addValue(e2, tabs);
                        }
                    case OpGte:
                        if (std.Type.enumIndex(e1T) == 5) {
                            (std.Type.enumParameters(e1T)[1] : hxsl.VecType);
                            switch (e2T) {
                                case TVec(_, _):
                                    n = (std.Type.enumParameters(e1T)[0] : Int);
                                    this.buf.add("vec" + n + "(");
                                    switch (op) {
                                        case OpEq:
                                            var268 = "equal";
                                        case OpNotEq:
                                            var268 = "notEqual";
                                        case OpGt:
                                            var268 = "greaterThan";
                                        case OpGte:
                                            var268 = "greaterThanEqual";
                                        case OpLt:
                                            var268 = "lessThan";
                                        case OpLte:
                                            var268 = "lessThanEqual";
                                        default:
                                            throw "assert";
                                    }
                                    this.buf.add(var268);
                                    this.buf.add("(");
                                    this.addValue(e1, tabs);
                                    this.buf.add(",");
                                    this.addValue(e2, tabs);
                                    this.buf.add("))");
                                default:
                                    this.addValue(enumParam714, tabs);
                                    this.buf.add(" ");
                                    opStr13 = hxsl.Printer.opStr(op);
                                    this.buf.add(opStr13);
                                    this.buf.add(" ");
                                    this.addValue(e2, tabs);
                            }
                        } else {
                            this.addValue(enumParam714, tabs);
                            this.buf.add(" ");
                            opStr14 = hxsl.Printer.opStr(op);
                            this.buf.add(opStr14);
                            this.buf.add(" ");
                            this.addValue(e2, tabs);
                        }
                    case OpLt:
                        if (std.Type.enumIndex(e1T) == 5) {
                            (std.Type.enumParameters(e1T)[1] : hxsl.VecType);
                            switch (e2T) {
                                case TVec(_, _):
                                    n = (std.Type.enumParameters(e1T)[0] : Int);
                                    this.buf.add("vec" + n + "(");
                                    switch (op) {
                                        case OpEq:
                                            var306 = "equal";
                                        case OpNotEq:
                                            var306 = "notEqual";
                                        case OpGt:
                                            var306 = "greaterThan";
                                        case OpGte:
                                            var306 = "greaterThanEqual";
                                        case OpLt:
                                            var306 = "lessThan";
                                        case OpLte:
                                            var306 = "lessThanEqual";
                                        default:
                                            throw "assert";
                                    }
                                    this.buf.add(var306);
                                    this.buf.add("(");
                                    this.addValue(e1, tabs);
                                    this.buf.add(",");
                                    this.addValue(e2, tabs);
                                    this.buf.add("))");
                                default:
                                    this.addValue(enumParam714, tabs);
                                    this.buf.add(" ");
                                    opStr15 = hxsl.Printer.opStr(op);
                                    this.buf.add(opStr15);
                                    this.buf.add(" ");
                                    this.addValue(e2, tabs);
                            }
                        } else {
                            this.addValue(enumParam714, tabs);
                            this.buf.add(" ");
                            opStr16 = hxsl.Printer.opStr(op);
                            this.buf.add(opStr16);
                            this.buf.add(" ");
                            this.addValue(e2, tabs);
                        }
                    case OpLte:
                        if (std.Type.enumIndex(e1T) == 5) {
                            (std.Type.enumParameters(e1T)[1] : hxsl.VecType);
                            switch (e2T) {
                                case TVec(_, _):
                                    n = (std.Type.enumParameters(e1T)[0] : Int);
                                    this.buf.add("vec" + n + "(");
                                    switch (op) {
                                        case OpEq:
                                            var344 = "equal";
                                        case OpNotEq:
                                            var344 = "notEqual";
                                        case OpGt:
                                            var344 = "greaterThan";
                                        case OpGte:
                                            var344 = "greaterThanEqual";
                                        case OpLt:
                                            var344 = "lessThan";
                                        case OpLte:
                                            var344 = "lessThanEqual";
                                        default:
                                            throw "assert";
                                    }
                                    this.buf.add(var344);
                                    this.buf.add("(");
                                    this.addValue(e1, tabs);
                                    this.buf.add(",");
                                    this.addValue(e2, tabs);
                                    this.buf.add("))");
                                default:
                                    this.addValue(enumParam714, tabs);
                                    this.buf.add(" ");
                                    opStr17 = hxsl.Printer.opStr(op);
                                    this.buf.add(opStr17);
                                    this.buf.add(" ");
                                    this.addValue(e2, tabs);
                            }
                        } else {
                            this.addValue(enumParam714, tabs);
                            this.buf.add(" ");
                            opStr18 = hxsl.Printer.opStr(op);
                            this.buf.add(opStr18);
                            this.buf.add(" ");
                            this.addValue(e2, tabs);
                        }
                    case OpUShr:
                        this.decl("int _ushr( int i, int j ) { return int(uint(i) >> uint(j)); }");
                        this.buf.add("_ushr(");
                        this.addValue(enumParam714, tabs);
                        this.buf.add(",");
                        this.addValue(enumParam713, tabs);
                        this.buf.add(")");
                    case OpMod:
                        if (e.t != hxsl.Type.TInt) {
                            switch (op) {
                                case OpAssignOp(_):
                                    var374 = true;
                                default:
                                    var374 = false;
                            }
                            if (var374) {
                                this.addValue(enumParam714, tabs);
                                this.buf.add(" = ");
                            }
                            this.addExpr({ e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Mod), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: e.p }, [e1, e2]), t: e.t, p: e.p }, tabs);
                        } else {
                            this.addValue(enumParam714, tabs);
                            this.buf.add(" ");
                            opStr19 = hxsl.Printer.opStr(op);
                            this.buf.add(opStr19);
                            this.buf.add(" ");
                            this.addValue(e2, tabs);
                        }
                    case OpAssignOp(enumParam729):
                        var396 = std.Type.enumIndex(enumParam729);
                        switch (var396) {
                            case 1:
                                switch (e1T) {
                                    case TVec(enumParam732, enumParam733):
                                        if (enumParam732 == 3) {
                                            if (std.Type.enumIndex(enumParam733) == 1) {
                                                switch (e2T) {
                                                    case TMat3x4:
                                                        this.decl(hxsl.GlslOut.MAT34);
                                                        this.decl("vec3 m3x4mult( vec3 v, _mat3x4 m) { vec4 ve = vec4(v,1.0); return vec3(dot(m.a,ve),dot(m.b,ve),dot(m.c,ve)); }");
                                                        switch (op) {
                                                            case OpAssignOp(_):
                                                                var418 = true;
                                                            default:
                                                                var418 = false;
                                                        }
                                                        if (var418) {
                                                            this.addValue(enumParam714, tabs);
                                                            this.buf.add(" = ");
                                                        }
                                                        this.buf.add("m3x4mult(");
                                                        this.addValue(e1, tabs);
                                                        this.buf.add(",");
                                                        this.addValue(e2, tabs);
                                                        this.buf.add(")");
                                                    default:
                                                        this.addValue(enumParam714, tabs);
                                                        this.buf.add(" ");
                                                        opStr21 = hxsl.Printer.opStr(op);
                                                        this.buf.add(opStr21);
                                                        this.buf.add(" ");
                                                        this.addValue(e2, tabs);
                                                }
                                            } else {
                                                this.addValue(enumParam714, tabs);
                                                this.buf.add(" ");
                                                opStr22 = hxsl.Printer.opStr(op);
                                                this.buf.add(opStr22);
                                                this.buf.add(" ");
                                                this.addValue(e2, tabs);
                                            }
                                        } else {
                                            this.addValue(enumParam714, tabs);
                                            this.buf.add(" ");
                                            opStr23 = hxsl.Printer.opStr(op);
                                            this.buf.add(opStr23);
                                            this.buf.add(" ");
                                            this.addValue(e2, tabs);
                                        }
                                    default:
                                        this.addValue(enumParam714, tabs);
                                        this.buf.add(" ");
                                        opStr24 = hxsl.Printer.opStr(op);
                                        this.buf.add(opStr24);
                                        this.buf.add(" ");
                                        this.addValue(e2, tabs);
                                }
                            case 19:
                                if (e.t != hxsl.Type.TInt) {
                                    switch (op) {
                                        case OpAssignOp(_):
                                            var456 = true;
                                        default:
                                            var456 = false;
                                    }
                                    if (var456) {
                                        this.addValue(enumParam714, tabs);
                                        this.buf.add(" = ");
                                    }
                                    this.addExpr({ e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Mod), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: e.p }, [e1, e2]), t: e.t, p: e.p }, tabs);
                                } else {
                                    this.addValue(enumParam714, tabs);
                                    this.buf.add(" ");
                                    opStr25 = hxsl.Printer.opStr(op);
                                    this.buf.add(opStr25);
                                    this.buf.add(" ");
                                    this.addValue(e2, tabs);
                                }
                            default:
                                this.addValue(enumParam714, tabs);
                                this.buf.add(" ");
                                opStr20 = hxsl.Printer.opStr(op);
                                this.buf.add(opStr20);
                                this.buf.add(" ");
                                this.addValue(e2, tabs);
                        }
                    default:
                        this.addValue(enumParam714, tabs);
                        this.buf.add(" ");
                        opStr2 = hxsl.Printer.opStr(op);
                        this.buf.add(opStr2);
                        this.buf.add(" ");
                        this.addValue(e2, tabs);
                }
            case TUnop(op1, e11):
                switch (op1) {
                    case OpIncrement:
                        var13 = "++";
                    case OpDecrement:
                        var13 = "--";
                    case OpNot:
                        var13 = "!";
                    case OpNeg:
                        var13 = "-";
                    case OpNegBits:
                        var13 = "~";
                    default:
                }
                this.buf.add(var13);
                this.addValue(e11, tabs);
            case TVarDecl(enumParam715, init):
                v = enumParam715;
                this.locals.set(v.id, enumParam715);
                if (init != null) {
                    varName3 = this.varName(enumParam715);
                    this.buf.add(varName3);
                    this.buf.add(" = ");
                    this.addValue(init, tabs);
                } else {
                    this.buf.add("/*var*/");
                }
            case TCall(enumParam716, var498):
                var v1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = enumParam716;
                var v1T: hxsl.Type = v1.t;
                var v1P: { var file: String; var max: Int; var min: Int; } = v1.p;
                var v1E2: hxsl.TExprDef = v1.e;
                switch (v1E2) {
                    case TGlobal(enumParam734):
                        if (std.Type.enumIndex(enumParam734) == 51) {
                            if (var498.length == 1) {
                                e1 = var498[0];
                                this.buf.add("clamp(");
                                this.addValue(e1, tabs);
                                this.buf.add(", 0., 1.)");
                            } else {
                                args = var498;
                                v1E = v1.e;
                                switch (v1E) {
                                    case TGlobal(enumParam736):
                                        g = enumParam736;
                                        funName = this.getFunName(enumParam736, var498, e.t);
                                        this.buf.add(funName);
                                    default:
                                        this.addValue(enumParam716, tabs);
                                }
                                this.buf.add("(");
                                first = true;
                                var524 = 0;
                                while (true) {
                                    if (var524 >= args.length) {
                                        break;
                                    }
                                    e2 = args[var524];
                                    var524++;
                                    if (first) {
                                        first = false;
                                    } else {
                                        this.buf.add(", ");
                                    }
                                    this.addValue(e2, tabs);
                                }
                                this.buf.add(")");
                            }
                        } else {
                            args = var498;
                            v1E3 = v1.e;
                            switch (v1E3) {
                                case TGlobal(enumParam737):
                                    g = enumParam737;
                                    funName2 = this.getFunName(enumParam737, var498, e.t);
                                    this.buf.add(funName2);
                                default:
                                    this.addValue(enumParam716, tabs);
                            }
                            this.buf.add("(");
                            first = true;
                            var542 = 0;
                            while (true) {
                                if (var542 >= args.length) {
                                    break;
                                }
                                e2 = args[var542];
                                var542++;
                                if (first) {
                                    first = false;
                                } else {
                                    this.buf.add(", ");
                                }
                                this.addValue(e2, tabs);
                            }
                            this.buf.add(")");
                        }
                    default:
                        args = var498;
                        v1E4 = v1.e;
                        switch (v1E4) {
                            case TGlobal(enumParam735):
                                g = enumParam735;
                                funName3 = this.getFunName(enumParam735, var498, e.t);
                                this.buf.add(funName3);
                            default:
                                this.addValue(enumParam716, tabs);
                        }
                        this.buf.add("(");
                        first = true;
                        var560 = 0;
                        while (true) {
                            if (var560 >= args.length) {
                                break;
                            }
                            e = args[var560];
                            var560++;
                            if (first) {
                                first = false;
                            } else {
                                this.buf.add(", ");
                            }
                            this.addValue(e, tabs);
                        }
                        this.buf.add(")");
                }
            case TSwiz(enumParam717, regs):
                e = enumParam717;
                if (std.Type.enumIndex(e.t) == 3) {
                    var573 = 0;
                    while (true) {
                        if (var573 >= regs.length) {
                            break;
                        }
                        r = regs[var573];
                        var573++;
                        if (r != hxsl.Component.X) {
                            throw "assert";
                        }
                    }
                    regsLength = regs.length;
                    switch (regsLength) {
                        case 1:
                            this.addValue(enumParam717, tabs);
                        case 2:
                            this.decl("vec2 _vec2( float v ) { return vec2(v,v); }");
                            this.buf.add("_vec2(");
                            this.addValue(enumParam717, tabs);
                            this.buf.add(")");
                        case 3:
                            this.decl("vec3 _vec3( float v ) { return vec3(v,v,v); }");
                            this.buf.add("_vec3(");
                            this.addValue(enumParam717, tabs);
                            this.buf.add(")");
                        case 4:
                            this.decl("vec4 _vec4( float v ) { return vec4(v,v,v,v); }");
                            this.buf.add("_vec4(");
                            this.addValue(enumParam717, tabs);
                            this.buf.add(")");
                        default:
                            throw "assert";
                    }
                } else {
                    this.addValue(enumParam717, tabs);
                    this.buf.add(".");
                    var598 = 0;
                    while (true) {
                        if (var598 >= regs.length) {
                            break;
                        }
                        r = regs[var598];
                        var598++;
                        switch (r) {
                            case X:
                                var13 = "x";
                            case Y:
                                var13 = "y";
                            case Z:
                                var13 = "z";
                            case W:
                                var13 = "w";
                        }
                        this.buf.add(var13);
                    }
                }
            case TIf(econd, eif, eelse):
                this.buf.add("if( ");
                this.addValue(econd, tabs);
                this.buf.add(") ");
                this.addExpr(eif, tabs);
                if (eelse != null) {
                    if (!this.isBlock(eif)) {
                        this.buf.add(";");
                    }
                    this.buf.add(" else ");
                    this.addExpr(eelse, tabs);
                }
            case TDiscard:
                this.buf.add("discard");
            case TReturn(enumParam718):
                e = enumParam718;
                if (enumParam718 == null) {
                    this.buf.add("return");
                } else {
                    this.buf.add("return ");
                    this.addValue(enumParam718, tabs);
                }
            case TFor(enumParam720, it, enumParam719):
                loop = enumParam719;
                v = enumParam720;
                this.locals.set(v.id, enumParam720);
                var itE: hxsl.TExprDef = it.e;
                switch (itE) {
                    case TBinop(enumParam738, enumParam740, enumParam739):
                        if (std.Type.enumIndex(enumParam738) == 21) {
                            e2 = enumParam739;
                            e1 = enumParam740;
                            this.buf.add("for(");
                            this.buf.add(v.name + "=");
                            this.addValue(e1, tabs);
                            this.buf.add(";" + v.name + "<");
                            this.addValue(e2, tabs);
                            this.buf.add(";" + v.name + "++) ");
                            this.addBlock(loop, tabs);
                        } else {
                            throw "assert";
                        }
                    default:
                        throw "assert";
                }
            case TContinue:
                this.buf.add("continue");
            case TBreak:
                this.buf.add("break");
            case TArray(enumParam721, index):
                e = enumParam721;
                this.addValue(enumParam721, tabs);
                this.buf.add("[");
                this.addValue(index, tabs);
                this.buf.add("]");
            case TArrayDecl(enumParam722):
                el = cast enumParam722;
                this.buf.add("[");
                first = true;
                var var659: Int = 0;
                while (true) {
                    if (var659 >= el.length) {
                        break;
                    }
                    e = el[var659];
                    var659++;
                    if (first) {
                        first = false;
                    } else {
                        this.buf.add(", ");
                    }
                    this.addValue(e, tabs);
                }
                this.buf.add("]");
            case TSwitch(_, _, _):
                this.buf.add("switch(...)");
            case TWhile(enumParam724, enumParam723, enumParam726):
                loop = enumParam723;
                e = enumParam724;
                if (enumParam726 == false) {
                    tabs = tabs + "\t";
                    this.buf.add("do ");
                    this.addBlock(loop, tabs);
                    this.buf.add(" while( ");
                    this.addValue(e, tabs);
                    this.buf.add(" )");
                } else {
                    this.buf.add("while( ");
                    this.addValue(enumParam724, tabs);
                    this.buf.add(" ) ");
                    this.addBlock(enumParam723, tabs);
                }
            case TMeta(_, _, enumParam725):
                e = enumParam725;
                this.addExpr(enumParam725, tabs);
        }
    }

    public function varName(v: CrashlinkStructs.Rec179): String {
        var get2: Null<Int>;
        var var14: String;
        var var141: String;
        var allNames2: haxe.ds.StringMap<Dynamic>;
        var var37: String;
        var var38: String;
        var exists4: Bool;
        var var142: String;
        if (v.kind == hxsl.VarKind.Output) {
            if (this.isVertex) {
                return "gl_Position";
            }
            if (this.glES != null && cast(this.glES, Float) <= 2.0) {
                if (this.outIndexes == null) {
                    return "gl_FragColor";
                }
                get2 = this.outIndexes.get(v.id);
                if (get2 == null) {
                    var14 = null;
                } else {
                    var14 = Std.string(get2);
                }
                return "gl_FragData[" + var14 + "]";
            }
        }
        var n: String = this.varNames.get(v.id);
        if (n != null) {
            return n;
        }
        var14 = v.name;
        n = var14;
        var exists2: Bool = hxsl.GlslOut.KWDS.exists(n);
        if (exists2) {
            n = "_" + n;
            var141 = n;
        } else {
            var141 = var14;
        }
        var exists3: Bool = this.allNames.exists(var141);
        if (exists3) {
            var k: Int = 2;
            n = var141 + "_";
            while (true) {
                allNames2 = this.allNames;
                var37 = Std.string(k);
                var38 = n + var37;
                exists4 = allNames2.exists(var38);
                if (!exists4) {
                    break;
                }
                k++;
            }
            n = n + k;
            var142 = n;
        } else {
            var142 = var141;
        }
        this.varNames.set(v.id, var142);
        this.allNames.set(var142, v.id);
        return var142;
    }

    public function newLine(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        if (this.isBlock(e)) {
            this.buf.add("\n");
        } else {
            this.buf.add(";\n");
        }
    }

    public function isBlock(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Bool {
        var loop: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TBlock(_):
                return true;
            case TFor(_, _, enumParam16):
                loop = enumParam16;
                return this.isBlock(enumParam16);
            case TWhile(_, enumParam18, enumParam17):
                if (enumParam17 == true) {
                    loop = enumParam18;
                    return this.isBlock(loop);
                }
                return false;
            default:
                return false;
        }
    }

    public function initVar(v: CrashlinkStructs.Rec179): Void {
        var var10: Bool;
        var outIndexes2: haxe.ds.IntMap<Int>;
        var vId: Int;
        var outIndex2: Int;
        var buf2: StringBuf;
        var outIndex3: Int;
        var var3: Int = std.Type.enumIndex(v.kind);
        switch (var3) {
            case 0, 2:
                var vType: hxsl.Type = v.type;
                switch (vType) {
                    case TBuffer(_, _):
                        var10 = true;
                    default:
                        var10 = false;
                }
                if (var10) {
                    this.buf.add("layout(std140) ");
                }
                this.buf.add("uniform ");
            case 1:
                this.buf.add((this.glES != null && cast(this.glES, Float) <= 2.0 ? "attribute " : "in "));
            case 3:
                this.buf.add((this.glES != null && cast(this.glES, Float) <= 2.0 ? "varying " : (this.isVertex ? "out " : "in ")));
            case 4:
            case 5:
                if (this.glES != null && cast(this.glES, Float) <= 2.0) {
                    outIndexes2 = this.outIndexes;
                    vId = v.id;
                    outIndex2 = this.outIndex;
                    this.outIndex = outIndex2 + 1;
                    outIndexes2.set(vId, outIndex2);
                    return;
                }
                if (this.isVertex) {
                    return;
                }
                if (this.glES != null) {
                    buf2 = this.buf;
                    outIndex3 = this.outIndex;
                    this.outIndex = outIndex3 + 1;
                    buf2.add("layout(location=" + outIndex3 + ") ");
                }
                this.buf.add("out ");
            case 6:
                return;
        }
        if (v.qualifiers != null) {
            for (q in v.qualifiers) {
                switch ((q : hxsl.VarQualifier)) {
                    case Precision(p):
                        switch (p) {
                            case Low:
                                this.buf.add("lowp ");
                            case Medium:
                                this.buf.add("mediump ");
                            case High:
                                this.buf.add("highp ");
                        }
                    default:
                }
            }
        }
        this.addVar(v);
        this.buf.add(";\n");
    }

    public function initVars(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }): Void {
        this.outIndex = 0;
        this.uniformBuffer = 0;
        this.outIndexes = new haxe.ds.IntMap<Int>();
        for (v in s.vars) {
            this.initVar(v);
        }
        this.buf.add("\n");
        if (this.outIndex < 2) {
            this.outIndexes = null;
        } else {
            if (!this.isVertex && this.glES != null && cast(this.glES, Float) <= 2.0) {
                this.decl("#extension GL_EXT_draw_buffers : enable");
            }
        }
    }

    public function run(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }): String {
        var var25: ((Dynamic, Dynamic) -> Int);
        var var82: Null<Int>;
        var var83: String;
        var var96: Null<Int>;
        var var97: String;
        this.locals = new haxe.ds.IntMap<Dynamic>();
        this.decls = ([] : Array<String>);
        this.buf = new StringBuf();
        this.exprValues = ([] : Array<String>);
        this.intelDriverFix = true;
        this.decl("precision mediump float;");
        if (s.funs.length != 1) {
            throw "assert";
        }
        var f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } = s.funs[0];
        this.isVertex = f.kind == hxsl.FunctionKind.Vertex;
        this.initVars(s);
        var tmp: StringBuf = this.buf;
        this.buf = new StringBuf();
        this.buf.add("void main(void) {\n");
        var exprE: hxsl.TExprDef = f.expr.e;
        switch (exprE) {
            case TBlock(el):
                for (e1 in el) {
                    this.buf.add("\t");
                    this.addExpr(e1, "\t");
                    this.newLine(e1);
                }
            default:
                this.addExpr(f.expr, "");
        }
        this.buf.add("}");
        this.exprValues.push(this.buf.toString());
        this.buf = tmp;
        var locals: Array<CrashlinkStructs.Rec179> = Lambda.array((this.locals : { function iterator(): { function hasNext(): Bool; function next(): CrashlinkStructs.Rec179; }; }));
        if (((v1, v2) -> Reflect.compare(v1.name, v2.name)) == null) {
            var25 = null;
        } else {
            var25 = (v1, v2) -> Reflect.compare(v1.name, v2.name);
        }
        locals.sort(var25);
        for (v in locals) {
            this.addVar(v);
            this.buf.add(";\n");
        }
        this.buf.add("\n");
        for (e in this.exprValues) {
            this.buf.add(e);
            this.buf.add("\n\n");
        }
        if (this.glES != null) {
            if (cast(this.version, Int) < 100) {
                var82 = 100;
            } else {
                var82 = this.version;
            }
            if (var82 == null) {
                var83 = null;
            } else {
                var83 = Std.string(var82);
            }
            this.decl('#version $var83${(cast(this.version, Int) > 150 ? " es" : "")}');
        } else {
            if (this.version != null) {
                if (cast(this.version, Int) > 150) {
                    var96 = 150;
                } else {
                    var96 = this.version;
                }
                if (var96 == null) {
                    var97 = null;
                } else {
                    var97 = Std.string(var96);
                }
                this.decl("#version " + var97);
            } else {
                this.decl("#version 130");
            }
        }
        this.decls.push(this.buf.toString());
        this.buf = null;
        return this.decls.join("\n");
    }

    public static function __anon_37948(): haxe.ds.StringMap<Dynamic> {
        var stringMap: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        for (k in hxsl.GlslOut.KWD_LIST) {
            stringMap.set(k, true);
        }
        return stringMap;
    }

    public static function __anon_37949(): haxe.ds.EnumValueMap<Dynamic,Dynamic> {
        var n: String;
        var n1: String;
        var m: haxe.ds.EnumValueMap<Dynamic,Dynamic> = new haxe.ds.EnumValueMap<Dynamic,Dynamic>();
        for (g1001 in std.Type.allEnums(hxsl.TGlobal)) {
            n = "" + Std.string(g1001);
            n1 = n.charAt(0).toLowerCase() + n.substr(1, null);
            m.set(g1001, n1);
        }
        m.set(hxsl.TGlobal.ToInt, "int");
        m.set(hxsl.TGlobal.ToFloat, "float");
        m.set(hxsl.TGlobal.ToBool, "bool");
        m.set(hxsl.TGlobal.LReflect, "reflect");
        m.set(hxsl.TGlobal.Mat3x4, "_mat3x4");
        m.set(hxsl.TGlobal.VertexID, "gl_VertexID");
        m.set(hxsl.TGlobal.InstanceID, "gl_InstanceID");
        var g: { function hasNext(): Bool; function next(): String; } = m.iterator();
        while (g.hasNext()) {
            var g1: String = g.next();
            hxsl.GlslOut.KWDS.set(g1, true);
        }
        return m;
    }
}
