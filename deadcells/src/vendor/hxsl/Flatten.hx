package hxsl;

class Flatten {
    public var globals: Array<CrashlinkStructs.Rec179>;
    public var params: Array<CrashlinkStructs.Rec179>;
    public var outVars: Array<CrashlinkStructs.Rec179>;
    public var varMap: haxe.ds.ObjectMap<Dynamic,hxsl.Flatten.Alloc>;
    public var econsts: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
    public var consts: Array<Float>;
    public var allocData: haxe.ds.ObjectMap<Dynamic,Array<Dynamic>>;

    public function new() {
    }

    public function flatten(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }, kind: hxsl.FunctionKind, constsToGlobal: Bool): { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } {
        var vType: hxsl.Type;
        var econsts2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var81: hxsl.Type;
        var var32: hxsl.SizeDecl;
        var var30: String;
        var prefix: String;
        this.globals = ([] : Array<CrashlinkStructs.Rec179>);
        this.params = ([] : Array<CrashlinkStructs.Rec179>);
        this.outVars = ([] : Array<CrashlinkStructs.Rec179>);
        if (constsToGlobal) {
            this.consts = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
            var p: { var file: String; var max: Int; var min: Int; } = s.funs[0].expr.p;
            var gc: CrashlinkStructs.Rec179 = cast { id: hxsl.Ast.Tools.allocVarId(), name: "__consts__", kind: hxsl.VarKind.Global, type: null };
            this.econsts = { e: hxsl.TExprDef.TVar(gc), t: null, p: p };
            var sName: String = s.name;
            var copy2: Array<CrashlinkStructs.Rec179> = cast s.vars.copy();
            var var24: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }> = ([] : Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>);
            for (f in s.funs) {
                var24.push(cast this.mapFun(f, this.mapConsts));
            }
            s = { name: sName, vars: copy2, funs: var24 };
            for (v in s.vars) {
                vType = v.type;
                switch (vType) {
                    case TBytes(_):
                        this.allocConst(255.0, p);
                    default:
                }
            }
            if (this.consts.length > 0) {
                econsts2 = this.econsts;
                var81 = hxsl.Type.TFloat;
                var32 = hxsl.SizeDecl.SConst(this.consts.length);
                gc.type = econsts2.t = hxsl.Type.TArray(var81, var32);
                s.vars.push(gc);
            }
        }
        this.varMap = new haxe.ds.ObjectMap<Dynamic,hxsl.Flatten.Alloc>();
        this.allocData = new haxe.ds.ObjectMap<Dynamic,Array<Dynamic>>();
        for (v in s.vars) {
            this.gatherVar(v);
        }
        switch (kind) {
            case Vertex:
                var30 = "vertex";
                prefix = "vertex";
            case Fragment:
                var30 = "fragment";
                prefix = "fragment";
            default:
                throw "assert";
        }
        this.pack(var30 + "Globals", hxsl.VarKind.Global, this.globals, hxsl.VecType.VFloat);
        this.pack(prefix + "Params", hxsl.VarKind.Param, this.params, hxsl.VecType.VFloat);
        var allVars: Array<CrashlinkStructs.Rec179> = cast this.globals.concat(cast this.params);
        var textures: Array<hxsl.Flatten.Alloc> = cast this.packTextures(prefix + "Textures", allVars, hxsl.Type.TSampler2D).concat(this.packTextures(prefix + "TexturesCube", allVars, hxsl.Type.TSamplerCube)).concat(this.packTextures(prefix + "TexturesArray", allVars, hxsl.Type.TSampler2DArray));
        this.packBuffers(allVars);
        var var123: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }> = ([] : Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>);
        for (f in s.funs) {
            var123.push(cast this.mapFun(f, this.mapExpr));
        }
        var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }> = var123;
        for (t in textures) {
            t.pos = t.pos >> 2;
        }
        return { name: s.name, vars: this.outVars, funs: funs };
    }

    public function mapFun(f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }, mapExpr: (({ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; })): { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } {
        return { kind: f.kind, ret: f.ret, args: f.args, ref: f.ref, expr: mapExpr(f.expr) };
    }

    public function mapExpr(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var v: CrashlinkStructs.Rec179;
        var a: hxsl.Flatten.Alloc;
        var var40: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eindex: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var vp: { var file: String; var max: Int; var min: Int; };
        var eindexE: hxsl.TExprDef;
        var var21: Bool;
        var vType: hxsl.Type;
        var stride: Int;
        var toInt: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var66: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TVar(enumParam83):
                v = enumParam83;
                a = this.varMap.get(enumParam83);
                if (a == null) {
                    var40 = e;
                } else {
                    var40 = this.access(a, v.type, e.p, hxsl.ARead.AIndex(a));
                }
                e = var40;
            case TArray(var41, enumParam84):
                var t2: hxsl.Type = var41.t;
                var e2: hxsl.TExprDef = var41.e;
                switch (e2) {
                    case TVar(enumParam85):
                        eindex = enumParam84;
                        vp = var41.p;
                        v = enumParam85;
                        eindexE = eindex.e;
                        switch (eindexE) {
                            case TConst(CInt(_)):
                                var21 = true;
                            default:
                                var21 = false;
                        }
                        if (!var21) {
                            a = this.varMap.get(v);
                            if (a != null) {
                                vType = v.type;
                                switch (vType) {
                                    case TArray(t, _):
                                        stride = this.varSize(t, a.t);
                                        if (stride == 0 || stride & 3 != 0) {
                                            throw new hxsl.Ast.Error("Dynamic access to an Array which size is not 4 components-aligned is not allowed", e.p);
                                        }
                                        stride = stride >> 2;
                                        eindex = this.mapExpr(eindex);
                                        toInt = { e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.ToInt), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: vp }, [eindex]), t: hxsl.Type.TInt, p: vp };
                                        if (stride == 1) {
                                            var66 = toInt;
                                        } else {
                                            var66 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpMult, toInt, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(stride)), t: hxsl.Type.TInt, p: vp }), t: hxsl.Type.TInt, p: vp };
                                        }
                                        e = this.access(a, t, vp, hxsl.ARead.AOffset(a, stride, var66));
                                    default:
                                        throw "assert";
                                }
                            }
                        } else {
                            e = hxsl.Ast.Tools.map(e, this.mapExpr);
                        }
                    default:
                        e = hxsl.Ast.Tools.map(e, this.mapExpr);
                }
            default:
                e = hxsl.Ast.Tools.map(e, this.mapExpr);
        }
        return this.optimize(e);
    }

    public function mapConsts(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var v1: Int;
        var v: Float;
        var var217: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var220: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t2: hxsl.Type;
        var p4: { var file: String; var max: Int; var min: Int; };
        var e2: hxsl.TExprDef;
        var type2: hxsl.Type;
        var qualifiers2: Array<Dynamic>;
        var parent2: CrashlinkStructs.Rec179;
        var name2: String;
        var id2: Int;
        var var227: Int;
        var t3: hxsl.Type;
        var p2: { var file: String; var max: Int; var min: Int; };
        var e3: hxsl.TExprDef;
        var t5: hxsl.Type;
        var p5: { var file: String; var max: Int; var min: Int; };
        var e5: hxsl.TExprDef;
        var t6: hxsl.Type;
        var p6: { var file: String; var max: Int; var min: Int; };
        var e6: hxsl.TExprDef;
        var t7: hxsl.Type;
        var p7: { var file: String; var max: Int; var min: Int; };
        var e7: hxsl.TExprDef;
        var var295: hxsl.Const;
        var eaT: hxsl.Type;
        var t: hxsl.Type;
        var eaT2: hxsl.Type;
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TConst(c):
                switch (c) {
                    case CInt(enumParam331):
                        v1 = enumParam331;
                        return this.allocConst(enumParam331, e.p);
                    case CFloat(enumParam332):
                        v = enumParam332;
                        return this.allocConst(enumParam332, e.p);
                    default:
                        return e;
                }
            case TGlobal(g):
                switch (g) {
                    case Radians:
                        this.allocConst(Math.PI / 180.0, e.p);
                    case Degrees:
                        this.allocConst(180.0 / Math.PI, e.p);
                    case Exp:
                        this.allocConst(1.4426950408889634, e.p);
                    case Log:
                        this.allocConst(0.6931471805599453, e.p);
                    case Mix:
                        this.allocConst(1.0, e.p);
                    case Pack:
                        this.allocConsts([1.0, 255.0, 65025.0, 16581375.0], e.p);
                        this.allocConsts([0.00392156862745098, 0.00392156862745098, 0.00392156862745098, 0.0], e.p);
                    case Unpack:
                        this.allocConsts([1.0, 0.00392156862745098, 1.5378700499807768e-05, 6.030862941101084e-08], e.p);
                    case PackNormal:
                        this.allocConst(1.0, e.p);
                        this.allocConst(0.5, e.p);
                    case UnpackNormal:
                        this.allocConst(0.5, e.p);
                    case ScreenToUv:
                        this.allocConsts([0.5, 0.5], e.p);
                        this.allocConsts([0.5, -0.5], e.p);
                    case UvToScreen:
                        this.allocConsts([2.0, -2.0], e.p);
                        this.allocConsts([-1.0, 1.0], e.p);
                    default:
                }
                return hxsl.Ast.Tools.map(e, this.mapConsts);
            case TBinop(enumParam330, _, var198):
                if (std.Type.enumIndex(enumParam330) == 1 && std.Type.enumIndex(var198.t) == 8) {
                    this.allocConst(1.0, e.p);
                }
                return hxsl.Ast.Tools.map(e, this.mapConsts);
            case TCall(var205, var21):
                var t4: hxsl.Type = var205.t;
                var p3: { var file: String; var max: Int; var min: Int; } = var205.p;
                var e4: hxsl.TExprDef = var205.e;
                if (e4.match(hxsl.TExprDef.TGlobal(hxsl.TGlobal.Vec4)) && var21.length == 2) {
                    var217 = var21[1];
                    var220 = var21[0];
                    t2 = var220.t;
                    p4 = var220.p;
                    e2 = var220.e;
                    switch (e2) {
                        case TVar(var27):
                            type2 = var27.type;
                            qualifiers2 = var27.qualifiers;
                            parent2 = var27.parent;
                            name2 = var27.name;
                            id2 = var27.id;
                            var227 = std.Type.enumIndex(var27.kind);
                            switch (var227) {
                                case 0:
                                    switch (t2) {
                                        case TVec(3, VFloat):
                                            t3 = var217.t;
                                            p2 = var217.p;
                                            e3 = var217.e;
                                            switch (e3) {
                                                case TConst(var6):
                                                    switch (var6) {
                                                        case CInt(1):
                                                            return e;
                                                        default:
                                                    }
                                                default:
                                            }
                                        default:
                                    }
                                case 1:
                                    switch (t2) {
                                        case TVec(3, VFloat):
                                            t5 = var217.t;
                                            p5 = var217.p;
                                            e5 = var217.e;
                                            switch (e5) {
                                                case TConst(var251):
                                                    switch (var251) {
                                                        case CInt(1):
                                                            return e;
                                                        default:
                                                    }
                                                default:
                                            }
                                        default:
                                    }
                                case 2:
                                    switch (t2) {
                                        case TVec(3, VFloat):
                                            t6 = var217.t;
                                            p6 = var217.p;
                                            e6 = var217.e;
                                            switch (e6) {
                                                case TConst(var268):
                                                    switch (var268) {
                                                        case CInt(1):
                                                            return e;
                                                        default:
                                                    }
                                                default:
                                            }
                                        default:
                                    }
                                case 3:
                                    switch (t2) {
                                        case TVec(3, VFloat):
                                            t7 = var217.t;
                                            p7 = var217.p;
                                            e7 = var217.e;
                                            switch (e7) {
                                                case TConst(var285):
                                                    switch (var285) {
                                                        case CInt(1):
                                                            return e;
                                                        default:
                                                    }
                                                default:
                                            }
                                        default:
                                    }
                            }
                        default:
                    }
                }
                return hxsl.Ast.Tools.map(e, this.mapConsts);
            case TArray(ea, eindex):
                var eindexT: hxsl.Type = eindex.t;
                var eindexP: { var file: String; var max: Int; var min: Int; } = eindex.p;
                var eindexE: hxsl.TExprDef = eindex.e;
                if (std.Type.enumIndex(eindexE) == 0) {
                    var295 = (std.Type.enumParameters(eindexE)[0] : hxsl.Const);
                    switch (var295) {
                        case CInt(_):
                            return { e: hxsl.TExprDef.TArray(this.mapConsts(ea), eindex), t: e.t, p: e.p };
                        default:
                    }
                    eaT = ea.t;
                    switch (eaT) {
                        case TArray(enumParam333, _):
                            t = enumParam333;
                            this.allocConst(this.varSize(enumParam333, hxsl.VecType.VFloat) >> 2, e.p);
                        default:
                    }
                } else {
                    eaT2 = ea.t;
                    switch (eaT2) {
                        case TArray(enumParam334, _):
                            t = enumParam334;
                            this.allocConst(this.varSize(enumParam334, hxsl.VecType.VFloat) >> 2, e.p);
                        default:
                    }
                }
                return hxsl.Ast.Tools.map(e, this.mapConsts);
            default:
                return hxsl.Ast.Tools.map(e, this.mapConsts);
        }
    }

    public function allocConst(v: Float, p: { var file: String; var max: Int; var min: Int; }): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var index: Int = this.consts.indexOf(v, null);
        if (index < 0) {
            index = this.consts.length;
            this.consts.push(v);
        }
        return { e: hxsl.TExprDef.TArray(this.econsts, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index)), t: hxsl.Type.TInt, p: p }), t: hxsl.Type.TFloat, p: p };
    }

    public function allocConsts(va: Array<Float>, p: { var file: String; var max: Int; var min: Int; }): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var found: Bool;
        var vaLength: Int;
        var pad: Int = va.length - 1 & 3;
        var index: Int = -1;
        var var37: Int = this.consts.length - (va.length - 1);
        for (i in 0...var37) {
            if (i >> 2 != i + pad >> 2) {
                continue;
            }
            found = true;
            vaLength = va.length;
            for (j in 0...vaLength) {
                if (this.consts[i + j] != va[j]) {
                    found = false;
                    break;
                }
            }
            if (found) {
                index = i;
                break;
            }
        }
        if (index < 0) {
            while (this.consts.length >> 2 != this.consts.length + pad >> 2) {
                this.consts.push(0.0);
            }
            index = this.consts.length;
            for (v in va) {
                this.consts.push(v);
            }
        }
        var vaLength2: Int = va.length;
        switch (vaLength2) {
            case 1:
                return { e: hxsl.TExprDef.TArray(this.econsts, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index)), t: hxsl.Type.TInt, p: p }), t: hxsl.Type.TFloat, p: p };
            case 2:
                var var77: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Vec2), t: hxsl.Type.TVoid, p: p };
                var var29: hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = new hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>(2);
                var econsts2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.econsts;
                var var32: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index)), t: hxsl.Type.TInt, p: p };
                var29[0] = cast { e: hxsl.TExprDef.TArray(econsts2, var32), t: hxsl.Type.TFloat, p: p };
                var econsts3: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.econsts;
                var var90: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index + 1)), t: hxsl.Type.TInt, p: p };
                var29[1] = cast { e: hxsl.TExprDef.TArray(econsts3, var90), t: hxsl.Type.TFloat, p: p };
                return { e: hxsl.TExprDef.TCall(var77, cast hl.types.ArrayObj.alloc(var29)), t: hxsl.Type.TVec(2, hxsl.VecType.VFloat), p: p };
            case 3:
                var var103: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Vec3), t: hxsl.Type.TVoid, p: p };
                var var109: hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = new hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>(3);
                var econsts4: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.econsts;
                var var112: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index)), t: hxsl.Type.TInt, p: p };
                var109[0] = cast { e: hxsl.TExprDef.TArray(econsts4, var112), t: hxsl.Type.TFloat, p: p };
                var econsts5: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.econsts;
                var var121: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index + 1)), t: hxsl.Type.TInt, p: p };
                var109[1] = cast { e: hxsl.TExprDef.TArray(econsts5, var121), t: hxsl.Type.TFloat, p: p };
                var econsts6: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.econsts;
                var var132: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index + 2)), t: hxsl.Type.TInt, p: p };
                var109[2] = cast { e: hxsl.TExprDef.TArray(econsts6, var132), t: hxsl.Type.TFloat, p: p };
                return { e: hxsl.TExprDef.TCall(var103, cast hl.types.ArrayObj.alloc(var109)), t: hxsl.Type.TVec(3, hxsl.VecType.VFloat), p: p };
            case 4:
                var var147: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Vec4), t: hxsl.Type.TVoid, p: p };
                var var153: hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = new hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>(4);
                var econsts7: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.econsts;
                var var156: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index)), t: hxsl.Type.TInt, p: p };
                var153[0] = cast { e: hxsl.TExprDef.TArray(econsts7, var156), t: hxsl.Type.TFloat, p: p };
                var econsts8: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.econsts;
                var var165: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index + 1)), t: hxsl.Type.TInt, p: p };
                var153[1] = cast { e: hxsl.TExprDef.TArray(econsts8, var165), t: hxsl.Type.TFloat, p: p };
                var econsts9: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.econsts;
                var var176: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index + 3)), t: hxsl.Type.TInt, p: p };
                var153[2] = cast { e: hxsl.TExprDef.TArray(econsts9, var176), t: hxsl.Type.TFloat, p: p };
                var econsts10: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.econsts;
                var var187: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(index + 4)), t: hxsl.Type.TInt, p: p };
                var153[3] = cast { e: hxsl.TExprDef.TArray(econsts10, var187), t: hxsl.Type.TFloat, p: p };
                return { e: hxsl.TExprDef.TCall(var147, cast hl.types.ArrayObj.alloc(var153)), t: hxsl.Type.TVec(4, hxsl.VecType.VFloat), p: p };
            default:
                throw "assert";
        }
    }

    public function access(a: hxsl.Flatten.Alloc, t: hxsl.Type, pos: { var file: String; var max: Int; var min: Int; }, acc: hxsl.ARead): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = null;
        var var62: Int;
        var var63: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var size: Int;
        var var106: Int;
        var var107: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var sw: Array<hxsl.Component>;
        var var33: Array<Dynamic>;
        var aPos: Int;
        var size1: Int;
        var var1110: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var14: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = null;
        var var17: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = null;
        var var12: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = null;
        var var234: Int;
        var var277: Int;
        var var321: Int;
        var var323: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var368: Int;
        var var370: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var1111: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var427: Int;
        var var472: Int;
        var var474: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var520: Int;
        var var522: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t1: hxsl.Type;
        var len: Int;
        var stride: Int;
        var earr: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var aG: CrashlinkStructs.Rec179;
        var aT: hxsl.VecType;
        var aPos2: Int;
        var a1: hxsl.Flatten.Alloc;
        var var592: Int;
        var var594: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var643: Int;
        var var645: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var675: Array<Dynamic>;
        var aPos3: Int;
        switch (t) {
            case TMat3:
                var access2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.access(a, hxsl.Type.TMat3x4, pos, acc);
                return { e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Mat3), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: pos }, [access2]), t: hxsl.Type.TMat3, p: pos };
            case TMat4:
                var var210: hxsl.TExprDef = hxsl.TExprDef.TGlobal(hxsl.TGlobal.Mat4);
                var var215: hxsl.Type = hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>));
                switch (acc) {
                    case AIndex(var217):
                        var14 = { e: hxsl.TExprDef.TVar(var217.g), t: var217.g.type, p: pos };
                        var17 = { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var217.pos >> 2)), t: hxsl.Type.TInt, p: pos };
                        var1110 = { e: hxsl.TExprDef.TArray(var14, var17), t: hxsl.Type.TVec(4, var217.t), p: pos };
                    case AOffset(var231, _, enumParam755):
                        var12 = enumParam755;
                        var234 = var231.pos >> 2;
                        if (var234 == 0) {
                            var14 = enumParam755;
                        } else {
                            var14 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, enumParam755, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var234)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                        }
                        var1110 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var231.g), t: var231.g.type, p: pos }, var14), t: hxsl.Type.TVec(4, var231.t), p: pos };
                    default:
                        var1110 = e;
                }
                switch (acc) {
                    case AIndex(var253):
                        var17 = { e: hxsl.TExprDef.TVar(var253.g), t: var253.g.type, p: pos };
                        var12 = { e: hxsl.TExprDef.TArray(var17, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt((var253.pos >> 2) + 1)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var253.t), p: pos };
                    case AOffset(var272, _, enumParam756):
                        var14 = enumParam756;
                        var277 = (var272.pos >> 2) + 1;
                        if (var277 == 0) {
                            var17 = enumParam756;
                        } else {
                            var17 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, enumParam756, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var277)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                        }
                        var12 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var272.g), t: var272.g.type, p: pos }, var17), t: hxsl.Type.TVec(4, var272.t), p: pos };
                }
                switch (acc) {
                    case AIndex(var296):
                        var14 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var296.g), t: var296.g.type, p: pos }, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt((var296.pos >> 2) + 2)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var296.t), p: pos };
                    case AOffset(var316, _, enumParam757):
                        var17 = enumParam757;
                        var321 = (var316.pos >> 2) + 2;
                        if (var321 == 0) {
                            var323 = enumParam757;
                        } else {
                            var323 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, enumParam757, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var321)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                        }
                        var14 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var316.g), t: var316.g.type, p: pos }, var323), t: hxsl.Type.TVec(4, var316.t), p: pos };
                }
                switch (acc) {
                    case AIndex(var341):
                        var17 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var341.g), t: var341.g.type, p: pos }, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt((var341.pos >> 2) + 3)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var341.t), p: pos };
                    case AOffset(var363, _, var361):
                        var368 = (var363.pos >> 2) + 3;
                        if (var368 == 0) {
                            var370 = var361;
                        } else {
                            var370 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, var361, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var368)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                        }
                        var17 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var363.g), t: var363.g.type, p: pos }, var370), t: hxsl.Type.TVec(4, var363.t), p: pos };
                }
                return { e: hxsl.TExprDef.TCall({ e: var210, t: var215, p: pos }, [var1110, var12, var14, var17]), t: hxsl.Type.TMat4, p: pos };
            case TMat3x4:
                var var400: hxsl.TExprDef = hxsl.TExprDef.TGlobal(hxsl.TGlobal.Mat3x4);
                var var405: hxsl.Type = hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>));
                switch (acc) {
                    case AIndex(var407):
                        var14 = { e: hxsl.TExprDef.TVar(var407.g), t: var407.g.type, p: pos };
                        var1111 = { e: hxsl.TExprDef.TArray(var14, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var407.pos >> 2)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var407.t), p: pos };
                    case AOffset(var424, _, enumParam758):
                        var12 = enumParam758;
                        var427 = var424.pos >> 2;
                        if (var427 == 0) {
                            var14 = enumParam758;
                        } else {
                            var14 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, enumParam758, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var427)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                        }
                        var1111 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var424.g), t: var424.g.type, p: pos }, var14), t: hxsl.Type.TVec(4, var424.t), p: pos };
                    default:
                        var1111 = e;
                }
                switch (acc) {
                    case AIndex(var447):
                        var12 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var447.g), t: var447.g.type, p: pos }, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt((var447.pos >> 2) + 1)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var447.t), p: pos };
                    case AOffset(var467, _, enumParam759):
                        var14 = enumParam759;
                        var472 = (var467.pos >> 2) + 1;
                        if (var472 == 0) {
                            var474 = enumParam759;
                        } else {
                            var474 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, enumParam759, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var472)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                        }
                        var12 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var467.g), t: var467.g.type, p: pos }, var474), t: hxsl.Type.TVec(4, var467.t), p: pos };
                }
                switch (acc) {
                    case AIndex(var493):
                        var14 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var493.g), t: var493.g.type, p: pos }, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt((var493.pos >> 2) + 2)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var493.t), p: pos };
                    case AOffset(var515, _, var513):
                        var520 = (var515.pos >> 2) + 2;
                        if (var520 == 0) {
                            var522 = var513;
                        } else {
                            var522 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, var513, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var520)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                        }
                        var14 = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var515.g), t: var515.g.type, p: pos }, var522), t: hxsl.Type.TVec(4, var515.t), p: pos };
                }
                return { e: hxsl.TExprDef.TCall({ e: var400, t: var405, p: pos }, [var1111, var12, var14]), t: hxsl.Type.TMat3x4, p: pos };
            case TArray(enumParam752, var43):
                switch (var43) {
                    case SConst(enumParam760):
                        t1 = enumParam752;
                        len = enumParam760;
                        stride = Std.int(a.size / len);
                        earr = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                        for (i in 0...len) {
                            aG = a.g;
                            aT = a.t;
                            aPos2 = a.pos;
                            a1 = new hxsl.Flatten.Alloc(aG, aT, a.pos + stride * i, stride);
                            earr.push(cast this.access(a1, t1, pos, hxsl.ARead.AIndex(a1)));
                        }
                        return { e: hxsl.TExprDef.TArrayDecl(earr), t: t1, p: pos };
                    default:
                }
                if (hxsl.Ast.Tools.isSampler(t)) {
                    switch (acc) {
                        case AIndex(var569):
                            e = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var569.g), t: var569.g.type, p: pos }, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var569.pos >> 2)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var569.t), p: pos };
                        case AOffset(var589, _, var587):
                            var592 = var589.pos >> 2;
                            if (var592 == 0) {
                                var594 = var587;
                            } else {
                                var594 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, var587, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var592)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                            }
                            e = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var589.g), t: var589.g.type, p: pos }, var594), t: hxsl.Type.TVec(4, var589.t), p: pos };
                    }
                    e.t = t;
                    return e;
                }
                size = this.varSize(t, a.t);
                if (size > 4) {
                    return cast hxsl.Ast.Error.t("Access not supported for " + hxsl.Ast.Tools.toString(t), null);
                }
                switch (acc) {
                    case AIndex(var620):
                        e = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var620.g), t: var620.g.type, p: pos }, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var620.pos >> 2)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var620.t), p: pos };
                    case AOffset(var640, _, var638):
                        var643 = var640.pos >> 2;
                        if (var643 == 0) {
                            var645 = var638;
                        } else {
                            var645 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, var638, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var643)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                        }
                        e = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var640.g), t: var640.g.type, p: pos }, var645), t: hxsl.Type.TVec(4, var640.t), p: pos };
                }
                if (size == 4) {
                    if (a.pos & 3 != 0) {
                        throw "assert";
                    }
                } else {
                    sw = ([] : Array<hxsl.Component>);
                    for (i in 0...size) {
                        var675 = hxsl.Ast.Tools.SWIZ;
                        aPos3 = a.pos;
                        sw.push(var675[i + (a.pos & 3)]);
                    }
                    e = { e: hxsl.TExprDef.TSwiz(e, sw), t: t, p: pos };
                }
                switch (t) {
                    case TInt:
                        e.t = hxsl.Type.TFloat;
                        e = { e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.ToInt), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: pos }, [e]), t: t, p: pos };
                    case TVec(enumParam762, enumParam761):
                        if (std.Type.enumIndex(enumParam761) == 0) {
                            size1 = enumParam762;
                            e.t = hxsl.Type.TVec(size1, hxsl.VecType.VFloat);
                            e = { e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal([hxsl.TGlobal.IVec2, hxsl.TGlobal.IVec3, hxsl.TGlobal.IVec4][size1 - 2]), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: pos }, [e]), t: t, p: pos };
                        }
                    default:
                }
                return e;
            default:
                if (hxsl.Ast.Tools.isSampler(t)) {
                    switch (acc) {
                        case AIndex(var10):
                            e = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var10.g), t: var10.g.type, p: pos }, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var10.pos >> 2)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var10.t), p: pos };
                        case AOffset(var60, _, var58):
                            var62 = var60.pos >> 2;
                            if (var62 == 0) {
                                var63 = var58;
                            } else {
                                var63 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, var58, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var62)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                            }
                            e = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var60.g), t: var60.g.type, p: pos }, var63), t: hxsl.Type.TVec(4, var60.t), p: pos };
                    }
                    e.t = t;
                    return e;
                }
                size = this.varSize(t, a.t);
                if (size > 4) {
                    return cast hxsl.Ast.Error.t("Access not supported for " + hxsl.Ast.Tools.toString(t), null);
                }
                switch (acc) {
                    case AIndex(var83):
                        e = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var83.g), t: var83.g.type, p: pos }, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var83.pos >> 2)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TVec(4, var83.t), p: pos };
                    case AOffset(var103, _, var101):
                        var106 = var103.pos >> 2;
                        if (var106 == 0) {
                            var107 = var101;
                        } else {
                            var107 = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAdd, var101, { e: hxsl.TExprDef.TConst(hxsl.Const.CInt(var106)), t: hxsl.Type.TInt, p: pos }), t: hxsl.Type.TInt, p: pos };
                        }
                        e = { e: hxsl.TExprDef.TArray({ e: hxsl.TExprDef.TVar(var103.g), t: var103.g.type, p: pos }, var107), t: hxsl.Type.TVec(4, var103.t), p: pos };
                }
                if (size == 4) {
                    if (a.pos & 3 != 0) {
                        throw "assert";
                    }
                } else {
                    sw = ([] : Array<hxsl.Component>);
                    for (i in 0...size) {
                        var33 = hxsl.Ast.Tools.SWIZ;
                        aPos = a.pos;
                        sw.push(var33[i + (a.pos & 3)]);
                    }
                    e = { e: hxsl.TExprDef.TSwiz(e, sw), t: t, p: pos };
                }
                switch (t) {
                    case TInt:
                        e.t = hxsl.Type.TFloat;
                        e = { e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.ToInt), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: pos }, [e]), t: t, p: pos };
                    case TVec(enumParam754, enumParam753):
                        if (std.Type.enumIndex(enumParam753) == 0) {
                            size1 = enumParam754;
                            e.t = hxsl.Type.TVec(size1, hxsl.VecType.VFloat);
                            e = { e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal([hxsl.TGlobal.IVec2, hxsl.TGlobal.IVec3, hxsl.TGlobal.IVec4][size1 - 2]), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: pos }, [e]), t: t, p: pos };
                        }
                    default:
                }
                return e;
        }
    }

    public function optimize(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var var8: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t3: hxsl.Type;
        var p3: { var file: String; var max: Int; var min: Int; };
        var e3: hxsl.TExprDef;
        var t4: hxsl.Type;
        var p4: { var file: String; var max: Int; var min: Int; };
        var e4: hxsl.TExprDef;
        var args: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var rem: Int;
        var size: Int;
        var t: hxsl.Type;
        var varSize2: Int;
        var i: Int;
        var eE2: hxsl.TExprDef;
        var emat: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t6: hxsl.Type;
        var p6: { var file: String; var max: Int; var min: Int; };
        var e6: hxsl.TExprDef;
        var var33: hxsl.Const;
        var el: Array<Dynamic>;
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TCall(var3, var6):
                var t2: hxsl.Type = var3.t;
                var p2: { var file: String; var max: Int; var min: Int; } = var3.p;
                var e2: hxsl.TExprDef = var3.e;
                if (e2.match(hxsl.TExprDef.TGlobal(hxsl.TGlobal.Mat3x4)) && var6.length == 1) {
                    var8 = var6[0];
                    t3 = var8.t;
                    p3 = var8.p;
                    e3 = var8.e;
                    switch (e3) {
                        case TCall(var17, enumParam92):
                            t4 = var17.t;
                            p4 = var17.p;
                            e4 = var17.e;
                            switch (e4) {
                                case TGlobal(Mat4):
                                    args = cast enumParam92;
                                    rem = 0;
                                    size = 0;
                                    while (size < 4) {
                                        t = args[args.length - 1 - rem].t;
                                        varSize2 = this.varSize(t, hxsl.VecType.VFloat);
                                        size += varSize2;
                                        rem++;
                                    }
                                    if (size == 4) {
                                        i = 0;
                                        while (i < rem) {
                                            i++;
                                            args.pop();
                                        }
                                        eE2 = e.e;
                                        switch (eE2) {
                                            case TCall(e1, _):
                                                emat = e1;
                                            default:
                                                throw "assert";
                                        }
                                        return { e: hxsl.TExprDef.TCall(emat, args), t: e.t, p: e.p };
                                    }
                                default:
                            }
                        default:
                    }
                }
            case TArray(var64, var63):
                var t5: hxsl.Type = var64.t;
                var p5: { var file: String; var max: Int; var min: Int; } = var64.p;
                var e5: hxsl.TExprDef = var64.e;
                switch (e5) {
                    case TArrayDecl(enumParam93):
                        t6 = var63.t;
                        p6 = var63.p;
                        e6 = var63.e;
                        if (std.Type.enumIndex(e6) == 0) {
                            var33 = (std.Type.enumParameters(e6)[0] : hxsl.Const);
                            switch (var33) {
                                case CInt(enumParam94):
                                    el = enumParam93;
                                    i = enumParam94;
                                    if (i >= 0 && i < el.length) {
                                        return el[i];
                                    }
                                    hxsl.Ast.Error.t("Reading outside array bounds", e.p);
                                default:
                            }
                        }
                    default:
                }
            default:
        }
        return e;
    }

    public function packTextures(name: String, vars: Array<CrashlinkStructs.Rec179>, t: hxsl.Type): Array<hxsl.Flatten.Alloc> {
        var vType: hxsl.Type;
        var var18: Bool;
        var a: hxsl.Flatten.Alloc;
        var alloc: Array<hxsl.Flatten.Alloc> = new Array();
        var g: CrashlinkStructs.Rec179 = cast { id: hxsl.Ast.Tools.allocVarId(), name: name, type: t, kind: hxsl.VarKind.Param };
        for (v in vars) {
            if (v.type != t) {
                if (t == hxsl.Type.TSampler2D) {
                    vType = v.type;
                    switch (vType) {
                        case TChannel(_):
                            var18 = true;
                        default:
                            var18 = false;
                    }
                } else {
                    var18 = false;
                }
                if (!var18) {
                    continue;
                }
            }
            a = new hxsl.Flatten.Alloc(g, null, alloc.length << 2, 1);
            a.v = v;
            this.varMap.set(v, a);
            alloc.push(a);
        }
        g.type = hxsl.Type.TArray(t, hxsl.SizeDecl.SConst(alloc.length));
        if (alloc.length > 0) {
            this.outVars.push(g);
            this.allocData.set(g, alloc);
        }
        return alloc;
    }

    public function packBuffers(vars: Array<CrashlinkStructs.Rec179>): Void {
        var vType: hxsl.Type;
        var var18: Bool;
        var a: hxsl.Flatten.Alloc;
        var alloc: Array<hxsl.Flatten.Alloc> = new Array();
        var g: CrashlinkStructs.Rec179 = cast { id: hxsl.Ast.Tools.allocVarId(), name: "buffers", type: hxsl.Type.TVoid, kind: hxsl.VarKind.Param };
        for (v in vars) {
            vType = v.type;
            switch (vType) {
                case TBuffer(_, _):
                    var18 = true;
                default:
                    var18 = false;
            }
            if (var18) {
                a = new hxsl.Flatten.Alloc(g, null, alloc.length, 1);
                a.v = v;
                alloc.push(a);
                this.outVars.push(v);
            }
        }
        g.type = hxsl.Type.TArray(hxsl.Type.TBuffer(hxsl.Type.TVoid, hxsl.SizeDecl.SConst(0)), hxsl.SizeDecl.SConst(alloc.length));
        this.allocData.set(g, alloc);
    }

    public function pack(name: String, kind: hxsl.VarKind, vars: Array<CrashlinkStructs.Rec179>, t: hxsl.VecType): CrashlinkStructs.Rec179 {
        var vType: hxsl.Type;
        var var22: Bool;
        var size: Int;
        var best: hxsl.Flatten.Alloc;
        var a: hxsl.Flatten.Alloc;
        var free: Int;
        var i: Int;
        var var57: Int;
        var alloc: Array<hxsl.Flatten.Alloc> = new Array();
        var apos: Int = 0;
        var g: CrashlinkStructs.Rec179 = cast { id: hxsl.Ast.Tools.allocVarId(), name: name, type: hxsl.Type.TVec(0, t), kind: kind };
        for (v in vars) {
            if (!hxsl.Ast.Tools.isSampler(v.type)) {
                vType = v.type;
                switch (vType) {
                    case TBuffer(_, _):
                        var22 = true;
                    default:
                        var22 = false;
                }
            } else {
                var22 = true;
            }
            if (var22) {
                continue;
            }
            size = this.varSize(v.type, t);
            best = null;
            var a: hxsl.Flatten.Alloc = null;
            for (a_it in alloc) {
                a = a_it;
                if (a.v == null && a.size >= size && (best == null || a.size < best.size)) {
                    best = a;
                }
            }
            if (best != null) {
                free = best.size - size;
                if (free > 0) {
                    i = alloc.indexOf(best, null);
                    a = new hxsl.Flatten.Alloc(g, t, best.pos + size, free);
                    alloc.insert(i + 1, a);
                    best.size = size;
                }
                best.v = v;
                this.varMap.set(v, best);
            } else {
                a = new hxsl.Flatten.Alloc(g, t, apos, size);
                apos += size;
                a.v = v;
                this.varMap.set(v, a);
                alloc.push(a);
                var57 = ((4 - size % 4) : Int) % 4;
                if (var57 > 0) {
                    a = new hxsl.Flatten.Alloc(g, t, apos, var57);
                    apos += var57;
                    alloc.push(a);
                }
            }
        }
        g.type = hxsl.Type.TArray(hxsl.Type.TVec(4, t), hxsl.SizeDecl.SConst(apos >> 2));
        if (apos > 0) {
            this.outVars.push(g);
            this.allocData.set(g, alloc);
        }
        return g;
    }

    public function varSize(v: hxsl.Type, t: hxsl.VecType): Int {
        var n: Int;
        var at: hxsl.Type;
        switch (v) {
            case TInt, TFloat:
            case TVec(enumParam48, t2):
                n = enumParam48;
                if (t == t2) {
                    return enumParam48;
                }
                throw hxsl.Ast.Tools.toString(v) + " size unknown for type " + Std.string(t);
            case TMat3, TMat3x4:
                if (t == hxsl.VecType.VFloat) {
                    return 12;
                }
                throw hxsl.Ast.Tools.toString(v) + " size unknown for type " + Std.string(t);
            case TMat4:
                if (t == hxsl.VecType.VFloat) {
                    return 16;
                }
                throw hxsl.Ast.Tools.toString(v) + " size unknown for type " + Std.string(t);
            case TArray(enumParam49, var10):
                switch (var10) {
                    case SConst(enumParam50):
                        at = enumParam49;
                        n = enumParam50;
                        return this.varSize(at, t) * n;
                    default:
                }
                throw hxsl.Ast.Tools.toString(v) + " size unknown for type " + Std.string(t);
            default:
                throw hxsl.Ast.Tools.toString(v) + " size unknown for type " + Std.string(t);
        }
        if (t == hxsl.VecType.VFloat) {
            return 1;
        }
        throw hxsl.Ast.Tools.toString(v) + " size unknown for type " + Std.string(t);
    }

    public function gatherVar(v: CrashlinkStructs.Rec179): Void {
        var vType: hxsl.Type = v.type;
        switch (vType) {
            case TStruct(vl):
                for (v1 in vl) {
                    this.gatherVar(v1);
                }
            default:
                var var16: Int = std.Type.enumIndex(v.kind);
                switch (var16) {
                    case 0:
                        if (hxsl.Ast.Tools.hasQualifier(v, hxsl.VarQualifier.PerObject)) {
                            this.params.push(v);
                        } else {
                            this.globals.push(v);
                        }
                    case 2:
                        this.params.push(v);
                    default:
                        this.outVars.push(v);
                }
        }
    }
}

