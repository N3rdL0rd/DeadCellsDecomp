package hxsl;

private enum __ClosureCtx_17479 {
    Ctx(arg0: Array<Dynamic>, arg1: haxe.ds.IntMap<Dynamic>, arg2: Array<Dynamic>);
}

private enum __ClosureCtx_17481 {
    Ctx(arg0: haxe.ds.IntMap<Dynamic>, arg1: Array<Dynamic>);
}

class Linker {
    public var allVars: Array<AllocatedVar>;
    public var varMap: haxe.ds.StringMap<AllocatedVar>;
    public var curShader: ShaderInfos;
    public var shaders: Array<ShaderInfos>;
    public var varIdMap: haxe.ds.IntMap<Int>;
    public var locals: haxe.ds.IntMap<Dynamic>;
    public var curInstance: Int;
    public var debugDepth: Int;

    public function new() {
        this.debugDepth = 0;
    }

    public function error(msg: String, p: { var file: String; var max: Int; var min: Int; }): Dynamic {
        return hxsl.Ast.Error.t(msg, p);
    }

    public function mergeVar(path: String, v: CrashlinkStructs.Rec179, v2: CrashlinkStructs.Rec179, p: { var file: String; var max: Int; var min: Int; }): Void {
        var fl1: Array<CrashlinkStructs.Rec179>;
        var fl2: Array<CrashlinkStructs.Rec179>;
        var ft: CrashlinkStructs.Rec179;
        var var6: Int = std.Type.enumIndex(v.kind);
        switch (var6) {
            case 0, 1, 3, 4, 5:
            case 2, 6:
                throw "assert";
        }
        if (v.kind != v2.kind && v.kind != hxsl.VarKind.Local && v2.kind != hxsl.VarKind.Local) {
            this.error('\'$path\' kind does not match : ${Std.string(v.kind)} should be ${Std.string(v2.kind)}', p);
        }
        var v2Type: hxsl.Type = v2.type;
        var vType: hxsl.Type = v.type;
        if (std.Type.enumIndex(vType) == 13) {
            switch (v2Type) {
                case TStruct(enumParam93):
                    fl1 = cast std.Type.enumParameters(vType)[0];
                    fl2 = cast enumParam93;
                    for (f1 in fl1) {
                        ft = null;
                        for (f2 in fl2) {
                            if (f1.name == f2.name) {
                                ft = f2;
                                break;
                            }
                        }
                        if (ft == null) {
                            fl2.push(this.allocVar(f1, p, null, null).v);
                        } else {
                            this.mergeVar(path + "." + ft.name, f1, ft, p);
                        }
                    }
                default:
                    if (!std.Type.enumEq(v.type, v2.type)) {
                        this.error('\'$path\' type does not match : ${hxsl.Ast.Tools.toString(v.type)} should be ${hxsl.Ast.Tools.toString(v2.type)}', p);
                    }
            }
        } else {
            if (!std.Type.enumEq(v.type, v2.type)) {
                this.error('\'$path\' type does not match : ${hxsl.Ast.Tools.toString(v.type)} should be ${hxsl.Ast.Tools.toString(v2.type)}', p);
            }
        }
    }

