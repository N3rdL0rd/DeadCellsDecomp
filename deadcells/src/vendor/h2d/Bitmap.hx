package h2d;

class Bitmap extends h2d.Drawable {
    public var tile: h2d.Tile;

    public function new(tile: h2d.Tile, parent: h2d.Object<Dynamic>) {
        super(parent);
        this.tile = tile;
    }

    public function set_tileWrap(b: Bool): Bool {
        this.tileWrap = b;
        return b;
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        super.getBoundsRec(relativeTo, out, forSize);
        if (this.tile != null) {
            super.addBounds(relativeTo, out, this.tile.dx, this.tile.dy, this.tile.width, this.tile.height);
        }
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        super.emitTile(ctx, this.tile);
    }
}
