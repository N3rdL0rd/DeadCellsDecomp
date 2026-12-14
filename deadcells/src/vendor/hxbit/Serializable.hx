package hxbit;

interface Serializable {
    function unserializeInit(): Void;
    function unserialize(a0: hxbit.Serializer): Void;
    function serialize(a0: hxbit.Serializer): Void;
    function getSerializeSchema(): hxbit.Schema;
    function getCLID(): Int;
    var __uid: Int;
}
