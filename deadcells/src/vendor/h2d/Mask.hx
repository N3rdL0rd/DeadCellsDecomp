package h2d;

class Mask extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var width: Int;
    public var height: Int;
    public var parentMask: h2d.Mask;

    public function new(width: Int, height: Int, parent: h2d.Object<Dynamic>) {
        super(parent);
        this.width = width;
        this.height = height;
    }

    public override function onParentChanged(): Void {
        super.onParentChanged();
        this.updateMask();
    }

    public override function onAdd(): Void {
        super.onAdd();
        this.updateMask();
    }

    public function updateMask(): Void {
        var m: h2d.Mask;
        this.parentMask = null;
        var p: h2d.Object<Dynamic> = this.parent;
        while (p != null) {
            var check: Bool = Std.is(p, h2d.Mask);
            if (check) {
                m = (cast p : h2d.Mask);
            } else {
                m = null;
            }
            if (m != null) {
                this.parentMask = m;
                break;
            }
            p = p.parent;
        }
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        var var30: Float;
        var var32: Float;
        var var34: Float;
        var var36: Float;
        var xMin: Float = out.xMin;
        var yMin: Float = out.yMin;
        var xMax: Float = out.xMax;
        var yMax: Float = out.yMax;
        out.xMin = 1e+20;
        out.yMin = 1e+20;
        out.xMax = -1e+20;
        out.yMax = -1e+20;
        if (this.posChanged) {
            super.calcAbsPos();
            for (c in this.children) {
                c.posChanged = true;
            }
            this.posChanged = false;
        }
        super.addBounds(relativeTo, out, 0.0, 0.0, this.width, this.height);
        var bxMin: Float = out.xMin;
        var byMin: Float = out.yMin;
        var bxMax: Float = out.xMax;
        var byMax: Float = out.yMax;
        out.xMin = xMin;
        out.xMax = xMax;
        out.yMin = yMin;
        out.yMax = yMax;
        super.getBoundsRec(relativeTo, out, forSize);
        if (out.xMin < bxMin) {
            if (bxMin < xMin) {
                var30 = bxMin;
            } else {
                var30 = xMin;
            }
            out.xMin = var30;
        }
        if (out.yMin < byMin) {
            if (byMin < yMin) {
                var32 = byMin;
            } else {
                var32 = yMin;
            }
            out.yMin = var32;
        }
        if (bxMax < out.xMax) {
            if (xMax < bxMax) {
                var34 = bxMax;
            } else {
                var34 = xMax;
            }
            out.xMax = var34;
        }
        if (byMax < out.yMax) {
            if (yMax < byMax) {
                var36 = byMax;
            } else {
                var36 = yMax;
            }
            out.yMax = var36;
        }
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        var tmp: Float;
        var var14: Float;
        var var38: Float;
        var x1: Float = this.absX;
        var y1: Float = this.absY;
        var x2: Float = this.width * this.matA + this.height * this.matC + this.absX;
        var y2: Float = this.width * this.matB + this.height * this.matD + this.absY;
        if (x2 < x1) {
            tmp = x1;
            x1 = x2;
            x2 = tmp;
        }
        if (y2 < y1) {
            tmp = y1;
            y1 = y2;
            y2 = tmp;
        }
        if (ctx.hasRenderZone) {
            var oldX: Float = ctx.renderX;
            var oldY: Float = ctx.renderY;
            var oldW: Float = ctx.renderW;
            var oldH: Float = ctx.renderH;
            if (oldX < x1) {
                var14 = x1;
            } else {
                var14 = oldX;
            }
            x1 = var14;
            if (oldY < y1) {
                var38 = y1;
            } else {
                var38 = oldY;
            }
            y1 = var38;
            x2 = (oldX + oldW < x2 ? oldX + oldW : x2);
            y2 = (oldY + oldH < y2 ? oldY + oldH : y2);
            ctx.setRenderZone(x1, y1, x2 - x1, y2 - y1);
            super.drawRec(ctx);
            ctx.setRenderZone(oldX, oldY, oldW, oldH);
        } else {
            ctx.setRenderZone(x1, y1, x2 - x1, y2 - y1);
            super.drawRec(ctx);
            ctx.hasRenderZone = false;
            ctx.engine.setRenderZone();
        }
    }
}
