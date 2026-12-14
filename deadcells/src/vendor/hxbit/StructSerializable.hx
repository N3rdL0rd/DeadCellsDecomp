package hxbit;

interface StructSerializable {
    function customUnserialize(a0: hxbit.Serializer): Void;
    function customSerialize(a0: hxbit.Serializer): Void;
}
