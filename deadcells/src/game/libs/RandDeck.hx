// This file has been completely decompiled.
package libs;

class RandDeck {
    public var size: Int;
    public var a: Array<Dynamic>;
    public var cur: Int;
    public var max: Int;
    public var rnd: ((Int) -> Int);

    public function new(rnd: ((Int) -> Int), max: Int = 0) {
        this.cur = 0;
        this.max = max;
        if (max != 0) {
            var var7: Array<Dynamic> = [];
            if (max > 0) {
                var7[max - 1] = null;
            }
            this.a = var7;
        }
        this.size = 0;
        this.rnd = (rnd == null ? Std.random : rnd);
    }

    public function grow(min: Int = 0): Void {
        this.max = this.max * 2 + 8;
        if (this.max < min) {
            this.max = min;
        }
        var old: Array<Dynamic> = this.a;
        var max2: Int = this.max;
        var var7: Array<Dynamic> = [];
        if (max2 > 0) {
            var7[max2 - 1] = null;
        }
        this.a = var7;
        if (old != null && this.size > 0) {
            (cast this.a : hl.types.ArrayDyn).blit(0, cast old, 0, this.size);
        }
    }

    public function push<T>(v: T, n: Int = 1): Void {
        var newSize: Int = this.size + n;
        if (this.max < newSize) {
            this.grow(newSize);
        }
        for (i in this.size...newSize) {
            this.a[i] = v;
        }
        this.size = newSize;
    }

    public function remove(v: Dynamic): Bool {
        var index: Int = -1;
        for (i in 0...this.size) {
            if (this.a[i] == v) {
                index = i;
                break;
            }
        }
        if (index < 0) {
            return false;
        }
        if (index != --this.size) {
            this.a[index] = this.a[this.size];
        }
        if (this.cur == this.size) {
            this.cur = 0;
        }
        this.a[this.size] = null;
        return true;
    }

    public function shuffle(): Void {
        this.cur = 0;
        var var14: Int = this.size - 1;
        for (i in 0...var14) {
            var j: Int;
            j = this.rnd(this.size - i);
            var tmp: Dynamic;
            tmp = this.a[i];
            this.a[i] = this.a[i + j];
            this.a[i + j] = tmp;
        }
    }

    public function clear(): Void {
        this.cur = 0;
        this.size = 0;
    }

    public function pop<T>(): T {
        if (this.size == 0) {
            return cast null;
        }
        var v: Dynamic = this.a[this.cur];
        if (++this.cur == this.size) {
            this.shuffle();
        }
        return cast v;
    }

    public function peek<T>(): T {
        return cast (this.a[this.cur]);
    }
}
