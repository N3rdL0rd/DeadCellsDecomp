package hxd;

class File {
    public static function saveBytes(path: String, data: haxe.io.Bytes): Void {
        sys.io.File.saveBytes(path, data);
    }

    public static function getBytes(path: String): haxe.io.Bytes {
        return sys.io.File.getBytes(path);
    }

    public static function delete(path: String): Void {
        try {
            sys.FileSystem.deleteFile(path);
        } catch (var1:Dynamic) {
        }
    }

    public static function exists(path: String): Bool {
        return sys.FileSystem.exists(path);
    }
}
