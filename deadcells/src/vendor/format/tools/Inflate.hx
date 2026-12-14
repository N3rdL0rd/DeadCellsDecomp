package format.tools;

class Inflate {
    public static function run(bytes: haxe.io.Bytes): haxe.io.Bytes {
        return haxe.zip.Uncompress.run(bytes, null);
    }
}