@:native("hxsl._Flatten.Alloc")
class Alloc {
    public var t: hxsl.VecType;
    public var pos: Int;
    public var size: Int;
    public var g: CrashlinkStructs.Rec179;
    public var v: CrashlinkStructs.Rec179;

    public function new(g: CrashlinkStructs.Rec179, t: hxsl.VecType, pos: Int, size: Int) {
        this.g = g;
        this.t = t;
        this.pos = pos;
        this.size = size;
    }
}

private enum __ClosureCtx_17286 {
    Ctx(arg0: hxsl.SharedShader, arg1: haxe.ds.StringMap<Dynamic>);
}

private enum __ClosureCtx_17289 {
    Ctx(arg0: { var file: String; var max: Int; var min: Int; }, arg1: haxe.ds.StringMap<Dynamic>, arg2: hxsl.Type, arg3: ((hxsl.TGlobal, Int, Array<Dynamic>, ((hxsl.Output, Int) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; })) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }), arg4: ((String, hxsl.Type, CrashlinkStructs.Rec179) -> CrashlinkStructs.Rec179), arg5: Array<Dynamic>);
}

private enum __ClosureCtx_17293 {
    Ctx(arg0: hxsl.SharedShader, arg1: { var file: String; var max: Int; var min: Int; }, arg2: Array<Int>, arg3: hxsl.Type, arg4: Array<Dynamic>);
}

