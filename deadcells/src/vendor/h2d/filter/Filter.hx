package h2d.filter;

class Filter {
    public var autoBounds: Bool;
    public var boundsExtend: Float;
    public var smooth: Bool;

    public function new() {
        this.smooth = false;
        this.boundsExtend = 0.0;
        this.autoBounds = true;
    }

    public function sync(ctx: h2d.RenderContext, s: h2d.Object<Dynamic>): Void {
    }

    public function bind(s: h2d.Object<Dynamic>): Void {
    }

    public function unbind(s: h2d.Object<Dynamic>): Void {
    }

    public function getBounds(s: h2d.Object<Dynamic>, bounds: h2d.col.Bounds): Void {
        s.getBounds(s, bounds);
        bounds.xMin -= this.boundsExtend;
        bounds.yMin -= this.boundsExtend;
        bounds.xMax += this.boundsExtend;
        bounds.yMax += this.boundsExtend;
    }

    public function draw(ctx: h2d.RenderContext, input: h2d.Tile): h2d.Tile {
        return input;
    }
}
