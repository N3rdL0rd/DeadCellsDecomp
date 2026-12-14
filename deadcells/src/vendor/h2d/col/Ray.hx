package h2d.col;

class Ray {
    public var x: Float;
    public var y: Float;
    public var dx: Float;
    public var dy: Float;

    public function new(p1: h2d.col.Point, p2: h2d.col.Point) {
        this.x = p1.x;
        this.y = p1.y;
        this.dx = p2.x - this.x;
        this.dy = p2.y - this.y;
    }
}
