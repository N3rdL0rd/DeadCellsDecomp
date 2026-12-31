// This file has been completely decompiled.
package libs.misc;

class Lib {
    public static function redirectTracesToH2dConsole(c: h2d.Console): Void {
        haxe.Log.trace = function(m: Dynamic, ?pos: haxe.PosInfos) {
        if (pos != null && pos.customParams == null) {
            pos.customParams = ["debug"];
        }
        var str: String = pos.fileName + "(" + pos.lineNumber + ") : " + Std.string(m);
        c.log(str, null);
    };
    }

    public static function shuffleArray<T>(arr: Array<T>, randFunc: ((Int) -> Int)): Void {
        var m: Int = arr.length;
        var i: Int;
        var tmp: Dynamic;
        while (m > 0) {
            var n: Int = m;
            m--;
            var randFunc2: Int = randFunc(n);
            i = randFunc2;
            var dyn: Dynamic = arr[m];
            tmp = dyn;
            var arrDyn: Dynamic = arr[i];
            arr[m] = arrDyn;
            arr[i] = tmp;
        }
    }

    public static function shuffleVector<T>(arr: Array<T>, randFunc: ((Int) -> Int)): Void {
        var m: Int = arr.length;
        var i: Int;
        var tmp: Dynamic;
        while (m > 0) {
            var randFunc2: Int = randFunc(m);
            i = randFunc2;
            m--;
            var dyn: Dynamic = arr[m];
            tmp = dyn;
            var arrDyn: Dynamic = arr[i];
            arr[m] = arrDyn;
            arr[i] = tmp;
        }
    }

    public static function distance(ax: Float, ay: Float, bx: Float, by: Float): Float {
        return Math.sqrt((ax - bx) * (ax - bx) + (ay - by) * (ay - by));
    }

    public static function rnd(min: Float, max: Float, sign: Bool = false): Float {
        if (sign) {
            return (min + Math.random() * (max - min)) * (Std.random(2) * 2 - 1);
        }
        return min + Math.random() * (max - min);
    }

    public static function irnd(min: Int, max: Int, sign: Bool = false): Int {
        if (sign) {
            return (min + Std.random(max - min + 1)) * (Std.random(2) * 2 - 1);
        }
        return min + Std.random(max - min + 1);
    }
}
