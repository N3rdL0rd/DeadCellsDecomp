package format.tools;

class BitsInput {
    public var i: haxe.io.Input;
    public var nbits: Int;
    public var bits: Int;

    public function new(i: haxe.io.Input) {
        this.i = i;
        this.nbits = 0;
        this.bits = 0;
    }

    public function readBits(n: Int): Int {
        var k: Int;
        if (this.nbits >= n) {
            var c: Int = this.nbits - n;
            k = this.bits >>> c & (1 << n) - 1;
            this.nbits = c;
            return k;
        }
        k = this.i.readByte();
        if (this.nbits >= 24) {
            if (n >= 31) {
                throw "Bits error";
            }
        } else {
            this.bits = this.bits << 8 | k;
            this.nbits += 8;
            return this.readBits(n);
        }
        var var19: Int = 8 + this.nbits - n;
        var d: Int = this.bits & (1 << this.nbits) - 1;
        d = d << 8 - var19 | k << var19;
        this.bits = k;
        this.nbits = var19;
        return d;
    }

    public function readBit(): Bool {
        if (this.nbits == 0) {
            this.bits = this.i.readByte();
            this.nbits = 8;
        }
        this.nbits--;
        return this.bits >>> this.nbits & 1 == 1;
    }
}
