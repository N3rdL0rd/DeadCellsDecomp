package hxd.clipper;

class Rect {
    public var left: Int;
    public var top: Int;
    public var right: Int;
    public var bottom: Int;

    public function new(l: Int = 0, t: Int = 0, r: Int = 0, b: Int = 0) {
        this.left = l;
        this.top = t;
        this.right = r;
        this.bottom = b;
    }
}
