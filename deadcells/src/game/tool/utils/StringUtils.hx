// This file has been completely decompiled.
package tool.utils;

class StringUtils {
    public static function toHumanReadableSize(value: Int): String {
        var s: String = Std.string(value);
        var i: Int = s.length;
        var result: String = "";
        while (i > 0) {
            var substring2: String = s.substring(i - 3, i);
            var var12: String = substring2 + (i == s.length ? "" : ".");
            var var13: String = var12 + result;
            result = var13;
            i -= 3;
        }
        return result;
    }
}
