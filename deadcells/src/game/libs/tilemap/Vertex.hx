// This file has been completely decompiled.
package libs.tilemap;

class Vertex {
    public static var CONCAVE_MATRIX: Array<Bool>;
    public static var CONVEX_MATRIX: Array<Bool>;

    public var x: Int;
    public var y: Int;
    public var sample: Int;

    public function new(x: Int, y: Int, sample: Int) {
        this.x = x;
        this.y = y;
        this.sample = sample;
        if (libs.tilemap.Vertex.CONCAVE_MATRIX == null) {
            var o: Bool = false;
            var x: Bool = true;
            libs.tilemap.Vertex.CONCAVE_MATRIX = [o, o, o, o, o, o, o, x, o, o, o, x, o, x, x, o];
            libs.tilemap.Vertex.CONVEX_MATRIX = [o, x, x, o, x, x, o, o, x, o, x, o, o, o, o, o];
        }
    }

    public static function xSort(v1: libs.tilemap.Vertex, v2: libs.tilemap.Vertex): Int {
        return v1.x - v2.x;
    }

    public static function ySort(v1: libs.tilemap.Vertex, v2: libs.tilemap.Vertex): Int {
        return v1.y - v2.y;
    }
}