    public function allocVar(v: CrashlinkStructs.Rec179, p: { var file: String; var max: Int; var min: Int; }, path: String, parent: AllocatedVar): AllocatedVar {
        var p1Name: String;
        var var41: String;
        var var42: String;
        var key: String;
        var var73: Bool;
        var v2V: CrashlinkStructs.Rec179;
        var varMap2: haxe.ds.StringMap<AllocatedVar>;
        var var29: String;
        var var19: String;
        var get2: Dynamic;
        var a: AllocatedVar;
        var var110: CrashlinkStructs.Rec179;
        if (v.parent != null && parent == null) {
            parent = this.allocVar(v.parent, p, null, null);
            var p1: CrashlinkStructs.Rec179 = parent.v;
            path = p1.name;
            p1 = p1.parent;
            while (p1 != null) {
                p1Name = p1.name;
                var41 = p1.name + ".";
                var42 = var41 + path;
                path = var42;
                p1 = p1.parent;
            }
        }
        if (path == null) {
            key = v.name;
        } else {
            key = path + "." + v.name;
        }
        if (v.qualifiers != null) {
            for (q in v.qualifiers) {
                switch ((q : hxsl.VarQualifier)) {
                    case Name(n):
                        key = n;
                    default:
                }
            }
        }
        var v2: AllocatedVar = this.varMap.get(key);
        var vname: String = v.name;
        if (v2 != null) {
            var vm: CrashlinkStructs.Rec179 = null;
            for (vm_it in v2.merged) {
                vm = vm_it;
                if (vm == v) {
                    return v2;
                }
            }
            if (v.kind == hxsl.VarKind.Param && !hxsl.Ast.Tools.hasQualifier(v, hxsl.VarQualifier.Shared) || v.kind == hxsl.VarKind.Function || v.kind == hxsl.VarKind.Var && hxsl.Ast.Tools.hasQualifier(v, hxsl.VarQualifier.Private)) {
                var73 = true;
            } else {
                v2V = v2.v;
                var73 = v2V.kind == hxsl.VarKind.Param && !hxsl.Ast.Tools.hasQualifier(v2V, hxsl.VarQualifier.Shared) || v2V.kind == hxsl.VarKind.Function || v2V.kind == hxsl.VarKind.Var && hxsl.Ast.Tools.hasQualifier(v2V, hxsl.VarQualifier.Private);
            }
            if (!var73 && (v.kind != hxsl.VarKind.Param || v2.v.kind != hxsl.VarKind.Param)) {
                v2.merged.push(v);
                this.mergeVar(key, v, v2.v, p);
                this.varIdMap.set(v.id, v2.id);
                return v2;
            }
            var k: Int = 2;
            while (true) {
                varMap2 = this.varMap;
                var29 = Std.string(k);
                var19 = key + var29;
                get2 = varMap2.get(var19);
                a = get2;
                if (a == null) {
                    break;
                }
                for (vm in a.merged) {
                    if (vm == v) {
                        return a;
                    }
                }
                k++;
            }
            vname = vname + k;
            key = key + k;
        }
        var var106: Int = this.allVars.length + 1;
        var var107: CrashlinkStructs.Rec179 = cast {};
        var107.id = var106;
        var107.name = vname;
        var107.type = v.type;
        var107.kind = v.kind;
        var107.qualifiers = cast v.qualifiers;
        if (parent == null) {
            var110 = null;
        } else {
            var110 = parent.v;
        }
        var107.parent = var110;
        a = new AllocatedVar();
        a.v = var107;
        a.merged = [v];
        a.path = key;
        a.id = var106;
        a.parent = parent;
        a.instanceIndex = this.curInstance;
        this.allVars.push(a);
        this.varMap.set(key, a);
        var type2: hxsl.Type = var107.type;
        switch (type2) {
            case TStruct(vl):
                var var15: Array<CrashlinkStructs.Rec179> = ([] : Array<CrashlinkStructs.Rec179>);
                for (v3 in vl) {
                    var15.push(this.allocVar(v3, p, key, a).v);
                }
                var107.type = hxsl.Type.TStruct(var15);
            default:
        }
        return a;
    }

