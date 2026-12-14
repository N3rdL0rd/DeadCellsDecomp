package h3d.pass;

class Object {
    public var pass: hxd.impl.Serializable.Pass;
    public var obj: hxd.impl.Serializable.Object;
    public var index: Int;
    public var next: h3d.pass.Object;
    public var nextAlloc: h3d.pass.Object;
    public var shaders: hxsl.ShaderList;
    public var shader: hxsl.RuntimeShader;
    public var depth: Float;
    public var texture: Int;

    public function new() {
        this.texture = 0;
    }
}
