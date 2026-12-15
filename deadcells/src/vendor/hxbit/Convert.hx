package hxbit;

class Convert {

    public var read: Array<hxbit.Convert.ConvertField>;
    public var write: Array<hxbit.Convert.ConvertField>;
    public var hasCID: Bool;
    public var hadCID: Bool;

    public function new(classPath: String, ourSchema: hxbit.Schema, schema: hxbit.Schema) {
        var oldT: hxbit.PropTypeDesc;
        var newT: hxbit.PropTypeDesc;
        var convertField: hxbit.Convert.ConvertField;
        var newT1: hxbit.PropTypeDesc;
        var c: hxbit.Convert.ConvertField;
        var ourMap: haxe.ds.StringMap<hxbit.PropTypeDesc> = new haxe.ds.StringMap<hxbit.PropTypeDesc>();
        var fieldsNamesLength: Int = ourSchema.fieldsNames.length;
        for (i in 0...fieldsNamesLength) {
            ourMap.set(ourSchema.fieldsNames[i], ourSchema.fieldsTypes[i]);
        }
        this.read = ([] : Array<hxbit.Convert.ConvertField>);
        this.hadCID = !schema.isFinal;
        this.hasCID = !ourSchema.isFinal;
        var map: haxe.ds.StringMap<hxbit.Convert.ConvertField> = new haxe.ds.StringMap<hxbit.Convert.ConvertField>();
        var fieldsNamesLength2: Int = schema.fieldsNames.length;
        for (i in 0...fieldsNamesLength2) {
            oldT = schema.fieldsTypes[i];
            newT = ourMap.get(schema.fieldsNames[i]);
            convertField = new hxbit.Convert.ConvertField(classPath + "." + schema.fieldsNames[i], oldT, newT);
            if (newT != null) {
                if (hxbit.Convert.sameType(oldT, newT)) {
                    convertField.same = true;
                } else {
                    convertField.conv = hxbit.Convert.convFuns.get(convertField.path);
                    convertField.defaultValue = hxbit.Convert.getDefault(newT);
                }
            }
            convertField.index = this.read.length;
            this.read.push(convertField);
            map.set(schema.fieldsNames[i], convertField);
        }
        this.write = ([] : Array<hxbit.Convert.ConvertField>);
        var fieldsNamesLength3: Int = ourSchema.fieldsNames.length;
        for (i in 0...fieldsNamesLength3) {
            newT1 = ourSchema.fieldsTypes[i];
            c = map.get(ourSchema.fieldsNames[i]);
            if (c == null) {
                c = new hxbit.Convert.ConvertField(null, null, newT1);
                c.defaultValue = hxbit.Convert.getDefault(newT1);
            }
            this.write.push(c);
        }
    }

