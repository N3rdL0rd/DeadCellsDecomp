// This file has been completely decompiled.
package spine.support.graphics;

class Color {
    public var r: Float;
    public var g: Float;
    public var b: Float;
    public var a: Float;

    public function new(r: Float = 0.0, g: Float = 0.0, b: Float = 0.0, a: Float = 0.0) {
        this.r = r;
        this.g = g;
        this.b = b;
        this.a = a;
    }

    public static function valueOf(hex: String): spine.support.graphics.Color {
        var var22: String;
        var var29: String;
        var a: Float;
        if (hex.charAt(0) == "#") {
            var22 = hex.substring(1, null);
        } else {
            var22 = hex;
        }
        hex = var22;
        if (hex.substr(0, 2) == "0x") {
            var29 = hex.substring(2, null);
        } else {
            var29 = hex;
        }
        hex = var29;
        var r: Float = cast(Std.parseInt("0x" + hex.substring(0, 2)), Int);
        var g: Float = cast(Std.parseInt("0x" + hex.substring(2, 4)), Int);
        var b: Float = cast(Std.parseInt("0x" + hex.substring(4, 6)), Int);
        if (hex.length != 8) {
            a = 255.0;
        } else {
            a = cast(Std.parseInt("0x" + hex.substring(6, 8)), Int);
        }
        return new spine.support.graphics.Color(r / 255.0, g / 255.0, b / 255.0, a / 255.0);
    }
}
