// This file has been completely decompiled.
package libs;

class MLib {
    public static function toRad(deg: Float): Float {
        return deg * 0.017453292519943295;
    }

    public static function toDeg(rad: Float): Float {
        return rad * 57.29577951308232;
    }

    public static function min(x: Int, y: Int): Int {
        return (x < y ? x : y);
    }

    public static function max(x: Int, y: Int): Int {
        return (y < x ? x : y);
    }

    public static function sign(x: Float): Int {
        if (x > 0.0) {
            return 1;
        }
        return (x < 0.0 ? -1 : 0);
    }

    public static function fmin(x: Float, y: Float): Float {
        return (x < y ? x : y);
    }

    public static function fmax(x: Float, y: Float): Float {
        return (y < x ? x : y);
    }

    public static function fabs(x: Float): Float {
        return (x < 0.0 ? -x : x);
    }

    public static function fclamp(x: Float, min: Float, max: Float): Float {
        if (x < min) {
            return min;
        }
        return (max < x ? max : x);
    }

    public static function fwrap(value: Float, lower: Float, upper: Float): Float {
        return value - Std.int((value - lower) / (upper - lower)) * (upper - lower);
    }

    public static function isEven(x: Int): Bool {
        return x & 1 == 0;
    }

    public static function lerp(a: Float, b: Float, t: Float): Float {
        return a + (b - a) * t;
    }

    public static function round(x: Float): Int {
        return Std.int((x > 0.0 ? x + 0.5 : (x < 0.0 ? x - 0.5 : 0.0)));
    }

    public static function ceil(x: Float): Int {
        var t: Int;
        if (x > 0.0) {
            t = Std.int(x + 0.5);
            return (t < x ? t + 1 : t);
        }
        if (x < 0.0) {
            t = Std.int(x - 0.5);
            return (t < x ? t + 1 : t);
        }
        return 0;
    }

    public static function floor(x: Float): Int {
        if (x >= 0.0) {
            return Std.int(x);
        }
        var i: Int = Std.int(x);
        return (x == i ? i : i - 1);
    }

    public static function rand(max: Null<Int> = 2147483647, rnd: (Void -> Float)): Int {
        var var3: Float;
        if (rnd == null) {
            var3 = Math.random();
        } else {
            var3 = rnd();
        }
        return Std.int(var3 * cast(max, Int));
    }

    public static function frandRange(min: Float, max: Float, rnd: (Void -> Float)): Float {
        var var5: Float;
        if (rnd == null) {
            var5 = Math.random();
        } else {
            var5 = rnd();
        }
        return min + (max - min) * var5;
    }

    public static function sMod(n: Float, mod: Float): Float {
        if (mod != 0.0) {
            while (n >= mod) {
                n -= mod;
            }
            while (n < 0.0) {
                n += mod;
            }
        }
        return n;
    }

    public static function hMod(n: Float, mod: Float): Float {
        while (mod < n) {
            n -= mod * 2.0;
        }
        while (n < -mod) {
            n += mod * 2.0;
        }
        return n;
    }

    public static function dist2Sq(x: Float, y: Float): Float {
        return x * x + y * y;
    }

    public static function factorial(v: Int): Int {
        var r: Int = 1;
        var var3: Int = v + 1;
        for (i in 1...var3) {
            r *= i;
        }
        return r;
    }

    public static function floatToStringPrecision(n: Float, prec: Int): String {
        var var2: Int = Math.round(n * Math.pow(10.0, prec));
        n = var2;
        var str: String = "" + n;
        var len: Int = str.length;
        if (prec >= len) {
            while (len < prec) {
                var var16: String;
                var16 = "0" + str;
                str = var16;
                len++;
            }
        } else {
            return str.substr(0, str.length - prec) + "." + str.substr(str.length - prec, null);
        }
        return "0." + str;
    }
}
