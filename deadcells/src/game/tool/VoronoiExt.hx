// This file has been completely decompiled.
package tool;

import libs.Rand;

class VoronoiExt {
    public static function checkMinDist(points: Array<h2d.col.Point>, minDist: Float): Bool {
        var p2: h2d.col.Point;
        var var23: Float;
        var var25: Float;
        var distSq: Float = minDist * minDist;
        var start: Int = 0;
        while (start < points.length - 1) {
            var var5: Int = start;
            start++;
            var p1: h2d.col.Point = points[var5];
            var pointsLength: Int = points.length;
            for (i in start...pointsLength) {
                p2 = points[i];
                var23 = p1.x - p2.x;
                var25 = p1.y - p2.y;
                if (distSq >= var23 * var23 + var25 * var25) {
                    return false;
                }
            }
        }
        return true;
    }

    public static function genPoints(rng: Rand, epsilon: Float, xmin: Float, ymin: Float, xmax: Float, ymax: Float, n: Int, maxTries: Int = 128): Array<Dynamic> {
        var point: h2d.col.Point;
        var var44: h2d.col.Point;
        var var49: Float;
        var var58: Float;
        var var63: Float;
        var var69: Float;
        var var9: Array<h2d.col.Point> = ([] : Array<h2d.col.Point>);
        if (n > 0) {
            var9[n - 1] = cast null;
        }
        var points: Array<h2d.col.Point> = var9;
        for (i in 0...n) {
            point = new h2d.col.Point();
            points[i] = point;
        }
        var valid: Bool = false;
        var ntry: Int = 0;
        while (!valid) {
            var var42: Int = ntry;
            ntry++;
            if (var42 >= maxTries) {
                break;
            }
            for (i in 0...n) {
                var44 = points[i];
                var49 = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = var49;
                var58 = xmin + ((Std.int(var49) & 1073741823) : Int) % 10007 / 10007.0 * (xmax - xmin);
                var63 = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = var63;
                var69 = ((Std.int(var63) & 1073741823) : Int) % 10007 / 10007.0;
                var44.x = var58;
                var44.y = ymin + var69 * (ymax - ymin);
            }
            valid = tool.VoronoiExt.checkMinDist(points, epsilon);
        }
        if (!valid) {
            throw "could not generate a valid set of points";
        }
        return points.copy();
    }

    public static function cellArea(c: h2d.col.Voronoi.Cell): Float {
        var p1: h2d.col.Point;
        var p2: h2d.col.Point;
        var area: Float = 0.0;
        for (he in c.halfedges) {
            if (he.edge.lPoint == he.point) {
                p1 = he.edge.va;
            } else {
                p1 = he.edge.vb;
            }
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

    public static function cellCentroid(c: h2d.col.Voronoi.Cell): h2d.col.Point {
        var p1: h2d.col.Point;
        var p2: h2d.col.Point;
        var v: Float;
        var pr_X: Float;
        var var38: Float;
        var pr_Y: Float;
        var var44: Float;
        var pr_: h2d.col.Point = new h2d.col.Point();
        var area: Float = tool.VoronoiExt.cellArea(c);
        if (area == 0.0) {
            pr_.x = c.point.x;
            pr_.y = c.point.y;
            return pr_;
        }
        for (he in c.halfedges) {
            if (he.edge.lPoint == he.point) {
                p1 = he.edge.va;
            } else {
                p1 = he.edge.vb;
            }
            if (he.edge.lPoint == he.point) {
                p2 = he.edge.vb;
            } else {
                p2 = he.edge.va;
            }
            v = p1.x * p2.y - p2.x * p1.y;
            pr_X = pr_.x;
            var38 = (p1.x + p2.x) * v;
            pr_.x = pr_X + var38;
            pr_Y = pr_.y;
            var44 = (p1.y + p2.y) * v;
            pr_.y = pr_Y + var44;
        }
        var var49: Float = 1.0 / (area * 6.0);
        pr_.x *= var49;
        pr_.y *= var49;
        return pr_;
    }

    public static function relax(voronoi: h2d.col.Voronoi, diag: h2d.col.Voronoi.Diagram, bounds: h2d.col.Bounds): h2d.col.Voronoi.Diagram {
        var point: h2d.col.Point;
        var cPoint: h2d.col.Point;
        var x2: Float;
        var var24: Float;
        var y2: Float;
        var var26: Float;
        var dist: Float;
        var cells: Array<h2d.col.Voronoi.Cell> = cast diag.cells;
        var points: Array<h2d.col.Point> = ([] : Array<h2d.col.Point>);
        for (c in cells) {
            point = tool.VoronoiExt.cellCentroid(c);
            cPoint = c.point;
            x2 = cPoint.x;
            var24 = point.x - cPoint.x;
            y2 = cPoint.y;
            var26 = point.y - cPoint.y;
            dist = Math.sqrt(var24 * var24 + var26 * var26);
            if (dist > 2.0) {
                point.x = (point.x + c.point.x) / 2.0;
                point.y = (point.y + c.point.y) / 2.0;
            }
            points.push(point);
        }
        return voronoi.compute(points, bounds);
    }
}
