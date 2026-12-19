// This file has been completely decompiled.
package libs;

class VarSecure {
    public var key1: Int;
    public var key2: Int;
    public var value: Dynamic;
    public var check: Dynamic;
    public var dummies: Array<Dynamic>;
    public var bug: Bool;

    public function new(init: Null<Int> = 0) {
        this.key1 = this.fullRand();
        this.key2 = this.fullRand();
        this.bug = false;
        this.dummies = new Array<Dynamic>();
        var var15: Int = 50 + Std.random(50);
        for (i in 0...var15) {
            this.dummies[i] = this.fullRand();
        }
        this.setValue(cast(init, Int));
    }

    public function get(): Int {
        var v: Int = cast(this.value, Int) ^ this.key1;
        if (cast(this.check, Int) ^ this.key2 != v) {
            this.bug = true;
        }
        return v;
    }

    public function setValue(v: Int): Void {
        this.value = v ^ this.key1;
        this.check = v ^ this.key2;
        this.updateDummies();
    }

    public function addValue(v: Int): Void {
        var var7: Int = (cast(this.value, Int) ^ this.key1) + v;
        this.value = var7 ^ this.key1;
        var var15: Int = (cast(this.check, Int) ^ this.key2) + v;
        this.check = var15 ^ this.key2;
        this.updateDummies();
    }

    public function fullRand(): Int {
        return Std.random(65536) ^ Std.random(65536) << 8;
    }

    public function updateDummies(): Void {
        for (i in 0...this.dummies.length) {
            var dummies2: Array<Dynamic>;
            dummies2 = this.dummies;
            var varrmw0: Dynamic;
            varrmw0 = dummies2[i];
            dummies2[i] = varrmw0 + (this.key1 + i);
        }
    }
}
