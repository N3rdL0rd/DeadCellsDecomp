// This file has been completely decompiled.
package libs.tilemap;

class Vertex {
    public static var CONCAVE_MATRIX: Array<Dynamic>;
    public static var CONVEX_MATRIX: Array<Dynamic>;

    public var x: Int;
    public var y: Int;
    public var sample: Int;

    public function new(x: Int, y: Int, sample: Int) {
        this.x = x;
        this.y = y;
        this.sample = sample;
        if (libs.tilemap.Vertex.CONCAVE_MATRIX == null) {
            var o: Bool = false;
            var x1: Bool = true;
            libs.tilemap.Vertex.CONCAVE_MATRIX = [o, o, o, o, o, o, o, x1, o, o, o, x1, o, x1, x1, o];
            libs.tilemap.Vertex.CONVEX_MATRIX = [o, x1, x1, o, x1, x1, o, o, x1, o, x1, o, o, o, o, o];
        }
    }

    public static function ySort(v1: libs.tilemap.Vertex, v2: libs.tilemap.Vertex): Int {
        return v1.y - v2.y;
    }

    public static function xSort(v1: libs.tilemap.Vertex, v2: libs.tilemap.Vertex): Int {
        return v1.x - v2.x;
    }
}
