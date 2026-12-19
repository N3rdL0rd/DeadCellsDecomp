// This file has been completely decompiled.
package libs.tilemap;

import libs.tilemap.Data.RayIntersection;
import libs.tilemap.Segment;
import libs.tilemap.Vertex;

class Ray {
    public var x: Int;
    public var y: Int;
    public var dir: Int;
    public var dx: Int;
    public var dy: Int;

    public function new(x: Int = 0, y: Int = 0, dir: Int = 1) {
        this.x = x;
        this.y = y;
        switch (dir) {
            case 0:
                this.dx = 0;
                this.dy = -1;
            case 1:
                this.dx = 1;
                this.dy = 0;
            case 2:
                this.dx = 0;
                this.dy = 1;
            case 3:
                this.dx = -1;
                this.dy = 0;
            default:
                throw "wrong direction";
        }
        this.dir = dir;
    }

    public function intersects(s: Segment, inter: RayIntersection): RayIntersection {
        if (inter == null) {
            inter = new RayIntersection();
        }
        var d: Int;
        if (this.dx != 0) {
            if (s.a.y == s.b.y) {
                if (this.y != s.a.y) {
                    return null;
                }
                var var18: Vertex;
                if (this.dx > 0) {
                    var18 = s.a;
                } else {
                    var18 = s.b;
                }
                d = (var18.x - this.x) * this.dx;
                if (d > 0) {
                    inter.x = this.x + this.dx * d;
                    inter.y = this.y + this.dy * d;
                    inter.seg = s;
                    inter.dist = d;
                    return inter;
                }
            } else {
                if (this.y < s.a.y || s.b.y < this.y) {
                    return null;
                }
                d = (s.a.x - this.x) * this.dx;
                if (d > 0) {
                    inter.x = this.x + this.dx * d;
                    inter.y = this.y + this.dy * d;
                    inter.seg = s;
                    inter.dist = d;
                    return inter;
                }
            }
        } else {
            if (s.a.x == s.b.x) {
                if (this.x != s.a.x) {
                    return null;
                }
                var var62: Vertex;
                if (this.dy > 0) {
                    var62 = s.a;
                } else {
                    var62 = s.b;
                }
                d = (var62.y - this.y) * this.dy;
                if (d > 0) {
                    inter.x = this.x + this.dx * d;
                    inter.y = this.y + this.dy * d;
                    inter.seg = s;
                    inter.dist = d;
                    return inter;
                }
            } else {
                if (this.x < s.a.x || s.b.x < this.x) {
                    return null;
                }
                d = (s.a.y - this.y) * this.dy;
                if (d > 0) {
                    inter.x = this.x + this.dx * d;
                    inter.y = this.y + this.dy * d;
                    inter.seg = s;
                    inter.dist = d;
                    return inter;
                }
            }
        }
        return null;
    }

    public function rayCast(segments: Array<Segment>): RayIntersection {
        var bestInter: RayIntersection = new RayIntersection();
        var tempInter: RayIntersection = new RayIntersection();
        var found: Bool = false;
        for (s in segments) {
            var inter: RayIntersection;
            inter = this.intersects(s, tempInter);
            if (inter == null || inter.dist >= bestInter.dist && found) {
                continue;
            }
            bestInter.load(inter);
            found = true;
        }
        return (found ? bestInter : null);
    }
}