    public static function sameType(a: hxbit.PropTypeDesc, b: hxbit.PropTypeDesc): Bool {
        var bv: hxbit.PropTypeDesc;
        var bk: hxbit.PropTypeDesc;
        var a2: hxbit.PropTypeDesc;
        var b2: hxbit.PropTypeDesc;
        var fa: Array<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>;
        var length2: Int;
        var a1: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; };
        var b1: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; };
        switch (a) {
            case PInt:
                switch (b) {
                    case PAlias(var26):
                        b = var26;
                        return hxbit.Convert.sameType(a, b);
                    case PFlags(enumParam103):
                        enumParam103;
                        return true;
                    default:
                        return Type.enumEq(a, b);
                }
            case PMap(enumParam97, enumParam96):
                var av: hxbit.PropTypeDesc = enumParam96;
                var ak: hxbit.PropTypeDesc = enumParam97;
                switch (b) {
                    case PMap(enumParam105, enumParam104):
                        bv = enumParam104;
                        bk = enumParam105;
                        if (hxbit.Convert.sameType(ak, bk)) {
                            return hxbit.Convert.sameType(av, bv);
                        }
                        return false;
                    case PAlias(var39):
                        b = var39;
                        return hxbit.Convert.sameType(a, b);
                    default:
                        return Type.enumEq(a, b);
                }
            case PArray(enumParam98):
                a2 = enumParam98;
                switch (b) {
                    case PArray(var44):
                        b = var44;
                        return hxbit.Convert.sameType(a2, b);
                    case PAlias(enumParam106):
                        b2 = enumParam106;
                        return hxbit.Convert.sameType(a, b2);
                    default:
                        return Type.enumEq(a, b);
                }
            case PObj(var11):
                switch (b) {
                    case PObj(fb):
                        fa = var11;
                        if (fa.length != fb.length) {
                            return false;
                        }
                        length2 = var11.length;
                        for (i in 0...length2) {
                            a1 = fa[i];
                            b1 = fb[i];
                            if (a1.name == b1.name && a1.opt == b1.opt && hxbit.Convert.sameType(a1.type, b1.type)) {
                                continue;
                            }
                            return false;
                        }
                        return true;
                    case PAlias(var64):
                        b = var64;
                        return hxbit.Convert.sameType(a, b);
                    default:
                        return Type.enumEq(a, b);
                }
            case PAlias(enumParam99):
                a2 = enumParam99;
                switch (b) {
                    case PAlias(var69):
                        b = var69;
                        return hxbit.Convert.sameType(a2, b);
                    default:
                }
                return hxbit.Convert.sameType(a2, b);
            case PVector(enumParam100):
                a2 = enumParam100;
                switch (b) {
                    case PAlias(enumParam107):
                        b2 = enumParam107;
                        return hxbit.Convert.sameType(a, b2);
                    case PVector(var77):
                        b = var77;
                        return hxbit.Convert.sameType(a2, b);
                    default:
                        return Type.enumEq(a, b);
                }
            case PNull(enumParam101):
                a2 = enumParam101;
                switch (b) {
                    case PAlias(enumParam108):
                        b2 = enumParam108;
                        return hxbit.Convert.sameType(a, b2);
                    case PNull(var84):
                        b = var84;
                        return hxbit.Convert.sameType(a2, b);
                    default:
                        return Type.enumEq(a, b);
                }
            case PFlags(enumParam102):
                enumParam102;
                switch (b) {
                    case PInt:
                        return true;
                    case PAlias(var91):
                        b = var91;
                        return hxbit.Convert.sameType(a, b);
                    default:
                        return Type.enumEq(a, b);
                }
            default:
                switch (b) {
                    case PAlias(var5):
                        b = var5;
                        return hxbit.Convert.sameType(a, b);
                    default:
                }
                return Type.enumEq(a, b);
        }
    }


    public static function getDefault(t: hxbit.PropTypeDesc): Dynamic {
        switch (t) {
            case PInt:
                return 0;
            case PFloat:
                return 0.0;
            case PBool:
                return false;
            case PString, PBytes, PUnknown, PDynamic, PStruct:
                return null;
            case PSerializable(_):
                return null;
            case PEnum(_):
                return null;
            case PMap(enumParam58, enumParam57):
                enumParam57;
                var k: hxbit.PropTypeDesc = enumParam58;
                switch (k) {
                    case PInt:
                        return new haxe.ds.IntMap<Dynamic>();
                    case PString:
                        return new haxe.ds.StringMap<Dynamic>();
                    default:
                        return new haxe.ds.ObjectMap<Dynamic,Dynamic>();
                }
            case PArray(enumParam59):
                enumParam59;
                return [];
            case PObj(_):
                return null;
            case PAlias(enumParam60):
                return hxbit.Convert.getDefault(enumParam60);
            case PVector(enumParam61):
                enumParam61;
                return [];
            case PNull(enumParam62):
                enumParam62;
                return null;
            case PInt64:
                return haxe.Int64.make(0, 0);
            case PFlags(enumParam63):
                enumParam63;
                return 0;
            default:
                return null;
        }
    }

    public static var convFuns: haxe.ds.StringMap<((Dynamic) -> Dynamic)> = new haxe.ds.StringMap();

}

class ConvertField {
    public var path: String;
    public var index: Int;
    public var same: Bool;
    public var defaultValue: Dynamic;
    public var from: hxbit.PropTypeDesc;
    public var to: hxbit.PropTypeDesc;
    public var conv: ((Dynamic) -> Dynamic);

    public function new(path: String, from: hxbit.PropTypeDesc, to: hxbit.PropTypeDesc) {
        this.path = path;
        this.from = from;
        this.to = to;
    }
}
