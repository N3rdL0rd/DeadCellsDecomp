package h3d;

class Vector {
    public var x: Float;
    public var y: Float;
    public var z: Float;
    public var w: Float;

    public function new(x: Float = 0.0, y: Float = 0.0, z: Float = 0.0, w: Float = 1.0) {
        this.x = x;
        this.y = y;
        this.z = z;
        this.w = w;
    }

    public function normalize(): Void {
        var k: Float = this.x * this.x + this.y * this.y + this.z * this.z;
        if (k < 1e-10) {
            k = 0.0;
        } else {
            var var15: Float = Math.sqrt(k);
            k = 1.0 / var15;
        }
        this.x *= k;
        this.y *= k;
        this.z *= k;
    }
}
