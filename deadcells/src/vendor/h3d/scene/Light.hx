package h3d.scene;

class Light extends hxd.impl.Serializable.Object {
    public var shader: hxsl.Shader;
    public var objectDistance: Float;
    public var next: h3d.scene.Light;
    public var cullingDistance: Float;
    public var priority: Int;

    public function new(shader_: hxsl.Shader, parent: hxd.impl.Serializable.Object) {
        this.priority = 0;
        this.cullingDistance = 10000000000.0;
        super(parent);
        this.shader = shader_;
    }

    public override function emit(ctx: h3d.scene.RenderContext): Void {
        ctx.emitLight(this);
    }

    public function getShadowDirection(): h3d.Vector {
        return null;
    }
}
