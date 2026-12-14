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
