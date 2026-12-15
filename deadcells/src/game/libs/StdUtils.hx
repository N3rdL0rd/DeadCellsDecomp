// This file has been completely decompiled.
package libs;

class ArrayStd {
    public static function shuffle<T>(ar: Array<T>, rand: ((Int) -> Int)): Array<Dynamic> {
        var rnd: ((Int) -> Int) = (rand != null ? rand : Std.random);
        var size: Int = ar.length;
        var i: Int = 0;
        var var6: Int = size << 1;
        while (i < var6) {
            i++;
            var id0: Int = rnd(size);
            var id1: Int = rnd(size);
            var tmp: Dynamic = ar[id0];
            var dyn: Dynamic = ar[id1];
            ar[id0] = dyn;
            ar[id1] = tmp;
        }
        return ar;
    }
    public static function getRandom<T>(ar: Array<T>, rnd: ((Int) -> Int)): Dynamic {
        var random: ((Int) -> Int) = (rnd != null ? rnd : Std.random);
        var id: Int = random(ar.length);
        return ar[id];
    }

}
