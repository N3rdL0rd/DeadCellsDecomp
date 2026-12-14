package format.tools;

class Deflate {
    public static function run(b: haxe.io.Bytes, level_: Null<Int> = 9): haxe.io.Bytes {
        return haxe.zip.Compress.run(b, cast(level_, Int));
    }
}
