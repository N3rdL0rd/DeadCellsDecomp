package hxsl;

enum VarQualifier {
    Const(arg0: Null<Int>);
    Private;
    Nullable;
    PerObject;
    Name(arg0: String);
    Shared;
    Precision(arg0: hxsl.Prec);
    Range(arg0: Float, arg1: Float);
    Ignore;
    PerInstance(arg0: Int);
}
