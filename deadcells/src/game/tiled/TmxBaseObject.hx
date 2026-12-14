// This file has been completely decompiled.
package tiled;

class TmxBaseObject {
    public var id: Int;
    public var name: String;
    public var properties: haxe.ds.StringMap<String>;

    public function new() {
        this.properties = new haxe.ds.StringMap<String>();
        this.id = -1;
        this.name = null;
    }

    public function getString(key: String): String {
        return this.properties.get(key);
    }

    public function getBool(key: String, fallback: Bool = false): Bool {
        var value: String = this.properties.get(key);
        if (value == null) {
            return fallback;
        }
        return value.toLowerCase() == "true" || value == "1";
    }

    public function getInt(key: String, fallback: Int = -1337): Int {
        var value: String = this.properties.get(key);
        if (value == null) {
            return fallback;
        }
        return cast(Std.parseInt(value), Int);
    }

    public function getFloat(key: String, fallback: Float = 0.0): Float {
        var value: String = this.properties.get(key);
        if (value == null) {
            return fallback;
        }
        return Std.parseFloat(value);
    }
}
