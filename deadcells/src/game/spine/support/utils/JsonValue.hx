// This file has been completely decompiled.
package spine.support.utils;

interface JsonValue {
    var size(get, never): Int;
    function require(a0: String): CrashlinkStructs.Rec14778;
    var next(get, never): CrashlinkStructs.Rec14778;
    var name(get, never): String;
    function isString(): Bool;
    function isArray(): Bool;
    function has(a0: String): Bool;
    function get_size(): Int;
    function get_next(): CrashlinkStructs.Rec14778;
    function get_name(): String;
    function get_child(): CrashlinkStructs.Rec14778;
    function getString(a0: String, a1: String): String;
    function getInt(a0: String, a1: Int = 0): Int;
    function getFloat(a0: Dynamic, a1: Float = 0.0): Float;
    function getChild(a0: String): CrashlinkStructs.Rec14778;
    function getBoolean(a0: String, a1: Bool = false): Bool;
    function get(a0: String): CrashlinkStructs.Rec14778;
    var child(get, never): CrashlinkStructs.Rec14778;
    function asString(): String;
    function asShortArray(): std.Array<Int>;
    function asInt(): Int;
    function asFloatArray(): std.Array<Float>;
    function asFloat(): Float;
}

class JsonDynamic implements spine.support.utils.JsonValue {
    public var data: Dynamic;

    public var size(get, never): Int;
    public var next(get, never): CrashlinkStructs.Rec14778;
    public var name(get, never): String;
    public var child(get, never): CrashlinkStructs.Rec14778;

    public function new(data: Dynamic) {
        this.data = data;
    }

    public function has(key: String): Bool {
        return this.get(key) != null;
    }

    public function require(key: String): CrashlinkStructs.Rec14778 {
        return this.get(key);
    }

    public function get(key: String): CrashlinkStructs.Rec14778 {
        var jsonDynamic: spine.support.utils.JsonValue;
        if (Std.is(this.data, hl.types.ArrayBase)) {
            return null;
        }
        if (Reflect.hasField(this.data, key)) {
            jsonDynamic = new spine.support.utils.JsonValue.JsonDynamic(Reflect.field(this.data, key));
        } else {
            return null;
        }
        return jsonDynamic;
    }

    public function getChild(key: String): CrashlinkStructs.Rec14778 {
        var item: Dynamic = Reflect.field(this.data, key);
        if (item == null) {
            return null;
        }
        var value: spine.support.utils.JsonValue.JsonDynamic = new spine.support.utils.JsonValue.JsonDynamic(item);
        var child: CrashlinkStructs.Rec14778 = value.get_child();
        return child;
    }

    public function getString(key: String, defaultValue: String): String {
        var var5: String;
        if (!Reflect.hasField(this.data, key)) {
            return defaultValue;
        }
        var field2: Dynamic = Reflect.field(this.data, key);
        if (field2 == null) {
            var5 = null;
        } else {
            var5 = Std.string(field2);
        }
        return var5;
    }

    public function getFloat(key: Dynamic, defaultValue: Float = 0.0): Float {
        var var11: String;
        var data3: Dynamic;
        var var18: String;
        if (Std.is(key, Int)) {
            if (Std.is(this.data, hl.types.ArrayBase)) {
                return cast(this.data[cast(key, Int)], Float);
            }
            return defaultValue;
        }
        var data2: Dynamic = this.data;
        if (key == null) {
            var11 = null;
        } else {
            var11 = Std.string(key);
        }
        var hasField2: Bool = Reflect.hasField(data2, var11);
        if (hasField2) {
            data3 = this.data;
            if (key == null) {
                var18 = null;
            } else {
                var18 = Std.string(key);
            }
        } else {
            return defaultValue;
        }
        return cast(Reflect.field(data3, var18), Float);
    }

    public function getInt(key: String, defaultValue: Int = 0): Int {
        if (Reflect.hasField(this.data, key)) {
            return cast(Reflect.field(this.data, key), Int);
        }
        return defaultValue;
    }

    public function getBoolean(key: String, defaultValue: Bool = false): Bool {
        if (Reflect.hasField(this.data, key)) {
            return cast(Reflect.field(this.data, key), Bool);
        }
        return defaultValue;
    }

    public function asString(): String {
        var var2: String;
        var data2: Dynamic = this.data;
        if (data2 == null) {
            var2 = null;
        } else {
            var2 = Std.string(data2);
        }
        return var2;
    }

    public function asFloatArray(): std.Array<Float> {
        return this.data;
    }

    public function asShortArray(): std.Array<Int> {
        return this.data;
    }

    public function asFloat(): Float {
        return cast(this.data, Float);
    }

    public function asInt(): Int {
        return cast(this.data, Int);
    }

    public function isString(): Bool {
        return Std.is(this.data, String);
    }

    public function isArray(): Bool {
        return Std.is(this.data, hl.types.ArrayBase);
    }

    public function get_next(): CrashlinkStructs.Rec14778 {
        return null;
    }

    public function get_name(): String {
        return null;
    }

    public function get_size(): Int {
        if (Std.is(this.data, hl.types.ArrayBase)) {
            return cast((this.data : Dynamic).length, Int);
        }
        return Reflect.fields(this.data).length;
    }

    public function get_child(): CrashlinkStructs.Rec14778 {
        var item: Dynamic = this.data;
        if (item == null) {
            return null;
        }
        if (Std.is(item, hl.types.ArrayBase)) {
            return new spine.support.utils.JsonValue.JsonChild(item, 0, null);
        }
        var keys: std.Array<String> = ([] : std.Array<String>);
        var values: std.Array<Dynamic> = [];
        for (field in Reflect.fields(item)) {
            keys.push(field);
            values.push(Reflect.field(item, field));
        }
        if (keys.length == 0) {
            return null;
        }
        return new spine.support.utils.JsonValue.JsonChild(cast values, 0, keys);
    }
}

