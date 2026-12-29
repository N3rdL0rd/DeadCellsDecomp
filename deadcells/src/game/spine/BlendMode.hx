// This file has been completely decompiled.
package spine;

@:enum abstract BlendMode(Int) from Int to Int {
    var normal = 0;
    var additive = 1;
    var multiply = 2;
    var screen = 3;
}

extern class BlendMode_enum {
    public static inline function valueOf(value: String): BlendMode {
        return switch (value) {
            case "normal": BlendMode.normal;
            case "additive": BlendMode.additive;
            case "multiply": BlendMode.multiply;
            case "screen": BlendMode.screen;
            default: BlendMode.normal;
        }
    }
}
