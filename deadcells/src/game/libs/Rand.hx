// This file has been completely decompiled.
package libs;

class Rand {
    public var seed: Float;

    public function new(seed: Int) {
        this.seed = (seed < 0 ? -seed : seed) + 131;
    }

    public function random(n: Int): Int {
        var var8: Float = (this.seed * 16807.0) % 2147483647.0;
        this.seed = var8;
        return ((Std.int(var8) & 1073741823) : Int) % n;
    }

    public function range(min: Float, max: Float, randSign: Null<Bool> = false): Float {
        var var35: Int;
        var var14: Float = (this.seed * 16807.0) % 2147483647.0;
        this.seed = var14;
        var var21: Float = min + ((Std.int(var14) & 1073741823) : Int) % 10007 / 10007.0 * (max - min);
        if (cast(randSign, Bool)) {
            var var27: Float = (this.seed * 16807.0) % 2147483647.0;
            this.seed = var27;
            var35 = ((Std.int(var27) & 1073741823) : Int) % 2 * 2 - 1;
        } else {
            var35 = 1;
        }
        return var21 * var35;
    }

    public function arrayPick<T, T1>(a: Array<T>): T1 {
        if (a.length == 0) {
            return cast null;
        }
        var length2: Int = a.length;
        var var11: Float = (this.seed * 16807.0) % 2147483647.0;
        this.seed = var11;
        return cast (a[((Std.int(var11) & 1073741823) : Int) % length2]);
    }

    public function arraySplice<T, T1>(a: Array<T>): T1 {
        if (a.length == 0) {
            return cast null;
        }
        var length2: Int = a.length;
        var var12: Float = (this.seed * 16807.0) % 2147483647.0;
        this.seed = var12;
        return cast (a.splice(((Std.int(var12) & 1073741823) : Int) % length2, 1)[0]);
    }

    public function vectorPick<T, T1>(a: Array<T>): T1 {
        if (a.length == 0) {
            return cast null;
        }
        var length2: Int = a.length;
        var var11: Float = (this.seed * 16807.0) % 2147483647.0;
        this.seed = var11;
        return cast (a[((Std.int(var11) & 1073741823) : Int) % length2]);
    }

    public function rand(): Float {
        var var8: Float = (this.seed * 16807.0) % 2147483647.0;
        this.seed = var8;
        return ((Std.int(var8) & 1073741823) : Int) % 10007 / 10007.0;
    }

    public function initSeed(n: Int, k: Null<Int> = 5): Void {
        var i: Int = 0;
        while (i < cast(k, Int)) {
            i++;
            n = n ^ (n << 7 & 727393536);
            n = n ^ (n << 15 & 462094336);
            n = n ^ n >>> 16;
            n = n & 1073741823;
            var h: Int = 5381;
            h = (h << 5) + h + (n & 255);
            h = (h << 5) + h + (n >> 8 & 255);
            h = (h << 5) + h + (n >> 16 & 255);
            h = (h << 5) + h + (n >> 24) & 1073741823;
            n = h;
        }
        this.seed = (n & 536870911) + 131;
    }
}
