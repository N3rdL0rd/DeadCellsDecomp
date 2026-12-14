package hxsl;

class Splitter {
    public var vars: haxe.ds.IntMap<VarProps>;
    public var varNames: haxe.ds.StringMap<Dynamic>;
    public var varMap: haxe.ds.ObjectMap<Dynamic,Dynamic>;

    public function new() {
    }

    public function split(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }): { var fragment: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }; var vertex: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }; } {
        var var11: Int;
        var inf: VarProps;
        var v1001: CrashlinkStructs.Rec179;
        var v1001Kind: hxsl.VarKind;
        var var62: Int;
        var var66: Int;
        var nv: CrashlinkStructs.Rec179;
        var ninf: VarProps;
        var p: { var file: String; var max: Int; var min: Int; };
        var e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var old: VarProps;
        var np: VarProps;
        var v1001Id: Int;
        var var64: hxsl.VarKind;
        var v1001Kind2: hxsl.VarKind;
        var var30: { var id: Int; var kind: hxsl.VarKind; var name: String; var type: hxsl.Type; };
        var v1001Name: String;
        var v1001Kind3: hxsl.VarKind;
        var v1001Type: hxsl.Type;
        var var34: haxe.macro.Expr.Binop;
        var var33: hxsl.TExprDef;
        var var35: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var nvType: hxsl.Type;
        var var77: hxsl.TExprDef;
        var var36: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var v1001Type2: hxsl.Type;
        var var79: hxsl.TExprDef;
        var nvType2: hxsl.Type;
        var np1: VarProps;
        var v2: VarProps;
        var v21: CrashlinkStructs.Rec179;
        var var52: ((Dynamic, Dynamic) -> Int);
        var var208: ((Dynamic, Dynamic) -> Int);
        var vfun: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } = null;
        var vvars: haxe.ds.IntMap<VarProps> = new haxe.ds.IntMap<VarProps>();
        var ffun: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } = null;
        var fvars: haxe.ds.IntMap<VarProps> = new haxe.ds.IntMap<VarProps>();
        this.varNames = new haxe.ds.StringMap<Dynamic>();
        for (f in s.funs) {
            var11 = std.Type.enumIndex(f.kind);
            switch (var11) {
                case 0:
                    this.vars = vvars;
                    vfun = f;
                    this.checkExpr(f.expr);
                case 1:
                    this.vars = fvars;
                    ffun = f;
                    this.checkExpr(f.expr);
                default:
                    throw "assert";
            }
        }
        this.varMap = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        var inf: VarProps = null;
        for (inf_it in Lambda.array((vvars : { function iterator(): { function hasNext(): Bool; function next(): VarProps; }; }))) {
            inf = inf_it;
            v1001 = inf.v;
            v1001Kind = v1001.kind;
            var62 = std.Type.enumIndex(v1001.kind);
            switch (var62) {
                case 3, 4:
                default:
                    var66 = std.Type.enumIndex(v1001.kind);
                    switch (var66) {
                        case 3, 5:
                        default:
                            continue;
                    }
                    if (inf.read <= 0 && inf.write <= 1) {
                        continue;
                    }
                    nv = cast { id: hxsl.Ast.Tools.allocVarId(), name: v1001.name, kind: v1001.kind, type: v1001.type };
                    this.vars = vvars;
                    ninf = this.get(nv);
                    v1001.kind = hxsl.VarKind.Local;
                    p = vfun.expr.p;
                    e = { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAssign, { e: hxsl.TExprDef.TVar(nv), t: nv.type, p: p }, { e: hxsl.TExprDef.TVar(v1001), t: v1001.type, p: p }), t: nv.type, p: p };
                    this.addExpr(vfun, e);
                    this.checkExpr(e);
                    if (nv.kind == hxsl.VarKind.Var) {
                        old = fvars.get(v1001.id);
                        this.varMap.set(v1001, nv);
                        fvars.remove(v1001.id);
                        np = new VarProps(nv);
                        np.read = old.read;
                        np.write = old.write;
                        fvars.set(nv.id, np);
                        continue;
                    }
                    continue;
            }
            v1001Id = v1001.id;
            if (fvars.exists(v1001.id)) {
                var64 = hxsl.VarKind.Var;
            } else {
                var64 = hxsl.VarKind.Local;
            }
            v1001.kind = var64;
            v1001Kind2 = v1001.kind;
            var66 = std.Type.enumIndex(v1001.kind);
            switch (var66) {
                case 3, 5:
                default:
                    continue;
            }
            if (inf.read <= 0 && inf.write <= 1) {
                continue;
            }
            var30 = cast {};
            var30.id = hxsl.Ast.Tools.allocVarId();
            v1001Name = v1001.name;
            var30.name = v1001.name;
            v1001Kind3 = v1001.kind;
            var30.kind = v1001.kind;
            v1001Type = v1001.type;
            var30.type = v1001.type;
            nv = cast var30;
            this.vars = vvars;
            ninf = this.get(nv);
            v1001.kind = hxsl.VarKind.Local;
            p = vfun.expr.p;
            var34 = haxe.macro.Expr.Binop.OpAssign;
            var33 = hxsl.TExprDef.TVar(nv);
            var35 = cast {};
            var35.e = var33;
            nvType = nv.type;
            var35.t = nv.type;
            var35.p = p;
            var77 = hxsl.TExprDef.TVar(v1001);
            var36 = cast {};
            var36.e = var77;
            v1001Type2 = v1001.type;
            var36.t = v1001.type;
            var36.p = p;
            var79 = hxsl.TExprDef.TBinop(var34, var35, var36);
            e = cast {};
            e.e = var79;
            nvType2 = nv.type;
            e.t = nv.type;
            e.p = p;
            this.addExpr(vfun, e);
            this.checkExpr(e);
            if (nv.kind == hxsl.VarKind.Var) {
                old = fvars.get(v1001.id);
                this.varMap.set(v1001, nv);
                fvars.remove(v1001.id);
                np1 = new VarProps(nv);
                np1.read = old.read;
                np1.write = old.write;
                fvars.set(nv.id, np1);
            }
        }
        var finits: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
        var todo: Array<VarProps> = ([] : Array<VarProps>);
        var inf1: { function hasNext(): Bool; function next(): VarProps; } = fvars.iterator();
        while (inf1.hasNext()) {
            inf = inf1.next();
            v1001 = inf.v;
            var var97: Int = std.Type.enumIndex(v1001.kind);
            switch (var97) {
                case 1:
                    nv = cast { id: hxsl.Ast.Tools.allocVarId(), name: v1001.name, kind: hxsl.VarKind.Var, type: v1001.type };
                    this.uniqueName(nv);
                    var i: VarProps = vvars.get(v1001.id);
                    if (i == null) {
                        i = new VarProps(v1001);
                        vvars.set(v1001.id, i);
                    }
                    i.read++;
                    var vp: VarProps = new VarProps(nv);
                    vp.write = 1;
                    vvars.set(nv.id, vp);
                    var fp: VarProps = new VarProps(nv);
                    fp.read = 1;
                    todo.push(fp);
                    this.addExpr(vfun, { e: hxsl.TExprDef.TBinop(haxe.macro.Expr.Binop.OpAssign, { e: hxsl.TExprDef.TVar(nv), t: v1001.type, p: vfun.expr.p }, { e: hxsl.TExprDef.TVar(v1001), t: v1001.type, p: vfun.expr.p }), t: v1001.type, p: vfun.expr.p });
                    this.varMap.set(v1001, nv);
                    inf.local = true;
                case 3:
                    if (inf.write <= 0) {
                        continue;
                    }
                    nv = cast { id: hxsl.Ast.Tools.allocVarId(), name: v1001.name, kind: hxsl.VarKind.Local, type: v1001.type };
                    this.uniqueName(nv);
                    finits.push({ e: hxsl.TExprDef.TVarDecl(nv, { e: hxsl.TExprDef.TVar(v1001), t: v1001.type, p: ffun.expr.p }), t: hxsl.Type.TVoid, p: ffun.expr.p });
                    this.varMap.set(v1001, nv);
            }
        }
        var v2: VarProps = null;
        for (v2_it in todo) {
            v2 = v2_it;
            fvars.set(v2.v.id, v2);
        }
        var v: { function hasNext(): Bool; function next(): VarProps; } = vvars.iterator();
        while (v.hasNext()) {
            v2 = v.next();
            this.checkVar(v2, true, vvars, vfun.expr.p);
        }
        v = fvars.iterator();
        while (v.hasNext()) {
            v2 = v.next();
            this.checkVar(v2, false, vvars, ffun.expr.p);
        }
        var v1: { function hasNext(): Bool; function next(): CrashlinkStructs.Rec179; } = this.varMap.keys();
        while (v1.hasNext()) {
            var v3: CrashlinkStructs.Rec179 = v1.next();
            v21 = this.varMap.get(this.varMap.get(v3));
            if (v21 != null) {
                this.varMap.set(v3, v21);
            }
        }
        var var14: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } = { ret: ffun.ret, ref: ffun.ref, kind: ffun.kind, args: ffun.args, expr: this.mapVars(ffun.expr) };
        ffun = var14;
        var exprE: hxsl.TExprDef = ffun.expr.e;
        switch (exprE) {
            case TBlock(el):
                for (e in finits) {
                    el.unshift(e);
                }
            default:
                finits.push(cast var14.expr);
                var14.expr = { e: hxsl.TExprDef.TBlock(finits), t: hxsl.Type.TVoid, p: var14.expr.p };
        }
        var var193: Array<CrashlinkStructs.Rec179> = ([] : Array<CrashlinkStructs.Rec179>);
        v = vvars.iterator();
        while (v.hasNext()) {
            v2 = v.next();
            if (!v2.local) {
                var193.push(v2.v);
            }
        }
        var vvars1: Array<CrashlinkStructs.Rec179> = var193;
        var fvars1: Array<CrashlinkStructs.Rec179> = ([] : Array<CrashlinkStructs.Rec179>);
        v = fvars.iterator();
        while (v.hasNext()) {
            v2 = v.next();
            if (!v2.local) {
                fvars1.push(v2.v);
            }
        }
        if (((v1, v2) -> v1.id - v2.id) == null) {
            var52 = null;
        } else {
            var52 = (v1, v2) -> v1.id - v2.id;
        }
        vvars1.sort(var52);
        if (((v1, v2) -> v1.id - v2.id) == null) {
            var208 = null;
        } else {
            var208 = (v1, v2) -> v1.id - v2.id;
        }
        fvars1.sort(var208);
        var var10: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } = { name: "vertex", vars: vvars1, funs: [vfun] };
        return { vertex: var10, fragment: { name: "fragment", vars: fvars1, funs: [ffun] } };
    }

    public function addExpr(f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }, e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        var exprE: hxsl.TExprDef = f.expr.e;
        switch (exprE) {
            case TBlock(el):
                el.push(e);
            default:
                f.expr = { e: hxsl.TExprDef.TBlock([f.expr, e]), t: hxsl.Type.TVoid, p: f.expr.p };
        }
    }

    public function checkVar(v: VarProps, vertex: Bool, vvars: haxe.ds.IntMap<VarProps>, p: { var file: String; var max: Int; var min: Int; }): Void {
        var i: VarProps;
        var var6: Int = std.Type.enumIndex(v.v.kind);
        switch (var6) {
            case 3:
                if (!vertex) {
                    i = vvars.get(v.v.id);
                    if (i == null || i.write == 0) {
                        throw new hxsl.Ast.Error("Varying " + v.v.name + " is not written by vertex shader", p);
                    }
                }
            case 4:
                if (v.requireInit) {
                    throw new hxsl.Ast.Error("Variable " + v.v.name + " is used without being initialized", p);
                }
        }
    }

    public function mapVars(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TVar(v):
                var v2: CrashlinkStructs.Rec179 = this.varMap.get(v);
                if (v2 == null) {
                    return e;
                }
                return { e: hxsl.TExprDef.TVar(v2), t: e.t, p: e.p };
            default:
                return hxsl.Ast.Tools.map(e, this.mapVars);
        }
    }

    public function get(v: CrashlinkStructs.Rec179): VarProps {
        var i: VarProps = this.vars.get(v.id);
        if (i == null) {
            i = new VarProps(v);
            this.vars.set(v.id, i);
            this.uniqueName(v);
        }
        return i;
    }

    public function uniqueName(v: CrashlinkStructs.Rec179): Void {
        var var10: Null<Int> = null;
        var charCodeAt2: Int;
        var k: Null<Int>;
        var varNames2: haxe.ds.StringMap<Dynamic>;
        var var38: String;
        var var40: Int;
        var var42: String;
        if (v.kind == hxsl.VarKind.Global || v.kind == hxsl.VarKind.Output || v.kind == hxsl.VarKind.Input) {
            return;
        }
        v.parent = null;
        var n: CrashlinkStructs.Rec179 = this.varNames.get(v.name);
        if (n != null && n != v) {
            var prefix: String = v.name;
            while (true) {
                var10 = prefix.charCodeAt(prefix.length - 1);
                if (cast(var10, Int) < 48) {
                    break;
                }
                charCodeAt2 = cast(prefix.charCodeAt(prefix.length - 1), Int);
                if (charCodeAt2 > 57) {
                    break;
                }
                prefix = prefix.substr(0, -1);
            }
            if (prefix == v.name) {
                k = 2;
            } else {
                k = Std.parseInt(v.name.substr(prefix.length, null));
            }
            while (true) {
                varNames2 = this.varNames;
                if (k == null) {
                    var38 = null;
                } else {
                    var38 = Std.string(k);
                }
                if (!varNames2.exists(prefix + var38)) {
                    break;
                }
                var40 = cast(k, Int);
                var10 = var40 + 1;
            }
            if (var10 == null) {
                var42 = null;
            } else {
                var42 = Std.string(var10);
            }
            v.name = prefix + var42;
        }
        this.varNames.set(v.name, v);
    }

    public function checkExpr(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        var v: CrashlinkStructs.Rec179;
        var inf: VarProps;
        var t2: hxsl.Type;
        var p2: { var file: String; var max: Int; var min: Int; };
        var e2: hxsl.TExprDef;
        var t3: hxsl.Type;
        var p3: { var file: String; var max: Int; var min: Int; };
        var e3: hxsl.TExprDef;
        var t4: hxsl.Type;
        var p4: { var file: String; var max: Int; var min: Int; };
        var e4: hxsl.TExprDef;
        var t5: hxsl.Type;
        var p5: { var file: String; var max: Int; var min: Int; };
        var e5: hxsl.TExprDef;
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TVar(enumParam73):
                v = enumParam73;
                inf = this.get(enumParam73);
                if (inf.write == 0) {
                    inf.requireInit = true;
                }
                inf.read++;
            case TBinop(var13, var12, e1):
                switch (var13) {
                    case OpAssign:
                        t2 = var12.t;
                        p2 = var12.p;
                        e2 = var12.e;
                        switch (e2) {
                            case TVar(enumParam76):
                                v = enumParam76;
                                inf = this.get(enumParam76);
                                inf.write++;
                                this.checkExpr(e1);
                            case TSwiz(var15, _):
                                t3 = var15.t;
                                p3 = var15.p;
                                e3 = var15.e;
                                switch (e3) {
                                    case TVar(enumParam77):
                                        v = enumParam77;
                                        inf = this.get(enumParam77);
                                        inf.write++;
                                        this.checkExpr(e1);
                                    default:
                                        hxsl.Ast.Tools.iter(e, this.checkExpr);
                                }
                            default:
                                hxsl.Ast.Tools.iter(e, this.checkExpr);
                        }
                    case OpAssignOp(_):
                        t4 = var12.t;
                        p4 = var12.p;
                        e4 = var12.e;
                        switch (e4) {
                            case TVar(enumParam78):
                                v = enumParam78;
                                inf = this.get(enumParam78);
                                if (inf.write == 0) {
                                    inf.requireInit = true;
                                }
                                inf.read++;
                                inf.write++;
                                this.checkExpr(e1);
                            case TSwiz(var49, _):
                                t5 = var49.t;
                                p5 = var49.p;
                                e5 = var49.e;
                                switch (e5) {
                                    case TVar(enumParam79):
                                        v = enumParam79;
                                        inf = this.get(enumParam79);
                                        if (inf.write == 0) {
                                            inf.requireInit = true;
                                        }
                                        inf.read++;
                                        inf.write++;
                                        this.checkExpr(e1);
                                    default:
                                        hxsl.Ast.Tools.iter(e, this.checkExpr);
                                }
                            default:
                                hxsl.Ast.Tools.iter(e, this.checkExpr);
                        }
                    default:
                        hxsl.Ast.Tools.iter(e, this.checkExpr);
                }
            case TVarDecl(enumParam74, init):
                v = enumParam74;
                inf = this.get(enumParam74);
                inf.local = true;
                if (init != null) {
                    this.checkExpr(init);
                    inf.write++;
                }
            case TFor(enumParam75, it, loop):
                v = enumParam75;
                this.checkExpr(it);
                inf = this.get(enumParam75);
                inf.local = true;
                inf.write++;
                this.checkExpr(loop);
            default:
                hxsl.Ast.Tools.iter(e, this.checkExpr);
        }
    }
}

private class VarProps {
    public var v: CrashlinkStructs.Rec179;
    public var read: Int;
    public var write: Int;
    public var local: Bool;
    public var requireInit: Bool;

    public function new(v: CrashlinkStructs.Rec179) {
        this.v = v;
        this.read = 0;
        this.write = 0;
    }
}
