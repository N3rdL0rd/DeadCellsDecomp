package hxsl;

enum Output {
    Const(arg0: Float);
    Value(arg0: String, arg1: Null<Int>);
    PackNormal(arg0: hxsl.Output);
    PackFloat(arg0: hxsl.Output);
    Vec2(arg0: Array<Dynamic>);
    Vec3(arg0: Array<Dynamic>);
    Vec4(arg0: Array<Dynamic>);
    Swiz(arg0: hxsl.Output, arg1: Array<hxsl.Component>);
}
