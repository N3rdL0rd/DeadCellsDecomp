package hxsl;

class Error {
    public var msg: String;
    public var pos: { var file: String; var max: Int; var min: Int; };

    public function new(msg: String, pos: { var file: String; var max: Int; var min: Int; }) {
        this.msg = msg;
        this.pos = pos;
    }

    public static function t(msg: String, pos: { var file: String; var max: Int; var min: Int; }): Dynamic {
        throw new hxsl.Ast.Error(msg, pos);
    }

    public function toString(): String {
        return 'Error(${this.msg})@${Std.string(this.pos)}';
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}

class Tools {
    public static var UID: Int = 0;
    public static var SWIZ: Array<hxsl.Component> = std.Type.allEnums(hxsl.Component);
    public static var MAX_CHANNELS_BITS: Int = 3;

    public static function size(t: hxsl.Type): Int {
        var n: Int;
        var s: Int;
        var v: CrashlinkStructs.Rec179;
        var t1: hxsl.Type;
        var v1: Int;
        switch (t) {
            case TVoid:
                return 0;
            case TInt, TFloat:
                return 1;
            case TBool, TString, TSampler2D, TSampler2DArray, TSamplerCube:
                return 0;
            case TVec(enumParam38, _):
                n = enumParam38;
                return enumParam38;
            case TMat3:
                return 9;
            case TMat4:
                return 16;
            case TMat3x4:
                return 12;
            case TBytes(enumParam39):
                s = enumParam39;
                return enumParam39;
            case TStruct(vl):
                s = 0;
                var var5: Int = 0;
                while (true) {
                    if (var5 >= vl.length) {
                        break;
                    }
                    v = vl[var5];
                    var5++;
                    s += hxsl.Ast.Tools.size(v.type);
                }
                return s;
            case TFun(_):
                return 0;
            case TArray(enumParam40, var11):
                t1 = enumParam40;
                switch (var11) {
                    case SConst(enumParam43):
                        v1 = enumParam43;
                        return hxsl.Ast.Tools.size(enumParam40) * enumParam43;
                    case SVar(_):
                        return 0;
                    default:
                        return 0;
                }
            case TBuffer(enumParam42, var25):
                switch (var25) {
                    case SConst(enumParam44):
                        t1 = enumParam42;
                        v1 = enumParam44;
                        return hxsl.Ast.Tools.size(t1) * v1;
                    default:
                }
                return 0;
            case TChannel(enumParam41):
                n = enumParam41;
                return enumParam41;
            default:
                return 0;
        }
    }

