// This file has been completely decompiled.
package tool;

class FPoint implements hxbit.Serializable {
    @:s public var x: Float;
    @:s public var y: Float;

    public function new(x: Float, y: Float) {
        this.x = x;
        this.y = y;
    }

    public function normalize(): Void {
        var magnitude: Float = this.magnitude();
        if (magnitude > 0.0) {
            this.x /= magnitude;
            this.y /= magnitude;
        }
    }

    public function magnitude(): Float {
        return Math.sqrt(this.x * this.x + this.y * this.y);
    }

    public function scale(value: Float): Void {
        this.x *= value;
        this.y *= value;
    }

    public function dot(other: tool.FPoint): Float {
        return this.x * other.x + this.y * other.y;
    }
}
