// This file has been completely decompiled.
package spine.support.graphics;

class TextureWrap {
    public static var clampToEdge: spine.support.graphics.TextureWrap = new spine.support.graphics.TextureWrap(1, "clampToEdge");
    public static var repeat: spine.support.graphics.TextureWrap = new spine.support.graphics.TextureWrap(2, "repeat");

    public var ordinal: Int;
    public var name: String;

    public function new(ordinal: Int, name: String) {
        this.ordinal = ordinal;
        this.name = name;
    }
}