private enum __ClosureCtx_17296 {
    Ctx(arg0: hxsl.SharedShader, arg1: { var file: String; var max: Int; var min: Int; }, arg2: ((hxsl.Output) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }));
}

class Cache {
    public static var INST: hxsl.Flatten.Cache;

    public var linkCache: hxsl.Cache.SearchMap;
    public var linkShaders: haxe.ds.StringMap<hxsl.Shader>;
    public var byID: haxe.ds.StringMap<hxsl.RuntimeShader>;
    public var constsToGlobal: Bool;

    public function new() {
        this.constsToGlobal = false;
        this.linkCache = new hxsl.Cache.SearchMap();
        this.linkShaders = new haxe.ds.StringMap<hxsl.Shader>();
        this.byID = new haxe.ds.StringMap<hxsl.RuntimeShader>();
    }

    public static function set(c: hxsl.Flatten.Cache): Void {
        hxsl.Flatten.Cache.INST = c;
    }

    public static function get(): hxsl.Flatten.Cache {
        var c: hxsl.Flatten.Cache = hxsl.Flatten.Cache.INST;
        if (c == null) {
            c = new hxsl.Flatten.Cache();
            hxsl.Flatten.Cache.INST = c;
        }
        return c;
    }

    public function getLinkShader(vars: Array<hxsl.Output>): hxsl.Shader {
        var key: String = vars.join(",");
        var shader_: hxsl.Shader = this.linkShaders.get(key);
        if (shader_ != null) {
            return shader_;
        }
        var s: hxsl.SharedShader = new hxsl.SharedShader("");
        var id: String = haxe.crypto.Md5.encode(vars.join(":")).substr(0, 8);
        s.data = { name: "shaderLinker_" + id, vars: ([] : Array<CrashlinkStructs.Rec179>), funs: ([] : Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>) };
        var pos: { var file: String; var max: Int; var min: Int; } = null;
        var outVars: haxe.ds.StringMap<Dynamic> = new haxe.ds.StringMap<Dynamic>();
        var outputCount: Array<Int> = [0];
        var tvec4: hxsl.Type = hxsl.Type.TVec(4, hxsl.VecType.VFloat);
        var makeVec: ((hxsl.TGlobal, Int, Array<Dynamic>, ((hxsl.Output, Int) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; })) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }) = function(g: hxsl.TGlobal, size: Int, args: Array<Dynamic>, makeOutExpr): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eT: hxsl.Type;
        var out: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
        var rem: Int = size;
        var argsLength: Int = args.length;
        for (i in 0...argsLength) {
            e = makeOutExpr(args[args.length - 1 - i], rem - (args.length - 1 - i));
            eT = e.t;
            rem -= hxsl.Ast.Tools.size(e.t);
            out.unshift(e);
        }
        return { e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(g), t: hxsl.Type.TVoid, p: pos }, cast out), t: hxsl.Type.TVec(size, hxsl.VecType.VFloat), p: pos };
    };
        var makeVar: ((String, hxsl.Type, CrashlinkStructs.Rec179) -> CrashlinkStructs.Rec179) = (__anon_31358).bind(__ClosureCtx_17286.Ctx(s, outVars), _, _, _);
        var makeOutExpr: Array<((hxsl.Output, Int) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; })> = [null];
        var var60: ((hxsl.Output, Int) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }) = (__anon_31359).bind(__ClosureCtx_17289.Ctx(pos, outVars, tvec4, cast makeVec, makeVar, makeOutExpr), _, _);
        makeOutExpr[0] = var60;
        var makeOutput: ((hxsl.Output) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }) = (__anon_31360).bind(__ClosureCtx_17293.Ctx(s, pos, outputCount, tvec4, makeOutExpr), _);
        var defineFun: ((hxsl.FunctionKind, Array<hxsl.Output>) -> Void) = (__anon_31361).bind(__ClosureCtx_17296.Ctx(s, pos, makeOutput), _, _);
        defineFun(hxsl.FunctionKind.Vertex, [hxsl.Output.Value("output.position", null)]);
        defineFun(hxsl.FunctionKind.Fragment, cast vars);
        shader_ = (cast std.Type.createEmptyInstance(hxsl.Shader) : hxsl.Shader);
        shader_.shader = s;
        this.linkShaders.set(key, shader_);
        shader_.updateConstantsFinal(null);
        return shader_;
    }

    public function link(shaders: hxsl.ShaderList): hxsl.RuntimeShader {
        var cs: hxsl.Cache.SearchMap;
        var c: hxsl.Cache.SearchMap = this.linkCache;
        var var4: hxsl.ShaderList = shaders;
        while (var4 != null) {
            var s: hxsl.Shader = var4.s;
            var next2: hxsl.ShaderList = var4.next;
            var4 = var4.next;
            var i: hxsl.SharedShader.ShaderInstance = s.instance;
            if (c.next == null) {
                c.next = new haxe.ds.IntMap<hxsl.Cache.SearchMap>();
            }
            var cNext: haxe.ds.IntMap<hxsl.Cache.SearchMap> = c.next;
            var get2: Dynamic = c.next.get(i.id);
            cs = get2;
            if (cs == null) {
                cs = new hxsl.Cache.SearchMap();
                c.next.set(i.id, cs);
            }
            c = cs;
        }
        if (c.linked == null) {
            c.linked = this.compileRuntimeShader(shaders);
        }
        return c.linked;
    }

    public function compileRuntimeShader(shaders: hxsl.ShaderList): hxsl.RuntimeShader {
        var s: hxsl.Shader;
        var var17: ((Dynamic, Dynamic) -> Int);
        var s3: { var index: Int; var inst: hxsl.SharedShader.ShaderInstance; var p: Int; } = null;
        var s4: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } = null;
        var var25: hxsl.Ast.Error = cast null;
        var shaders1: Array<String> = null;
        var var72: Int = 0;
        var msg2: String = null;
        var vType: hxsl.Type;
        var inf: { var index: Int; var inst: hxsl.SharedShader.ShaderInstance; var p: Int; };
        var s1: { var fragment: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }; var vertex: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }; } = null;
        var var47: hxsl.Ast.Error = cast null;
        var msg3: String = null;
        var specInstances: Array<hxsl.RuntimeShader.ShaderInstanceDesc>;
        var s3Index: Int;
        var var133: hxsl.RuntimeShader.ShaderInstanceDesc;
        var shaderData: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
        var name2: String;
        var shaderDatas: Array<{ var index: Int; var inst: hxsl.SharedShader.ShaderInstance; var p: Int; }> = ([] : Array<{ var index: Int; var inst: hxsl.SharedShader.ShaderInstance; var p: Int; }>);
        var index: Int = 0;
        var var7: hxsl.ShaderList = shaders;
        while (var7 != null) {
            s = var7.s;
            var next2: hxsl.ShaderList = var7.next;
            var7 = var7.next;
            var i2: hxsl.SharedShader.ShaderInstance = s.instance;
            var var14: { var index: Int; var inst: hxsl.SharedShader.ShaderInstance; var p: Int; } = cast {};
            var14.inst = i2;
            var sPriority: Int = s.priority;
            var14.p = s.priority;
            var var61: Int = index;
            index++;
            var14.index = var61;
            shaderDatas.push(var14);
        }
        shaderDatas.reverse();
        var var15: Array<{ var index: Int; var inst: hxsl.SharedShader.ShaderInstance; var p: Int; }> = shaderDatas;
        if (((s1, s2) -> s2.p - s1.p) == null) {
            var17 = null;
        } else {
            var17 = (s1, s2) -> s2.p - s1.p;
        }
        haxe.ds.ArraySort.sort(var15, var17);
        var linker: hxsl.Linker = new hxsl.Linker();
        try {
            var var13: Array<{ var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }> = ([] : Array<{ var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }>);
            var var66: Int = 0;
            while (true) {
                if (var66 >= shaderDatas.length) {
                    break;
                }
                s3 = shaderDatas[var66];
                var66++;
                var13.push(cast s3.inst.shader);
                continue;
            }
            var link2: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } = linker.link(var13);
            s4 = link2;
            var prev1: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } = link2;
        } catch (var191:Dynamic) {
            var check: Bool = Std.is(var191, hxsl.Ast.Error);
            if (check) {
                var25 = var191;
                shaders1 = ([] : Array<String>);
                var72 = 0;
                while (true) {
                    if (var72 >= shaderDatas.length) {
                        break;
                    }
                    s3 = shaderDatas[var72];
                    var72++;
                    shaders1.push(hxsl.Printer.shaderToString(s3.inst.shader));
                    continue;
                }
                msg2 = var25.msg;
                var25.msg = msg2 + "\n\nin\n\n" + shaders1.join("\n-----\n");
                throw var25;
            }
            throw var191;
        }
        var paramVars: haxe.ds.IntMap<Dynamic> = new haxe.ds.IntMap<Dynamic>();
        for (v in linker.allVars) {
            if (v.v.kind == hxsl.VarKind.Param) {
                vType = v.v.type;
                switch (vType) {
                    case TStruct(_):
                    default:
                        inf = shaderDatas[v.instanceIndex];
                        paramVars.set(v.id, { instance: inf.index, index: inf.inst.params.get(v.merged[0].id) });
                }
            }
        }
        try {
            s1 = (new hxsl.Splitter()).split(s4);
            var prev: { var fragment: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }; var vertex: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }; } = s1;
        } catch (var19:Dynamic) {
            var check2: Bool = Std.is(var19, hxsl.Ast.Error);
            if (check2) {
                var47 = var19;
                msg3 = var47.msg;
                var47.msg = msg3 + "\n\nin\n\n" + hxsl.Printer.shaderToString(s4);
                throw var47;
            }
            throw var19;
        }
        var dce2: hxsl.Dce = new hxsl.Dce();
        var s1Vertex: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } = s1.vertex;
        var s1Fragment: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } = s1.fragment;
        s1 = dce2.dce(s1Vertex, s1Fragment);
        var r: hxsl.RuntimeShader = this.buildRuntimeShader(s1.vertex, s1.fragment, paramVars);
        var var115: Array<hxsl.RuntimeShader.ShaderInstanceDesc> = ([] : Array<hxsl.RuntimeShader.ShaderInstanceDesc>);
        var var116: hxsl.ShaderList = shaders;
        while (var116 != null) {
            s = var116.s;
            var next3: hxsl.ShaderList = var116.next;
            var116 = var116.next;
            var115.push(new hxsl.RuntimeShader.ShaderInstanceDesc(s.shader, s.constBits));
        }
        r.spec = { instances: var115, signature: null };
        var shaderDatasLength: Int = shaderDatas.length;
        for (i1 in 0...shaderDatasLength) {
            s3 = shaderDatas[shaderDatas.length - 1 - i1];
            specInstances = cast r.spec.instances;
            s3Index = s3.index;
            var133 = specInstances[s3.index];
            var133.index = i1;
        }
        var signParts: Array<String> = ([] : Array<String>);
        for (i in r.spec.instances) {
            shaderData = i.shader.data;
            name2 = shaderData.name;
            signParts.push(shaderData.name + "_" + i.bits + "_" + i.index);
        }
        var join2: String = signParts.join(":");
        r.spec.signature = haxe.crypto.Md5.encode(join2);
        r.signature = haxe.crypto.Md5.encode(hxsl.Printer.shaderToString(r.vertex.data) + hxsl.Printer.shaderToString(r.fragment.data));
        var r2: hxsl.RuntimeShader = this.byID.get(r.signature);
        if (r2 != null) {
            r.id = r2.id;
        } else {
            this.byID.set(r.signature, r);
        }
        return r;
    }

    public function buildRuntimeShader(vertex: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }, fragment: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }, paramVars: haxe.ds.IntMap<Dynamic>): hxsl.RuntimeShader {
        var r: hxsl.RuntimeShader = new hxsl.RuntimeShader();
        r.vertex = this.flattenShader(vertex, hxsl.FunctionKind.Vertex, paramVars);
        var rVertex: hxsl.RuntimeShader.RuntimeShaderData = r.vertex;
        rVertex.vertex = true;
        r.fragment = this.flattenShader(fragment, hxsl.FunctionKind.Fragment, paramVars);
        r.globals = new haxe.ds.IntMap<Dynamic>();
        this.initGlobals(r, r.vertex);
        this.initGlobals(r, r.fragment);
        return r;
    }

    public function initGlobals(r: hxsl.RuntimeShader, s: hxsl.RuntimeShader.RuntimeShaderData): Void {
        var p: hxsl.RuntimeShader.AllocGlobal = s.globals;
        while (p != null) {
            var pGid: Int = p.gid;
            r.globals.set(p.gid, true);
            p = p.next;
        }
        var p1: hxsl.RuntimeShader.AllocParam = s.params;
        while (p1 != null) {
            if (p1.perObjectGlobal != null) {
                r.globals.set(p1.perObjectGlobal.gid, true);
            }
            p1 = p1.next;
        }
    }

    public function getPath(v: CrashlinkStructs.Rec179): String {
        if (v.parent == null) {
            return v.name;
        }
        return this.getPath(v.parent) + "." + v.name;
    }

    public function flattenShader(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }, kind: hxsl.FunctionKind, params: haxe.ds.IntMap<Dynamic>): hxsl.RuntimeShader.RuntimeShaderData {
        var a: hxsl.Flatten.Alloc;
        var out: Dynamic;
        var var34: hxsl.SizeDecl;
        var var33: hxsl.Type;
        var size: Int;
        var p: { var index: Int; var instance: Int; };
        var ap: hxsl.RuntimeShader.AllocParam;
        var var43: ((Dynamic, Dynamic) -> Int);
        var prevAll: Array<hxsl.RuntimeShader.AllocParam>;
        var prevAllLength: Int;
        var prev: hxsl.RuntimeShader.AllocParam;
        var var199: { var all: Array<Dynamic>; var t: hxsl.Type; };
        var all2: Array<Dynamic>;
        var flat: hxsl.Flatten = new hxsl.Flatten();
        var c: hxsl.RuntimeShader.RuntimeShaderData = new hxsl.RuntimeShader.RuntimeShaderData();
        var data: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } = flat.flatten(s, kind, this.constsToGlobal);
        var textures: Array<{ var all: Array<Dynamic>; var t: hxsl.Type; }> = ([] : Array<{ var all: Array<Dynamic>; var t: hxsl.Type; }>);
        c.consts = flat.consts;
        c.texturesCount = 0;
        var g: { function hasNext(): Bool; function next(): CrashlinkStructs.Rec179; } = flat.allocData.keys();
        while (g.hasNext()) {
            var g1: CrashlinkStructs.Rec179 = g.next();
            var alloc: Array<hxsl.Flatten.Alloc> = cast flat.allocData.get(g1);
            var var48: Int = std.Type.enumIndex(g1.kind);
            switch (var48) {
                case 0:
                    var var23: Array<hxsl.RuntimeShader.AllocGlobal> = ([] : Array<hxsl.RuntimeShader.AllocGlobal>);
                    var var52: Int = 0;
                    while (true) {
                        if (var52 >= alloc.length) {
                            break;
                        }
                        a = alloc[var52];
                        var52++;
                        if (a.v != null) {
                            var23.push(new hxsl.RuntimeShader.AllocGlobal(a.pos, this.getPath(a.v), a.v.type));
                        }
                    }
                    out = var23;
                    var var63: Int = (out.length : Int) - 1;
                    for (i in 0...var63) {
                        out[i].next = out[i + 1];
                    }
                    var g1Type: hxsl.Type = g1.type;
                    if (std.Type.enumIndex(g1Type) == 15) {
                        var34 = (std.Type.enumParameters(g1Type)[1] : hxsl.SizeDecl);
                        var33 = (std.Type.enumParameters(g1Type)[0] : hxsl.Type);
                        switch (var33) {
                            case TVec(enumParam221, enumParam222):
                                if (enumParam221 == 4) {
                                    if (std.Type.enumIndex(enumParam222) == 1) {
                                        switch (var34) {
                                            case SConst(enumParam223):
                                                size = enumParam223;
                                                c.globals = out[0];
                                                c.globalsSize = enumParam223;
                                            default:
                                                throw "assert";
                                        }
                                    } else {
                                        throw "assert";
                                    }
                                } else {
                                    throw "assert";
                                }
                            default:
                                throw "assert";
                        }
                    } else {
                        throw "assert";
                    }
                case 2:
                    out = ([] : Array<hxsl.RuntimeShader.AllocParam>);
                    var var95: Int = 0;
                    while (true) {
                        if (var95 >= alloc.length) {
                            break;
                        }
                        a = alloc[var95];
                        var95++;
                        if (a.v == null) {
                            continue;
                        }
                        p = params.get(a.v.id);
                        if (p == null) {
                            ap = new hxsl.RuntimeShader.AllocParam(a.v.name, a.pos, -1, -1, a.v.type);
                            ap.perObjectGlobal = new hxsl.RuntimeShader.AllocGlobal(-1, this.getPath(a.v), a.v.type);
                            out.push(ap);
                        } else {
                            out.push(new hxsl.RuntimeShader.AllocParam(a.v.name, a.pos, p.instance, p.index, a.v.type));
                        }
                    }
                    var var129: Int = (out.length : Int) - 1;
                    for (i in 0...var129) {
                        out[i].next = out[i + 1];
                    }
                    var g1Type2: hxsl.Type = g1.type;
                    switch (g1Type2) {
                        case TArray(t, var142):
                            if (hxsl.Ast.Tools.isSampler(t)) {
                                textures.push({ t: t, all: out });
                                c.texturesCount += out.length;
                            } else {
                                switch (t) {
                                    case TVec(enumParam224, enumParam225):
                                        if (enumParam224 == 4) {
                                            if (std.Type.enumIndex(enumParam225) == 1) {
                                                switch (var142) {
                                                    case SConst(enumParam226):
                                                        size = enumParam226;
                                                        c.params = out[0];
                                                        c.paramsSize = enumParam226;
                                                    default:
                                                        throw "assert";
                                                }
                                            } else {
                                                throw "assert";
                                            }
                                        } else {
                                            throw "assert";
                                        }
                                    case TBuffer(_, _):
                                        c.buffers = out[0];
                                        c.bufferCount = out.length;
                                    default:
                                        throw "assert";
                                }
                            }
                        default:
                            throw "assert";
                    }
                default:
                    throw "assert";
            }
        }
        if (textures.length > 0) {
            if (((t1, t2) -> std.Type.enumIndex(t1.t) - std.Type.enumIndex(t2.t)) == null) {
                var43 = null;
            } else {
                var43 = (t1, t2) -> std.Type.enumIndex(t1.t) - std.Type.enumIndex(t2.t);
            }
            textures.sort(var43);
            c.textures = textures[0].all[0];
            var texturesLength: Int = textures.length;
            for (i in 1...texturesLength) {
                prevAll = cast textures[i - 1].all;
                prevAllLength = prevAll.length;
                prev = prevAll[prevAll.length - 1];
                var199 = textures[i];
                all2 = var199.all;
                prev.next = var199.all[0];
            }
        }
        if (c.globals == null) {
            c.globalsSize = 0;
        }
        if (c.params == null) {
            c.paramsSize = 0;
        }
        if (c.buffers == null) {
            c.bufferCount = 0;
        }
        c.data = data;
        return c;
    }

    public static function __anon_31358(s: __ClosureCtx_17286, outVars: String, name: hxsl.Type, t: CrashlinkStructs.Rec179): CrashlinkStructs.Rec179 {
        var path: String;
        if (t == null) {
            path = outVars;
        } else {
            path = hxsl.Ast.Tools.getName(t) + "." + outVars;
        }
        var v: CrashlinkStructs.Rec179 = (switch (s) { case __ClosureCtx_17286.Ctx(_, __param): __param; }).get(path);
        if (v != null) {
            return v;
        }
        v = cast { id: hxsl.Ast.Tools.allocVarId(), name: outVars, type: name, kind: hxsl.VarKind.Var, parent: t };
        if (t == null) {
            (switch (s) { case __ClosureCtx_17286.Ctx(__param, _): __param; }).data.vars.push(v);
        } else {
            var tType: hxsl.Type = t.type;
            switch (tType) {
                case TStruct(vl):
                    vl.push(v);
                default:
                    throw "assert";
            }
        }
        (switch (s) { case __ClosureCtx_17286.Ctx(_, __param): __param; }).set(path, v);
        return v;
    }

    public static function __anon_31359(pos: __ClosureCtx_17289, outVars: hxsl.Output, rem: Int): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var shift2: String;
        var var48: hxsl.Type;
        var v2: hxsl.Output;
        var args: Array<Dynamic>;
        switch (outVars) {
            case Const(v):
                return { e: hxsl.TExprDef.TConst(hxsl.Const.CFloat(v)), t: hxsl.Type.TFloat, p: (switch (pos) { case __ClosureCtx_17289.Ctx(__param, _, _, _, _, _): __param; }) };
            case Value(vname, size):
                var v1: CrashlinkStructs.Rec179 = (switch (pos) { case __ClosureCtx_17289.Ctx(_, __param, _, _, _, _): __param; }).get(vname);
                if (v1 != null) {
                    return { e: hxsl.TExprDef.TVar(v1), t: v1.type, p: (switch (pos) { case __ClosureCtx_17289.Ctx(__param, _, _, _, _, _): __param; }) };
                }
                var path: Array<Dynamic> = vname.split(".");
                var parent: CrashlinkStructs.Rec179 = null;
                while (true) {
                    if (path.length <= 1) {
                        break;
                    }
                    shift2 = path.shift();
                    parent = (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, _, __param, _): __param; })(shift2, hxsl.Type.TStruct(([] : Array<CrashlinkStructs.Rec179>)), parent);
                }
                if (size != null) {
                    rem = cast(size, Int);
                }
                var shift3: String = path.shift();
                var var46: ((String, hxsl.Type, CrashlinkStructs.Rec179) -> CrashlinkStructs.Rec179) = (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, _, __param, _): __param; });
                if (rem == 1) {
                    var48 = hxsl.Type.TFloat;
                } else {
                    var48 = hxsl.Type.TVec(rem, hxsl.VecType.VFloat);
                }
                v1 = var46(shift3, var48, parent);
                return { e: hxsl.TExprDef.TVar(v1), t: v1.type, p: (switch (pos) { case __ClosureCtx_17289.Ctx(__param, _, _, _, _, _): __param; }) };
            case PackNormal(enumParam136):
                v2 = enumParam136;
                var var27: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.PackNormal), t: hxsl.Type.TVoid, p: (switch (pos) { case __ClosureCtx_17289.Ctx(__param, _, _, _, _, _): __param; }) };
                var var59: hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = new hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>(1);
                var var30: ((hxsl.Output, Int) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }) = (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, _, _, __param): __param; })[0];
                var59[0] = var30(enumParam136, 3);
                return { e: hxsl.TExprDef.TCall(var27, cast hl.types.ArrayObj.alloc(var59)), t: (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, __param, _, _, _): __param; }), p: (switch (pos) { case __ClosureCtx_17289.Ctx(__param, _, _, _, _, _): __param; }) };
            case PackFloat(enumParam137):
                v2 = enumParam137;
                var var70: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Pack), t: hxsl.Type.TVoid, p: (switch (pos) { case __ClosureCtx_17289.Ctx(__param, _, _, _, _, _): __param; }) };
                var var77: hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = new hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>(1);
                var var81: ((hxsl.Output, Int) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }) = (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, _, _, __param): __param; })[0];
                var77[0] = var81(enumParam137, 1);
                return { e: hxsl.TExprDef.TCall(var70, cast hl.types.ArrayObj.alloc(var77)), t: (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, __param, _, _, _): __param; }), p: (switch (pos) { case __ClosureCtx_17289.Ctx(__param, _, _, _, _, _): __param; }) };
            case Vec2(enumParam138):
                args = enumParam138;
                return (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, __param, _, _): __param; })(hxsl.TGlobal.Vec2, 2, enumParam138, (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, _, _, __param): __param; })[0]);
            case Vec3(enumParam139):
                args = enumParam139;
                return (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, __param, _, _): __param; })(hxsl.TGlobal.Vec3, 3, enumParam139, (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, _, _, __param): __param; })[0]);
            case Vec4(enumParam140):
                args = enumParam140;
                return (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, __param, _, _): __param; })(hxsl.TGlobal.Vec4, 4, enumParam140, (switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, _, _, __param): __param; })[0]);
            case Swiz(enumParam141, comps):
                v2 = enumParam141;
                return { e: hxsl.TExprDef.TSwiz((switch (pos) { case __ClosureCtx_17289.Ctx(_, _, _, _, _, __param): __param; })[0](enumParam141, 4), cast comps), t: hxsl.Type.TVec(comps.length, hxsl.VecType.VFloat), p: (switch (pos) { case __ClosureCtx_17289.Ctx(__param, _, _, _, _, _): __param; }) };
            default:
                return null;
        }
    }

    public static function __anon_31360(s: __ClosureCtx_17293, pos: hxsl.Output): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var allocVarId2: Int = hxsl.Ast.Tools.allocVarId();
        var var5: Array<Int> = (switch (s) { case __ClosureCtx_17293.Ctx(_, _, __param, _, _): __param; });
        var var9: Int = var5[0];
        var5[0] = var9 + 1;
        var var33: String = "OUTPUT" + var9;
        var ov: CrashlinkStructs.Rec179 = cast { id: allocVarId2, type: (switch (s) { case __ClosureCtx_17293.Ctx(_, _, _, __param, _): __param; }), name: var33, kind: hxsl.VarKind.Output };
        (switch (s) { case __ClosureCtx_17293.Ctx(__param, _, _, _, _): __param; }).data.vars.push(ov);
        return { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAssign, { e: hxsl.TExprDef.TVar(ov), t: (switch (s) { case __ClosureCtx_17293.Ctx(_, _, _, __param, _): __param; }), p: (switch (s) { case __ClosureCtx_17293.Ctx(_, __param, _, _, _): __param; }) }, (switch (s) { case __ClosureCtx_17293.Ctx(_, _, _, _, __param): __param; })[0](pos, 4)), t: hxsl.Type.TVoid, p: (switch (s) { case __ClosureCtx_17293.Ctx(_, __param, _, _, _): __param; }) };
    }

    public static function __anon_31361(s: __ClosureCtx_17296, pos: hxsl.FunctionKind, makeOutput: Array<hxsl.Output>): Void {
        var fv: CrashlinkStructs.Rec179 = cast { id: hxsl.Ast.Tools.allocVarId(), type: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), name: ("" + Std.string(pos)).toLowerCase(), kind: hxsl.VarKind.Function };
        var var32: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
        for (v in makeOutput) {
            var32.push(cast (switch (s) { case __ClosureCtx_17296.Ctx(_, _, __param): __param; })(v));
        }
        var f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } = { kind: pos, ref: fv, args: ([] : Array<CrashlinkStructs.Rec179>), ret: hxsl.Type.TVoid, expr: { e: hxsl.TExprDef.TBlock(cast var32), p: (switch (s) { case __ClosureCtx_17296.Ctx(_, __param, _): __param; }), t: hxsl.Type.TVoid } };
        (switch (s) { case __ClosureCtx_17296.Ctx(__param, _, _): __param; }).data.funs.push(f);
    }
}
