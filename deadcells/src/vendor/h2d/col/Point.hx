package h2d.col;

class Point {
    public var x: Float;
    public var y: Float;

    public function new(x: Float = 0.0, y: Float = 0.0) {
        this.x = x;
        this.y = y;
    }

    public function normalize(): Void {
        var k: Float = this.x * this.x + this.y * this.y;
        if (k < 1e-10) {
            k = 0.0;
        } else {
            var var11: Float = Math.sqrt(k);
            k = 1.0 / var11;
        }
        this.x *= k;
        this.y *= k;
    }
}
