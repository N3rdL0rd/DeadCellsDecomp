// This file has been completely decompiled.
package tool;

import libs.Rand;

class VoronoiExt {
    public static function relax(voronoi: h2d.col.Voronoi, diag: h2d.col.Voronoi.Diagram, bounds: h2d.col.Bounds): h2d.col.Voronoi.Diagram {
        var cells: Array<h2d.col.Voronoi.Cell> = cast diag.cells;
        var points: Array<h2d.col.Point> = [];
        for (c in cells) {
            var point = cellCentroid(c);
            var cPoint = c.point;
            var dx = point.x - cPoint.x;
            var dy = point.y - cPoint.y;
            var dist = Math.sqrt(dx * dx + dy * dy);
            if (dist > 2.0) {
                point.x = (point.x + c.point.x) / 2.0;
                point.y = (point.y + c.point.y) / 2.0;
            }
            points.push(point);
        }
        return voronoi.compute(points, bounds);
    }

    public static function cellCentroid(c: h2d.col.Voronoi.Cell): h2d.col.Point {
        var pr_: h2d.col.Point = new h2d.col.Point();
        var area: Float = tool.VoronoiExt.cellArea(c);
        if (area == 0.0) {
            pr_.x = c.point.x;
            pr_.y = c.point.y;
            return pr_;
        }
        for (he in c.halfedges) {
            var p1: h2d.col.Point;
            if (he.edge.lPoint == he.point) {
                p1 = he.edge.va;
            } else {
                p1 = he.edge.vb;
            }
            var p2: h2d.col.Point;
            if (he.edge.lPoint == he.point) {
                p2 = he.edge.vb;
            } else {
                p2 = he.edge.va;
            }
            var v: Float;
            v = p1.x * p2.y - p2.x * p1.y;
            var pr_X: Float;
            pr_X = pr_.x;
            var var38: Float;
            var38 = (p1.x + p2.x) * v;
            pr_.x = pr_X + var38;
            var pr_Y: Float;
            pr_Y = pr_.y;
            var var44: Float;
            var44 = (p1.y + p2.y) * v;
            pr_.y = pr_Y + var44;
        }
        var var49: Float = 1.0 / (area * 6.0);
        pr_.x *= var49;
        pr_.y *= var49;
        return pr_;
    }

    public static function cellArea(c: h2d.col.Voronoi.Cell): Float {
        var area: Float = 0.0;
        for (he in c.halfedges) {
            var p1: h2d.col.Point;
            if (he.edge.lPoint == he.point) {
                p1 = he.edge.va;
            } else {
                p1 = he.edge.vb;
            }
            var p2: h2d.col.Point;
            if (he.edge.lPoint == he.point) {
                p2 = he.edge.vb;
            } else {
                p2 = he.edge.va;
            }
            area += p1.x * p2.y;
            area -= p1.y * p2.x;
        }
        area /= 2.0;
        return area;
    }

    public static function genPoints(rng: Rand, epsilon: Float, xmin: Float, ymin: Float, xmax: Float, ymax: Float, n: Int, maxTries: Int = 128): Array<h2d.col.Point> {
        var var9: Array<h2d.col.Point> = ([] : Array<h2d.col.Point>);
        if (n > 0) {
            var9[n - 1] = cast null;
        }
        var points: Array<h2d.col.Point> = var9;
        for (i in 0...n) {
            points[i] = new h2d.col.Point();
        }
        var valid = false;
        var ntry = 0;
        while (!valid && ntry++ < maxTries) {
            for (i in 0...n) {
                var point = points[i];
                var x = xmin + ((Std.int(rng.seed = (rng.seed * 16807.0) % 2147483647.0) & 1073741823) : Int) % 10007 / 10007.0 * (xmax - xmin);
                var y = ymin + ((Std.int(rng.seed = (rng.seed * 16807.0) % 2147483647.0) & 1073741823) : Int) % 10007 / 10007.0 * (ymax - ymin);
                point.x = x;
                point.y = y;
            }
            valid = tool.VoronoiExt.checkMinDist(points, epsilon);
        }
        if (!valid) {
            throw "could not generate a valid set of points";
        }
        return points.copy();
    }

    public static function checkMinDist(points: Array<h2d.col.Point>, minDist: Float): Bool {
        var distSq: Float = minDist * minDist;
        var start: Int = 0;
        while (start < points.length - 1) {
            var var5: Int = start;
            start++;
            var p1: h2d.col.Point = points[var5];
            var pointsLength: Int = points.length;
            for (i in start...pointsLength) {
                var p2: h2d.col.Point;
                p2 = points[i];
                var var23: Float;
                var23 = p1.x - p2.x;
                var var25: Float;
                var25 = p1.y - p2.y;
                if (distSq >= var23 * var23 + var25 * var25) {
                    return false;
                }
            }
        }
        return true;
    }
}
