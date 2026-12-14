package hxbit;

enum PropTypeDesc {
    PInt;
    PFloat;
    PBool;
    PString;
    PBytes;
    PSerializable(arg0: String);
    PEnum(arg0: String);
    PMap(arg0: Dynamic, arg1: Dynamic);
    PArray(arg0: Dynamic);
    PObj(arg0: Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>);
    PAlias(arg0: Dynamic);
    PVector(arg0: Dynamic);
    PNull(arg0: Dynamic);
    PUnknown;
    PDynamic;
    PInt64;
    PFlags(arg0: Dynamic);
    PStruct;
}