class JsonChild implements spine.support.utils.JsonValue {
    public var keys: std.Array<Dynamic>;
    public var data: std.Array<Dynamic>;
    public var index: Int;

    public var size(get, never): Int;
    public var next(get, never): CrashlinkStructs.Rec14778;
    public var name(get, never): String;
    public var child(get, never): CrashlinkStructs.Rec14778;

    public function new(data: std.Array<Dynamic>, index: Int, keys: std.Array<Dynamic>) {
        this.data = data;
        this.index = index;
        this.keys = keys;
    }

    public function has(key: String): Bool {
        return this.get(key) != null;
    }

    public function require(key: String): CrashlinkStructs.Rec14778 {
        return this.get(key);
    }

    public function get(key: String): CrashlinkStructs.Rec14778 {
        var jsonDynamic: spine.support.utils.JsonValue;
        if (Reflect.hasField(this.data[this.index], key)) {
            jsonDynamic = new spine.support.utils.JsonValue.JsonDynamic(Reflect.field(this.data[this.index], key));
        } else {
            return null;
        }
        return jsonDynamic;
    }

    public function getChild(key: String): CrashlinkStructs.Rec14778 {
        var item: Dynamic = Reflect.field(this.data[this.index], key);
        if (item == null) {
            return null;
        }
        return (new spine.support.utils.JsonValue.JsonDynamic(item)).get_child();
    }

    public function getString(key: String, defaultValue: String): String {
        var var7: String;
        if (!Reflect.hasField(this.data[this.index], key)) {
            return defaultValue;
        }
        var field2: Dynamic = Reflect.field(this.data[this.index], key);
        if (field2 == null) {
            var7 = null;
        } else {
            var7 = Std.string(field2);
        }
        return var7;
    }

    public function getFloat(key: Dynamic, defaultValue: Float = 0.0): Float {
        var var11: String;
        var dataDyn: Dynamic;
        var var27: String;
        if (Std.is(key, Int)) {
            if (Std.is(this.data[this.index], hl.types.ArrayBase)) {
                return cast(this.data[this.index][cast(key, Int)], Float);
            }
            return 0.0;
        }
        var dyn: Dynamic = this.data[this.index];
        if (key == null) {
            var11 = null;
        } else {
            var11 = Std.string(key);
        }
        var hasField2: Bool = Reflect.hasField(dyn, var11);
        if (hasField2) {
            dataDyn = this.data[this.index];
            if (key == null) {
                var27 = null;
            } else {
                var27 = Std.string(key);
            }
        } else {
            return defaultValue;
        }
        return cast(Reflect.field(dataDyn, var27), Float);
    }

    public function getInt(key: String, defaultValue: Int = 0): Int {
        if (Reflect.hasField(this.data[this.index], key)) {
            return cast(Reflect.field(this.data[this.index], key), Int);
        }
        return defaultValue;
    }

    public function getBoolean(key: String, defaultValue: Bool = false): Bool {
        if (Reflect.hasField(this.data[this.index], key)) {
            return cast(Reflect.field(this.data[this.index], key), Bool);
        }
        return defaultValue;
    }

    public function asString(): String {
        var var4: String;
        var dyn: Dynamic = this.data[this.index];
        if (dyn == null) {
            var4 = null;
        } else {
            var4 = Std.string(dyn);
        }
        return var4;
    }

    public function asFloat(): Float {
        return cast(this.data[this.index], Float);
    }

    public function asInt(): Int {
        return cast(this.data[this.index], Int);
    }

    public function isString(): Bool {
        return Std.is(this.data[this.index], String);
    }

    public function isArray(): Bool {
        return Std.is(this.data[this.index], hl.types.ArrayBase);
    }

    public function get_next(): CrashlinkStructs.Rec14778 {
        var jsonChild: spine.support.utils.JsonValue;
        if (this.index < this.data.length - 1) {
            jsonChild = new spine.support.utils.JsonValue.JsonChild(this.data, this.index + 1, this.keys);
        } else {
            return null;
        }
        return jsonChild;
    }

    public function get_name(): String {
        var var12: String;
        if (this.keys != null) {
            return this.keys[this.index];
        }
        var name2: Dynamic = (this.data[this.index] : Dynamic).name;
        if (name2 == null) {
            var12 = null;
        } else {
            var12 = Std.string(name2);
        }
        return var12;
    }

    public function get_size(): Int {
        return cast((this.data[this.index] : Dynamic).length, Int);
    }

    public function get_child(): CrashlinkStructs.Rec14778 {
        var item: Dynamic = this.data[this.index];
        if (item == null) {
            return null;
        }
        if (Std.is(item, hl.types.ArrayBase)) {
            return new spine.support.utils.JsonValue.JsonChild(item, 0, null);
        }
        var hasField2: Bool = Reflect.hasField(item, "attachments");
        if (hasField2) {
            item = Reflect.field(item, "attachments");
        }
        var keys: std.Array<String> = ([] : std.Array<String>);
        var values: std.Array<Dynamic> = [];
        for (field in Reflect.fields(item)) {
            keys.push(field);
            values.push(Reflect.field(item, field));
        }
        if (keys.length == 0) {
            return null;
        }
        return new spine.support.utils.JsonValue.JsonChild(values, 0, keys);
    }

    public function asFloatArray(): std.Array<Float> {
        return this.data[this.index];
    }

    public function asShortArray(): std.Array<Int> {
        return this.data[this.index];
    }
}
