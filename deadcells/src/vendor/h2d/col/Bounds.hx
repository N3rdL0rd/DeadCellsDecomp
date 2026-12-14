package h2d.col;

class Bounds {
    public var xMin: Float;
    public var yMin: Float;
    public var xMax: Float;
    public var yMax: Float;

    public function new() {
        this.xMin = 1e+20;
        this.yMin = 1e+20;
        this.xMax = -1e+20;
        this.yMax = -1e+20;
    }

    public function load(b: h2d.col.Bounds): Void {
        this.xMin = b.xMin;
        this.yMin = b.yMin;
        this.xMax = b.xMax;
        this.yMax = b.yMax;
    }
}
