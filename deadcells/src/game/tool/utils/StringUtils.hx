// This file has been completely decompiled.
package tool.utils;

class StringUtils {
    public static function toHumanReadableSize(value: Int): String {
        var s: String = Std.string(value);
        var i: Int = s.length;
        var result: String = "";
        while (i > 0) {
            var substring: String = s.substring(i - 3, i);
            var str: String = substring + (i == s.length ? "" : ".");
            var result2: String = str + result;
            result = result2;
            i -= 3;
        }
        return result;
    }
}
