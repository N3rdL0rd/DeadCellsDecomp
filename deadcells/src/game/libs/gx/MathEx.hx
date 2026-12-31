// This file has been completely decompiled.
package libs.gx;

class MathEx {
    public static function dist(x: Float, y: Float, xx: Float, yy: Float): Float {
        var value: Float = xx - x;
        return Math.sqrt(value * value + (yy - y) * (yy - y));
    }
}
