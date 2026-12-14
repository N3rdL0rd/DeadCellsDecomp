package hxsl;

class DynamicShader extends hxsl.Shader {
    public var values: Array<Dynamic>;
    public var accesses: Array<{ var fields: Array<String>; var index: Int; }>;
    public var varIndexes: haxe.ds.IntMap<Int>;
    public var varNames: haxe.ds.StringMap<Int>;

    public function new(s: hxsl.SharedShader) {
        this.varNames = new haxe.ds.StringMap<Int>();
        this.varIndexes = new haxe.ds.IntMap<Int>();
        this.accesses = new Array();
        this.values = new Array<Dynamic>();
        this.shader = s;
        super();
        for (v in s.data.vars) {
            this.addVarIndex(v, null, null);
        }
    }

    public function addVarIndex(v: CrashlinkStructs.Rec179, access: { var fields: Array<String>; var index: Int; }, defObj: Dynamic): Void {
        var var66: { var fields: Array<String>; var index: Int; };
        if (v.kind != hxsl.VarKind.Param) {
            return;
        }
        var vid: Int = this.values.length;
        if (access != null) {
            access = { index: access.index, fields: access.fields.copy() };
        }
        var vType: hxsl.Type = v.type;
        switch (vType) {
            case TStruct(vl):
                var dynObj: Dynamic = {};
                var vobj: Dynamic = dynObj;
                if (access == null) {
                    this.values.push(dynObj);
                    access = { index: vid, fields: ([] : Array<String>) };
                    this.varNames.set(v.name, vid);
                } else {
                    Reflect.setField(defObj, v.name, dynObj);
                }
                for (v1 in vl) {
                    access.fields.push(v1.name);
                    this.addVarIndex(v1, access, vobj);
                    access.fields.pop();
                }
                return;
            default:
        }
        var value: Dynamic = null;
        var vType2: hxsl.Type = v.type;
        switch (vType2) {
            case TInt, TFloat:
                value = 0;
            case TBool:
                value = false;
            case TVec(_, _):
                value = new h3d.Vector();
            case TMat3, TMat4, TMat3x4:
                var m: h3d.Matrix = new h3d.Matrix();
                m.identity();
                value = m;
            default:
        }
        if (access == null) {
            this.varNames.set(v.name, vid);
            this.values.push(value);
        } else {
            Reflect.setField(defObj, v.name, value);
        }
        var vidx: Int = this.accesses.length;
        this.varIndexes.set(v.id, vidx);
        var accesses2: Array<{ var fields: Array<String>; var index: Int; }> = cast this.accesses;
        if (access == null) {
            var66 = { index: vid, fields: null };
        } else {
            var66 = access;
        }
        accesses2.push(var66);
    }

    public override function getParamValue(index: Int): Dynamic {
        var a: { var fields: Array<String>; var index: Int; } = this.accesses[index];
        var v: Dynamic = this.values[a.index];
        if (a.fields != null) {
            for (f in a.fields) {
                v = Reflect.field(v, f);
            }
        }
        return v;
    }

    public override function getParamFloatValue(index: Int): Float {
        return cast(this.getParamValue(index), Float);
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        var v1: Int;
        this.constBits = 0;
        var c: hxsl.SharedShader.ShaderConst = this.shader.consts;
        while (c != null) {
            if (c.globalId != 0) {
                c = c.next;
            } else {
                var cV: CrashlinkStructs.Rec179 = c.v;
                var get2: Dynamic = this.varIndexes.get(c.v.id);
                var var21: Int = cast(get2, Int);
                var v: Dynamic = this.getParamValue(var21);
                var cV2: CrashlinkStructs.Rec179 = c.v;
                var vType: hxsl.Type = c.v.type;
                switch (vType) {
                    case TInt:
                        v1 = cast(v, Int);
                        if (v1 >>> c.bits != 0) {
                            throw "Constant outside range";
                        }
                        this.constBits = this.constBits | v1 << c.pos;
                    case TBool:
                        if (cast(v, Bool)) {
                            this.constBits = this.constBits | 1 << c.pos;
                        }
                    case TChannel(n):
                        throw "TODO:" + Std.string(c.v.type);
                    default:
                        throw "assert";
                }
                c = c.next;
            }
        }
        super.updateConstantsFinal(globals);
    }

    public function hscriptGet(field: String): Dynamic {
        var vid: Null<Int> = this.varNames.get(field);
        if (vid == null) {
            return Reflect.getProperty(this, field);
        }
        return this.values[cast(vid, Int)];
    }

    public function hscriptSet(field: String, value: Dynamic): Dynamic {
        var vid: Null<Int> = this.varNames.get(field);
        if (vid == null) {
            Reflect.setProperty(this, field, value);
            return value;
        }
        this.values[cast(vid, Int)] = value;
        return value;
    }

    public override function toString(): String {
        return "DynamicShader<" + this.shader.data.name + ">";
    }
}