    public static function map(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, f: (({ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }) -> { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; })): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var var510: hxsl.TExprDef;
        var ed: hxsl.TExprDef;
        var el: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var e1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var v1: CrashlinkStructs.Rec179;
        var var45: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var args: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var a: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var24: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var64: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var loop: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var c: { var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; };
        var var17: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var var98: Int;
        var cValues: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var v: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var107: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eE: hxsl.TExprDef = e.e;
        var var5: hxsl.TExprDef = eE;
        switch (eE) {
            case TConst(_):
                var510 = e.e;
            case TVar(_):
                var510 = e.e;
            case TGlobal(_):
                var510 = e.e;
            case TParenthesis(enumParam131):
                e = enumParam131;
                ed = hxsl.TExprDef.TParenthesis(f(enumParam131));
                var510 = ed;
            case TBlock(enumParam132):
                el = cast enumParam132;
                var var12: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                var var37: Int = 0;
                while (true) {
                    if (var37 >= el.length) {
                        break;
                    }
                    e = el[var37];
                    var37++;
                    var12.push(cast f(e));
                }
                ed = hxsl.TExprDef.TBlock(var12);
                var510 = ed;
            case TBinop(op, enumParam133, e2):
                e1 = enumParam133;
                ed = hxsl.TExprDef.TBinop(op, f(enumParam133), f(e2));
                var510 = ed;
            case TUnop(op1, enumParam134):
                e1 = enumParam134;
                ed = hxsl.TExprDef.TUnop(op1, f(enumParam134));
                var510 = ed;
            case TVarDecl(enumParam135, init):
                v1 = enumParam135;
                if (init != null) {
                    var45 = f(init);
                } else {
                    var45 = null;
                }
                ed = hxsl.TExprDef.TVarDecl(v1, var45);
                var510 = ed;
            case TCall(enumParam137, enumParam136):
                args = cast enumParam136;
                e = enumParam137;
                var var47: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = f(enumParam137);
                var var51: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                var var52: Int = 0;
                while (true) {
                    if (var52 >= args.length) {
                        break;
                    }
                    a = args[var52];
                    var52++;
                    var51.push(cast f(a));
                }
                ed = hxsl.TExprDef.TCall(var47, var51);
                var510 = ed;
            case TSwiz(enumParam138, c1):
                e = enumParam138;
                ed = hxsl.TExprDef.TSwiz(f(enumParam138), cast c1);
                var510 = ed;
            case TIf(econd, eif, eelse):
                var var62: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = f(econd);
                var var23: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = f(eif);
                if (eelse != null) {
                    var24 = f(eelse);
                } else {
                    var24 = null;
                }
                ed = hxsl.TExprDef.TIf(var62, var23, var24);
                var510 = ed;
            case TDiscard, TContinue, TBreak:
                var510 = e.e;
            case TReturn(enumParam139):
                e = enumParam139;
                if (enumParam139 != null) {
                    var64 = f(enumParam139);
                } else {
                    var64 = null;
                }
                ed = hxsl.TExprDef.TReturn(var64);
                var510 = ed;
            case TFor(enumParam141, it, enumParam140):
                loop = enumParam140;
                v1 = enumParam141;
                ed = hxsl.TExprDef.TFor(enumParam141, f(it), f(enumParam140));
                var510 = ed;
            case TArray(enumParam142, index):
                e1 = enumParam142;
                ed = hxsl.TExprDef.TArray(f(enumParam142), f(index));
                var510 = ed;
            case TArrayDecl(enumParam143):
                el = cast enumParam143;
                var var76: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                var var77: Int = 0;
                while (true) {
                    if (var77 >= el.length) {
                        break;
                    }
                    e = el[var77];
                    var77++;
                    var76.push(cast f(e));
                }
                ed = hxsl.TExprDef.TArrayDecl(var76);
                var510 = ed;
            case TSwitch(enumParam144, cases, def):
                e1 = enumParam144;
                var var85: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = f(enumParam144);
                var var89: Array<{ var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; }> = ([] : Array<{ var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; }>);
                var var90: Int = 0;
                while (true) {
                    if (var90 >= cases.length) {
                        break;
                    }
                    c = cases[var90];
                    var90++;
                    var17 = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                    var98 = 0;
                    cValues = cast c.values;
                    while (true) {
                        if (var98 >= cValues.length) {
                            break;
                        }
                        v = cValues[var98];
                        var98++;
                        var17.push(cast f(v));
                    }
                    var89.push({ values: var17, expr: f(c.expr) });
                }
                if (def == null) {
                    var107 = null;
                } else {
                    var107 = f(def);
                }
                ed = hxsl.TExprDef.TSwitch(var85, var89, var107);
                var510 = ed;
            case TWhile(enumParam146, enumParam145, normalWhile):
                loop = enumParam145;
                e1 = enumParam146;
                ed = hxsl.TExprDef.TWhile(f(enumParam146), f(enumParam145), normalWhile);
                var510 = ed;
            case TMeta(m, enumParam148, enumParam147):
                e = enumParam147;
                args = cast enumParam148;
                ed = hxsl.TExprDef.TMeta(m, enumParam148, f(enumParam147));
                var510 = ed;
            default:
                var510 = eE;
        }
        return { e: var510, t: e.t, p: e.p };
    }