    public function mapExprVar(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var v: CrashlinkStructs.Rec179;
        var v1: AllocatedVar;
        var e2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var e11: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t2: hxsl.Type;
        var p2: { var file: String; var max: Int; var min: Int; };
        var e3: hxsl.TExprDef;
        var t3: hxsl.Type;
        var p3: { var file: String; var max: Int; var min: Int; };
        var e4: hxsl.TExprDef;
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TVar(enumParam155):
                v = enumParam155;
                if (!this.locals.exists(v.id)) {
                    v1 = this.allocVar(enumParam155, e.p, null, null);
                    if (this.curShader != null && !this.curShader.write.exists(v1.id)) {
                        this.curShader.read.set(v1.id, v1);
                        if (this.curShader.vertex == null && v1.v.kind == hxsl.VarKind.Var) {
                            this.curShader.vertex = false;
                        }
                    }
                    return { e: hxsl.TExprDef.TVar(v1.v), t: v1.v.type, p: e.p };
                }
            case TBinop(op, e1, e21):
                var e1E: hxsl.TExprDef = e1.e;
                switch (op) {
                    case OpAssign:
                        switch (e1E) {
                            case TVar(enumParam158):
                                v = enumParam158;
                                if (!this.locals.exists(v.id)) {
                                    e2 = this.mapExprVar(e21);
                                    v1 = this.allocVar(v, e1.p, null, null);
                                    if (this.curShader != null) {
                                        this.curShader.write.set(v1.id, v1);
                                    }
                                    return { e: hxsl.TExprDef.TBinop(op, { e: hxsl.TExprDef.TVar(v1.v), t: v1.v.type, p: e.p }, e2), t: e.t, p: e.p };
                                }
                                if (!this.locals.exists(v.id)) {
                                    e11 = this.mapExprVar(e1);
                                    e2 = this.mapExprVar(e21);
                                    v1 = this.allocVar(v, e11.p, null, null);
                                    if (this.curShader != null) {
                                        this.curShader.write.set(v1.id, v1);
                                    }
                                    return { e: hxsl.TExprDef.TBinop(op, e11, e2), t: e.t, p: e.p };
                                }
                            case TSwiz(var22, _):
                                t2 = var22.t;
                                p2 = var22.p;
                                e3 = var22.e;
                                switch (e3) {
                                    case TVar(enumParam159):
                                        v = enumParam159;
                                        if (!this.locals.exists(v.id)) {
                                            e11 = this.mapExprVar(e1);
                                            e2 = this.mapExprVar(e21);
                                            v1 = this.allocVar(v, e11.p, null, null);
                                            if (this.curShader != null) {
                                                this.curShader.write.set(v1.id, v1);
                                            }
                                            return { e: hxsl.TExprDef.TBinop(op, e11, e2), t: e.t, p: e.p };
                                        }
                                    default:
                                }
                            default:
                        }
                    case OpAssignOp(_):
                        switch (e1E) {
                            case TVar(enumParam160):
                                v = enumParam160;
                                if (!this.locals.exists(v.id)) {
                                    e11 = this.mapExprVar(e1);
                                    e2 = this.mapExprVar(e21);
                                    v1 = this.allocVar(v, e11.p, null, null);
                                    if (this.curShader != null) {
                                        this.curShader.write.set(v1.id, v1);
                                    }
                                    return { e: hxsl.TExprDef.TBinop(op, e11, e2), t: e.t, p: e.p };
                                }
                            case TSwiz(var113, _):
                                t3 = var113.t;
                                p3 = var113.p;
                                e4 = var113.e;
                                switch (e4) {
                                    case TVar(enumParam161):
                                        v = enumParam161;
                                        if (!this.locals.exists(v.id)) {
                                            e11 = this.mapExprVar(e1);
                                            e2 = this.mapExprVar(e21);
                                            v1 = this.allocVar(v, e11.p, null, null);
                                            if (this.curShader != null) {
                                                this.curShader.write.set(v1.id, v1);
                                            }
                                            return { e: hxsl.TExprDef.TBinop(op, e11, e2), t: e.t, p: e.p };
                                        }
                                    default:
                                }
                            default:
                        }
                    default:
                }
            case TVarDecl(enumParam156, _):
                v = enumParam156;
                this.locals.set(v.id, true);
            case TDiscard:
                if (this.curShader != null) {
                    this.curShader.vertex = false;
                    this.curShader.hasDiscard = true;
                }
            case TFor(enumParam157, _, _):
                v = enumParam157;
                this.locals.set(v.id, true);
            default:
        }
        return hxsl.Ast.Tools.map(e, this.mapExprVar);
    }

    public function addShader(name: String, vertex: Null<Bool>, e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, p: Int): ShaderInfos {
        var s: ShaderInfos = new ShaderInfos(name, vertex);
        this.curShader = s;
        s.priority = p;
        s.body = this.mapExprVar(e);
        this.shaders.push(s);
        this.curShader = null;
        return s;
    }

    public function sortByPriorityDesc(s1: ShaderInfos, s2: ShaderInfos): Int {
        if (s1.priority == s2.priority) {
            return s1.uid - s2.uid;
        }
        return s2.priority - s1.priority;
    }

    public function buildDependency(s: ShaderInfos, v: AllocatedVar, isWritten: Bool): Void {
        var sVertex: Bool;
        var found: Bool = !isWritten;
        for (parent in this.shaders) {
            if (parent == s) {
                found = true;
            } else {
                if (!found || !parent.write.exists(v.id)) {
                    continue;
                }
                sVertex = cast(s.vertex, Bool);
                if (sVertex) {
                    if (parent.vertex == false) {
                        continue;
                    }
                    if (parent.vertex == null) {
                        parent.vertex = true;
                    }
                }
                s.deps.set(parent, true);
                this.debugDepth++;
                this.initDependencies(parent);
                this.debugDepth--;
                if (!parent.read.exists(v.id)) {
                    return;
                }
            }
        }
        if (v.v.kind == hxsl.VarKind.Var) {
            this.error('Variable ${v.path} required by ${s.name} is missing initializer', null);
        }
    }

    public function initDependencies(s: ShaderInfos): Void {
        var d: { function hasNext(): Bool; function next(): ShaderInfos; };
        var d1: ShaderInfos;
        if (s.deps != null) {
            return;
        }
        s.deps = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        var r: { function hasNext(): Bool; function next(): AllocatedVar; } = s.read.iterator();
        while (r.hasNext()) {
            var r1: AllocatedVar = r.next();
            this.buildDependency(s, r1, s.write.exists(r1.id));
        }
        if (s.vertex == null) {
            d = s.deps.keys();
            while (d.hasNext()) {
                d1 = d.next();
                if (d1.vertex == false) {
                    s.vertex = false;
                    break;
                }
            }
        }
        var sVertex: Bool = cast(s.vertex, Bool);
        if (sVertex) {
            d = s.deps.keys();
            while (d.hasNext()) {
                d1 = d.next();
                if (d1.vertex == null) {
                    d1.vertex = true;
                }
            }
        }
    }

    public function collect(cur: ShaderInfos, out: Array<ShaderInfos>, vertex: Bool): Void {
        var d1: ShaderInfos;
        var var22: ((Dynamic, Dynamic) -> Int);
        if (cur.onStack) {
            this.error("Loop in shader dependencies (" + cur.name + ")", null);
        }
        if (cur.marked == vertex) {
            return;
        }
        cur.marked = vertex;
        cur.onStack = true;
        var var13: Array<ShaderInfos> = ([] : Array<ShaderInfos>);
        var d: { function hasNext(): Bool; function next(): ShaderInfos; } = cur.deps.keys();
        while (d.hasNext()) {
            d1 = d.next();
            var13.push(d1);
        }
        var deps: Array<ShaderInfos> = var13;
        var sortByPriorityDesc2: ((ShaderInfos, ShaderInfos) -> Int) = this.sortByPriorityDesc;
        var22 = sortByPriorityDesc2;
        deps.sort(var22);
        for (d1 in deps) {
            this.collect(d1, out, vertex);
        }
        if (cur.vertex == null) {
            cur.vertex = vertex;
        }
        if (cur.vertex == vertex) {
            out.push(cur);
        }
        cur.onStack = false;
    }

    public function uniqueLocals(expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, locals: haxe.ds.StringMap<Dynamic>): Void {
        var k11: String;
        var e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var k1: Int;
        var vName: String;
        var var16: String;
        var var30: String;
        var exists3: Bool;
        var exprE: hxsl.TExprDef = expr.e;
        switch (exprE) {
            case TBlock(el):
                var stringMap: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
                var k: { function hasNext(): Bool; function next(): String; } = locals.keys();
                while (k.hasNext()) {
                    k11 = k.next();
                    stringMap.set(k11, true);
                }
                var locals1: haxe.ds.StringMap<Bool> = stringMap;
                var var25: Int = 0;
                while (true) {
                    if (var25 >= el.length) {
                        break;
                    }
                    e = el[var25];
                    var25++;
                    this.uniqueLocals(e, locals1);
                }
            case TVarDecl(v, _):
                var exists2: Bool = locals.exists(v.name);
                if (exists2) {
                    k1 = 2;
                    while (true) {
                        vName = v.name;
                        var16 = Std.string(k1);
                        var30 = vName + var16;
                        exists3 = locals.exists(var30);
                        if (!exists3) {
                            break;
                        }
                        k1++;
                    }
                    v.name = v.name + k1;
                }
                locals.set(v.name, true);
            default:
                hxsl.Ast.Tools.iter(expr, this.uniqueLocals.bind(_, locals));
        }
    }

    public function link(shadersData: Array<{ var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }>): { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } {
        var s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
        var sreal: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
        var v1001: AllocatedVar;
        var v1001Kind: hxsl.FunctionKind;
        var var148: Int;
        var refName: String;
        var prio: Array<Int>;
        var var44: Null<Bool>;
        var status: Null<Bool>;
        var exprE: hxsl.TExprDef;
        var var201: String;
        var fExpr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var208: Int;
        var index: Int;
        var var176: Int;
        var e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var185: String;
        var var46: Int;
        var var187: String;
        var var188: String;
        var var50: Int;
        var var53: ((Dynamic, Dynamic) -> Int);
        var onlyParams: Bool;
        var r: { function hasNext(): Bool; function next(): AllocatedVar; };
        var r1: AllocatedVar;
        var d: { function hasNext(): Bool; function next(): ShaderInfos; };
        var d1: ShaderInfos;
        var v1: { function hasNext(): Bool; function next(): AllocatedVar; };
        var v2: AllocatedVar;
        this.varMap = new haxe.ds.StringMap<AllocatedVar>();
        this.varIdMap = new haxe.ds.IntMap<Int>();
        this.allVars = new Array();
        this.shaders = ([] : Array<ShaderInfos>);
        this.locals = new haxe.ds.IntMap<Dynamic>();
        var dupShaders: haxe.ds.ObjectMap<Dynamic,{ var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }> = new haxe.ds.ObjectMap<Dynamic,{ var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }>();
        var var78: Array<{ var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }> = ([] : Array<{ var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }>);
        var var79: Int = 0;
        while (var79 < shadersData.length) {
            if ((var79 : UInt) >= (shadersData.length : UInt)) {
                s = null;
                sreal = s;
            } else {
                s = shadersData[var79];
                sreal = s;
            }
            var79++;
            var exists2: Bool = dupShaders.exists(s);
            if (exists2) {
                s = hxsl.Clone.shaderData(s);
            }
            dupShaders.set(s, s);
            var78.push(s);
        }
        shadersData = var78;
        this.curInstance = 0;
        var outVars: Array<CrashlinkStructs.Rec179> = ([] : Array<CrashlinkStructs.Rec179>);
        var s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } = null;
        for (s_it in shadersData) {
            s = s_it;
            for (v1002 in s.vars) {
                this.allocVar(v1002, null, null, null);
                if (v1002.kind == hxsl.VarKind.Output) {
                    outVars.push(v1002);
                }
            }
            for (f in s.funs) {
                v1001 = this.allocVar(f.ref, f.expr.p, null, null);
                v1001.kind = f.kind;
            }
            this.curInstance++;
        }
        var priority: Int = 0;
        var var33: Array<Int> = [-3000];
        var var35: Array<Int> = [-2000];
        var var36: Array<Int> = [-1000];
        var s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; } = null;
        for (s_it in shadersData) {
            s = s_it;
            for (f in s.funs) {
                v1001 = this.allocVar(f.ref, f.expr.p, null, null);
                if (v1001.kind == null) {
                    throw "assert";
                }
                v1001Kind = v1001.kind;
                var148 = std.Type.enumIndex(v1001.kind);
                switch (var148) {
                    case 0, 1:
                    case 2:
                        refName = f.ref.name;
                        switch (refName) {
                            case "__init__fragment":
                                prio = var36;
                                var44 = false;
                                status = var44;
                            case "__init__vertex":
                                prio = var35;
                                var44 = true;
                                status = var44;
                            default:
                                prio = var33;
                                var44 = null;
                                status = null;
                        }
                        exprE = f.expr.e;
                        switch (exprE) {
                            case TBlock(el):
                                index = 0;
                                var176 = 0;
                                while (true) {
                                    if (var176 >= el.length) {
                                        break;
                                    }
                                    e = el[var176];
                                    var176++;
                                    var185 = s.name + "." + f.ref.name;
                                    var46 = index;
                                    index++;
                                    var187 = Std.string(var46);
                                    var188 = var185 + var187;
                                    var50 = prio[0];
                                    prio[0] = var50 + 1;
                                    this.addShader(var188, status, e, var50);
                                }
                            default:
                                var201 = s.name + "." + f.ref.name;
                                fExpr = f.expr;
                                var208 = prio[0];
                                prio[0] = var208 + 1;
                                this.addShader(var201, var44, fExpr, var208);
                                continue;
                        }
                    case 3:
                        throw "Unexpected helper function in linker " + v1001.v.name;
                    default:
                        continue;
                }
                this.addShader(s.name + "." + (v1001.kind == hxsl.FunctionKind.Vertex ? "vertex" : "fragment"), v1001.kind == hxsl.FunctionKind.Vertex, f.expr, priority);
            }
            priority++;
        }
        var shaders2: Array<ShaderInfos> = cast this.shaders;
        var sortByPriorityDesc2: ((ShaderInfos, ShaderInfos) -> Int) = this.sortByPriorityDesc;
        var53 = sortByPriorityDesc2;
        shaders2.sort(var53);
        var entry: ShaderInfos = new ShaderInfos("<entry>", false);
        entry.deps = new haxe.ds.ObjectMap<Dynamic,Dynamic>();
        for (v11 in outVars) {
            this.buildDependency(entry, this.allocVar(v11, null, null, null), false);
        }
        var s1: ShaderInfos = null;
        for (s1_it in this.shaders) {
            s1 = s1_it;
            if (s1.hasDiscard) {
                this.initDependencies(s1);
                entry.deps.set(s1, true);
            }
        }
        var s1: ShaderInfos = null;
        for (s1_it in this.shaders) {
            s1 = s1_it;
            if (s1.vertex != null) {
                continue;
            }
            onlyParams = true;
            r = s1.read.iterator();
            while (r.hasNext()) {
                r1 = r.next();
                if (r1.v.kind != hxsl.VarKind.Param) {
                    onlyParams = false;
                    break;
                }
            }
            if (onlyParams) {
                s1.vertex = false;
            }
        }
        var v: Array<ShaderInfos> = ([] : Array<ShaderInfos>);
        var f1: Array<ShaderInfos> = ([] : Array<ShaderInfos>);
        this.collect(entry, v, true);
        this.collect(entry, f1, false);
        if (f1.pop() != entry) {
            throw "assert";
        }
        var s1: ShaderInfos = null;
        for (s1_it in this.shaders) {
            s1 = s1_it;
            s1.marked = null;
        }
        var s1: ShaderInfos = null;
        for (s1_it in v.concat(f1)) {
            s1 = s1_it;
            d = s1.deps.keys();
            while (d.hasNext()) {
                d1 = d.next();
                if (d1.marked == null) {
                    this.error(d1.name + " needed by " + s1.name + " is unreachable", null);
                }
            }
            s1.marked = true;
        }
        outVars = ([] : Array<CrashlinkStructs.Rec179>);
        var varMap: haxe.ds.IntMap<Dynamic> = new haxe.ds.IntMap<Dynamic>();
        var addVar: Array<((AllocatedVar) -> Void)> = [null];
        var var299: ((AllocatedVar) -> Void) = (__anon_31517).bind(__ClosureCtx_17479.Ctx(outVars, varMap, addVar), _);
        addVar[0] = var299;
        for (s1 in v.concat(f1)) {
            v1 = s1.read.iterator();
            while (v1.hasNext()) {
                v2 = v1.next();
                addVar[0](v2);
            }
            v1 = s1.write.iterator();
            while (v1.hasNext()) {
                v2 = v1.next();
                addVar[0](v2);
            }
        }
        var cleanVar: Array<((CrashlinkStructs.Rec179) -> Void)> = [null];
        var var327: ((CrashlinkStructs.Rec179) -> Void) = (__anon_31518).bind(__ClosureCtx_17481.Ctx(varMap, cleanVar), _);
        cleanVar[0] = var327;
        for (v3 in outVars) {
            cleanVar[0](v3);
        }
        var build: ((hxsl.FunctionKind, String, Array<Dynamic>) -> { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }) = (this_, kind, name) -> {
        var bodyE: hxsl.TExprDef;
        var var24: { var file: String; var max: Int; var min: Int; };
        var var4: { var id: Int; var kind: hxsl.VarKind; var name: String; var type: hxsl.Type; } = cast {};
        var4.id = hxsl.Ast.Tools.allocVarId();
        var4.name = kind;
        var var8: hl.NativeArray<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }> = new hl.NativeArray<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>(1);
        var8[0] = cast { ret: hxsl.Type.TVoid, args: ([] : Array<{ var name: String; var type: hxsl.Type; }>) };
        var4.type = hxsl.Type.TFun(cast hl.types.ArrayObj.alloc(var8));
        var4.kind = hxsl.VarKind.Function;
        var v: CrashlinkStructs.Rec179 = cast var4;
        outVars.push(v);
        var exprs: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
        for (s in (cast name : Array<ShaderInfos>)) {
            bodyE = s.body.e;
            switch (bodyE) {
                case TBlock(el):
                    for (e in el) {
                        exprs.push(e);
                    }
                default:
                    exprs.push(cast s.body);
            }
        }
        var var50: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = cast {};
        var50.e = hxsl.TExprDef.TBlock(cast exprs);
        var50.t = hxsl.Type.TVoid;
        if (exprs.length == 0) {
            var24 = null;
        } else {
            var24 = exprs[0].p;
        }
        var50.p = var24;
        this.uniqueLocals(var50, new haxe.ds.StringMap<Dynamic>());
        return { kind: this_, ref: v, ret: hxsl.Type.TVoid, args: ([] : Array<CrashlinkStructs.Rec179>), expr: var50 };
    };
        var var342: hl.NativeArray<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }> = new hl.NativeArray<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>(2);
        var var343: hxsl.FunctionKind = hxsl.FunctionKind.Vertex;
        var342[0] = build(var343, "vertex", v);
        var var346: hxsl.FunctionKind = hxsl.FunctionKind.Fragment;
        var342[1] = build(var346, "fragment", f1);
        var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }> = cast hl.types.ArrayObj.alloc(var342);
        var s2: { function hasNext(): Bool; function next(): { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }; } = dupShaders.keys();
        while (s2.hasNext()) {
            s = s2.next();
            sreal = dupShaders.get(s);
            if (s == sreal) {
                continue;
            }
            var varsLength: Int = s.vars.length;
            for (i in 0...varsLength) {
                this.allocVar(s.vars[i], null, null, null).merged.unshift(sreal.vars[i]);
            }
        }
        return { name: "out", vars: outVars, funs: funs };
    }

    public static function __anon_31517(outVars: __ClosureCtx_17479, varMap: AllocatedVar): Void {
        if ((switch (outVars) { case __ClosureCtx_17479.Ctx(_, __param, _): __param; }).exists(varMap.id)) {
            return;
        }
        (switch (outVars) { case __ClosureCtx_17479.Ctx(_, __param, _): __param; }).set(varMap.id, true);
        if (varMap.v.parent != null) {
            (switch (outVars) { case __ClosureCtx_17479.Ctx(_, _, __param): __param; })[0](varMap.parent);
        } else {
            (switch (outVars) { case __ClosureCtx_17479.Ctx(__param, _, _): __param; }).push(varMap.v);
        }
    }

    public static function __anon_31518(varMap: __ClosureCtx_17481, cleanVar: CrashlinkStructs.Rec179): Void {
        var vout: Array<CrashlinkStructs.Rec179>;
        var cleanVarType: hxsl.Type = cleanVar.type;
        switch (cleanVarType) {
            case TStruct(vl):
                if (cleanVar.kind != hxsl.VarKind.Input) {
                    vout = ([] : Array<CrashlinkStructs.Rec179>);
                    for (v in vl) {
                        if ((switch (varMap) { case __ClosureCtx_17481.Ctx(__param, _): __param; }).exists(v.id)) {
                            (switch (varMap) { case __ClosureCtx_17481.Ctx(_, __param): __param; })[0](v);
                            vout.push(v);
                        }
                    }
                    cleanVar.type = hxsl.Type.TStruct(cast vout);
                }
            default:
        }
    }
}

