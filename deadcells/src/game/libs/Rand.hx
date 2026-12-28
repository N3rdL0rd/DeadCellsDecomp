// This file has been completely decompiled.
package libs;

class Rand {
    public var seed: Float;

    public function new(seed: Int) {
        this.seed = (seed < 0 ? -seed : seed) + 131;
    }

    /** Advances the seed and returns 30 random bits. */
    extern public inline function int(): Int {
        return Std.int(this.seed = (this.seed * 16807.0) % 2147483647.0) & 1073741823;
    }

    public inline function random(n: Int): Int {
        return this.int() % n;
    }

    public inline function range(min: Float, max: Float, randSign: Null<Bool> = false): Float {
        return (min + this.int() % 10007 / 10007.0 * (max - min)) * (cast(randSign, Bool) ? this.int() % 2 * 2 - 1 : 1);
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

    public inline function rand(): Float {
        return this.int() % 10007 / 10007.0;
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
