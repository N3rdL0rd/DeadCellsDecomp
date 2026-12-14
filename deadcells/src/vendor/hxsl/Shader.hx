package hxsl;

class Shader {
    public var priority: Int;
    public var shader: hxsl.SharedShader;
    public var instance: hxsl.SharedShader.ShaderInstance;
    public var constBits: Int;
    public var constModified: Bool;

    public function new() {
        this.priority = 0;
        this.initialize();
    }

    public function initialize(): Void {
        var var12: Class<Dynamic>;
        var var20: Dynamic;
        var var21: String;
        this.constModified = true;
        if (this.shader != null) {
            return;
        }
        var var5: Class<Dynamic> = std.Type.getClass(this);
        var cl: Dynamic = var5;
        this.shader = (cl : Dynamic)._SHADER;
        if (this.shader == null) {
            var curClass: Dynamic = var5;
            while (curClass != null) {
                if ((curClass : Dynamic).SRC != null) {
                    break;
                }
                var12 = curClass;
                curClass = std.Type.getSuperClass(var12);
            }
            if (curClass == null) {
                throw std.Type.getClassName(cl) + " has no shader source";
            }
            this.shader = (curClass : Dynamic)._SHADER;
            if (this.shader == null) {
                var20 = (curClass : Dynamic).SRC;
                if (var20 == null) {
                    var21 = null;
                } else {
                    var21 = Std.string(var20);
                }
                this.shader = new hxsl.SharedShader(var21);
                curClass._SHADER = this.shader;
            }
        }
    }

    public function setPriority(v: Int): Void {
        this.priority = v;
    }

    public function getParamValue(index: Int): Dynamic {
        throw "assert";
    }

    public function getParamFloatValue(index: Int): Float {
        throw "assert";
    }

    public function updateConstants(globals: hxsl.Globals): Void {
        throw "assert";
    }

    public function updateConstantsFinal(globals: hxsl.Globals): Void {
        var v3: Int;
        var v1: Bool;
        var cNext: hxsl.SharedShader.ShaderConst;
        var v2: { var channel: hxsl.Channel; var texture: h3d.mat.Texture; };
        var sel: hxsl.Channel;
        var var28: hxsl.SharedShader.ShaderInstance;
        var c: hxsl.SharedShader.ShaderConst = this.shader.consts;
        while (c != null) {
            if (c.globalId == 0) {
                c = c.next;
            } else {
                var cGlobalId: Int = c.globalId;
                var v: Dynamic = globals.map.get(c.globalId);
                var cV: CrashlinkStructs.Rec179 = c.v;
                var vType: hxsl.Type = c.v.type;
                switch (vType) {
                    case TInt:
                        v3 = cast(v, Int);
                        if (v3 >>> c.bits != 0) {
                            throw 'Constant ${c.v.name} is outside range ($v3 > ${((1 << c.bits) - 1)})';
                        }
                        this.constBits = this.constBits | v3 << c.pos;
                    case TBool:
                        v1 = cast(v, Bool);
                        if (v1) {
                            this.constBits = this.constBits | 1 << c.pos;
                        }
                    case TChannel(count):
                        if (v == null) {
                            cNext = c.next;
                            c = c.next;
                            continue;
                        }
                        v2 = v;
                        sel = v2.channel;
                        if (v2.texture == null) {
                            sel = hxsl.Channel.Unknown;
                        } else {
                            if (sel == null || sel == hxsl.Channel.Unknown) {
                                switch (count) {
                                    case 1:
                                        if (v2.texture.format == h3d.mat.Texture.nativeFormat) {
                                            sel = hxsl.Channel.PackedFloat;
                                        } else {
                                            throw "Constant " + c.v.name + " does not define channel select value";
                                        }
                                    case 3:
                                        if (v2.texture.format == h3d.mat.Texture.nativeFormat) {
                                            sel = hxsl.Channel.PackedNormal;
                                        } else {
                                            throw "Constant " + c.v.name + " does not define channel select value";
                                        }
                                    default:
                                        throw "Constant " + c.v.name + " does not define channel select value";
                                }
                            }
                        }
                        this.constBits = this.constBits | (globals.allocChannelID(v2.texture) << 3 | std.Type.enumIndex(sel)) << c.pos;
                    default:
                        throw "assert";
                }
                c = c.next;
            }
        }
        var shader2: hxsl.SharedShader = this.shader;
        var constBits2: Int = this.constBits;
        var get2: hxsl.SharedShader.ShaderInstance = shader2.instanceCache.get(constBits2);
        if (get2 == null) {
            var28 = shader2.makeInstance(constBits2);
        } else {
            var28 = get2;
        }
        this.instance = var28;
    }

    public function toString(): String {
        return std.Type.getClassName(std.Type.getClass(this));
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
