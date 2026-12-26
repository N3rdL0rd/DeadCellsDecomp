package hxsl;

class RuntimeShader {
    public static var UID: Int = 0;

    public var id: Int;
    public var vertex: hxsl.RuntimeShader.RuntimeShaderData;
    public var fragment: hxsl.RuntimeShader.RuntimeShaderData;
    public var globals: haxe.ds.IntMap<Dynamic>;
    public var signature: String;
    public var spec: { var instances: Array<hxsl.RuntimeShader.ShaderInstanceDesc>; var signature: String; };

    public function new() {
        this.id = hxsl.RuntimeShader.UID++;
    }
}

class AllocParam {
    public var name: String;
    public var pos: Int;
    public var instance: Int;
    public var index: Int;
    public var type: hxsl.Type;
    public var perObjectGlobal: hxsl.RuntimeShader.AllocGlobal;
    public var next: hxsl.RuntimeShader.AllocParam;

    public function new(name: String, pos: Int, instance: Int, index: Int, type: hxsl.Type) {
        this.name = name;
        this.pos = pos;
        this.instance = instance;
        this.index = index;
        this.type = type;
    }

    public function clone(resetGID: Bool = false): hxsl.RuntimeShader.AllocParam {
        var p: hxsl.RuntimeShader.AllocParam = new hxsl.RuntimeShader.AllocParam(this.name, this.pos, this.instance, this.index, this.type);
        if (this.perObjectGlobal != null) {
            p.perObjectGlobal = this.perObjectGlobal.clone(resetGID);
        }
        if (this.next != null) {
            p.next = this.next.clone(resetGID);
        }
        return p;
    }
}

class AllocGlobal {
    public var pos: Int;
    public var gid: Int;
    public var path: String;
    public var type: hxsl.Type;
    public var next: hxsl.RuntimeShader.AllocGlobal;

    public function new(pos: Int, path: String, type: hxsl.Type) {
        this.pos = pos;
        this.path = path;
        this.gid = cast(hxsl.Globals.allocID(path), Int);
        this.type = type;
    }

    public function clone(resetGID: Bool = false): hxsl.RuntimeShader.AllocGlobal {
        var g: hxsl.RuntimeShader.AllocGlobal = new hxsl.RuntimeShader.AllocGlobal(this.pos, this.path, this.type);
        if (this.next != null) {
            g.next = this.next.clone(resetGID);
        }
        if (resetGID) {
            g.gid = 0;
        }
        return g;
    }
}

class RuntimeShaderData {
    public var vertex: Bool;
    public var data: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
    public var code: String;
    public var params: hxsl.RuntimeShader.AllocParam;
    public var paramsSize: Int;
    public var globals: hxsl.RuntimeShader.AllocGlobal;
    public var globalsSize: Int;
    public var textures: hxsl.RuntimeShader.AllocParam;
    public var texturesCount: Int;
    public var buffers: hxsl.RuntimeShader.AllocParam;
    public var bufferCount: Int;
    public var consts: Array<Float>;

    public function new() {
    }
}

class ShaderInstanceDesc {
    public var shader: hxsl.SharedShader;
    public var bits: Int;
    public var index: Int;

    public function new(shader_: hxsl.SharedShader, bits: Int) {
        this.shader = shader_;
        this.bits = bits;
    }
}
