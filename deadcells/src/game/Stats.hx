// This file has been completely decompiled.
import libs.Process;

class Stats extends Process implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(Stats);

    public var __uid: Int;

    public function new(parent: Process) {
        var var6: Int = hxbit.Serializer.SEQ << 24;
        var var9: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var9;
        this.__uid = var6 | var9;
        super(parent);
    }

    public function getCLID(): Int {
        return Stats.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.isFinal = hxbit.Serializer.isClassFinal(Stats.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
    }
}

@:native("_Stats.RunStats")
class RunStats implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(RunStats);

    public var __uid: Int;

    public function new() {
        var var5: Int = hxbit.Serializer.SEQ << 24;
        var var8: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var8;
        this.__uid = var5 | var8;
    }

    public function getCLID(): Int {
        return RunStats.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.isFinal = hxbit.Serializer.isClassFinal(RunStats.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
    }
}
