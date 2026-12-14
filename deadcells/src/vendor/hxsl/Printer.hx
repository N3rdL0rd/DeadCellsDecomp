package hxsl;

class Printer {
    public static var SWIZ: Array<Dynamic> = ["x", "y", "z", "w"];

    public var buffer: StringBuf;
    public var varId: Bool;

    public function new(varId: Bool = false) {
        this.varId = varId;
    }

    public static function shaderToString(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }, varId: Bool = false): String {
        return (new hxsl.Printer(varId)).shaderString(s);
    }

    public static function toString(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, varId: Bool = false): String {
        return (new hxsl.Printer(varId)).exprString(e);
    }

    public static function opStr(op: haxe.macro.Expr.Binop): String {
        switch (op) {
            case OpAdd:
                return "+";
            case OpMult:
                return "*";
            case OpDiv:
                return "/";
            case OpSub:
                return "-";
            case OpAssign:
                return "=";
            case OpEq:
                return "==";
            case OpNotEq:
                return "!=";
            case OpGt:
                return ">";
            case OpGte:
                return ">=";
            case OpLt:
                return "<";
            case OpLte:
                return "<=";
            case OpAnd:
                return "&";
            case OpOr:
                return "|";
            case OpXor:
                return "^";
            case OpBoolAnd:
                return "&&";
            case OpBoolOr:
                return "||";
            case OpShl:
                return "<<";
            case OpShr:
                return ">>";
            case OpUShr:
                return ">>>";
            case OpMod:
                return "%";
            case OpAssignOp(_):
                op = (std.Type.enumParameters(op)[0] : haxe.macro.Expr.Binop);
                return hxsl.Printer.opStr(op) + "=";
            case OpInterval:
                return "...";
            case OpArrow:
                return "=>";
            case OpIn:
                return " in ";
            default:
                return null;
        }
    }

    public function shaderString(s: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }): String {
        this.buffer = new StringBuf();
        for (v in s.vars) {
            this.addVar(v, hxsl.VarKind.Var, null, null);
            this.buffer.add(";\n");
        }
        if (s.vars.length > 0) {
            this.buffer.add("\n");
        }
        for (f in s.funs) {
            this.addFun(f);
            this.buffer.add("\n\n");
        }
        return this.buffer.toString();
    }

    public function exprString(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }): String {
        this.buffer = new StringBuf();
        this.addExpr(e, "");
        return this.buffer.toString();
    }

    public function addVar(v: CrashlinkStructs.Rec179, defKind: hxsl.VarKind, tabs: String = "", parent: CrashlinkStructs.Rec179): Void {
        var var17: String;
        var var18: String;
        var var5: String = "";
        var n1: String;
        var n: Int;
        var var97: String;
        if (v.qualifiers != null) {
            for (q in v.qualifiers) {
                switch ((q : hxsl.VarQualifier)) {
                    case Const(max):
                        if (max == null) {
                            var17 = "";
                        } else {
                            if (max == null) {
                                var18 = null;
                            } else {
                                var18 = Std.string(max);
                            }
                            var17 = "(" + var18 + ")";
                        }
                        var5 = "const" + var17;
                    case Private:
                        var5 = "private";
                    case Nullable:
                        var5 = "nullable";
                    case PerObject:
                        var5 = "perObject";
                    case Name(enumParam123):
                        n1 = enumParam123;
                        var5 = "name('" + enumParam123 + "')";
                    case Shared:
                        var5 = "shared";
                    case Precision(p):
                        var5 = std.Type.enumConstructor(p).toLowerCase() + "p";
                    case Range(min, max1):
                        var5 = 'range($min,$max1)';
                    case Ignore:
                        var5 = "ignore";
                    case PerInstance(enumParam124):
                        n = enumParam124;
                        var5 = "perInstance(" + enumParam124 + ")";
                }
                this.buffer.add("@" + var5 + " ");
            }
        }
        if (v.kind != defKind) {
            var var73: Int = std.Type.enumIndex(v.kind);
            switch (var73) {
                case 0:
                    this.buffer.add("@global ");
                case 1:
                    this.buffer.add("@input ");
                case 2:
                    this.buffer.add("@param ");
                case 3:
                    this.buffer.add("@var ");
                case 4:
                    this.buffer.add("@local ");
                case 5:
                    this.buffer.add("@output ");
                case 6:
                    this.buffer.add("@function ");
            }
        }
        this.buffer.add("var ");
        if (v.parent == parent) {
            var buffer2: StringBuf = this.buffer;
            var vName: String = v.name;
            if (this.varId) {
                var97 = "@" + v.id;
            } else {
                var97 = "";
            }
            buffer2.add(vName + var97);
        } else {
            this.addVarName(v);
        }
        this.buffer.add(" : ");
        var vType: hxsl.Type = v.type;
        switch (vType) {
            case TStruct(vl):
                this.buffer.add("{");
                var first: Bool = true;
                for (v1 in vl) {
                    if (first) {
                        first = false;
                    } else {
                        this.buffer.add(", ");
                    }
                    this.addVar(v1, v1.kind, tabs, v1);
                }
                this.buffer.add("}");
            default:
                var var115: String = hxsl.Ast.Tools.toString(v.type);
                this.buffer.add(var115);
        }
    }

    public function addFun(f: { var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }): Void {
        this.buffer.add("function " + f.ref.name + "(");
        var first: Bool = true;
        for (a in f.args) {
            if (first) {
                this.buffer.add(" ");
                first = false;
            } else {
                this.buffer.add(", ");
            }
            this.addVar(a, hxsl.VarKind.Local, null, null);
        }
        if (f.args.length > 0) {
            this.buffer.add(" ");
        }
        var var36: String = ") : " + hxsl.Ast.Tools.toString(f.ret) + " ";
        this.buffer.add(var36);
        this.addExpr(f.expr, "");
    }

    public function addVarName(v: CrashlinkStructs.Rec179): Void {
        if (v.parent != null) {
            this.addVarName(v.parent);
            this.buffer.add(".");
        }
        this.buffer.add(v.name);
        if (this.varId) {
            this.buffer.add("@" + v.id);
        }
    }

    public function addConst(c: hxsl.Const): Void {
        var var4: Dynamic = null;
        switch (c) {
            case CNull:
                var4 = "null";
            case CBool(b):
                var4 = b;
            case CInt(i):
                var4 = i;
            case CFloat(f):
                var4 = f;
            case CString(s):
                var4 = "\"" + s + "\"";
        }
        this.buffer.add(var4);
    }

    public function addExpr(e: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, tabs: String): Void {
        var c: hxsl.Const;
        var v: CrashlinkStructs.Rec179;
        var el: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var e2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var e1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var11: Dynamic = null;
        var first: Bool;
        var r: hxsl.Component;
        var var18: Array<Dynamic>;
        var var89: Int;
        var loop: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var old: String;
        var c1: { var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var values: Array<Dynamic>; };
        var buffer2: StringBuf;
        var var144: String;
        var var147: Int;
        var c1Values: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>;
        var v1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; };
        var var155: String;
        var buffer3: StringBuf;
        var var158: String;
        var var202: Int;
        var eE: hxsl.TExprDef = e.e;
        switch (eE) {
            case TConst(enumParam229):
                c = enumParam229;
                this.addConst(enumParam229);
            case TVar(enumParam230):
                v = enumParam230;
                this.addVarName(enumParam230);
            case TGlobal(g):
                var var10: String = hxsl.Ast.Tools2.toString(g);
                this.buffer.add(var10);
            case TParenthesis(enumParam231):
                e = enumParam231;
                this.buffer.add("(");
                this.addExpr(enumParam231, tabs);
                this.buffer.add(")");
            case TBlock(enumParam232):
                el = cast enumParam232;
                this.buffer.add("{");
                tabs = tabs + "\t";
                var var40: Int = 0;
                while (true) {
                    if (var40 >= el.length) {
                        break;
                    }
                    e = el[var40];
                    var40++;
                    this.buffer.add("\n" + tabs);
                    this.addExpr(e, tabs);
                    this.buffer.add(";");
                }
                tabs = tabs.substr(1, null);
                if (el.length > 0) {
                    this.buffer.add("\n" + tabs);
                }
                this.buffer.add("}");
            case TBinop(op, enumParam234, enumParam233):
                e2 = enumParam233;
                e1 = enumParam234;
                this.addExpr(enumParam234, tabs);
                var var60: String = " " + hxsl.Printer.opStr(op) + " ";
                this.buffer.add(var60);
                this.addExpr(e2, tabs);
            case TUnop(op1, enumParam235):
                e = enumParam235;
                switch (op1) {
                    case OpIncrement:
                        var11 = "++";
                    case OpDecrement:
                        var11 = "--";
                    case OpNot:
                        var11 = "!";
                    case OpNeg:
                        var11 = "-";
                    case OpNegBits:
                        var11 = "~";
                    default:
                }
                this.buffer.add(var11);
                this.addExpr(enumParam235, tabs);
            case TVarDecl(enumParam236, init):
                v = enumParam236;
                this.addVar(enumParam236, hxsl.VarKind.Local, tabs, null);
                if (init != null) {
                    this.buffer.add(" = ");
                    this.addExpr(init, tabs);
                }
            case TCall(enumParam238, enumParam237):
                el = cast enumParam237;
                e = enumParam238;
                this.addExpr(enumParam238, tabs);
                this.buffer.add("(");
                first = true;
                var var73: Int = 0;
                while (true) {
                    if (var73 >= el.length) {
                        break;
                    }
                    e = el[var73];
                    var73++;
                    if (first) {
                        first = false;
                    } else {
                        this.buffer.add(", ");
                    }
                    this.addExpr(e, tabs);
                }
                this.buffer.add(")");
            case TSwiz(enumParam239, regs):
                e = enumParam239;
                this.addExpr(enumParam239, tabs);
                this.buffer.add(".");
                var var84: Int = 0;
                while (true) {
                    if (var84 >= regs.length) {
                        break;
                    }
                    r = regs[var84];
                    var84++;
                    var18 = hxsl.Printer.SWIZ;
                    var89 = std.Type.enumIndex(r);
                    this.buffer.add(var18[var89]);
                }
            case TIf(cond, eif, eelse):
                this.buffer.add("if( ");
                this.addExpr(cond, tabs);
                this.buffer.add(" ) ");
                this.addExpr(eif, tabs);
                if (eelse != null) {
                    this.buffer.add(" else ");
                    this.addExpr(eelse, tabs);
                }
            case TDiscard:
                this.buffer.add("discard");
            case TReturn(enumParam240):
                e = enumParam240;
                this.buffer.add("return");
                if (enumParam240 != null) {
                    this.buffer.add(" ");
                    this.addExpr(enumParam240, tabs);
                }
            case TFor(enumParam242, it, enumParam241):
                loop = enumParam241;
                v = enumParam242;
                this.buffer.add("for( ");
                this.addVarName(enumParam242);
                this.buffer.add(" in ");
                this.addExpr(it, tabs);
                this.buffer.add(" ) ");
                this.addExpr(enumParam241, tabs);
            case TContinue:
                this.buffer.add("continue");
            case TBreak:
                this.buffer.add("break");
            case TArray(enumParam244, enumParam243):
                e2 = enumParam243;
                e1 = enumParam244;
                this.addExpr(enumParam244, tabs);
                this.buffer.add("[");
                this.addExpr(enumParam243, tabs);
                this.buffer.add("]");
            case TArrayDecl(enumParam245):
                el = cast enumParam245;
                this.buffer.add("[");
                first = true;
                var var123: Int = 0;
                while (true) {
                    if (var123 >= el.length) {
                        break;
                    }
                    e = el[var123];
                    var123++;
                    if (first) {
                        first = false;
                    } else {
                        this.buffer.add(", ");
                    }
                    this.addExpr(e, tabs);
                }
                this.buffer.add("]");
            case TSwitch(enumParam246, cases, def):
                e = enumParam246;
                this.buffer.add("switch( ");
                this.addExpr(enumParam246, tabs);
                this.buffer.add(") {");
                old = tabs;
                var var137: Int = 0;
                while (true) {
                    if (var137 >= cases.length) {
                        break;
                    }
                    c1 = cases[var137];
                    var137++;
                    buffer2 = this.buffer;
                    var144 = "\n" + tabs;
                    buffer2.add(var144);
                    this.buffer.add("case ");
                    first = true;
                    var147 = 0;
                    c1Values = cast c1.values;
                    while (true) {
                        if (var147 >= c1Values.length) {
                            break;
                        }
                        v1 = c1Values[var147];
                        var147++;
                        if (first) {
                            first = false;
                        } else {
                            this.buffer.add(", ");
                        }
                        this.addExpr(v1, tabs);
                    }
                    var155 = tabs + "\t";
                    tabs = var155;
                    buffer3 = this.buffer;
                    var158 = ":\n" + tabs;
                    buffer3.add(var158);
                    this.addExpr(c1.expr, tabs);
                    tabs = old;
                }
                if (def != null) {
                    this.buffer.add("\n" + tabs);
                    tabs = tabs + "\t";
                    this.buffer.add("default:\n" + tabs);
                    this.addExpr(def, tabs);
                    tabs = old;
                }
                this.buffer.add("\n" + tabs + "}");
            case TWhile(enumParam248, enumParam247, enumParam250):
                loop = enumParam247;
                e = enumParam248;
                if (enumParam250 == false) {
                    old = tabs;
                    tabs = tabs + "\t";
                    this.buffer.add("do {\n" + tabs);
                    this.addExpr(loop, tabs);
                    this.buffer.add("\n" + old + "} while( ");
                    this.addExpr(e, old);
                    this.buffer.add(" )");
                } else {
                    this.buffer.add("while( ");
                    this.addExpr(enumParam248, tabs);
                    old = tabs;
                    tabs = tabs + "\t";
                    this.buffer.add(" ) {\n" + tabs);
                    this.addExpr(loop, tabs);
                    this.buffer.add("\n" + old + "}");
                }
            case TMeta(m, args, enumParam249):
                e = enumParam249;
                this.buffer.add(m);
                if (args.length > 0) {
                    this.buffer.add("(");
                    first = true;
                    var202 = 0;
                    while (true) {
                        if (var202 >= args.length) {
                            break;
                        }
                        c = args[var202];
                        var202++;
                        if (first) {
                            first = false;
                        } else {
                            this.buffer.add(", ");
                        }
                        this.addConst(c);
                    }
                    this.buffer.add(")");
                }
                this.buffer.add(" ");
                this.addExpr(e, tabs);
        }
    }
}
