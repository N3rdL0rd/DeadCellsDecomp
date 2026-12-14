package hxsl;

enum ARead {
    AIndex(arg0: hxsl.Flatten.Alloc);
    AOffset(arg0: hxsl.Flatten.Alloc, arg1: Int, arg2: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; });
}
