package hxd.fs;

class FileEntry {
    public var name: String;

    public function getSign(): Int {
        return 0;
    }

    public function getBytes(): haxe.io.Bytes {
        return null;
    }

    public function getText(): String {
        return this.getBytes().toString();
    }

    public function open(): Void {
    }

    public function skip(nbytes: Int): Void {
    }

    public function readByte(): Int {
        return 0;
    }

    public function read(out: haxe.io.Bytes, pos: Int, size: Int): Void {
    }

    public function close(): Void {
    }

    public function load(onReady: (Void -> Void)): Void {
        if (!this.get_isAvailable()) {
            throw "load() not implemented";
        }
        if (onReady != null) {
            onReady();
        }
    }

    public function loadBitmap(onLoaded: ((hxd.BitmapData) -> Void)): Void {
        throw "loadBitmap() not implemented";
    }

    public function watch(onChanged: (Void -> Void)): Void {
    }

    public function iterator(): hxd.impl.ArrayIterator.ArrayIterator_hxd_fs_FileEntry {
        return null;
    }

    public function get_isAvailable(): Bool {
        return true;
    }

    public function get_isDirectory(): Bool {
        return false;
    }

    public function get_path(): String {
        throw "path() not implemented";
    }

    public function get_directory(): String {
        var p: Array<String> = this.get_path().split("/");
        p.pop();
        return p.join("/");
    }

    public function get_extension(): String {
        var np: Array<String> = this.name.split(".");
        if (np.length == 1) {
            return "";
        }
        return (np.pop() : String).toLowerCase();
    }
}
