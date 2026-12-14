// This file has been completely decompiled.
package libs.tilemap;

import libs.tilemap.Data.RayIntersection;
import libs.tilemap.Ray;
import libs.tilemap.Segment;
import libs.tilemap.Vertex;

class Polygon {
    public var vertices: Array<Vertex>;
    public var edgeCache: Array<Segment>;

    public function new(vertices: Array<Vertex>) {
        var var2: Array<Vertex>;
        if (vertices == null) {
            var2 = ([] : Array<Vertex>);
        } else {
            var2 = vertices;
        }
        this.vertices = var2;
    }

    public function isClockwise(): Bool {
        var p1X: Int;
        var var24: Int;
        var p1Y: Int;
        var sum: Float = 0.0;
        var p1: Vertex = this.vertices[this.vertices.length - 1];
        for (p2 in this.vertices) {
            p1X = p1.x;
            var24 = (p2.x : Int) - p1.x;
            p1Y = p1.y;
            sum += var24 * (p2.y + p1.y);
            p1 = p2;
        }
        return sum < 0.0;
    }

    public function getEdges(): Array<Dynamic> {
        var edgeCache2: Array<Segment>;
        var segment: Segment;
        if (this.edgeCache != null) {
            return this.edgeCache;
        }
        this.edgeCache = new Array();
        var a: Vertex = this.vertices[this.vertices.length - 1];
        for (b in this.vertices) {
            edgeCache2 = cast this.edgeCache;
            segment = new Segment(a, b);
            edgeCache2.push(segment);
            a = b;
        }
        return this.edgeCache;
    }

    public function inclusionScore(other: Polygon): Int {
        var inter: RayIntersection;
        var edges: Array<Dynamic> = other.getEdges();
        var ray: Ray = new Ray(this.vertices[0].x, this.vertices[0].y);
        var dirs: Array<Int> = [0, 1, 2, 3];
        var score: Int = 0;
        for (d in dirs) {
            switch (d) {
                case 0:
                    ray.dx = 0;
                    ray.dy = -1;
                case 1:
                    ray.dx = 1;
                    ray.dy = 0;
                case 2:
                    ray.dx = 0;
                    ray.dy = 1;
                case 3:
                    ray.dx = -1;
                    ray.dy = 0;
                default:
                    throw "wrong direction";
            }
            ray.dir = d;
            inter = ray.rayCast(cast edges);
            if (inter == null) {
                return -1;
            }
            score += inter.dist;
        }
        return Std.int(score / dirs.length);
    }
}
