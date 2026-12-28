package hxd;

class Math {

    public static inline function abs(f: Float): Float {
        return (f < 0.0 ? -f : f);
    }
    public static function fmt(v: Float): Float {
        var neg: Float;
        if (v < 0.0) {
            neg = -1.0;
            v = -v;
        } else {
            neg = 1.0;
        }
        if (!std.Math.isNaN(v) && std.Math.isFinite(v)) {
            var digits: Int = Std.int(4.0 - std.Math.log(v) / std.Math.log(10.0));
            if (digits < 1) {
                digits = 1;
            } else {
                if (digits >= 10) {
                    return 0.0;
                }
            }
            var exp: Float = std.Math.pow(10.0, digits);
            return std.Math.ffloor(v * exp + 0.49999) * neg / exp;
        }
        return v;
    }
}
