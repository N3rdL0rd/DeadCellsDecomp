// This file has been completely decompiled.
package tool;

class Area {
    public var relativeTo: Entity;
    public var x: Float;
    public var y: Float;
    public var widPx: Float;
    public var heiPx: Float;
    public var isCircle: Bool;

    public function new(widOrRadiusPx: Float, hpx: Null<Float>) {
        this.isCircle = false;
        this.y = 0.0;
        this.x = 0.0;
        if (hpx == null) {
            this.widPx = this.heiPx = widOrRadiusPx * 2.0;
            this.isCircle = true;
        } else {
            this.widPx = widOrRadiusPx;
            this.heiPx = cast(hpx, Float);
            this.isCircle = false;
        }
        if (ui.Console.ME.flags.exists("area") && pr.Game.ME != null && pr.Game.ME.curLevel != null && pr.Game.ME.curLevel.fx != null) {
            pr.Game.ME.curLevel.fx.debugArea(this, 502520);
        }
    }

    extern public inline function getCenterX(): Float {
        return this.relativeTo == null ? this.x : this.relativeTo.getFootX() + this.x * this.relativeTo.dir;
    }

    extern public inline function getCenterY(): Float {
        return this.relativeTo == null ? this.y : this.relativeTo.affects[0].length > 0 ? this.relativeTo.getFootY() - this.relativeTo.hei * 0.5
            + this.y : this.relativeTo.getCenterY() + this.y;
    }

    extern inline function getCircleRadius(): Float {
        return this.widPx / 24.0 * 24.0 * 0.5;
    }

    extern inline function distSqr(ax: Float, ay: Float, bx: Float, by: Float): Float {
        return (ax - bx) * (ax - bx) + (ay - by) * (ay - by);
    }

    extern public inline function hits(e: Entity): Bool {
        if (!(e.life > 0 && !e.destroyed))
            return false;
        if (e.useRectHitbox) {
            if (this.isCircle)
                return this.getCenterX() >= e.getFootX() - e.radius - this.getCircleRadius() * 0.75
                    && this.getCenterX() < e.getFootX() + e.radius + this.getCircleRadius() * 0.75
                    && this.getCenterY() >= e.getCenterY() - e.hei * 0.5 - this.getCircleRadius() * 0.75
                    && this.getCenterY() < e.getCenterY() + e.hei * 0.5 + this.getCircleRadius() * 0.75;
            return this.getCenterX() >= e.getFootX() - e.radius - this.widPx * 0.5
                && this.getCenterX() < e.getFootX() + e.radius + this.widPx * 0.5
                && this.getCenterY() >= e.getCenterY() - e.hei * 0.5 - this.heiPx * 0.5
                && this.getCenterY() < e.getCenterY() + e.hei * 0.5 + this.heiPx * 0.5;
        }
        if (this.isCircle)
            return this.distSqr(this.getCenterX(), this.getCenterY(), e.getFootX(), e.getCenterY()) <= (this.getCircleRadius() + e.radius)
                * (this.getCircleRadius() + e.radius);
        return e.getFootX() >= this.getCenterX() - this.widPx * 0.5 - e.radius * 0.75
            && e.getFootX() < this.getCenterX() + this.widPx * 0.5 + e.radius * 0.75
            && e.getCenterY() >= this.getCenterY() - this.heiPx * 0.5 - e.radius * 0.75
            && e.getCenterY() < this.getCenterY() + this.heiPx * 0.5 + e.radius * 0.75;
    }

    public function setAbsolutePos(x: Float, y: Float): Void {
        this.relativeTo = null;
        this.x = x;
        this.y = y;
    }

    public function setRelativePos(e: Entity, x: Float, y: Float): Void {
        this.relativeTo = e;
        this.x = x;
        this.y = y;
    }
}
