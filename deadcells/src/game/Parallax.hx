// This file has been completely decompiled.
class Parallax extends h2d.Object {
    public var scrollX: Float;
    public var scrollY: Float;
    public var bounds: h2d.col.Bounds;
    public var view: Viewport;
    public var vwid: Float;
    public var vhei: Float;
    public var limitBounds: h2d.col.Bounds;

    public function new(bounds: h2d.col.Bounds, viewport: Viewport, p: h2d.Object, limitBounds: h2d.col.Bounds) {
        super(p);
        this.scrollX = 1.0;
        this.scrollY = 1.0;
        this.view = viewport;
        this.vwid = Viewport.NATIVE_WIDTH;
        this.vhei = Viewport.NATIVE_HEIGHT;
        this.bounds = bounds;
        this.limitBounds = limitBounds;
    }

    public override function calcAbsPos(): Void {
        var oldPosChanged: Bool = this.posChanged;
        var bounds2: h2d.col.Bounds = this.bounds;
        var x0: Float = this.x / (bounds2.xMax - bounds2.xMin) * this.vwid + this.view.x - this.vwid * 0.5;
        var x1: Float = this.x;
        var bounds3: h2d.col.Bounds = this.bounds;
        var y0: Float = this.y / (bounds3.yMax - bounds3.yMin) * this.vhei + this.view.y - this.vhei * 0.5;
        var y1: Float = this.y;
        if (this.limitBounds == null) {
            var x: Int = Math.round((x1 - x0) * this.scrollX + x0);
            this.posChanged = true;
            @:bypassAccessor this.x = x;
            var y: Int = Math.round((y1 - y0) * this.scrollY + y0);
            this.posChanged = true;
            @:bypassAccessor this.y = y;
        } else {
            var limitBoundsXMin3: Float = Math.round((x1 - x0) * this.scrollX + x0);
            var limitBoundsXMin: Float = this.limitBounds.xMin;
            var limitBoundsXMax: Float = this.limitBounds.xMax;
            this.posChanged = true;
            var limitBoundsXMin2: Float;
            if (limitBoundsXMin3 < limitBoundsXMin) {
                limitBoundsXMin2 = limitBoundsXMin;
            } else {
                if (limitBoundsXMax < limitBoundsXMin3) {
                    limitBoundsXMin2 = limitBoundsXMax;
                } else {
                    limitBoundsXMin2 = limitBoundsXMin3;
                }
            }
            @:bypassAccessor this.x = limitBoundsXMin2;
            var limitBoundsYMin3: Float = Math.round((y1 - y0) * this.scrollY + y0);
            var limitBoundsYMin: Float = this.limitBounds.yMin;
            var limitBoundsYMax: Float = this.limitBounds.yMax;
            this.posChanged = true;
            var limitBoundsYMin2: Float;
            if (limitBoundsYMin3 < limitBoundsYMin) {
                limitBoundsYMin2 = limitBoundsYMin;
            } else {
                if (limitBoundsYMax < limitBoundsYMin3) {
                    limitBoundsYMin2 = limitBoundsYMax;
                } else {
                    limitBoundsYMin2 = limitBoundsYMin3;
                }
            }
            @:bypassAccessor this.y = limitBoundsYMin2;
        }
        super.calcAbsPos();
        this.posChanged = true;
        @:bypassAccessor this.x = x1;
        this.posChanged = true;
        @:bypassAccessor this.y = y1;
        this.posChanged = oldPosChanged;
    }
}
