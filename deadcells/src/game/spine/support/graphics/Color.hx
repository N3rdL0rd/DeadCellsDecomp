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
        var var22: String = (hex.charAt(0) == "#" ? hex.substring(1, null) : hex);
        hex = var22;
        var var29: String = (hex.substr(0, 2) == "0x" ? hex.substring(2, null) : hex);
        hex = var29;
        var r: Float = cast(Std.parseInt("0x" + hex.substring(0, 2)), Int);
        var g: Float = cast(Std.parseInt("0x" + hex.substring(2, 4)), Int);
        var b: Float = cast(Std.parseInt("0x" + hex.substring(4, 6)), Int);
        var a: Float = (hex.length != 8 ? 255.0 : cast(Std.parseInt("0x" + hex.substring(6, 8)), Int));
        return new spine.support.graphics.Color(r / 255.0, g / 255.0, b / 255.0, a / 255.0);
    }

    extern public inline function set(color: spine.support.graphics.Color): Void {
        this.r = color.r;
        this.g = color.g;
        this.b = color.b;
        this.a = color.a;
    }
}
