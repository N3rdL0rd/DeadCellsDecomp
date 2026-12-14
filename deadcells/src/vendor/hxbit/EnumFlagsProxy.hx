package hxbit;

class EnumFlagsData extends hxbit.NetworkSerializable.BaseProxy {
    public var value: Int;

    public function new(i: Int = 0) {
        this.value = i;
    }
}
