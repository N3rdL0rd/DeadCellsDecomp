// This file has been completely decompiled.
package spine.support.utils;

abstract Array(Dynamic) from Dynamic to Dynamic {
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


    extern public static inline function createFloatArray(length: Float): std.Array<Float> {
        var size: Int = Std.int(length);
        var empty: std.Array<Float> = [];
        var array: std.Array<Float> = empty;
        if (length > 0) {
            var len: Int = array.length;
            if (len > size) {
                array.splice(size, size - len);
            } else if (len < size) {
                while (len < size) {
                    array.push(0.0);
                    len++;
                }
            }
        }
        return array;
    }

    extern public static inline function createIntArray(length: Float): std.Array<Int> {
        var size: Int = Std.int(length);
        var empty: std.Array<Int> = [];
        var array: std.Array<Int> = empty;
        if (length != 0) {
            var len: Int = array.length;
            if (len > size) {
                array.splice(size, size - len);
            } else if (len < size) {
                while (len < size) {
                    array.push(0);
                    len++;
                }
            }
        }
        return array;
    }
}
