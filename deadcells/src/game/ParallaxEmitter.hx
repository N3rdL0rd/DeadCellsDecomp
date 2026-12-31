// This file has been completely decompiled.
import libs.heaps.HParticle.Emitter;

class ParallaxEmitter extends Emitter {
    public var scrollX: Float;
    public var scrollY: Float;
    public var bounds: h2d.col.Bounds;
    public var view: Viewport;
    public var vwid: Float;
    public var vhei: Float;
    public var absX: Float;
    public var absY: Float;

    public function new(id: String, fps: Int, viewport: Viewport, bounds: h2d.col.Bounds) {
        super(id, fps);
        this.scrollX = 1.0;
        this.scrollY = 1.0;
        this.view = viewport;
        this.vwid = Viewport.NATIVE_WIDTH;
        this.vhei = Viewport.NATIVE_HEIGHT;
        this.bounds = bounds;
    }

    public override function update(dt: Float): Void {
        var bounds2: h2d.col.Bounds = this.bounds;
        var x0: Float = this.absX / (bounds2.xMax - bounds2.xMin) * this.vwid + this.view.x - this.vwid * 0.5;
        var bounds3: h2d.col.Bounds = this.bounds;
        var y0: Float = this.absY / (bounds3.yMax - bounds3.yMin) * this.vhei + this.view.y - this.vhei * 0.5;
        this.x = Math.round((this.absX - x0) * this.scrollX + x0);
        this.y = Math.round((this.absY - y0) * this.scrollY + y0);
        super.update(dt);
    }
}
