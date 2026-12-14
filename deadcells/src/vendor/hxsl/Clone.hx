package hxsl;

class Clone {
    public var varMap: haxe.ds.IntMap<Dynamic>;

    public function new() {
        this.varMap = new haxe.ds.IntMap<Dynamic>();
    }

    public static function shaderData(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }): { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } {
        return (new hxsl.Clone()).shader(s);
    }

    public function tvar(v: CrashlinkStructs.Rec179): CrashlinkStructs.Rec179 {
        var v2: CrashlinkStructs.Rec179 = this.varMap.get(v.id);
        if (v2 != null) {
            return v2;
        }
        v2 = cast { id: hxsl.Ast.Tools.allocVarId(), type: v.type, name: v.name, kind: v.kind };
        this.varMap.set(v.id, v2);
        if (v.parent != null) {
            v2.parent = this.tvar(v.parent);
        }
        if (v.qualifiers != null) {
            v2.qualifiers = v.qualifiers.copy();
        }
        v2.type = this.ttype(v.type);
        return v2;
    }

    public function tfun(f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }): { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } {
        var ttype2: hxsl.Type = this.ttype(f.ret);
        var fKind: hxsl.FunctionKind = f.kind;
        var tvar2: CrashlinkStructs.Rec179 = this.tvar(f.ref);
        var var6: Array<CrashlinkStructs.Rec179> = ([] : Array<CrashlinkStructs.Rec179>);
        for (a in f.args) {
            var6.push(this.tvar(a));
        }
        return { ret: ttype2, kind: fKind, ref: tvar2, args: var6, expr: this.texpr(f.expr) };
    }

    public function ttype(t: hxsl.Type): hxsl.Type {
        var v: CrashlinkStructs.Rec179;
        var v1: { var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; };
        var var11: Array<{ var name: String; var type: hxsl.Type; }>;
        var var42: Int;
        var v1Args: Array<{ var name: String; var type: hxsl.Type; }>;
        var a: { var name: String; var type: hxsl.Type; };
        switch (t) {
            case TStruct(vl):
                var var6: Array<CrashlinkStructs.Rec179> = ([] : Array<CrashlinkStructs.Rec179>);
                var var27: Int = 0;
                while (true) {
                    if (var27 >= vl.length) {
                        break;
                    }
                    v = vl[var27];
                    var27++;
                    var6.push(this.tvar(v));
                }
                return hxsl.Type.TStruct(var6);
            case TFun(vars):
                var var33: Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }> = ([] : Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>);
                var var34: Int = 0;
                while (true) {
                    if (var34 >= vars.length) {
                        break;
                    }
                    v1 = vars[var34];
                    var34++;
                    var11 = ([] : Array<{ var name: String; var type: hxsl.Type; }>);
                    var42 = 0;
                    v1Args = cast v1.args;
                    while (true) {
                        if (var42 >= v1Args.length) {
                            break;
                        }
                        a = v1Args[var42];
                        var42++;
                        var11.push({ name: a.name, type: this.ttype(a.type) });
                    }
                    var33.push({ args: var11, ret: this.ttype(v1.ret) });
                }
                return hxsl.Type.TFun(var33);
            case TArray(_, size):
                t = (std.Type.enumParameters(t)[0] : hxsl.Type);
                var ttype2: hxsl.Type = this.ttype(t);
                var var23: hxsl.SizeDecl = size;
                switch (size) {
                    case SConst(_):
                        var23 = size;
                    case SVar(enumParam57):
                        v = enumParam57;
                        var23 = hxsl.SizeDecl.SVar(this.tvar(enumParam57));
                }
                return hxsl.Type.TArray(ttype2, var23);
            default:
                return t;
        }
    }

    public function texpr(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var var9: hxsl.TExprDef;
        var v: CrashlinkStructs.Rec179;
        var e2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = hxsl.Ast.Tools.map(e, this.texpr);
        e2.t = this.ttype(e.t);
        var e2E: hxsl.TExprDef = e2.e;
        switch (e2E) {
            case TVar(enumParam16):
                v = enumParam16;
                var9 = hxsl.TExprDef.TVar(this.tvar(enumParam16));
            case TVarDecl(enumParam17, init):
                v = enumParam17;
                var9 = hxsl.TExprDef.TVarDecl(this.tvar(enumParam17), init);
            case TFor(enumParam18, it, loop):
                v = enumParam18;
                var9 = hxsl.TExprDef.TFor(this.tvar(enumParam18), it, loop);
            default:
                var9 = e2.e;
        }
        e2.e = var9;
        return e2;
    }

    public function shader(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }): { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } {
        var sName: String = s.name;
        var var4: Array<CrashlinkStructs.Rec179> = ([] : Array<CrashlinkStructs.Rec179>);
        for (v in s.vars) {
            var4.push(this.tvar(v));
        }
        var var11: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }> = ([] : Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>);
        for (f in s.funs) {
            var11.push(cast this.tfun(f));
        }
        return { name: sName, vars: var4, funs: var11 };
    }
}
