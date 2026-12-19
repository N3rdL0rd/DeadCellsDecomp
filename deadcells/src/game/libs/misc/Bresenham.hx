// This file has been completely decompiled.
package libs.misc;

class Bresenham {
    public static function getFatLine(x0: Int, y0: Int, x1: Int, y1: Int, respectOrder: Null<Bool> = false): Array<{ var x: Int; var y: Int; }> {
        var pts: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
        var var31: Int = y1 - y0;
        var var11: Int = x1 - x0;
        var swapXY: Bool = (var31 < 0 ? -var31 : var31) > (var11 < 0 ? -var11 : var11);
        var swapped: Bool = false;
        var tmp: Int;
        if (swapXY) {
            tmp = x0;
            x0 = y0;
            y0 = tmp;
            tmp = x1;
            x1 = y1;
            y1 = tmp;
        }
        if (x1 < x0) {
            swapped = true;
            tmp = x0;
            x0 = x1;
            x1 = tmp;
            tmp = y0;
            y0 = y1;
            y1 = tmp;
        }
        var deltax: Int = x1 - x0;
        var var33: Int = y1 - y0;
        var var19T: Int = (var33 < 0 ? -var33 : var33);
        var var19: Float = var19T;
        var deltay: Int;
        if (var19 >= 0.0) {
            deltay = Std.int(var19);
        } else {
            var var35: Int = Std.int(var19);
            deltay = (var19 == var35 ? var35 : var35 - 1);
        }
        var var38: Float = deltax / 2.0;
        var error: Int;
        if (var38 >= 0.0) {
            error = Std.int(var38);
        } else {
            var var40: Int = Std.int(var38);
            error = (var38 == var40 ? var40 : var40 - 1);
        }
        var y: Int = y0;
        var ystep: Int = (y0 < y1 ? 1 : -1);
        if (swapXY) {
            var var26: Int = x1 + 1;
            for (x in x0...var26) {
                pts.push({ x: y, y: x });
                var var44: Int;
                var44 = error - deltay;
                error = var44;
                if (var44 < 0) {
                    if (x < x1) {
                        pts.push({ x: y + ystep, y: x });
                        pts.push({ x: y, y: x + 1 });
                    }
                    y += ystep;
                    error += deltax;
                }
            }
        } else {
            var var56: Int = x1 + 1;
            for (x in x0...var56) {
                pts.push({ x: x, y: y });
                var var59: Int;
                var59 = error - deltay;
                error = var59;
                if (var59 < 0) {
                    if (x < x1) {
                        pts.push({ x: x, y: y + ystep });
                        pts.push({ x: x + 1, y: y });
                    }
                    y += ystep;
                    error += deltax;
                }
            }
        }
        if (swapped && cast(respectOrder, Bool)) {
            pts.reverse();
        }
        return pts;
    }
    public static function getDisc(x0: Int, y0: Int, radius: Int): Array<h2d.col.IPoint> {
        var pts: Array<h2d.col.IPoint> = ([] : Array<h2d.col.IPoint>);
        libs.misc.Bresenham.iterateDisc(x0, y0, radius, function(x: Int, y: Int): Void { pts.push(new h2d.col.IPoint(x, y)); });
        return pts;
    }

    public static function iterateDisc(x0: Int, y0: Int, radius: Int, cb: ((Int, Int) -> Void)): Void {
        var x: Int = radius;
        var y: Int = 0;
        var radiusError: Int = 1 - radius;
        while (x >= y) {
            var var8: Int = y + y0;
            var var13: Int = x + x0 + 1;
            for (var14 in -x + x0...var13) {
                cb(var14, var8);
            }
            if ((radius <= 1 || x != y && y != 0) && radiusError >= 0) {
                var var18: Int = x + y0;
                var var23: Int = y + x0 + 1;
                for (var24 in -y + x0...var23) {
                    cb(var24, var18);
                }
            }
            if (y != 0) {
                var var27: Int = -y + y0;
                var var32: Int = x + x0 + 1;
                for (var33 in -x + x0...var32) {
                    cb(var33, var27);
                }
            }
            if ((radius <= 1 || x != y && y != 0) && radiusError >= 0) {
                var var38: Int = -x + y0;
                var var43: Int = y + x0 + 1;
                for (var44 in -y + x0...var43) {
                    cb(var44, var38);
                }
            }
            y++;
            if (radiusError < 0) {
                radiusError += 2 * y + 1;
            } else {
                x--;
                radiusError += 2 * (y - x + 1);
            }
        }
    }

}
