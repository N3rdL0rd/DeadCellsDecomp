package h2d.filter;

class ColorMatrix extends h2d.filter.Filter {
    public var pass: h3d.pass.ColorMatrix;

    public function new(m: h3d.Matrix) {
        super();
        this.pass = new h3d.pass.ColorMatrix(m);
        var passShader: h3d.pass.Macros.ColorMatrixShader = (cast this.pass.shader : h3d.pass.Macros.ColorMatrixShader);
        passShader.constModified = true;
        passShader.useAlpha__ = true;
    }

    public override function draw(ctx: h2d.RenderContext, t: h2d.Tile): h2d.Tile {
        var tout: h3d.mat.Texture = ctx.textures.allocTarget("colorMatrixOut", t.width, t.height, false, null, null);
        this.pass.apply(t.innerTex, tout, null, null);
        return h2d.Tile.fromTexture(tout);
    }
}
