package hxsl;

class Eval {
    public var varMap: haxe.ds.ObjectMap<Dynamic,Dynamic>;
    public var inlineCalls: Bool;
    public var unrollLoops: Bool;
    public var eliminateConditionals: Bool;
    public var constants: haxe.ds.IntMap<hxsl.TExprDef>;
    public var funMap: haxe.ds.ObjectMap<Dynamic,Dynamic>;
    public var curFun: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; };
    public var markReturn: Bool;

    public function new() {
        this.varMap = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        this.funMap = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        this.constants = new haxe.ds.IntMap<hxsl.TExprDef>();
    }

    public function setConstant(v: CrashlinkStructs.Rec179, c: hxsl.Const): Void {
        this.constants.set(v.id, hxsl.TExprDef.TConst(c));
    }

    public function mapVar(v: CrashlinkStructs.Rec179): CrashlinkStructs.Rec179 {
        var var12: Bool;
        var var40: Int;
        var t: hxsl.Type;
        var vs: CrashlinkStructs.Rec179;
        var c: hxsl.TExprDef;
        var v1: Int;
        var v2Type: hxsl.Type;
        var var31: Bool;
        var var71: hxsl.Type;
        var vs2: CrashlinkStructs.Rec179;
        var v2Type3: hxsl.Type;
        var var88: Bool;
        var var90: hxsl.Type;
        var v2Type4: hxsl.Type;
        var var113: Bool;
        var var115: hxsl.Type;
        var v2Type5: hxsl.Type;
        var var132: Bool;
        var var134: hxsl.Type;
        var v2: CrashlinkStructs.Rec179 = this.varMap.get(v);
        if (v2 != null) {
            if (v == v2) {
                return v2;
            }
            return this.mapVar(v2);
        }
        if (v.parent != null) {
            this.mapVar(v.parent);
            v2 = this.varMap.get(v);
            if (v2 != null) {
                if (v == v2) {
                    return v2;
                }
                return this.mapVar(v2);
            }
        }
        var vType: hxsl.Type = v.type;
        switch (vType) {
            case TChannel(_):
                var12 = true;
            default:
                var12 = false;
        }
        if (var12) {
            var40 = v.id;
        } else {
            var40 = hxsl.Ast.Tools.allocVarId();
        }
        v2 = cast { id: var40, name: v.name, type: v.type, kind: v.kind };
        if (v.parent != null) {
            v2.parent = this.mapVar(v.parent);
        }
        if (v.qualifiers != null) {
            v2.qualifiers = v.qualifiers.copy();
        }
        this.varMap.set(v, v2);
        this.varMap.set(v2, v2);
        var v2Type2: hxsl.Type = v2.type;
        switch (v2Type2) {
            case TStruct(vl):
                var var18: Array<CrashlinkStructs.Rec179> = ([] : Array<CrashlinkStructs.Rec179>);
                var var51: Int = 0;
                while (true) {
                    if (var51 >= vl.length) {
                        break;
                    }
                    v = vl[var51];
                    var51++;
                    var18.push(this.mapVar(v));
                }
                v2.type = hxsl.Type.TStruct(var18);
            case TArray(enumParam142, var22):
                switch (var22) {
                    case SVar(enumParam144):
                        t = enumParam142;
                        vs = enumParam144;
                        c = this.constants.get(vs.id);
                        if (c != null) {
                            if (c == null) {
                                hxsl.Ast.Error.t("Integer value expected for array size constant " + vs.name, null);
                            } else {
                                switch (c) {
                                    case TConst(CInt(enumParam145)):
                                        v1 = enumParam145;
                                        v2Type = v2.type;
                                        switch (v2Type) {
                                            case TArray(_, _):
                                                var31 = true;
                                            default:
                                                var31 = false;
                                        }
                                        if (var31) {
                                            var71 = hxsl.Type.TArray(t, hxsl.SizeDecl.SConst(enumParam145));
                                        } else {
                                            var71 = hxsl.Type.TBuffer(t, hxsl.SizeDecl.SConst(enumParam145));
                                        }
                                        v2.type = var71;
                                    default:
                                        hxsl.Ast.Error.t("Integer value expected for array size constant " + vs.name, null);
                                }
                            }
                        } else {
                            vs2 = this.mapVar(vs);
                            v2Type3 = v2.type;
                            switch (v2Type3) {
                                case TArray(_, _):
                                    var88 = true;
                                default:
                                    var88 = false;
                            }
                            if (var88) {
                                var90 = hxsl.Type.TArray(t, hxsl.SizeDecl.SVar(vs2));
                            } else {
                                var90 = hxsl.Type.TBuffer(t, hxsl.SizeDecl.SVar(vs2));
                            }
                            v2.type = var90;
                        }
                    default:
                }
            case TBuffer(enumParam143, var92):
                switch (var92) {
                    case SVar(enumParam146):
                        t = enumParam143;
                        vs = enumParam146;
                        c = this.constants.get(vs.id);
                        if (c != null) {
                            if (c == null) {
                                hxsl.Ast.Error.t("Integer value expected for array size constant " + vs.name, null);
                            } else {
                                switch (c) {
                                    case TConst(CInt(enumParam147)):
                                        v1 = enumParam147;
                                        v2Type4 = v2.type;
                                        switch (v2Type4) {
                                            case TArray(_, _):
                                                var113 = true;
                                            default:
                                                var113 = false;
                                        }
                                        if (var113) {
                                            var115 = hxsl.Type.TArray(t, hxsl.SizeDecl.SConst(enumParam147));
                                        } else {
                                            var115 = hxsl.Type.TBuffer(t, hxsl.SizeDecl.SConst(enumParam147));
                                        }
                                        v2.type = var115;
                                    default:
                                        hxsl.Ast.Error.t("Integer value expected for array size constant " + vs.name, null);
                                }
                            }
                        } else {
                            vs2 = this.mapVar(vs);
                            v2Type5 = v2.type;
                            switch (v2Type5) {
                                case TArray(_, _):
                                    var132 = true;
                                default:
                                    var132 = false;
                            }
                            if (var132) {
                                var134 = hxsl.Type.TArray(t, hxsl.SizeDecl.SVar(vs2));
                            } else {
                                var134 = hxsl.Type.TBuffer(t, hxsl.SizeDecl.SVar(vs2));
                            }
                            v2.type = var134;
                        }
                    default:
                }
            default:
        }
        return v2;
    }

    public function eval(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }): { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } {
        var fKind: hxsl.FunctionKind;
        var mapVar2: CrashlinkStructs.Rec179;
        var var11: Array<CrashlinkStructs.Rec179>;
        var f2: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; };
        var curFun2: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; };
        var curFunExpr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }> = ([] : Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>);
        for (f in s.funs) {
            fKind = f.kind;
            mapVar2 = this.mapVar(f.ref);
            var11 = ([] : Array<CrashlinkStructs.Rec179>);
            for (a in (cast f.args : Array<CrashlinkStructs.Rec179>)) {
                var11.push(this.mapVar(a));
            }
            f2 = { kind: fKind, ref: mapVar2, args: var11, ret: f.ret, expr: f.expr };
            if (!this.inlineCalls || f.kind != hxsl.FunctionKind.Helper) {
                funs.push(f2);
            }
            this.funMap.set(f2.ref, f);
        }
        var funsLength: Int = funs.length;
        for (i in 0...funsLength) {
            this.curFun = funs[i];
            curFun2 = this.curFun;
            curFunExpr = this.curFun.expr;
            curFun2.expr = this.evalExpr(curFunExpr, false);
        }
        var sName: String = s.name;
        var var53: Array<CrashlinkStructs.Rec179> = ([] : Array<CrashlinkStructs.Rec179>);
        for (v in s.vars) {
            var53.push(this.mapVar(v));
        }
        return { name: sName, vars: var53, funs: funs };
    }

    public function hasReturn(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Bool {
        this.markReturn = false;
        this.hasReturnLoop(e);
        return this.markReturn;
    }

    public function hasReturnLoop(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TReturn(_):
                this.markReturn = true;
            default:
                if (!this.markReturn) {
                    hxsl.Ast.Tools.iter(e, this.hasReturnLoop);
                }
        }
    }

    public function handleReturn(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, isFinal: Bool = false): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var v1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var37: Int;
        var e1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var e1E: hxsl.TExprDef;
        var econd: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eif: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t: hxsl.Type;
        var cond1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TParenthesis(enumParam91):
                v1 = enumParam91;
                var v: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.handleReturn(enumParam91, isFinal);
                return { e: hxsl.TExprDef.TParenthesis(v), t: v.t, p: e.p };
            case TBlock(el):
                var i: Int = 0;
                var last: Int = el.length;
                var out: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                while (i < last) {
                    var37 = i;
                    i++;
                    e1 = el[var37];
                    if (i == last) {
                        out.push(cast this.handleReturn(e1, isFinal));
                    } else {
                        e1E = e1.e;
                        switch (e1E) {
                            case TIf(enumParam95, enumParam96, enumParam94):
                                if (enumParam94 == null) {
                                    econd = enumParam95;
                                    eif = enumParam96;
                                    if (isFinal && this.hasReturn(eif)) {
                                        out.push(cast this.handleReturn({ e: hxsl.TExprDef.TIf(econd, eif, { e: hxsl.TExprDef.TBlock(el.slice(i, null)), t: e1.t, p: e1.p }), t: e1.t, p: e1.p }));
                                        break;
                                    }
                                    out.push(cast this.handleReturn(e1));
                                } else {
                                    out.push(cast this.handleReturn(e1));
                                }
                            case TReturn(_):
                                break;
                            default:
                                out.push(cast this.handleReturn(e1));
                        }
                    }
                }
                if (isFinal) {
                    t = out[out.length - 1].t;
                } else {
                    t = e.t;
                }
                return { e: hxsl.TExprDef.TBlock(out), t: t, p: e.p };
            case TIf(cond, enumParam92, eelse):
                eif = enumParam92;
                if (eelse != null && isFinal) {
                    cond1 = this.handleReturn(cond);
                    eif = this.handleReturn(eif, isFinal);
                    return { e: hxsl.TExprDef.TIf(cond1, eif, this.handleReturn(eelse, isFinal)), t: eif.t, p: e.p };
                }
                return hxsl.Ast.Tools.map(e, this.handleReturnDef);
            case TReturn(enumParam93):
                v1 = enumParam93;
                if (!isFinal) {
                    hxsl.Ast.Error.t("Cannot inline not final return", e.p);
                }
                if (v1 == null) {
                    return { e: hxsl.TExprDef.TBlock(([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>)), t: hxsl.Type.TVoid, p: e.p };
                }
                return this.handleReturn(v1, true);
            default:
                return hxsl.Ast.Tools.map(e, this.handleReturnDef);
        }
    }

    public function handleReturnDef(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        return this.handleReturn(e);
    }

    public function evalCall(g: hxsl.TGlobal, args: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>, oldArgs: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>, pos: { var file: String; var max: Int; var min: Int; }): hxsl.TExprDef {
        var var12: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var18: hxsl.Const;
        var i: Int;
        var i1: Int;
        var var28: hxsl.TExprDef;
        var count: Int;
        var zero: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var40: Array<hxsl.Component>;
        var a: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        switch (g) {
            case ToFloat:
                if (args.length == 1) {
                    var12 = args[0];
                } else {
                    return null;
                }
                var t2: hxsl.Type = var12.t;
                var p2: { var file: String; var max: Int; var min: Int; } = var12.p;
                var e2: hxsl.TExprDef = var12.e;
                if (std.Type.enumIndex(e2) == 0) {
                    var18 = (std.Type.enumParameters(e2)[0] : hxsl.Const);
                    switch (var18) {
                        case CInt(enumParam311):
                            i = enumParam311;
                            return hxsl.TExprDef.TConst(hxsl.Const.CFloat(enumParam311));
                        default:
                    }
                    return null;
                }
                return null;
            case ChannelRead, ChannelReadLod:
                var e3: hxsl.TExprDef = args[0].e;
                switch (e3) {
                    case TConst(CInt(enumParam312)):
                        i = enumParam312;
                        i1 = enumParam312;
                    default:
                        hxsl.Ast.Error.t('Cannot eval complex channel ${hxsl.Printer.toString(args[0], true)} ${this.constantsToString()}', pos);
                        throw "assert";
                }
                var channel1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = oldArgs[0];
                var channel1E: hxsl.TExprDef = channel1.e;
                switch (channel1E) {
                    case TVar(v):
                        var28 = hxsl.TExprDef.TVar(this.mapVar(v));
                    default:
                        throw "assert";
                }
                var channel: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: var28, t: channel1.t, p: channel1.p };
                var channelT: hxsl.Type = channel.t;
                switch (channelT) {
                    case TChannel(enumParam313):
                        i = enumParam313;
                        count = enumParam313;
                    default:
                        throw "assert";
                }
                var channelMode: hxsl.Channel = std.Type.createEnumIndex(hxsl.Channel, i1 & 7, null);
                var targs: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = [channel];
                var argsLength: Int = args.length;
                for (i in 1...argsLength) {
                    targs.push(cast args[i]);
                }
                targs.push({ e: hxsl.TExprDef.TConst(hxsl.Const.CInt(i1 >> 3)), t: hxsl.Type.TInt, p: pos });
                var tget: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = { e: hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(g), t: hxsl.Type.TVoid, p: pos }, targs), t: hxsl.Type.TVoid, p: pos };
                switch (channelMode) {
                    case Unknown:
                        zero = { e: hxsl.TExprDef.TConst(hxsl.Const.CFloat(0.0)), t: hxsl.Type.TFloat, p: pos };
                        if (count == 1) {
                            return zero.e;
                        }
                        return hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal([hxsl.TGlobal.Vec2, hxsl.TGlobal.Vec3, hxsl.TGlobal.Vec4][count - 2]), t: hxsl.Type.TVoid, p: pos }, [zero]);
                    case R, G, B, A:
                        switch (count) {
                            case 1:
                                switch (channelMode) {
                                    case R:
                                        var40 = [hxsl.Component.X];
                                    case G:
                                        var40 = [hxsl.Component.Y];
                                    case B:
                                        var40 = [hxsl.Component.Z];
                                    case A:
                                        var40 = [hxsl.Component.W];
                                    default:
                                        throw 'Invalid channel value ${Std.string(channelMode)} for $count channels';
                                }
                            case 2:
                                switch (channelMode) {
                                    case R:
                                        var40 = [hxsl.Component.X, hxsl.Component.Y];
                                    case G:
                                        var40 = [hxsl.Component.Y, hxsl.Component.Z];
                                    case B:
                                        var40 = [hxsl.Component.Z, hxsl.Component.W];
                                    default:
                                        throw 'Invalid channel value ${Std.string(channelMode)} for $count channels';
                                }
                            case 3:
                                switch (channelMode) {
                                    case R:
                                        var40 = [hxsl.Component.X, hxsl.Component.Y, hxsl.Component.Z];
                                    case G:
                                        var40 = [hxsl.Component.Y, hxsl.Component.Z, hxsl.Component.W];
                                    default:
                                        throw 'Invalid channel value ${Std.string(channelMode)} for $count channels';
                                }
                            default:
                                throw 'Invalid channel value ${Std.string(channelMode)} for $count channels';
                        }
                        return hxsl.TExprDef.TSwiz(tget, var40);
                    case PackedFloat:
                        return hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Unpack), t: hxsl.Type.TVoid, p: pos }, [tget]);
                    case PackedNormal:
                        return hxsl.TExprDef.TCall({ e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.UnpackNormal), t: hxsl.Type.TVoid, p: pos }, [tget]);
                    default:
                        return null;
                }
            case Trace:
                var var285: Int = 0;
                while (true) {
                    if (var285 >= args.length) {
                        break;
                    }
                    a = args[var285];
                    var285++;
                    haxe.Log.trace(hxsl.Printer.toString(a), cast { fileName: a.p.file, lineNumber: 0, className: null, methodName: null });
                }
                return hxsl.TExprDef.TBlock(([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>));
            default:
                return null;
        }
    }

    public function constantsToString(): String {
        var var1: Array<String> = ([] : Array<String>);
        var c: { function hasNext(): Bool; function next(): Int; } = this.constants.keys();
        while (c.hasNext()) {
            var c1: Int = c.next();
            var1.push(c1 + " => " + hxsl.Printer.toString({ e: this.constants.get(c1), t: hxsl.Type.TVoid, p: null }, true));
        }
        return var1.toString();
    }

    public function evalExpr(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, isVal: Bool = true): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var var9113: hxsl.TExprDef;
        var v: CrashlinkStructs.Rec179;
        var d: hxsl.TExprDef;
        var v2: CrashlinkStructs.Rec179;
        var el: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var isVal1: Bool;
        var e3: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var e3E: hxsl.TExprDef;
        var var125: hxsl.TExprDef;
        var e21: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var e11: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var e1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var e2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var9112: hxsl.TExprDef;
        var e2E: hxsl.TExprDef;
        var e1E: hxsl.TExprDef;
        var var43: hxsl.Const;
        var var137: Int;
        var var138: Int;
        var var146: hxsl.Const;
        var e2E2: hxsl.TExprDef;
        var e1E2: hxsl.TExprDef;
        var var165: hxsl.Const;
        var var168: Int;
        var var169: Int;
        var var180: hxsl.Const;
        var e2E3: hxsl.TExprDef;
        var e1E3: hxsl.TExprDef;
        var var200: hxsl.Const;
        var var203: Int;
        var var204: Int;
        var var215: hxsl.Const;
        var e2E4: hxsl.TExprDef;
        var e1E4: hxsl.TExprDef;
        var var235: hxsl.Const;
        var var238: Int;
        var var239: Int;
        var var250: hxsl.Const;
        var e2E5: hxsl.TExprDef;
        var e1E5: hxsl.TExprDef;
        var var9101: hxsl.TExprDef;
        var var9100: hxsl.TExprDef;
        var var274: hxsl.TExprDef;
        var e2E6: hxsl.TExprDef;
        var e1E6: hxsl.TExprDef;
        var var9103: hxsl.TExprDef;
        var var9102: hxsl.TExprDef;
        var var340: hxsl.TExprDef;
        var e2E7: hxsl.TExprDef;
        var e1E7: hxsl.TExprDef;
        var var9105: hxsl.TExprDef;
        var var9104: hxsl.TExprDef;
        var var409: hxsl.TExprDef;
        var e2E8: hxsl.TExprDef;
        var e1E8: hxsl.TExprDef;
        var var9107: hxsl.TExprDef;
        var var9106: hxsl.TExprDef;
        var var478: hxsl.TExprDef;
        var e2E9: hxsl.TExprDef;
        var e1E9: hxsl.TExprDef;
        var var9109: hxsl.TExprDef;
        var var9108: hxsl.TExprDef;
        var var547: hxsl.TExprDef;
        var e2E10: hxsl.TExprDef;
        var e1E10: hxsl.TExprDef;
        var var9111: hxsl.TExprDef;
        var var9110: hxsl.TExprDef;
        var var616: hxsl.TExprDef;
        var e2E11: hxsl.TExprDef;
        var e1E11: hxsl.TExprDef;
        var var677: hxsl.Const;
        var var682: hxsl.Const;
        var e2E12: hxsl.TExprDef;
        var e1E12: hxsl.TExprDef;
        var var698: hxsl.Const;
        var var703: hxsl.Const;
        var e2E13: hxsl.TExprDef;
        var e1E13: hxsl.TExprDef;
        var var719: hxsl.Const;
        var var724: hxsl.Const;
        var e2E14: hxsl.TExprDef;
        var e1E14: hxsl.TExprDef;
        var var740: hxsl.Const;
        var var31: Bool;
        var var745: hxsl.Const;
        var var751: hxsl.TExprDef;
        var var753: hxsl.TExprDef;
        var var756: hxsl.Const;
        var var760: hxsl.TExprDef;
        var var765: hxsl.Const;
        var var769: hxsl.TExprDef;
        var e2E15: hxsl.TExprDef;
        var e1E15: hxsl.TExprDef;
        var var776: hxsl.Const;
        var var781: hxsl.Const;
        var var787: hxsl.TExprDef;
        var var789: hxsl.TExprDef;
        var var792: hxsl.Const;
        var var796: hxsl.TExprDef;
        var var801: hxsl.Const;
        var var805: hxsl.TExprDef;
        var e2E16: hxsl.TExprDef;
        var e1E16: hxsl.TExprDef;
        var var812: hxsl.Const;
        var var817: hxsl.Const;
        var e2E17: hxsl.TExprDef;
        var e1E17: hxsl.TExprDef;
        var var833: hxsl.Const;
        var var838: hxsl.Const;
        var e2E18: hxsl.TExprDef;
        var e1E18: hxsl.TExprDef;
        var var854: hxsl.Const;
        var var859: hxsl.Const;
        var e2E19: hxsl.TExprDef;
        var e1E19: hxsl.TExprDef;
        var var880: hxsl.Const;
        var var883: Int;
        var var884: Int;
        var var895: hxsl.Const;
        var c1: hxsl.Const;
        var b: Bool;
        var i1: Int;
        var f1: Float;
        var var19: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var a: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; };
        var outExprs: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var undo: Array<(Void -> Void)>;
        var argsLength: Int;
        var fArgs: Array<CrashlinkStructs.Rec179>;
        var v12: CrashlinkStructs.Rec179;
        var e1E20: hxsl.TExprDef;
        var varMap2: haxe.ds.ObjectMap<Dynamic,Dynamic>;
        var get2: Dynamic;
        var old1001: CrashlinkStructs.Rec179;
        var varMap3: haxe.ds.ObjectMap<Dynamic,Dynamic>;
        var v21: CrashlinkStructs.Rec179;
        var var973: hxsl.TExprDef;
        var var972: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var67: hxsl.Type;
        var e1P: { var file: String; var max: Int; var min: Int; };
        var v12Id: Int;
        var get3: Dynamic;
        var old21: hxsl.TExprDef;
        var var980: (Void -> Void);
        var type2: hxsl.Type;
        var qualifiers2: Array<Dynamic>;
        var parent2: CrashlinkStructs.Rec179;
        var name2: String;
        var id2: Int;
        var kind2: hxsl.VarKind;
        var var988: Int;
        var varMap4: haxe.ds.ObjectMap<Dynamic,Dynamic>;
        var get4: Dynamic;
        var old1: CrashlinkStructs.Rec179;
        var varMap5: haxe.ds.ObjectMap<Dynamic,Dynamic>;
        var v22: CrashlinkStructs.Rec179;
        var var999: hxsl.TExprDef;
        var var998: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var72: hxsl.Type;
        var e1P2: { var file: String; var max: Int; var min: Int; };
        var v12Id2: Int;
        var get5: Dynamic;
        var old: hxsl.TExprDef;
        var var1006: (Void -> Void);
        var var1012: Int;
        var u: (Void -> Void);
        var e1E21: hxsl.TExprDef;
        var var1020: Int;
        var v11: hxsl.TExprDef;
        var var1045: hxsl.Const;
        var var1051: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var1058: hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var var74: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eelseE: hxsl.TExprDef;
        var var1048: hxsl.TExprDef;
        var var1090: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var1097: hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var var1103: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eelseE2: hxsl.TExprDef;
        var var1134: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var loop: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var e11001: hxsl.TExprDef;
        var t2: hxsl.Type;
        var p3: { var file: String; var max: Int; var min: Int; };
        var e4: hxsl.TExprDef;
        var var1148: hxsl.Const;
        var t3: hxsl.Type;
        var p2: { var file: String; var max: Int; var min: Int; };
        var e5: hxsl.TExprDef;
        var var1155: hxsl.Const;
        var start: Int;
        var len: Int;
        var out1: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var constants2: haxe.ds.IntMap<hxsl.TExprDef>;
        var vId: Int;
        var var1165: hxsl.Const;
        var var1166: hxsl.TExprDef;
        var var1194: hxsl.Const;
        var var1203: hxsl.TExprDef;
        var c: { var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; };
        var var27: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var var1231: Int;
        var cValues: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var v1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var94: { var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; };
        var cExpr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var evalExpr2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var def1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var1246: Int;
        var var1251: Int;
        var cValues2: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var v1E: hxsl.TExprDef;
        var k1: Int;
        var k: Float;
        var var1262: Float;
        var var1267: hxsl.TExprDef;
        var old2: Bool;
        var eelse: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = null;
        var eif: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = null;
        var eE: hxsl.TExprDef = e.e;
        var var9: hxsl.TExprDef = eE;
        switch (eE) {
            case TConst(_):
                var9113 = e.e;
            case TVar(enumParam1349):
                v = enumParam1349;
                var c12: hxsl.TExprDef = this.constants.get(v.id);
                if (c12 != null) {
                    d = c12;
                } else {
                    v2 = this.mapVar(v);
                    d = hxsl.TExprDef.TVar(v2);
                }
                var9113 = d;
            case TGlobal(_):
                var9113 = e.e;
            case TParenthesis(enumParam1350):
                e = enumParam1350;
                e = this.evalExpr(e, isVal);
                var eE2: hxsl.TExprDef = e.e;
                switch (eE2) {
                    case TConst(_):
                        d = e.e;
                    default:
                        d = hxsl.TExprDef.TParenthesis(e);
                }
                var9113 = d;
            case TBlock(enumParam1351):
                el = cast enumParam1351;
                var out: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                var last: Int = el.length - 1;
                var elLength: Int = el.length;
                for (i in 0...elLength) {
                    isVal1 = isVal && i == last;
                    e3 = this.evalExpr(el[i], isVal1);
                    e3E = e3.e;
                    switch (e3E) {
                        case TConst(_):
                            if (!isVal1) {
                                continue;
                            }
                            out.push(e3);
                        case TVar(_):
                            if (!isVal1) {
                                continue;
                            }
                            out.push(e3);
                        default:
                            out.push(e3);
                    }
                }
                if (out.length == 1 && this.curFun.kind != hxsl.FunctionKind.Init) {
                    var125 = out[0].e;
                } else {
                    var125 = hxsl.TExprDef.TBlock(out);
                }
                d = var125;
                var9113 = d;
            case TBinop(op, enumParam1353, enumParam1352):
                e21 = enumParam1352;
                e11 = enumParam1353;
                e1 = this.evalExpr(enumParam1353);
                e2 = this.evalExpr(e21);
                switch (op) {
                    case OpAdd:
                        e2E = e2.e;
                        e1E = e1.e;
                        switch (e1E) {
                            case TConst(var131):
                                switch (var131) {
                                    case CInt(enumParam1367):
                                        if (std.Type.enumIndex(e2E) == 0) {
                                            var43 = (std.Type.enumParameters(e2E)[0] : hxsl.Const);
                                            switch (var43) {
                                                case CInt(enumParam1369):
                                                    var137 = enumParam1367;
                                                    var138 = enumParam1369;
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CInt(Std.int(var137 + var138)));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    case CFloat(enumParam1368):
                                        if (std.Type.enumIndex(e2E) == 0) {
                                            var146 = (std.Type.enumParameters(e2E)[0] : hxsl.Const);
                                            switch (var146) {
                                                case CFloat(enumParam1370):
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CFloat(enumParam1368 + enumParam1370));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    default:
                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpMult:
                        e2E2 = e2.e;
                        e1E2 = e1.e;
                        switch (e1E2) {
                            case TConst(var160):
                                switch (var160) {
                                    case CInt(enumParam1371):
                                        if (std.Type.enumIndex(e2E2) == 0) {
                                            var165 = (std.Type.enumParameters(e2E2)[0] : hxsl.Const);
                                            switch (var165) {
                                                case CInt(enumParam1373):
                                                    var168 = enumParam1371;
                                                    var169 = enumParam1373;
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CInt(Std.int(var168 * var169)));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    case CFloat(enumParam1372):
                                        if (std.Type.enumIndex(e2E2) == 0) {
                                            var180 = (std.Type.enumParameters(e2E2)[0] : hxsl.Const);
                                            switch (var180) {
                                                case CFloat(enumParam1374):
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CFloat(enumParam1372 * enumParam1374));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    default:
                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpDiv:
                        e2E3 = e2.e;
                        e1E3 = e1.e;
                        switch (e1E3) {
                            case TConst(var195):
                                switch (var195) {
                                    case CInt(enumParam1375):
                                        if (std.Type.enumIndex(e2E3) == 0) {
                                            var200 = (std.Type.enumParameters(e2E3)[0] : hxsl.Const);
                                            switch (var200) {
                                                case CInt(enumParam1377):
                                                    var203 = enumParam1375;
                                                    var204 = enumParam1377;
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CInt(Std.int(var203 / var204)));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    case CFloat(enumParam1376):
                                        if (std.Type.enumIndex(e2E3) == 0) {
                                            var215 = (std.Type.enumParameters(e2E3)[0] : hxsl.Const);
                                            switch (var215) {
                                                case CFloat(enumParam1378):
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CFloat(enumParam1376 / enumParam1378));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    default:
                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpSub:
                        e2E4 = e2.e;
                        e1E4 = e1.e;
                        switch (e1E4) {
                            case TConst(var230):
                                switch (var230) {
                                    case CInt(enumParam1379):
                                        if (std.Type.enumIndex(e2E4) == 0) {
                                            var235 = (std.Type.enumParameters(e2E4)[0] : hxsl.Const);
                                            switch (var235) {
                                                case CInt(enumParam1381):
                                                    var238 = enumParam1379;
                                                    var239 = enumParam1381;
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CInt(Std.int(var238 - var239)));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    case CFloat(enumParam1380):
                                        if (std.Type.enumIndex(e2E4) == 0) {
                                            var250 = (std.Type.enumParameters(e2E4)[0] : hxsl.Const);
                                            switch (var250) {
                                                case CFloat(enumParam1382):
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CFloat(enumParam1380 - enumParam1382));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    default:
                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpAssign, OpInterval:
                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                        var9112 = d;
                    case OpEq:
                        e2E5 = e2.e;
                        e1E5 = e1.e;
                        switch (e1E5) {
                            case TConst(var266):
                                switch (var266) {
                                    case CNull:
                                        switch (e2E5) {
                                            case TConst(enumParam1384):
                                                if (std.Type.enumIndex(enumParam1384) == 0) {
                                                    var274 = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                } else {
                                                    var274 = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                }
                                            default:
                                                var274 = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        d = var274;
                                        var9100 = d;
                                    case CBool(enumParam1383):
                                        switch (e2E5) {
                                            case TConst(var278):
                                                switch (var278) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CBool(enumParam1385):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((enumParam1383 == enumParam1385 ? 0 : 1) == 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9100 = d;
                                    case CInt(var288):
                                        switch (e2E5) {
                                            case TConst(var291):
                                                switch (var291) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CInt(enumParam1386):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(var288 - enumParam1386 == 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9100 = d;
                                    case CFloat(var301):
                                        switch (e2E5) {
                                            case TConst(var304):
                                                switch (var304) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CFloat(var309):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var309 < var301 ? 1 : (var301 == var309 ? 0 : -1)) == 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9100 = d;
                                    case CString(var52):
                                        switch (e2E5) {
                                            case TConst(var317):
                                                switch (var317) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CString(var54):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var54 < var52 ? 1 : (var52 == var54 ? 0 : -1)) == 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9100 = d;
                                    default:
                                        var9100 = var9;
                                }
                                var9101 = var9100;
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                var9101 = d;
                        }
                        var9112 = var9101;
                    case OpNotEq:
                        e2E6 = e2.e;
                        e1E6 = e1.e;
                        switch (e1E6) {
                            case TConst(var332):
                                switch (var332) {
                                    case CNull:
                                        switch (e2E6) {
                                            case TConst(enumParam1388):
                                                if (std.Type.enumIndex(enumParam1388) == 0) {
                                                    var340 = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                } else {
                                                    var340 = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                }
                                            default:
                                                var340 = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        d = var340;
                                        var9102 = d;
                                    case CBool(enumParam1387):
                                        switch (e2E6) {
                                            case TConst(var344):
                                                switch (var344) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CBool(enumParam1389):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((enumParam1387 == enumParam1389 ? 0 : 1) != 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9102 = d;
                                    case CInt(var354):
                                        switch (e2E6) {
                                            case TConst(var357):
                                                switch (var357) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CInt(enumParam1390):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(var354 - enumParam1390 != 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9102 = d;
                                    case CFloat(var368):
                                        switch (e2E6) {
                                            case TConst(var371):
                                                switch (var371) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CFloat(var376):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var376 < var368 ? 1 : (var368 == var376 ? 0 : -1)) != 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9102 = d;
                                    case CString(var382):
                                        switch (e2E6) {
                                            case TConst(var385):
                                                switch (var385) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CString(var390):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var390 < var382 ? 1 : (var382 == var390 ? 0 : -1)) != 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9102 = d;
                                    default:
                                        var9102 = var9;
                                }
                                var9103 = var9102;
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                var9103 = d;
                        }
                        var9112 = var9103;
                    case OpGt:
                        e2E7 = e2.e;
                        e1E7 = e1.e;
                        switch (e1E7) {
                            case TConst(var401):
                                switch (var401) {
                                    case CNull:
                                        switch (e2E7) {
                                            case TConst(enumParam1392):
                                                if (std.Type.enumIndex(enumParam1392) == 0) {
                                                    var409 = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                } else {
                                                    var409 = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                }
                                            default:
                                                var409 = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        d = var409;
                                        var9104 = d;
                                    case CBool(enumParam1391):
                                        switch (e2E7) {
                                            case TConst(var413):
                                                switch (var413) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CBool(enumParam1393):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((enumParam1391 == enumParam1393 ? 0 : 1) > 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9104 = d;
                                    case CInt(var423):
                                        switch (e2E7) {
                                            case TConst(var426):
                                                switch (var426) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CInt(enumParam1394):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(var423 - enumParam1394 > 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9104 = d;
                                    case CFloat(var437):
                                        switch (e2E7) {
                                            case TConst(var440):
                                                switch (var440) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CFloat(var445):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var445 < var437 ? 1 : (var437 == var445 ? 0 : -1)) > 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9104 = d;
                                    case CString(var451):
                                        switch (e2E7) {
                                            case TConst(var454):
                                                switch (var454) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CString(var459):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var459 < var451 ? 1 : (var451 == var459 ? 0 : -1)) > 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9104 = d;
                                    default:
                                        var9104 = var9;
                                }
                                var9105 = var9104;
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                var9105 = d;
                        }
                        var9112 = var9105;
                    case OpGte:
                        e2E8 = e2.e;
                        e1E8 = e1.e;
                        switch (e1E8) {
                            case TConst(var470):
                                switch (var470) {
                                    case CNull:
                                        switch (e2E8) {
                                            case TConst(enumParam1396):
                                                if (std.Type.enumIndex(enumParam1396) == 0) {
                                                    var478 = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                } else {
                                                    var478 = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                }
                                            default:
                                                var478 = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        d = var478;
                                        var9106 = d;
                                    case CBool(enumParam1395):
                                        switch (e2E8) {
                                            case TConst(var482):
                                                switch (var482) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CBool(enumParam1397):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((enumParam1395 == enumParam1397 ? 0 : 1) >= 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9106 = d;
                                    case CInt(var492):
                                        switch (e2E8) {
                                            case TConst(var495):
                                                switch (var495) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CInt(enumParam1398):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(var492 - enumParam1398 >= 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9106 = d;
                                    case CFloat(var506):
                                        switch (e2E8) {
                                            case TConst(var509):
                                                switch (var509) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CFloat(var514):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var514 < var506 ? 1 : (var506 == var514 ? 0 : -1)) >= 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9106 = d;
                                    case CString(var520):
                                        switch (e2E8) {
                                            case TConst(var523):
                                                switch (var523) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                    case CString(var528):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var528 < var520 ? 1 : (var520 == var528 ? 0 : -1)) >= 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9106 = d;
                                    default:
                                        var9106 = var9;
                                }
                                var9107 = var9106;
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                var9107 = d;
                        }
                        var9112 = var9107;
                    case OpLt:
                        e2E9 = e2.e;
                        e1E9 = e1.e;
                        switch (e1E9) {
                            case TConst(var539):
                                switch (var539) {
                                    case CNull:
                                        switch (e2E9) {
                                            case TConst(enumParam1400):
                                                if (std.Type.enumIndex(enumParam1400) == 0) {
                                                    var547 = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                } else {
                                                    var547 = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                }
                                            default:
                                                var547 = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        d = var547;
                                        var9108 = d;
                                    case CBool(enumParam1399):
                                        switch (e2E9) {
                                            case TConst(var551):
                                                switch (var551) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CBool(enumParam1401):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((enumParam1399 == enumParam1401 ? 0 : 1) < 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9108 = d;
                                    case CInt(var561):
                                        switch (e2E9) {
                                            case TConst(var564):
                                                switch (var564) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CInt(enumParam1402):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(var561 - enumParam1402 < 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9108 = d;
                                    case CFloat(var575):
                                        switch (e2E9) {
                                            case TConst(var578):
                                                switch (var578) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CFloat(var583):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var583 < var575 ? 1 : (var575 == var583 ? 0 : -1)) < 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9108 = d;
                                    case CString(var589):
                                        switch (e2E9) {
                                            case TConst(var592):
                                                switch (var592) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CString(var597):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var597 < var589 ? 1 : (var589 == var597 ? 0 : -1)) < 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9108 = d;
                                    default:
                                        var9108 = var9;
                                }
                                var9109 = var9108;
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                var9109 = d;
                        }
                        var9112 = var9109;
                    case OpLte:
                        e2E10 = e2.e;
                        e1E10 = e1.e;
                        switch (e1E10) {
                            case TConst(var608):
                                switch (var608) {
                                    case CNull:
                                        switch (e2E10) {
                                            case TConst(enumParam1404):
                                                if (std.Type.enumIndex(enumParam1404) == 0) {
                                                    var616 = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                } else {
                                                    var616 = hxsl.TExprDef.TConst(hxsl.Const.CBool(true));
                                                }
                                            default:
                                                var616 = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        d = var616;
                                        var9110 = d;
                                    case CBool(enumParam1403):
                                        switch (e2E10) {
                                            case TConst(var620):
                                                switch (var620) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CBool(enumParam1405):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((enumParam1403 == enumParam1405 ? 0 : 1) <= 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9110 = d;
                                    case CInt(var630):
                                        switch (e2E10) {
                                            case TConst(var633):
                                                switch (var633) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CInt(enumParam1406):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(var630 - enumParam1406 <= 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9110 = d;
                                    case CFloat(var644):
                                        switch (e2E10) {
                                            case TConst(var647):
                                                switch (var647) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CFloat(var652):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var652 < var644 ? 1 : (var644 == var652 ? 0 : -1)) <= 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9110 = d;
                                    case CString(var658):
                                        switch (e2E10) {
                                            case TConst(var661):
                                                switch (var661) {
                                                    case CNull:
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(false));
                                                    case CString(var666):
                                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool((var666 < var658 ? 1 : (var658 == var666 ? 0 : -1)) <= 0));
                                                    default:
                                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                                }
                                            default:
                                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                        var9110 = d;
                                    default:
                                        var9110 = var9;
                                }
                                var9111 = var9110;
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                                var9111 = d;
                        }
                        var9112 = var9111;
                    case OpAnd:
                        e2E11 = e2.e;
                        e1E11 = e1.e;
                        if (std.Type.enumIndex(e1E11) == 0) {
                            var677 = (std.Type.enumParameters(e1E11)[0] : hxsl.Const);
                            if (std.Type.enumIndex(var677) == 2) {
                                if (std.Type.enumIndex(e2E11) == 0) {
                                    var682 = (std.Type.enumParameters(e2E11)[0] : hxsl.Const);
                                    switch (var682) {
                                        case CInt(enumParam1407):
                                            d = hxsl.TExprDef.TConst(hxsl.Const.CInt((std.Type.enumParameters(var677)[0] : Int) & enumParam1407));
                                        default:
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                    }
                                } else {
                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            } else {
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                            }
                        } else {
                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpOr:
                        e2E12 = e2.e;
                        e1E12 = e1.e;
                        if (std.Type.enumIndex(e1E12) == 0) {
                            var698 = (std.Type.enumParameters(e1E12)[0] : hxsl.Const);
                            if (std.Type.enumIndex(var698) == 2) {
                                if (std.Type.enumIndex(e2E12) == 0) {
                                    var703 = (std.Type.enumParameters(e2E12)[0] : hxsl.Const);
                                    switch (var703) {
                                        case CInt(enumParam1408):
                                            d = hxsl.TExprDef.TConst(hxsl.Const.CInt((std.Type.enumParameters(var698)[0] : Int) | enumParam1408));
                                        default:
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                    }
                                } else {
                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            } else {
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                            }
                        } else {
                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpXor:
                        e2E13 = e2.e;
                        e1E13 = e1.e;
                        if (std.Type.enumIndex(e1E13) == 0) {
                            var719 = (std.Type.enumParameters(e1E13)[0] : hxsl.Const);
                            if (std.Type.enumIndex(var719) == 2) {
                                if (std.Type.enumIndex(e2E13) == 0) {
                                    var724 = (std.Type.enumParameters(e2E13)[0] : hxsl.Const);
                                    switch (var724) {
                                        case CInt(enumParam1409):
                                            d = hxsl.TExprDef.TConst(hxsl.Const.CInt((std.Type.enumParameters(var719)[0] : Int) ^ enumParam1409));
                                        default:
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                    }
                                } else {
                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            } else {
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                            }
                        } else {
                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpBoolAnd:
                        e2E14 = e2.e;
                        e1E14 = e1.e;
                        if (std.Type.enumIndex(e1E14) == 0) {
                            var740 = (std.Type.enumParameters(e1E14)[0] : hxsl.Const);
                            if (std.Type.enumIndex(var740) == 1) {
                                var31 = (std.Type.enumParameters(var740)[0] : Bool);
                                if (std.Type.enumIndex(e2E14) == 0) {
                                    var745 = (std.Type.enumParameters(e2E14)[0] : hxsl.Const);
                                    switch (var745) {
                                        case CBool(enumParam1410):
                                            d = hxsl.TExprDef.TConst(hxsl.Const.CBool(var31 && enumParam1410));
                                        default:
                                            if (var31 == false) {
                                                var751 = hxsl.TExprDef.TConst(hxsl.Const.CBool(var31));
                                            } else {
                                                var751 = e2.e;
                                            }
                                            d = var751;
                                    }
                                } else {
                                    if (var31 == false) {
                                        var753 = hxsl.TExprDef.TConst(hxsl.Const.CBool(var31));
                                    } else {
                                        var753 = e2.e;
                                    }
                                    d = var753;
                                }
                            } else {
                                if (std.Type.enumIndex(e2E14) == 0) {
                                    var756 = (std.Type.enumParameters(e2E14)[0] : hxsl.Const);
                                    switch (var756) {
                                        case CBool(enumParam1411):
                                            if (enumParam1411 == false) {
                                                var760 = hxsl.TExprDef.TConst(hxsl.Const.CBool(enumParam1411));
                                            } else {
                                                var760 = e1.e;
                                            }
                                            d = var760;
                                        default:
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                    }
                                } else {
                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            }
                        } else {
                            if (std.Type.enumIndex(e2E14) == 0) {
                                var765 = (std.Type.enumParameters(e2E14)[0] : hxsl.Const);
                                switch (var765) {
                                    case CBool(enumParam1412):
                                        if (enumParam1412 == false) {
                                            var769 = hxsl.TExprDef.TConst(hxsl.Const.CBool(enumParam1412));
                                        } else {
                                            var769 = e1.e;
                                        }
                                        d = var769;
                                    default:
                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            } else {
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                            }
                        }
                        var9112 = d;
                    case OpBoolOr:
                        e2E15 = e2.e;
                        e1E15 = e1.e;
                        if (std.Type.enumIndex(e1E15) == 0) {
                            var776 = (std.Type.enumParameters(e1E15)[0] : hxsl.Const);
                            if (std.Type.enumIndex(var776) == 1) {
                                var31 = (std.Type.enumParameters(var776)[0] : Bool);
                                if (std.Type.enumIndex(e2E15) == 0) {
                                    var781 = (std.Type.enumParameters(e2E15)[0] : hxsl.Const);
                                    switch (var781) {
                                        case CBool(enumParam1413):
                                            d = hxsl.TExprDef.TConst(hxsl.Const.CBool(var31 || enumParam1413));
                                        default:
                                            if (var31 == true) {
                                                var787 = hxsl.TExprDef.TConst(hxsl.Const.CBool(var31));
                                            } else {
                                                var787 = e2.e;
                                            }
                                            d = var787;
                                    }
                                } else {
                                    if (var31 == true) {
                                        var789 = hxsl.TExprDef.TConst(hxsl.Const.CBool(var31));
                                    } else {
                                        var789 = e2.e;
                                    }
                                    d = var789;
                                }
                            } else {
                                if (std.Type.enumIndex(e2E15) == 0) {
                                    var792 = (std.Type.enumParameters(e2E15)[0] : hxsl.Const);
                                    switch (var792) {
                                        case CBool(enumParam1414):
                                            if (enumParam1414 == true) {
                                                var796 = hxsl.TExprDef.TConst(hxsl.Const.CBool(enumParam1414));
                                            } else {
                                                var796 = e1.e;
                                            }
                                            d = var796;
                                        default:
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                    }
                                } else {
                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            }
                        } else {
                            if (std.Type.enumIndex(e2E15) == 0) {
                                var801 = (std.Type.enumParameters(e2E15)[0] : hxsl.Const);
                                switch (var801) {
                                    case CBool(enumParam1415):
                                        if (enumParam1415 == true) {
                                            var805 = hxsl.TExprDef.TConst(hxsl.Const.CBool(enumParam1415));
                                        } else {
                                            var805 = e1.e;
                                        }
                                        d = var805;
                                    default:
                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            } else {
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                            }
                        }
                        var9112 = d;
                    case OpShl:
                        e2E16 = e2.e;
                        e1E16 = e1.e;
                        if (std.Type.enumIndex(e1E16) == 0) {
                            var812 = (std.Type.enumParameters(e1E16)[0] : hxsl.Const);
                            if (std.Type.enumIndex(var812) == 2) {
                                if (std.Type.enumIndex(e2E16) == 0) {
                                    var817 = (std.Type.enumParameters(e2E16)[0] : hxsl.Const);
                                    switch (var817) {
                                        case CInt(enumParam1416):
                                            d = hxsl.TExprDef.TConst(hxsl.Const.CInt((std.Type.enumParameters(var812)[0] : Int) << enumParam1416));
                                        default:
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                    }
                                } else {
                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            } else {
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                            }
                        } else {
                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpShr:
                        e2E17 = e2.e;
                        e1E17 = e1.e;
                        if (std.Type.enumIndex(e1E17) == 0) {
                            var833 = (std.Type.enumParameters(e1E17)[0] : hxsl.Const);
                            if (std.Type.enumIndex(var833) == 2) {
                                if (std.Type.enumIndex(e2E17) == 0) {
                                    var838 = (std.Type.enumParameters(e2E17)[0] : hxsl.Const);
                                    switch (var838) {
                                        case CInt(enumParam1417):
                                            d = hxsl.TExprDef.TConst(hxsl.Const.CInt((std.Type.enumParameters(var833)[0] : Int) >> enumParam1417));
                                        default:
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                    }
                                } else {
                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            } else {
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                            }
                        } else {
                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpUShr:
                        e2E18 = e2.e;
                        e1E18 = e1.e;
                        if (std.Type.enumIndex(e1E18) == 0) {
                            var854 = (std.Type.enumParameters(e1E18)[0] : hxsl.Const);
                            if (std.Type.enumIndex(var854) == 2) {
                                if (std.Type.enumIndex(e2E18) == 0) {
                                    var859 = (std.Type.enumParameters(e2E18)[0] : hxsl.Const);
                                    switch (var859) {
                                        case CInt(enumParam1418):
                                            d = hxsl.TExprDef.TConst(hxsl.Const.CInt((std.Type.enumParameters(var854)[0] : Int) >>> enumParam1418));
                                        default:
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                    }
                                } else {
                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            } else {
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                            }
                        } else {
                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpMod:
                        e2E19 = e2.e;
                        e1E19 = e1.e;
                        switch (e1E19) {
                            case TConst(var875):
                                switch (var875) {
                                    case CInt(enumParam1419):
                                        if (std.Type.enumIndex(e2E19) == 0) {
                                            var880 = (std.Type.enumParameters(e2E19)[0] : hxsl.Const);
                                            switch (var880) {
                                                case CInt(enumParam1421):
                                                    var883 = enumParam1419;
                                                    var884 = enumParam1421;
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CInt(Std.int(var883 % var884)));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    case CFloat(enumParam1420):
                                        if (std.Type.enumIndex(e2E19) == 0) {
                                            var895 = (std.Type.enumParameters(e2E19)[0] : hxsl.Const);
                                            switch (var895) {
                                                case CFloat(enumParam1422):
                                                    d = hxsl.TExprDef.TConst(hxsl.Const.CFloat(enumParam1420 % enumParam1422));
                                                default:
                                                    d = hxsl.TExprDef.TBinop(op, e1, e2);
                                            }
                                        } else {
                                            d = hxsl.TExprDef.TBinop(op, e1, e2);
                                        }
                                    default:
                                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                                }
                            default:
                                d = hxsl.TExprDef.TBinop(op, e1, e2);
                        }
                        var9112 = d;
                    case OpAssignOp(_):
                        d = hxsl.TExprDef.TBinop(op, e1, e2);
                        var9112 = d;
                    case OpArrow:
                        throw "assert";
                    case OpIn:
                        throw "assert";
                    default:
                        var9112 = var9;
                }
                var9113 = var9112;
            case TUnop(op1, enumParam1354):
                e = enumParam1354;
                e = this.evalExpr(e);
                var eE3: hxsl.TExprDef = e.e;
                switch (eE3) {
                    case TConst(enumParam1423):
                        c1 = enumParam1423;
                        switch (op1) {
                            case OpNot:
                                switch (enumParam1423) {
                                    case CBool(enumParam1424):
                                        b = enumParam1424;
                                        d = hxsl.TExprDef.TConst(hxsl.Const.CBool(!enumParam1424));
                                    default:
                                        d = hxsl.TExprDef.TUnop(op1, e);
                                }
                            case OpNeg:
                                switch (enumParam1423) {
                                    case CInt(enumParam1425):
                                        i1 = enumParam1425;
                                        d = hxsl.TExprDef.TConst(hxsl.Const.CInt(-enumParam1425));
                                    case CFloat(enumParam1426):
                                        f1 = enumParam1426;
                                        d = hxsl.TExprDef.TConst(hxsl.Const.CFloat(-enumParam1426));
                                    default:
                                        d = hxsl.TExprDef.TUnop(op1, e);
                                }
                            default:
                                d = hxsl.TExprDef.TUnop(op1, e);
                        }
                    default:
                        d = hxsl.TExprDef.TUnop(op1, e);
                }
                var9113 = d;
            case TVarDecl(enumParam1355, init):
                v = enumParam1355;
                var mapVar2: CrashlinkStructs.Rec179 = this.mapVar(enumParam1355);
                if (init == null) {
                    var19 = null;
                } else {
                    var19 = this.evalExpr(init);
                }
                d = hxsl.TExprDef.TVarDecl(mapVar2, var19);
                var9113 = d;
            case TCall(enumParam1356, eargs):
                var c11: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = enumParam1356;
                var c2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.evalExpr(enumParam1356);
                var var24: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                var var932: Int = 0;
                while (true) {
                    if (var932 >= eargs.length) {
                        break;
                    }
                    a = eargs[var932];
                    var932++;
                    var24.push(cast this.evalExpr(a));
                }
                var args: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = var24;
                var c2E: hxsl.TExprDef = c2.e;
                switch (c2E) {
                    case TVar(enumParam1427):
                        var31 = this.inlineCalls;
                        if (!var31) {
                            d = hxsl.TExprDef.TCall(c2, var24);
                        } else {
                            v = enumParam1427;
                            if (this.funMap.exists(v)) {
                                f = this.funMap.get(v);
                                outExprs = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                                undo = ([] : Array<(Void -> Void)>);
                                argsLength = f.args.length;
                                for (i1 in 0...argsLength) {
                                    fArgs = cast f.args;
                                    v12 = f.args[i1];
                                    e1 = args[i1];
                                    e1E20 = e1.e;
                                    switch (e1E20) {
                                        case TConst(_):
                                            v12Id = v12.id;
                                            get3 = this.constants.get(v12.id);
                                            old21 = get3;
                                            var980 = () -> {
        if (old21 == null) {
            this.constants.remove(v12.id);
        } else {
            this.constants.set(v12.id, old21);
        }
        return;
    };
                                            undo.push(var980);
                                            this.constants.set(v12.id, e1.e);
                                        case TVar(var17):
                                            type2 = var17.type;
                                            qualifiers2 = var17.qualifiers;
                                            parent2 = var17.parent;
                                            name2 = var17.name;
                                            id2 = var17.id;
                                            kind2 = var17.kind;
                                            var988 = std.Type.enumIndex(var17.kind);
                                            switch (var988) {
                                                case 0, 1, 2:
                                                default:
                                                    varMap4 = this.varMap;
                                                    get4 = this.varMap.get(v12);
                                                    old1 = get4;
                                                    if (old1 == null) {
                                                        undo.push(() -> this.varMap.remove(v12));
                                                    } else {
                                                        varMap5 = this.varMap;
                                                        this.varMap.remove(v12);
                                                        undo.push(() -> this.varMap.set(v12, old1));
                                                    }
                                                    v22 = this.mapVar(v12);
                                                    var999 = hxsl.TExprDef.TVarDecl(v22, e1);
                                                    var998 = cast {};
                                                    var998.e = var999;
                                                    var72 = hxsl.Type.TVoid;
                                                    var998.t = var72;
                                                    e1P2 = e1.p;
                                                    var998.p = e1.p;
                                                    outExprs.push(var998);
                                                    continue;
                                            }
                                            v12Id2 = v12.id;
                                            get5 = this.constants.get(v12.id);
                                            old = get5;
                                            var1006 = () -> {
        if (old == null) {
            this.constants.remove(v12.id);
        } else {
            this.constants.set(v12.id, old);
        }
        return;
    };
                                            undo.push(var1006);
                                            this.constants.set(v12.id, e1.e);
                                        default:
                                            varMap2 = this.varMap;
                                            get2 = this.varMap.get(v12);
                                            old1001 = get2;
                                            if (old1001 == null) {
                                                undo.push(() -> this.varMap.remove(v12));
                                            } else {
                                                varMap3 = this.varMap;
                                                this.varMap.remove(v12);
                                                undo.push(() -> this.varMap.set(v12, old1001));
                                            }
                                            v21 = this.mapVar(v12);
                                            var973 = hxsl.TExprDef.TVarDecl(v21, e1);
                                            var972 = cast {};
                                            var972.e = var973;
                                            var67 = hxsl.Type.TVoid;
                                            var972.t = var67;
                                            e1P = e1.p;
                                            var972.p = e1.p;
                                            outExprs.push(var972);
                                    }
                                }
                                e1 = this.handleReturn(this.evalExpr(f.expr, false), true);
                                var1012 = 0;
                                while (true) {
                                    if (var1012 >= undo.length) {
                                        break;
                                    }
                                    u = undo[var1012];
                                    var1012++;
                                    u();
                                }
                                e1E21 = e1.e;
                                switch (e1E21) {
                                    case TBlock(enumParam1428):
                                        el = cast enumParam1428;
                                        var1020 = 0;
                                        while (true) {
                                            if (var1020 >= el.length) {
                                                break;
                                            }
                                            e2 = el[var1020];
                                            var1020++;
                                            outExprs.push(e2);
                                        }
                                    default:
                                        outExprs.push(e1);
                                }
                                d = hxsl.TExprDef.TBlock(outExprs);
                            } else {
                                d = hxsl.Ast.Error.t("Cannot eval non-static call expresssion '" + (new hxsl.Printer()).exprString(c2) + "'", c2.p);
                            }
                        }
                    case TGlobal(g):
                        v11 = this.evalCall(g, var24, eargs, e.p);
                        d = (v11 != null ? v11 : hxsl.TExprDef.TCall(c2, var24));
                    default:
                        d = hxsl.Ast.Error.t("Cannot eval non-static call expresssion '" + (new hxsl.Printer()).exprString(c2) + "'", c2.p);
                }
                var9113 = d;
            case TSwiz(enumParam1357, r):
                e = enumParam1357;
                d = hxsl.TExprDef.TSwiz(this.evalExpr(enumParam1357), cast r.copy());
                var9113 = d;
            case TIf(econd, eif, eelse):
                var econd1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.evalExpr(econd);
                var econd1E: hxsl.TExprDef = econd1.e;
                if (std.Type.enumIndex(econd1E) == 0) {
                    var1045 = (std.Type.enumParameters(econd1E)[0] : hxsl.Const);
                    switch (var1045) {
                        case CBool(enumParam1429):
                            b = enumParam1429;
                            if (enumParam1429) {
                                var1048 = this.evalExpr(eif, isVal).e;
                            } else {
                                if (eelse == null) {
                                    var1048 = hxsl.TExprDef.TConst(hxsl.Const.CNull);
                                } else {
                                    var1048 = this.evalExpr(eelse, isVal).e;
                                }
                            }
                            d = var1048;
                        default:
                            if (isVal && eelse != null && this.eliminateConditionals) {
                                var1051 = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Mix), t: e.t, p: e.p };
                                var1058 = new hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>(3);
                                var1058[0] = this.evalExpr(eelse, true);
                                var1058[1] = this.evalExpr(eif, true);
                                var74 = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.ToFloat), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: econd1.p };
                                var1058[2] = cast { e: hxsl.TExprDef.TCall(var74, [econd1]), t: hxsl.Type.TFloat, p: e.p };
                                d = hxsl.TExprDef.TCall(var1051, cast hl.types.ArrayObj.alloc(var1058));
                            } else {
                                eif = this.evalExpr(eif, isVal);
                                if (eelse != null) {
                                    eelse = this.evalExpr(eelse, isVal);
                                    eelseE = eelse.e;
                                    switch (eelseE) {
                                        case TConst(CNull):
                                            eelse = null;
                                        default:
                                    }
                                }
                                d = hxsl.TExprDef.TIf(econd1, eif, eelse);
                            }
                    }
                } else {
                    if (isVal && eelse != null && this.eliminateConditionals) {
                        var1090 = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Mix), t: e.t, p: e.p };
                        var1097 = new hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>(3);
                        var1097[0] = this.evalExpr(eelse, true);
                        var1097[1] = this.evalExpr(eif, true);
                        var1103 = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.ToFloat), t: hxsl.Type.TFun(([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>)), p: econd1.p };
                        var1097[2] = cast { e: hxsl.TExprDef.TCall(var1103, [econd1]), t: hxsl.Type.TFloat, p: e.p };
                        d = hxsl.TExprDef.TCall(var1090, cast hl.types.ArrayObj.alloc(var1097));
                    } else {
                        eif = this.evalExpr(eif, isVal);
                        if (eelse != null) {
                            eelse = this.evalExpr(eelse, isVal);
                            eelseE2 = eelse.e;
                            switch (eelseE2) {
                                case TConst(CNull):
                                    eelse = null;
                                default:
                            }
                        }
                        d = hxsl.TExprDef.TIf(econd1, eif, eelse);
                    }
                }
                var9113 = d;
            case TDiscard:
                d = hxsl.TExprDef.TDiscard;
                var9113 = d;
            case TReturn(enumParam1358):
                e = enumParam1358;
                if (enumParam1358 == null) {
                    var1134 = null;
                } else {
                    var1134 = this.evalExpr(enumParam1358);
                }
                d = hxsl.TExprDef.TReturn(var1134);
                var9113 = d;
            case TFor(enumParam1360, it, enumParam1359):
                loop = enumParam1359;
                v = enumParam1360;
                v22 = this.mapVar(enumParam1360);
                var it1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.evalExpr(it);
                var it1E: hxsl.TExprDef = it1.e;
                switch (it1E) {
                    case TBinop(enumParam1430, var1140, var1139):
                        if (std.Type.enumIndex(enumParam1430) == 21) {
                            t2 = var1140.t;
                            p3 = var1140.p;
                            e4 = var1140.e;
                            if (std.Type.enumIndex(e4) == 0) {
                                var1148 = (std.Type.enumParameters(e4)[0] : hxsl.Const);
                                switch (var1148) {
                                    case CInt(enumParam1431):
                                        t3 = var1139.t;
                                        p2 = var1139.p;
                                        e5 = var1139.e;
                                        if (std.Type.enumIndex(e5) == 0) {
                                            var1155 = (std.Type.enumParameters(e5)[0] : hxsl.Const);
                                            switch (var1155) {
                                                case CInt(enumParam1432):
                                                    start = enumParam1431;
                                                    len = enumParam1432;
                                                    if (this.unrollLoops) {
                                                        out1 = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                                                        for (i in start...len) {
                                                            constants2 = this.constants;
                                                            vId = v.id;
                                                            var1165 = hxsl.Const.CInt(i);
                                                            var1166 = hxsl.TExprDef.TConst(var1165);
                                                            constants2.set(vId, var1166);
                                                            out1.push(cast this.evalExpr(loop, false));
                                                        }
                                                        this.constants.remove(v.id);
                                                        e11001 = hxsl.TExprDef.TBlock(out1);
                                                    } else {
                                                        e11001 = hxsl.TExprDef.TFor(v22, it1, this.evalExpr(loop, false));
                                                    }
                                                default:
                                                    e11001 = hxsl.TExprDef.TFor(v22, it1, this.evalExpr(loop, false));
                                            }
                                        } else {
                                            e11001 = hxsl.TExprDef.TFor(v22, it1, this.evalExpr(loop, false));
                                        }
                                    default:
                                        e11001 = hxsl.TExprDef.TFor(v22, it1, this.evalExpr(loop, false));
                                }
                            } else {
                                e11001 = hxsl.TExprDef.TFor(v22, it1, this.evalExpr(loop, false));
                            }
                        } else {
                            e11001 = hxsl.TExprDef.TFor(v22, it1, this.evalExpr(loop, false));
                        }
                    default:
                        e11001 = hxsl.TExprDef.TFor(v22, it1, this.evalExpr(loop, false));
                }
                this.varMap.remove(v);
                d = e11001;
                var9113 = e11001;
            case TContinue:
                d = hxsl.TExprDef.TContinue;
                var9113 = d;
            case TBreak:
                d = hxsl.TExprDef.TBreak;
                var9113 = d;
            case TArray(enumParam1362, enumParam1361):
                e21 = enumParam1361;
                e11 = enumParam1362;
                e1 = this.evalExpr(enumParam1362);
                e2 = this.evalExpr(e21);
                var e2E20: hxsl.TExprDef = e2.e;
                var e1E22: hxsl.TExprDef = e1.e;
                if (std.Type.enumIndex(e1E22) == 17) {
                    if (std.Type.enumIndex(e2E20) == 0) {
                        var1194 = (std.Type.enumParameters(e2E20)[0] : hxsl.Const);
                        switch (var1194) {
                            case CInt(enumParam1433):
                                el = cast std.Type.enumParameters(e1E22)[0];
                                i1 = enumParam1433;
                                if (i1 >= 0 && i1 < el.length) {
                                    var1203 = el[i1].e;
                                } else {
                                    var1203 = hxsl.TExprDef.TArray(e1, e2);
                                }
                                d = var1203;
                            default:
                                d = hxsl.TExprDef.TArray(e1, e2);
                        }
                    } else {
                        d = hxsl.TExprDef.TArray(e1, e2);
                    }
                } else {
                    d = hxsl.TExprDef.TArray(e1, e2);
                }
                var9113 = d;
            case TArrayDecl(enumParam1363):
                el = cast enumParam1363;
                var var1210: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                var var1211: Int = 0;
                while (true) {
                    if (var1211 >= el.length) {
                        break;
                    }
                    e = el[var1211];
                    var1211++;
                    var1210.push(cast this.evalExpr(e));
                }
                d = hxsl.TExprDef.TArrayDecl(var1210);
                var9113 = d;
            case TSwitch(enumParam1364, cases, def):
                e = enumParam1364;
                e1 = this.evalExpr(enumParam1364);
                var var1222: Array<{ var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; }> = ([] : Array<{ var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; }>);
                var var1223: Int = 0;
                while (true) {
                    if (var1223 >= cases.length) {
                        break;
                    }
                    c = cases[var1223];
                    var1223++;
                    var27 = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                    var1231 = 0;
                    cValues = cast c.values;
                    while (true) {
                        if (var1231 >= cValues.length) {
                            break;
                        }
                        v1 = cValues[var1231];
                        var1231++;
                        var27.push(cast this.evalExpr(v1));
                    }
                    var94 = cast {};
                    var94.values = var27;
                    cExpr = c.expr;
                    evalExpr2 = this.evalExpr(c.expr, isVal);
                    var94.expr = evalExpr2;
                    var1222.push(var94);
                }
                var cases1: Array<{ var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; }> = var1222;
                if (def == null) {
                    def1 = null;
                } else {
                    def1 = this.evalExpr(def, isVal);
                }
                var hasCase: Bool = false;
                var e1E23: hxsl.TExprDef = e1.e;
                if (std.Type.enumIndex(e1E23) == 0) {
                    c1 = (std.Type.enumParameters(e1E23)[0] : hxsl.Const);
                    switch (c1) {
                        case CInt(val):
                            var1246 = 0;
                            while (true) {
                                if (var1246 >= cases1.length) {
                                    break;
                                }
                                c = cases1[var1246];
                                var1246++;
                                var1251 = 0;
                                cValues2 = cast c.values;
                                while (true) {
                                    if (var1251 >= cValues2.length) {
                                        break;
                                    }
                                    v1 = cValues2[var1251];
                                    var1251++;
                                    v1E = v1.e;
                                    switch (v1E) {
                                        case TConst(cst):
                                            switch (cst) {
                                                case CInt(enumParam1434):
                                                    k1 = enumParam1434;
                                                    if (enumParam1434 == val) {
                                                        return c.expr;
                                                    }
                                                    continue;
                                                case CFloat(enumParam1435):
                                                    k = enumParam1435;
                                                    var1262 = val;
                                                    if (enumParam1435 == var1262) {
                                                        return c.expr;
                                                    }
                                                    continue;
                                                default:
                                            }
                                        default:
                                            hasCase = true;
                                    }
                                }
                            }
                        default:
                            throw "Unsupported switch constant " + Std.string(c1);
                    }
                } else {
                    hasCase = true;
                }
                if (hasCase) {
                    var1267 = hxsl.TExprDef.TSwitch(e1, cases1, def1);
                } else {
                    if (def1 == null) {
                        var1267 = hxsl.TExprDef.TBlock(([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>));
                    } else {
                        var1267 = def1.e;
                    }
                }
                d = var1267;
                var9113 = d;
            case TWhile(cond, enumParam1365, normalWhile):
                loop = enumParam1365;
                var cond1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.evalExpr(cond);
                var loop1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.evalExpr(loop, false);
                d = hxsl.TExprDef.TWhile(cond1, loop1, normalWhile);
                var9113 = d;
            case TMeta(name, args1, enumParam1366):
                e = enumParam1366;
                if (name == "unroll") {
                    old2 = this.unrollLoops;
                    this.unrollLoops = true;
                    e21 = this.evalExpr(enumParam1366, isVal);
                    this.unrollLoops = false;
                } else {
                    e21 = this.evalExpr(enumParam1366, isVal);
                }
                d = hxsl.TExprDef.TMeta(name, cast args1, e21);
                var9113 = d;
            default:
                var9113 = eE;
        }
        return { e: var9113, t: e.t, p: e.p };
    }
}
