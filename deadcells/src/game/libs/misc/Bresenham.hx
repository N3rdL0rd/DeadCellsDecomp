// This file has been completely decompiled.
package libs.misc;

class Bresenham {
    public static function getFatLine(x0: Int, y0: Int, x1: Int, y1: Int, respectOrder: Null<Bool> = false): Array<{ var x: Int; var y: Int; }> {
        var pts: Array<{ var x: Int; var y: Int; }> = ([] : Array<{ var x: Int; var y: Int; }>);
        var n: Int = y1 - y0;
        var n2: Int = x1 - x0;
        var swapXY: Bool = (n < 0 ? -n : n) > (n2 < 0 ? -n2 : n2);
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
        var n3: Int = y1 - y0;
        var n4: Int = (n3 < 0 ? -n3 : n3);
        var value: Float = n4;
        var deltay: Int;
        if (value >= 0.0) {
            deltay = Std.int(value);
        } else {
            var value2: Int = Std.int(value);
            deltay = (value == value2 ? value2 : value2 - 1);
        }
        var value3: Float = deltax / 2.0;
        var error: Int;
        if (value3 >= 0.0) {
            error = Std.int(value3);
        } else {
            var value4: Int = Std.int(value3);
            error = (value3 == value4 ? value4 : value4 - 1);
        }
        var y: Int = y0;
        var ystep: Int = (y0 < y1 ? 1 : -1);
        if (swapXY) {
            var n5: Int = x1 + 1;
            for (x in x0...n5) {
                pts.push({ x: y, y: x });
                var n6: Int;
                n6 = error - deltay;
                error = n6;
                if (n6 < 0) {
                    if (x < x1) {
                        pts.push({ x: y + ystep, y: x });
                        pts.push({ x: y, y: x + 1 });
                    }
                    y += ystep;
                    error += deltax;
                }
            }
        } else {
            var n7: Int = x1 + 1;
            for (x in x0...n7) {
                pts.push({ x: x, y: y });
                var n8: Int;
                n8 = error - deltay;
                error = n8;
                if (n8 < 0) {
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
            var n: Int = y + y0;
            var n2: Int = x + x0 + 1;
            for (i in -x + x0...n2) {
                cb(i, n);
            }
            if ((radius <= 1 || x != y && y != 0) && radiusError >= 0) {
                var n3: Int = x + y0;
                var n4: Int = y + x0 + 1;
                for (i2 in -y + x0...n4) {
                    cb(i2, n3);
                }
            }
            if (y != 0) {
                var n5: Int = -y + y0;
                var n6: Int = x + x0 + 1;
                for (i3 in -x + x0...n6) {
                    cb(i3, n5);
                }
            }
            if ((radius <= 1 || x != y && y != 0) && radiusError >= 0) {
                var n7: Int = -x + y0;
                var n8: Int = y + x0 + 1;
                for (i4 in -y + x0...n8) {
                    cb(i4, n7);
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
