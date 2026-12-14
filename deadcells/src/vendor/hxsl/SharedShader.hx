package hxsl;

class SharedShader {
    public static var UNROLL_LOOPS: Bool = false;

    public var data: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
    public var globals: Array<hxsl.SharedShader.ShaderGlobal>;
    public var consts: hxsl.SharedShader.ShaderConst;
    public var instanceCache: haxe.ds.IntMap<hxsl.SharedShader.ShaderInstance>;
    public var paramsCount: Int;

    public function new(src: String) {
        this.instanceCache = new haxe.ds.IntMap<hxsl.SharedShader.ShaderInstance>();
        this.consts = null;
        this.globals = ([] : Array<hxsl.SharedShader.ShaderGlobal>);
        if (src == "") {
            return;
        }
        this.data = haxe.Unserializer.run(src);
        this.initialize();
    }

    public function initialize(): Void {
        for (v in this.data.vars) {
            this.browseVar(v, null);
        }
    }

    public function makeInstance(constBits: Int): hxsl.SharedShader.ShaderInstance {
        var var12: hxsl.Const;
        var eval: hxsl.Eval = new hxsl.Eval();
        var c: hxsl.SharedShader.ShaderConst = this.consts;
        while (c != null) {
            var cV: CrashlinkStructs.Rec179 = c.v;
            var cV2: CrashlinkStructs.Rec179 = c.v;
            var vType: hxsl.Type = c.v.type;
            switch (vType) {
                case TInt:
                    var12 = hxsl.Const.CInt(constBits >>> c.pos & (1 << c.bits) - 1);
                case TBool:
                    var12 = hxsl.Const.CBool(constBits >>> c.pos & 1 != 0);
                case TChannel(_):
                    var12 = hxsl.Const.CInt(constBits >>> c.pos & (1 << c.bits) - 1);
                default:
                    throw "assert";
            }
            eval.setConstant(cV, var12);
            c = c.next;
        }
        eval.inlineCalls = true;
        eval.unrollLoops = hxsl.SharedShader.UNROLL_LOOPS;
        var i: hxsl.SharedShader.ShaderInstance = new hxsl.SharedShader.ShaderInstance(eval.eval(this.data));
        this.paramsCount = 0;
        for (v in this.data.vars) {
            this.addParam(eval, i, v);
        }
        this.instanceCache.set(constBits, i);
        return i;
    }

    public function addParam(eval: hxsl.Eval, i: hxsl.SharedShader.ShaderInstance, v: CrashlinkStructs.Rec179): Void {
        var vType: hxsl.Type = v.type;
        switch (vType) {
            case TStruct(vl):
                for (v2 in vl) {
                    this.addParam(eval, i, v2);
                }
            default:
                if (v.kind == hxsl.VarKind.Param) {
                    i.params.set((cast eval.varMap.get(v) : CrashlinkStructs.Rec179).id, this.paramsCount);
                    this.paramsCount++;
                }
        }
    }

    public function browseVar(v: CrashlinkStructs.Rec179, path: String): Void {
        var var6: String;
        var allocID2: Int;
        var pos: Int;
        var c: hxsl.SharedShader.ShaderConst;
        v.id = hxsl.Ast.Tools.allocVarId();
        if (path == null) {
            var6 = hxsl.Ast.Tools.getName(v);
            path = var6;
        } else {
            var6 = path + "." + v.name;
            path = var6;
        }
        var vType: hxsl.Type = v.type;
        switch (vType) {
            case TStruct(vl):
                for (vs in vl) {
                    this.browseVar(vs, path);
                }
            default:
                var globalId: Int = 0;
                if (v.kind == hxsl.VarKind.Global) {
                    allocID2 = cast(hxsl.Globals.allocID(var6), Int);
                    globalId = allocID2;
                    this.globals.push(new hxsl.SharedShader.ShaderGlobal(v, allocID2));
                }
                if (!hxsl.Ast.Tools.isConst(v)) {
                    return;
                }
                var bits: Int = hxsl.Ast.Tools.getConstBits(v);
                if (bits > 0) {
                    if (this.consts == null) {
                        pos = 0;
                    } else {
                        pos = this.consts.pos + this.consts.bits;
                    }
                    c = new hxsl.SharedShader.ShaderConst(v, pos, bits);
                    c.globalId = globalId;
                    c.next = this.consts;
                    this.consts = c;
                }
        }
    }
}

class ShaderInstance {
    public var id: Int;
    public var shader: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
    public var params: haxe.ds.IntMap<Int>;

    public function new(shader_: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; }) {
        this.id = hxsl.Ast.Tools.allocVarId();
        this.shader = shader_;
        this.params = new haxe.ds.IntMap<Int>();
    }
}

class ShaderGlobal {
    public var v: CrashlinkStructs.Rec179;
    public var globalId: Int;

    public function new(v: CrashlinkStructs.Rec179, gid: Int) {
        this.v = v;
        this.globalId = gid;
    }
}

class ShaderConst {
    public var v: CrashlinkStructs.Rec179;
    public var pos: Int;
    public var bits: Int;
    public var globalId: Int;
    public var next: hxsl.SharedShader.ShaderConst;

    public function new(v: CrashlinkStructs.Rec179, pos: Int, bits: Int) {
        this.v = v;
        this.pos = pos;
        this.bits = bits;
    }
}