private class AllocatedVar {
    public var id: Int;
    public var v: CrashlinkStructs.Rec179;
    public var path: String;
    public var merged: Array<CrashlinkStructs.Rec179>;
    public var kind: hxsl.FunctionKind;
    public var parent: AllocatedVar;
    public var instanceIndex: Int;

    public function new() {
    }
}

private class ShaderInfos {
    public static var UID: Int = 0;

    public var uid: Int;
    public var name: String;
    public var priority: Int;
    public var body: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
    public var usedFunctions: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>;
    public var deps: haxe.ds.ObjectMap<Dynamic,Dynamic>;
    public var read: haxe.ds.IntMap<Dynamic>;
    public var write: haxe.ds.IntMap<Dynamic>;
    public var processed: haxe.ds.IntMap<Dynamic>;
    public var vertex: Null<Bool>;
    public var onStack: Bool;
    public var hasDiscard: Bool;
    public var marked: Null<Bool>;

    public function new(n: String, v: Null<Bool>) {
        this.name = n;
        this.uid = ShaderInfos.UID++;
        this.vertex = v;
        this.processed = new haxe.ds.IntMap<Dynamic>();
        this.usedFunctions = ([] : Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>);
        this.read = new haxe.ds.IntMap<Dynamic>();
        this.write = new haxe.ds.IntMap<Dynamic>();
    }
}