    public static function iter(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, f: (({ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }) -> Void)): Void {
        var el: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var e1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var a: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var loop: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var c: { var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; };
        var var11: Int;
        var cValues: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var v: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TConst(_):
            case TVar(_):
            case TGlobal(_):
            case TParenthesis(enumParam60):
                e = enumParam60;
                f(enumParam60);
            case TBlock(enumParam61):
                el = cast enumParam61;
                var var23: Int = 0;
                while (true) {
                    if (var23 >= el.length) {
                        break;
                    }
                    e = el[var23];
                    var23++;
                    f(e);
                }
            case TBinop(_, enumParam62, e2):
                e1 = enumParam62;
                f(enumParam62);
                f(e2);
            case TUnop(_, enumParam63):
                e1 = enumParam63;
                f(enumParam63);
            case TVarDecl(_, init):
                if (init != null) {
                    f(init);
                }
            case TCall(enumParam64, args):
                e = enumParam64;
                f(enumParam64);
                var var26: Int = 0;
                while (true) {
                    if (var26 >= args.length) {
                        break;
                    }
                    a = args[var26];
                    var26++;
                    f(a);
                }
            case TSwiz(enumParam65, _):
                e = enumParam65;
                f(enumParam65);
            case TIf(econd, eif, eelse):
                f(econd);
                f(eif);
                if (eelse != null) {
                    f(eelse);
                }
            case TDiscard, TContinue, TBreak:
            case TReturn(enumParam66):
                e = enumParam66;
                if (enumParam66 != null) {
                    f(enumParam66);
                }
            case TFor(_, it, enumParam67):
                loop = enumParam67;
                f(it);
                f(enumParam67);
            case TArray(enumParam68, index):
                e = enumParam68;
                f(enumParam68);
                f(index);
            case TArrayDecl(enumParam69):
                el = cast enumParam69;
                var var32: Int = 0;
                while (true) {
                    if (var32 >= el.length) {
                        break;
                    }
                    e = el[var32];
                    var32++;
                    f(e);
                }
            case TSwitch(enumParam70, cases, def):
                e = enumParam70;
                f(enumParam70);
                var var37: Int = 0;
                while (true) {
                    if (var37 >= cases.length) {
                        break;
                    }
                    c = cases[var37];
                    var37++;
                    var11 = 0;
                    cValues = cast c.values;
                    while (true) {
                        if (var11 >= cValues.length) {
                            break;
                        }
                        v = cValues[var11];
                        var11++;
                        f(v);
                    }
                    f(c.expr);
                }
                if (def != null) {
                    f(def);
                }
            case TWhile(enumParam72, enumParam71, _):
                loop = enumParam71;
                e = enumParam72;
                f(enumParam72);
                f(enumParam71);
            case TMeta(_, _, enumParam73):
                e = enumParam73;
                f(enumParam73);
        }
    }

    public static function hasSideEffect(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Bool {
        var el: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var e1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var loop: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var c: { var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; };
        var var11: Int;
        var cValues: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var v: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TConst(_):
                return false;
            case TVar(_):
                return false;
            case TGlobal(_):
                return false;
            case TParenthesis(enumParam100):
                e = enumParam100;
                return hxsl.Ast.Tools.hasSideEffect(enumParam100);
            case TBlock(enumParam101):
                el = cast enumParam101;
                var var26: Int = 0;
                while (true) {
                    if (var26 >= el.length) {
                        break;
                    }
                    e = el[var26];
                    var26++;
                    if (hxsl.Ast.Tools.hasSideEffect(e)) {
                        return true;
                    }
                }
                return false;
            case TBinop(var15, enumParam102, e2):
                e1 = enumParam102;
                switch (var15) {
                    case OpAssign:
                        return true;
                    case OpAssignOp(_):
                        return true;
                    default:
                        if (!hxsl.Ast.Tools.hasSideEffect(enumParam102)) {
                            return hxsl.Ast.Tools.hasSideEffect(e2);
                        }
                        return true;
                }
            case TUnop(_, enumParam103):
                e1 = enumParam103;
                return hxsl.Ast.Tools.hasSideEffect(enumParam103);
            case TVarDecl(_, _):
                return true;
            case TCall(_, _):
                return true;
            case TSwiz(enumParam104, _):
                e = enumParam104;
                return hxsl.Ast.Tools.hasSideEffect(enumParam104);
            case TIf(econd, eif, eelse):
                if (!hxsl.Ast.Tools.hasSideEffect(econd) && !hxsl.Ast.Tools.hasSideEffect(eif)) {
                    if (eelse != null) {
                        return hxsl.Ast.Tools.hasSideEffect(eelse);
                    }
                    return false;
                }
                return true;
            case TDiscard, TContinue, TBreak:
                return true;
            case TReturn(_):
                return true;
            case TFor(_, it, enumParam105):
                loop = enumParam105;
                if (!hxsl.Ast.Tools.hasSideEffect(it)) {
                    return hxsl.Ast.Tools.hasSideEffect(enumParam105);
                }
                return true;
            case TArray(enumParam106, index):
                e = enumParam106;
                if (!hxsl.Ast.Tools.hasSideEffect(enumParam106)) {
                    return hxsl.Ast.Tools.hasSideEffect(index);
                }
                return true;
            case TArrayDecl(enumParam107):
                el = cast enumParam107;
                var var59: Int = 0;
                while (true) {
                    if (var59 >= el.length) {
                        break;
                    }
                    e = el[var59];
                    var59++;
                    if (hxsl.Ast.Tools.hasSideEffect(e)) {
                        return true;
                    }
                }
                return false;
            case TSwitch(enumParam108, cases, def):
                e = enumParam108;
                var var67: Int = 0;
                while (true) {
                    if (var67 >= cases.length) {
                        break;
                    }
                    c = cases[var67];
                    var67++;
                    var11 = 0;
                    cValues = cast c.values;
                    while (true) {
                        if (var11 >= cValues.length) {
                            break;
                        }
                        v = cValues[var11];
                        var11++;
                        if (hxsl.Ast.Tools.hasSideEffect(v)) {
                            return true;
                        }
                    }
                    if (hxsl.Ast.Tools.hasSideEffect(c.expr)) {
                        return true;
                    }
                }
                if (!hxsl.Ast.Tools.hasSideEffect(e)) {
                    if (def != null) {
                        return hxsl.Ast.Tools.hasSideEffect(def);
                    }
                    return false;
                }
                return true;
            case TWhile(enumParam110, enumParam109, _):
                loop = enumParam109;
                e = enumParam110;
                if (!hxsl.Ast.Tools.hasSideEffect(enumParam110)) {
                    return hxsl.Ast.Tools.hasSideEffect(enumParam109);
                }
                return true;
            case TMeta(_, _, enumParam111):
                e = enumParam111;
                return hxsl.Ast.Tools.hasSideEffect(enumParam111);
            default:
                return false;
        }
    }

    public static function toString(t: hxsl.Type): String {
        var var310: String;
        var var3: String = "";
        var v: CrashlinkStructs.Rec179;
        var s: hxsl.SizeDecl;
        var i: Int;
        switch (t) {
            case TVec(size, t1):
                switch (t1) {
                    case VInt:
                        var310 = "I";
                    case VFloat:
                        var310 = "";
                    case VBool:
                        var310 = "B";
                    default:
                        var310 = var3;
                }
                return var310 + "Vec" + size;
            case TBytes(n):
                return "Bytes" + n;
            case TStruct(vl):
                var var13: Array<String> = ([] : Array<String>);
                var var32: Int = 0;
                while (true) {
                    if (var32 >= vl.length) {
                        break;
                    }
                    v = vl[var32];
                    var32++;
                    var3 = v.name;
                    var13.push(v.name + " : " + hxsl.Ast.Tools.toString(v.type));
                }
                return "{" + var13.join(",") + "}";
            case TArray(t2, enumParam71):
                s = enumParam71;
                var3 = hxsl.Ast.Tools.toString(t2);
                var var41: String = "[";
                var3 = var3 + "[";
                switch (s) {
                    case SConst(enumParam73):
                        i = enumParam73;
                        var41 = "" + enumParam73;
                    case SVar(enumParam74):
                        v = enumParam74;
                        var41 = v.name;
                }
                return var3 + var41 + "]";
            case TBuffer(_, enumParam72):
                s = enumParam72;
                t = (std.Type.enumParameters(t)[0] : hxsl.Type);
                var3 = "buffer " + hxsl.Ast.Tools.toString(t);
                var var53: String = "[";
                var3 = var3 + "[";
                switch (s) {
                    case SConst(enumParam75):
                        i = enumParam75;
                        var53 = "" + enumParam75;
                    case SVar(enumParam76):
                        v = enumParam76;
                        var53 = v.name;
                }
                return var3 + var53 + "]";
            default:
                return std.Type.enumConstructor(t).substr(1, null);
        }
    }

    public static function isSampler(t: hxsl.Type): Bool {
        switch (t) {
            case TSampler2D, TSampler2DArray, TSamplerCube:
            case TChannel(_):
                return true;
            default:
                return false;
        }
        return true;
    }

    public static function hasQualifier(v: CrashlinkStructs.Rec179, q: hxsl.VarQualifier): Bool {
        if (v.qualifiers != null) {
            for (q2 in v.qualifiers) {
                if (q2 == q) {
                    return true;
                }
            }
        }
        return false;
    }

    public static function isConst(v: CrashlinkStructs.Rec179): Bool {
        var var4: Bool;
        var vType: hxsl.Type = v.type;
        switch (vType) {
            case TChannel(_):
                var4 = true;
            default:
                var4 = false;
        }
        if (var4) {
            return true;
        }
        if (v.qualifiers != null) {
            for (q in v.qualifiers) {
                switch ((q : hxsl.VarQualifier)) {
                    case Const(_):
                        return true;
                    default:
                }
            }
        }
        return false;
    }

    public static function getConstBits(v: CrashlinkStructs.Rec179): Int {
        var q: hxsl.VarQualifier;
        var bits: Int;
        var vType: hxsl.Type = v.type;
        switch (vType) {
            case TInt:
                var var12: Int = 0;
                var vQualifiers: Array<hxsl.VarQualifier> = cast v.qualifiers;
                while (true) {
                    if (var12 >= vQualifiers.length) {
                        break;
                    }
                    q = vQualifiers[var12];
                    var12++;
                    switch (q) {
                        case Const(n):
                            if (n != null) {
                                bits = 0;
                                while (cast(n, Int) >= 1 << bits) {
                                    bits++;
                                }
                                return bits;
                            }
                            return 8;
                        default:
                    }
                }
                return 0;
            case TBool:
                return 1;
            case TChannel(_):
                return 3 + hxsl.Ast.Tools.MAX_CHANNELS_BITS;
            default:
                return 0;
        }
    }

    public static function getName(v: CrashlinkStructs.Rec179): String {
        if (v.qualifiers == null) {
            return v.name;
        }
        for (q in v.qualifiers) {
            switch ((q : hxsl.VarQualifier)) {
                case Name(n):
                    return n;
                default:
            }
        }
        return v.name;
    }

    public static function allocVarId(): Int {
        var var2: Int = hxsl.Ast.Tools.UID + 1;
        hxsl.Ast.Tools.UID = var2;
        return var2;
    }
}

class Tools2 {
    public static function toString(g: hxsl.TGlobal): String {
        var n: String = std.Type.enumConstructor(g);
        return n.charAt(0).toLowerCase() + n.substr(1, null);
    }
}
