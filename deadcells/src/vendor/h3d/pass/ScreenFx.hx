package h3d.pass;

class ScreenFx {
    public var shader: h3d.shader.ScreenShader;
    public var pass: hxd.impl.Serializable.Pass;
    public var manager: h3d.pass.ShaderManager;
    public var plane: hxd.impl.Serializable.Primitive;
    public var _engine: h3d.Engine;
    public var shaders: hxsl.ShaderList;
    public var buffers: h3d.shader.Buffers;

    public function new(shader_: h3d.shader.ScreenShader, output: Array<Dynamic>) {
        this.shader = shader_;
        this.shaders = new hxsl.ShaderList(shader_, null);
        this.manager = new h3d.pass.ShaderManager(cast output);
        this.pass = new hxd.impl.Serializable.Pass(Std.string(this), new hxsl.ShaderList(shader_, null), null);
        this.pass.set_culling(h3d.mat.Face.None);
        this.pass.depth(false, h3d.mat.Compare.Always);
    }

    public function get_engine(): h3d.Engine {
        if (this._engine == null) {
            this._engine = h3d.Engine.CURRENT;
        }
        return this._engine;
    }

    public function render(): Void {
        if (this.plane == null) {
            this.plane = (cast h3d.prim.Plane2D.get() : hxd.impl.Serializable.Primitive);
        }
        var rts: hxsl.RuntimeShader = this.manager.compileShaders(this.shaders);
        this.shader.flipY__ = (this.get_engine().driver.hasFeature(h3d.impl.Feature.BottomLeftCoords) && this.get_engine().getCurrentTarget() != null ? -1.0 : 1.0);
        this.get_engine().selectMaterial(this.pass);
        this.get_engine().selectShader(rts);
        if (this.buffers == null) {
            this.buffers = new h3d.shader.Buffers(rts);
        } else {
            var buffers2: h3d.shader.Buffers = this.buffers;
            buffers2.vertex.grow(rts.vertex);
            buffers2.fragment.grow(rts.fragment);
        }
        this.manager.fillGlobals(this.buffers, rts);
        this.manager.fillParams(this.buffers, rts, this.shaders);
        this.get_engine().uploadShaderBuffers(this.buffers, 0);
        this.get_engine().uploadShaderBuffers(this.buffers, 1);
        this.get_engine().uploadShaderBuffers(this.buffers, 2);
        this.plane.render(this.get_engine());
    }

    public function dispose(): Void {
    }
}
