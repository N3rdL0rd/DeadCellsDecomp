package h2d.filter;

class Shader extends h2d.filter.Filter {
    public var pass: h3d.pass.ScreenFx;
    public var nearest: Bool;
    public var textureParam: String;

    public function new(shader_: h3d.shader.ScreenShader, textureParam: String = "texture") {
        super();
        var found: Bool = false;
        for (v in shader_.shader.data.vars) {
            if (v.name == textureParam) {
                found = true;
                break;
            }
        }
        if (!found) {
            throw "Shader does not have '" + textureParam + "' variable";
        }
        this.textureParam = textureParam;
        this.pass = new h3d.pass.ScreenFx(shader_, null);
    }

    public function get_shader(): h3d.shader.ScreenShader {
        return this.pass.shader;
    }

    public override function draw(ctx: h2d.RenderContext, t: h2d.Tile): h2d.Tile {
        var out: h3d.mat.Texture = ctx.textures.allocTarget("shaderTmp", t.width, t.height, false, null, null);
        ctx.engine.pushTarget(out);
        Reflect.setField(this.get_shader(), this.textureParam + "__", t.innerTex);
        if (this.nearest) {
            t.innerTex.set_filter(h3d.mat.Filter.Nearest);
        }
        this.pass.render();
        ctx.engine.popTarget();
        return h2d.Tile.fromTexture(out);
    }
}
