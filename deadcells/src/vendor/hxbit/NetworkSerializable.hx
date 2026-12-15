package hxbit;

class BaseProxy implements hxbit.ProxyHost implements hxbit.ProxyChild {
    public var obj: { function networkSetBit(a0: Int): Void; };
    public var bit: Int;

    public function networkSetBit(_arg: Int): Void {
        if (this.obj != null) {
            this.obj.networkSetBit(this.bit);
        }
    }
}
