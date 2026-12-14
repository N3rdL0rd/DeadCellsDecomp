package h3d.scene;

class Mesh extends hxd.impl.Serializable.Object {
    public var primitive: hxd.impl.Serializable.Primitive;
    public var material: h3d.mat.Material;

    public function new(primitive: hxd.impl.Serializable.Primitive, material: h3d.mat.Material, parent: hxd.impl.Serializable.Object) {
        super(parent);
        this.primitive = primitive;
        if (material == null) {
            material = h3d.mat.MaterialSetup.current.createMaterial();
            material.set_props(material.getDefaultProps(null));
        }
        this.material = material;
    }

    public override function draw(ctx: h3d.scene.RenderContext): Void {
        this.primitive.render(ctx.engine);
    }

    public override function emit(ctx: h3d.scene.RenderContext): Void {
        var var4: hxd.impl.Serializable.Pass = this.material.passes;
        while (var4 != null) {
            var emitPass2: h3d.pass.Object = ctx.emitPass(var4, this);
            emitPass2.index = 0;
            var4 = var4.nextPass;
        }
    }
}
