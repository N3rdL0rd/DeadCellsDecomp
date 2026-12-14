package h2d.filter;

class Blur extends h2d.filter.Filter {
    public var pass: h3d.pass.Blur;

    public function new(radius: Float = 1.0, gain: Float = 1.0, quality: Float = 1.0, linear: Float = 0.0) {
        super();
        this.smooth = true;
        this.pass = new h3d.pass.Blur(radius, gain, linear, quality);
    }

    public override function sync(ctx: h2d.RenderContext, s: h2d.Object<Dynamic>): Void {
        this.boundsExtend = this.pass.radius * 2.0;
    }

    public override function draw(ctx: h2d.RenderContext, t: h2d.Tile): h2d.Tile {
        var out: h3d.mat.Texture = t.innerTex;
        var old: h3d.mat.Filter = out.filter;
        out.set_filter(h3d.mat.Filter.Linear);
        this.pass.apply(ctx, out, null);
        out.set_filter(old);
        return t;
    }
}
