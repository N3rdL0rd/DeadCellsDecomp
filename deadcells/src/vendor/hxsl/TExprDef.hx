package hxsl;

enum TExprDef {
    TConst(arg0: hxsl.Const);
    TVar(arg0: CrashlinkStructs.Rec179);
    TGlobal(arg0: hxsl.TGlobal);
    TParenthesis(arg0: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
    TBlock(arg0: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
    TBinop(arg0: haxe.macro.Expr.Binop, arg1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
    TUnop(arg0: haxe.macro.Expr.Unop, arg1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
    TVarDecl(arg0: CrashlinkStructs.Rec179, arg1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
    TCall(arg0: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg1: Array<{ var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }>);
    TSwiz(arg0: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg1: Array<Dynamic>);
    TIf(arg0: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
    TDiscard;
    TReturn(arg0: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
    TFor(arg0: CrashlinkStructs.Rec179, arg1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
    TContinue;
    TBreak;
    TArray(arg0: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
    TArrayDecl(arg0: Array<Dynamic>);
    TSwitch(arg0: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg1: Array<Dynamic>, arg2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
    TWhile(arg0: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg1: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }, arg2: Bool);
    TMeta(arg0: String, arg1: Array<Dynamic>, arg2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
}
