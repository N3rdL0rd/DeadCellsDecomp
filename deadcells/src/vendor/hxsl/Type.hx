package hxsl;

enum Type {
    TVoid;
    TInt;
    TBool;
    TFloat;
    TString;
    TVec(arg0: Int, arg1: hxsl.VecType);
    TMat3;
    TMat4;
    TMat3x4;
    TBytes(arg0: Int);
    TSampler2D;
    TSampler2DArray;
    TSamplerCube;
    TStruct(arg0: Array<CrashlinkStructs.Rec179>);
    TFun(arg0: Array<{ var args: Array<{ var name: String; var type: hxsl.Type; }>; var ret: hxsl.Type; }>);
    TArray(arg0: hxsl.Type, arg1: hxsl.SizeDecl);
    TBuffer(arg0: hxsl.Type, arg1: hxsl.SizeDecl);
    TChannel(arg0: Int);
}
