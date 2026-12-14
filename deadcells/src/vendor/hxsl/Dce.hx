package hxsl;

private enum __ClosureCtx_17390 {
    Ctx(arg0: (({ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, Array<Dynamic>, Array<Dynamic>) -> Void), arg1: Array<Dynamic>, arg2: Array<Dynamic>);
}

class Dce {
    public var used: haxe.ds.IntMap<VarDeps>;
    public var channelVars: Array<CrashlinkStructs.Rec179>;
    public var markAsKeep: Bool;

    public function new() {
    }

    public function dce(vertex: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }, fragment: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }): { var fragment: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }; var vertex: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }; } {
        var i: VarDeps;
        var v1: { function hasNext(): Bool; function next(): VarDeps; };
        var v2: VarDeps;
        this.used = new haxe.ds.IntMap<VarDeps>();
        this.channelVars = ([] : Array<CrashlinkStructs.Rec179>);
        var inputs: Array<VarDeps> = ([] : Array<VarDeps>);
        var v: CrashlinkStructs.Rec179 = null;
        for (v_it in vertex.vars) {
            v = v_it;
            i = this.get(v);
            if (v.kind == hxsl.VarKind.Input) {
                inputs.push(i);
            }
            if (v.kind == hxsl.VarKind.Output) {
                i.keep = true;
            }
        }
        for (v in fragment.vars) {
            i = this.get(v);
            if (v.kind == hxsl.VarKind.Output) {
                i.keep = true;
            }
        }
        var f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } = null;
        for (f_it in vertex.funs) {
            f = f_it;
            this.check(f.expr, ([] : Array<VarDeps>), ([] : Array<VarDeps>));
        }
        var f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } = null;
        for (f_it in fragment.funs) {
            f = f_it;
            this.check(f.expr, ([] : Array<VarDeps>), ([] : Array<VarDeps>));
        }
        var outExprs: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
        while (true) {
            v1 = this.used.iterator();
            while (v1.hasNext()) {
                v2 = v1.next();
                if (v2.keep) {
                    this.markRec(v2);
                }
            }
            while (inputs.length > 1) {
                if (inputs[inputs.length - 1].used) {
                    break;
                }
                inputs.pop();
            }
            for (v2 in inputs) {
                this.markRec(v2);
            }
            outExprs = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
            var f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } = null;
            for (f_it in vertex.funs) {
                f = f_it;
                outExprs.push(cast this.mapExpr(f.expr, false));
            }
            for (f in fragment.funs) {
                outExprs.push(cast this.mapExpr(f.expr, false));
            }
            this.markAsKeep = false;
            for (e in outExprs) {
                this.checkBranches(e);
            }
            if (!this.markAsKeep) {
                break;
            }
        }
        var f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; } = null;
        for (f_it in vertex.funs) {
            f = f_it;
            f.expr = outExprs.shift();
        }
        for (f in fragment.funs) {
            f.expr = outExprs.shift();
        }
        v1 = this.used.iterator();
        while (v1.hasNext()) {
            v2 = v1.next();
            if (v2.used || v2.v.kind == hxsl.VarKind.Input) {
                continue;
            }
            vertex.vars.remove(v2.v);
            fragment.vars.remove(v2.v);
        }
        return { fragment: fragment, vertex: vertex };
    }

    public function get(v: CrashlinkStructs.Rec179): VarDeps {
        var vd: VarDeps = this.used.get(v.id);
        if (vd == null) {
            vd = new VarDeps(v);
            this.used.set(v.id, vd);
        }
        return vd;
    }

    public function markRec(v: VarDeps): Void {
        if (v.used) {
            return;
        }
        v.used = true;
        var d: { function hasNext(): Bool; function next(): VarDeps; } = v.deps.iterator();
        while (d.hasNext()) {
            var d1: VarDeps = d.next();
            this.markRec(d1);
        }
    }

    public function link(v: CrashlinkStructs.Rec179, writeTo: Array<VarDeps>): Void {
        var vd: VarDeps = this.get(v);
        for (w in writeTo) {
            if (w == null) {
                if (!vd.keep) {
                    vd.keep = true;
                    this.markAsKeep = true;
                }
            } else {
                w.deps.set(v.id, vd);
            }
        }
    }

    public function check(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, writeTo: Array<VarDeps>, isAffected: Array<VarDeps>): Void {
        var v: CrashlinkStructs.Rec179;
        var var5: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var19: Array<VarDeps>;
        var t2: hxsl.Type;
        var p2: { var file: String; var max: Int; var min: Int; };
        var e2: hxsl.TExprDef;
        var v1: VarDeps;
        var t3: hxsl.Type;
        var p3: { var file: String; var max: Int; var min: Int; };
        var e3: hxsl.TExprDef;
        var t5: hxsl.Type;
        var p5: { var file: String; var max: Int; var min: Int; };
        var e5: hxsl.TExprDef;
        var t6: hxsl.Type;
        var p6: { var file: String; var max: Int; var min: Int; };
        var e6: hxsl.TExprDef;
        var var118: Int;
        var var126: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var131: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t8: hxsl.Type;
        var p8: { var file: String; var max: Int; var min: Int; };
        var e8: hxsl.TExprDef;
        var t4: hxsl.Type;
        var p4: { var file: String; var max: Int; var min: Int; };
        var e4: hxsl.TExprDef;
        var var43: hxsl.Const;
        var c: CrashlinkStructs.Rec179;
        var uv: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var cid: Int;
        var var173: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var178: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t9: hxsl.Type;
        var p9: { var file: String; var max: Int; var min: Int; };
        var e9: hxsl.TExprDef;
        var t10: hxsl.Type;
        var p10: { var file: String; var max: Int; var min: Int; };
        var e10: hxsl.TExprDef;
        var var191: hxsl.Const;
        var lod: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var affect: Array<VarDeps>;
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TVar(enumParam277):
                v = enumParam277;
                this.link(enumParam277, writeTo);
            case TBlock(el):
                var noWrite: Array<VarDeps> = ([] : Array<VarDeps>);
                var elLength: Int = el.length;
                for (i in 0...elLength) {
                    var5 = el[i];
                    if (i < el.length - 1) {
                        var19 = noWrite;
                    } else {
                        var19 = writeTo;
                    }
                    this.check(var5, var19, isAffected);
                }
            case TBinop(var26, var25, e1):
                switch (var26) {
                    case OpAssign:
                        t2 = var25.t;
                        p2 = var25.p;
                        e2 = var25.e;
                        switch (e2) {
                            case TVar(enumParam281):
                                v = enumParam281;
                                v1 = this.get(enumParam281);
                                writeTo.push(v1);
                                this.check(e1, writeTo, isAffected);
                                writeTo.pop();
                                if (isAffected.indexOf(v1, null) < 0) {
                                    isAffected.push(v1);
                                }
                            case TSwiz(var28, _):
                                t3 = var28.t;
                                p3 = var28.p;
                                e3 = var28.e;
                                switch (e3) {
                                    case TVar(enumParam282):
                                        v = enumParam282;
                                        v1 = this.get(enumParam282);
                                        writeTo.push(v1);
                                        this.check(e1, writeTo, isAffected);
                                        writeTo.pop();
                                        if (isAffected.indexOf(v1, null) < 0) {
                                            isAffected.push(v1);
                                        }
                                    default:
                                        hxsl.Ast.Tools.iter(e, (__anon_31445).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                }
                            default:
                                hxsl.Ast.Tools.iter(e, (__anon_31444).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                        }
                    case OpAssignOp(_):
                        t5 = var25.t;
                        p5 = var25.p;
                        e5 = var25.e;
                        switch (e5) {
                            case TVar(enumParam283):
                                v = enumParam283;
                                v1 = this.get(enumParam283);
                                writeTo.push(v1);
                                this.check(e1, writeTo, isAffected);
                                writeTo.pop();
                                if (isAffected.indexOf(v1, null) < 0) {
                                    isAffected.push(v1);
                                }
                            case TSwiz(var89, _):
                                t6 = var89.t;
                                p6 = var89.p;
                                e6 = var89.e;
                                switch (e6) {
                                    case TVar(enumParam284):
                                        v = enumParam284;
                                        v1 = this.get(enumParam284);
                                        writeTo.push(v1);
                                        this.check(e1, writeTo, isAffected);
                                        writeTo.pop();
                                        if (isAffected.indexOf(v1, null) < 0) {
                                            isAffected.push(v1);
                                        }
                                    default:
                                        hxsl.Ast.Tools.iter(e, (__anon_31447).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                }
                            default:
                                hxsl.Ast.Tools.iter(e, (__anon_31446).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                        }
                    default:
                        hxsl.Ast.Tools.iter(e, (__anon_31443).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                }
            case TVarDecl(enumParam278, init):
                v = enumParam278;
                if (init != null) {
                    writeTo.push(this.get(enumParam278));
                    this.check(init, writeTo, isAffected);
                    writeTo.pop();
                } else {
                    hxsl.Ast.Tools.iter(e, (__anon_31448).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                }
            case TCall(var112, var111):
                var t7: hxsl.Type = var112.t;
                var p7: { var file: String; var max: Int; var min: Int; } = var112.p;
                var e7: hxsl.TExprDef = var112.e;
                switch (e7) {
                    case TGlobal(enumParam285):
                        var118 = std.Type.enumIndex(enumParam285);
                        switch (var118) {
                            case 61:
                                if (var111.length == 3) {
                                    var126 = var111[2];
                                    var131 = var111[0];
                                    t8 = var131.t;
                                    p8 = var131.p;
                                    e8 = var131.e;
                                    switch (e8) {
                                        case TVar(enumParam286):
                                            t4 = var126.t;
                                            p4 = var126.p;
                                            e4 = var126.e;
                                            if (std.Type.enumIndex(e4) == 0) {
                                                var43 = (std.Type.enumParameters(e4)[0] : hxsl.Const);
                                                switch (var43) {
                                                    case CInt(enumParam287):
                                                        c = enumParam286;
                                                        uv = var111[1];
                                                        cid = enumParam287;
                                                        this.check(uv, writeTo, isAffected);
                                                        if (this.channelVars[cid] == null) {
                                                            this.channelVars[cid] = c;
                                                            this.link(c, writeTo);
                                                        } else {
                                                            this.link(this.channelVars[cid], writeTo);
                                                        }
                                                    default:
                                                        hxsl.Ast.Tools.iter(e, (__anon_31450).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                                }
                                            } else {
                                                hxsl.Ast.Tools.iter(e, (__anon_31451).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                            }
                                        default:
                                            hxsl.Ast.Tools.iter(e, (__anon_31452).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                    }
                                } else {
                                    hxsl.Ast.Tools.iter(e, (__anon_31453).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                }
                            case 62:
                                if (var111.length == 4) {
                                    var173 = var111[3];
                                    var178 = var111[0];
                                    t9 = var178.t;
                                    p9 = var178.p;
                                    e9 = var178.e;
                                    switch (e9) {
                                        case TVar(enumParam288):
                                            t10 = var173.t;
                                            p10 = var173.p;
                                            e10 = var173.e;
                                            if (std.Type.enumIndex(e10) == 0) {
                                                var191 = (std.Type.enumParameters(e10)[0] : hxsl.Const);
                                                switch (var191) {
                                                    case CInt(enumParam289):
                                                        c = enumParam288;
                                                        uv = var111[1];
                                                        lod = var111[2];
                                                        cid = enumParam289;
                                                        this.check(uv, writeTo, isAffected);
                                                        this.check(lod, writeTo, isAffected);
                                                        if (this.channelVars[cid] == null) {
                                                            this.channelVars[cid] = c;
                                                            this.link(c, writeTo);
                                                        } else {
                                                            this.link(this.channelVars[cid], writeTo);
                                                        }
                                                    default:
                                                        hxsl.Ast.Tools.iter(e, (__anon_31454).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                                }
                                            } else {
                                                hxsl.Ast.Tools.iter(e, (__anon_31455).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                            }
                                        default:
                                            hxsl.Ast.Tools.iter(e, (__anon_31456).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                    }
                                } else {
                                    hxsl.Ast.Tools.iter(e, (__anon_31457).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                                }
                            default:
                                hxsl.Ast.Tools.iter(e, (__anon_31449).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                        }
                    default:
                        hxsl.Ast.Tools.iter(e, (__anon_31458).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
                }
            case TIf(enumParam279, eif, eelse):
                e = enumParam279;
                affect = ([] : Array<VarDeps>);
                this.check(eif, writeTo, affect);
                if (eelse != null) {
                    this.check(eelse, writeTo, affect);
                }
                var len: Int = affect.length;
                var var233: Int = 0;
                while (true) {
                    if (var233 >= writeTo.length) {
                        break;
                    }
                    v1 = writeTo[var233];
                    var233++;
                    if (affect.indexOf(v1, null) < 0) {
                        affect.push(v1);
                    }
                }
                this.check(e, affect, isAffected);
                for (i in 0...len) {
                    v1 = affect[i];
                    if (isAffected.indexOf(v1, null) < 0) {
                        isAffected.push(v1);
                    }
                }
            case TFor(enumParam280, it, loop):
                v = enumParam280;
                affect = ([] : Array<VarDeps>);
                this.check(loop, writeTo, affect);
                this.check(it, affect, isAffected);
                var var253: Int = 0;
                while (true) {
                    if (var253 >= affect.length) {
                        break;
                    }
                    v1 = affect[var253];
                    var253++;
                    if (isAffected.indexOf(v1, null) < 0) {
                        isAffected.push(v1);
                    }
                }
            default:
                hxsl.Ast.Tools.iter(e, (__anon_31442).bind(__ClosureCtx_17390.Ctx(cast this.check, writeTo, isAffected), _));
        }
    }

    public function checkBranches(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TIf(cond, _, _):
                var writeTo: Array<VarDeps> = [null];
                this.check(cond, writeTo, ([] : Array<VarDeps>));
            default:
        }
        hxsl.Ast.Tools.iter(e, this.checkBranches);
    }

    public function mapExpr(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, isVar: Bool): { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } {
        var e1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var hasSideEffect2: Bool;
        var t2: hxsl.Type;
        var p2: { var file: String; var max: Int; var min: Int; };
        var e2: hxsl.TExprDef;
        var v: CrashlinkStructs.Rec179;
        var t3: hxsl.Type;
        var p3: { var file: String; var max: Int; var min: Int; };
        var e3: hxsl.TExprDef;
        var t4: hxsl.Type;
        var p4: { var file: String; var max: Int; var min: Int; };
        var e4: hxsl.TExprDef;
        var t5: hxsl.Type;
        var p5: { var file: String; var max: Int; var min: Int; };
        var e5: hxsl.TExprDef;
        var var121: Int;
        var var128: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t7: hxsl.Type;
        var p7: { var file: String; var max: Int; var min: Int; };
        var e7: hxsl.TExprDef;
        var var142: hxsl.Const;
        var uv: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var cid: Int;
        var c: CrashlinkStructs.Rec179;
        var var37: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var158: hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var var180: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var t8: hxsl.Type;
        var p8: { var file: String; var max: Int; var min: Int; };
        var e8: hxsl.TExprDef;
        var var194: hxsl.Const;
        var lod: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var210: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var217: hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var eelse1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TBlock(el):
                var out: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }> = ([] : Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
                var count: Int = 0;
                var var13: Int = 0;
                while (true) {
                    if (var13 >= el.length) {
                        break;
                    }
                    e1 = el[var13];
                    var13++;
                    isVar = isVar && count == el.length - 1;
                    e = this.mapExpr(e1, isVar);
                    hasSideEffect2 = hxsl.Ast.Tools.hasSideEffect(e);
                    if (hasSideEffect2 || isVar) {
                        out.push(e);
                    }
                    count++;
                }
                return { e: hxsl.TExprDef.TBlock(out), p: e.p, t: e.t };
            case TBinop(var23, var18, _):
                switch (var23) {
                    case OpAssign:
                        t2 = var18.t;
                        p2 = var18.p;
                        e2 = var18.e;
                        switch (e2) {
                            case TVar(enumParam283):
                                v = enumParam283;
                                if (!this.get(enumParam283).used) {
                                    return { e: hxsl.TExprDef.TConst(hxsl.Const.CNull), t: e.t, p: e.p };
                                }
                                return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                            case TSwiz(var58, _):
                                t3 = var58.t;
                                p3 = var58.p;
                                e3 = var58.e;
                                switch (e3) {
                                    case TVar(enumParam284):
                                        v = enumParam284;
                                        if (!this.get(enumParam284).used) {
                                            return { e: hxsl.TExprDef.TConst(hxsl.Const.CNull), t: e.t, p: e.p };
                                        }
                                        return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                                    default:
                                        return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                                }
                            default:
                                return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                        }
                    case OpAssignOp(_):
                        t4 = var18.t;
                        p4 = var18.p;
                        e4 = var18.e;
                        switch (e4) {
                            case TVar(enumParam285):
                                v = enumParam285;
                                if (!this.get(enumParam285).used) {
                                    return { e: hxsl.TExprDef.TConst(hxsl.Const.CNull), t: e.t, p: e.p };
                                }
                                return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                            case TSwiz(var87, _):
                                t5 = var87.t;
                                p5 = var87.p;
                                e5 = var87.e;
                                switch (e5) {
                                    case TVar(enumParam286):
                                        v = enumParam286;
                                        if (!this.get(enumParam286).used) {
                                            return { e: hxsl.TExprDef.TConst(hxsl.Const.CNull), t: e.t, p: e.p };
                                        }
                                        return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                                    default:
                                        return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                                }
                            default:
                                return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                        }
                    default:
                        return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                }
            case TVarDecl(enumParam280, _):
                v = enumParam280;
                if (!this.get(enumParam280).used) {
                    return { e: hxsl.TExprDef.TConst(hxsl.Const.CNull), t: e.t, p: e.p };
                }
                return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
            case TCall(var115, var114):
                var t6: hxsl.Type = var115.t;
                var p6: { var file: String; var max: Int; var min: Int; } = var115.p;
                var e6: hxsl.TExprDef = var115.e;
                switch (e6) {
                    case TGlobal(enumParam287):
                        var121 = std.Type.enumIndex(enumParam287);
                        switch (var121) {
                            case 61:
                                if (var114.length == 3) {
                                    var128 = var114[2];
                                } else {
                                    return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                                }
                                if (!((0 : UInt) >= (var114.length : UInt))) {
                                    var114[0];
                                }
                                t7 = var128.t;
                                p7 = var128.p;
                                e7 = var128.e;
                                if (std.Type.enumIndex(e7) == 0) {
                                    var142 = (std.Type.enumParameters(e7)[0] : hxsl.Const);
                                    switch (var142) {
                                        case CInt(_):
                                            uv = var114[1];
                                        default:
                                            return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                                    }
                                    cid = (std.Type.enumParameters(var142)[0] : Int);
                                    c = this.channelVars[cid];
                                    var37 = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.Texture), p: e.p, t: hxsl.Type.TVoid };
                                    var158 = new hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>(2);
                                    var158[0] = cast { e: hxsl.TExprDef.TVar(c), t: c.type, p: e.p };
                                    var158[1] = this.mapExpr(uv, true);
                                    return { e: hxsl.TExprDef.TCall(var37, cast hl.types.ArrayObj.alloc(var158)), t: hxsl.Type.TVoid, p: e.p };
                                }
                                return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                            case 62:
                                if (var114.length == 4) {
                                    var180 = var114[3];
                                } else {
                                    return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                                }
                                if (!((0 : UInt) >= (var114.length : UInt))) {
                                    var114[0];
                                }
                                t8 = var180.t;
                                p8 = var180.p;
                                e8 = var180.e;
                                if (std.Type.enumIndex(e8) == 0) {
                                    var194 = (std.Type.enumParameters(e8)[0] : hxsl.Const);
                                    switch (var194) {
                                        case CInt(_):
                                            uv = var114[1];
                                        default:
                                            return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                                    }
                                    lod = var114[2];
                                    cid = (std.Type.enumParameters(var194)[0] : Int);
                                    c = this.channelVars[cid];
                                    var210 = { e: hxsl.TExprDef.TGlobal(hxsl.TGlobal.TextureLod), p: e.p, t: hxsl.Type.TVoid };
                                    var217 = new hl.NativeArray<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>(3);
                                    var217[0] = cast { e: hxsl.TExprDef.TVar(c), t: c.type, p: e.p };
                                    var217[1] = this.mapExpr(uv, true);
                                    var217[2] = this.mapExpr(lod, true);
                                    return { e: hxsl.TExprDef.TCall(var210, cast hl.types.ArrayObj.alloc(var217)), t: hxsl.Type.TVoid, p: e.p };
                                }
                                return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                            default:
                                return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                        }
                    default:
                        return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
                }
            case TIf(enumParam281, econd, eelse):
                e1 = enumParam281;
                e1 = this.mapExpr(e1, true);
                var econd1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.mapExpr(econd, isVar);
                if (eelse == null) {
                    eelse1 = null;
                } else {
                    eelse1 = this.mapExpr(eelse, isVar);
                }
                if (!isVar && !hxsl.Ast.Tools.hasSideEffect(econd1) && (eelse1 == null || !hxsl.Ast.Tools.hasSideEffect(eelse1))) {
                    return { e: hxsl.TExprDef.TConst(hxsl.Const.CNull), t: e1.t, p: e1.p };
                }
                return { e: hxsl.TExprDef.TIf(e1, econd1, eelse1), p: e1.p, t: e1.t };
            case TFor(enumParam282, it, loop):
                v = enumParam282;
                var it1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.mapExpr(it, true);
                var loop1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; } = this.mapExpr(loop, false);
                if (!hxsl.Ast.Tools.hasSideEffect(loop1)) {
                    return { e: hxsl.TExprDef.TConst(hxsl.Const.CNull), t: e.t, p: e.p };
                }
                return { e: hxsl.TExprDef.TFor(v, it1, loop1), p: e.p, t: e.t };
            default:
                return hxsl.Ast.Tools.map(e, (e) -> this.mapExpr(e, true));
        }
    }

    public static function __anon_31442(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31443(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31444(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31445(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31446(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31447(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31448(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31449(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31450(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31451(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31452(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31453(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31454(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31455(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31456(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31457(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }

    public static function __anon_31458(f: __ClosureCtx_17390, writeTo: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): Void {
        (switch (f) { case __ClosureCtx_17390.Ctx(__param, _, _): __param; })(writeTo, cast (switch (f) { case __ClosureCtx_17390.Ctx(_, __param, _): __param; }), cast (switch (f) { case __ClosureCtx_17390.Ctx(_, _, __param): __param; }));
    }
}

private class VarDeps {
    public var v: CrashlinkStructs.Rec179;
    public var keep: Bool;
    public var used: Bool;
    public var deps: haxe.ds.IntMap<Dynamic>;

    public function new(v: CrashlinkStructs.Rec179) {
        this.v = v;
        this.used = false;
        this.deps = new haxe.ds.IntMap<Dynamic>();
    }
}
