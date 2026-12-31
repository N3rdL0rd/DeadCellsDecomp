// This file has been completely decompiled.
package tool.mv;

class MvFly extends tool.AutoMove {
    @:s public var target: tool.CPoint;
    @:s public var linear: Bool;
    @:s public var tx: Float;
    @:s public var ty: Float;

    public function new(entity: Entity) {
        super(entity);
        var parent2: Entity = this.parent;
        this.tx = (parent2.cx + parent2.xr) * 24.0;
        var parent3: Entity = this.parent;
        this.ty = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5;
    }

    public override function goto(cx: Int, cy: Int): Bool {
        return this.gotoPixel(cx * 24, cy * 24);
    }

    public override function gotoPixel(x: Float, y: Float, linearSpeed: Bool = false): Bool {
        this.linear = linearSpeed;
        if (this.target == null) {
            this.target = new tool.CPoint(Std.int(x / 24.0), Std.int(y / 24.0));
        } else {
            this.target.cx = Std.int(x / 24.0);
            this.target.cy = Std.int(y / 24.0);
        }
        this.tx = x;
        this.ty = y;
        return true;
    }

    public override function canGoto(cx: Int, cy: Int): Bool {
        return true;
    }

    public override function getNextPoint(): tool.CPoint {
        return this.target;
    }

    public override function hasTarget(): Bool {
        return this.target != null;
    }

    public override function stop(): Void {
        this.target = null;
    }

    public override function update(): Void {
        if (this.target == null) {
            return;
        }
        var parent2: Entity = this.parent;
        var parent3: Entity = this.parent;
        var a: Float = Math.atan2(this.ty - ((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5), this.tx - (parent3.cx + parent3.xr) * 24.0);
        var s: Float = 0.04 * this.speed;
        if (this.linear) {
            s = this.speed;
        }
        var parent4: Entity = this.parent;
        var parentX: Float = (parent4.cx + parent4.xr) * 24.0;
        var parent5: Entity = this.parent;
        var parentCenterY: Float = (parent5.cy + parent5.yr) * 24.0 - parent5.hei * 0.5;
        var tx2: Float = this.tx;
        if ((parentX - tx2) * (parentX - tx2) + (parentCenterY - this.ty) * (parentCenterY - this.ty) >= 64.0) {
            if (this.linear) {
                var cosVal: Float;
                cosVal = Math.cos(a);
                this.parent.dx = s * cosVal;
                var sinVal: Float;
                sinVal = Math.sin(a);
                this.parent.dy = s * sinVal;
            } else {
                var parent6: Entity;
                parent6 = this.parent;
                parent6.dx += s * Math.cos(a);
                var parent7: Entity;
                parent7 = this.parent;
                parent7.dy += s * Math.sin(a);
            }
        } else {
            this.onTargetReached();
        }
    }

    public dynamic function onTargetReached(): Void {
    }
}
