// This file has been completely decompiled.
package libs.gx;

class MathEx {
    public static function dist(x: Float, y: Float, xx: Float, yy: Float): Float {
        var var4: Float = xx - x;
        return Math.sqrt(var4 * var4 + (yy - y) * (yy - y));
    }
}
