package h3d.pass;

class Base {
    public var ctx: h3d.scene.RenderContext;
    public var name: String;

    public function new(name: String) {
        this.name = name;
    }

    public function setContext(ctx: h3d.scene.RenderContext): Void {
        this.ctx = ctx;
    }

    public function draw(passes: h3d.pass.Object): h3d.pass.Object {
        return passes;
    }
}
