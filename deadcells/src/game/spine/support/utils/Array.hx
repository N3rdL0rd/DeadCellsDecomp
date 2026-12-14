// This file has been completely decompiled.
package spine.support.utils;

abstract Array(Dynamic) from Dynamic to Dynamic {
    public static function copyFloats(src: std.Array<Float>, srcPos: Int, dest: std.Array<Float>, destPos: Int, length: Int): Void {
        var srcIndex: Int = srcPos;
        var destIndex: Int = destPos;
        var end: Int = length + srcPos;
        while (srcIndex < end) {
            var val: Float = src[srcIndex];
            dest[destIndex] = val;
            srcIndex++;
            destIndex++;
        }
    }

    public static function copy<T>(src: std.Array<T>, srcPos: Int, dest: std.Array<T>, destPos: Int, length: Int): Void {
        var srcIndex: Int = srcPos;
        var destIndex: Int = destPos;
        var end: Int = length + srcPos;
        while (srcIndex < end) {
            var val: Dynamic = src[srcIndex];
            dest[destIndex] = val;
            srcIndex++;
            destIndex++;
        }
    }
}
