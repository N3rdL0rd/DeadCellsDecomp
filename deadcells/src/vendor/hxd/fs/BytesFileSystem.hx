package hxd.fs;

class BytesFileEntry extends hxd.fs.FileEntry {
    public var fullPath: String;
    public var bytes: haxe.io.Bytes;
    public var pos: Int;

    public function new(path: String, bytes: haxe.io.Bytes) {
        this.fullPath = path;
        this.name = path.split("/").pop();
        this.bytes = bytes;
    }

    public override function get_path(): String {
        return this.fullPath;
    }

    public override function getSign(): Int {
        return this.bytes.get(0) | this.bytes.get(1) << 8 | this.bytes.get(2) << 16 | this.bytes.get(3) << 24;
    }

    public override function getBytes(): haxe.io.Bytes {
        return this.bytes;
    }

    public override function open(): Void {
        this.pos = 0;
    }

    public override function skip(nbytes: Int): Void {
        this.pos += nbytes;
    }

    public override function readByte(): Int {
        var bytes2: haxe.io.Bytes = this.bytes;
        var pos2: Int = this.pos;
        var var3: Int = pos2;
        this.pos = pos2 + 1;
        return bytes2.get(pos2);
    }

    public override function read(out: haxe.io.Bytes, pos: Int, size: Int): Void {
        out.blit(pos, this.bytes, this.pos, size);
        this.pos += size;
    }

    public override function close(): Void {
    }

    public override function load(onReady: (Void -> Void)): Void {
        haxe.Timer.delay(onReady, 1);
    }

    public override function loadBitmap(onLoaded: ((hxd.BitmapData) -> Void)): Void {
        throw "Not implemented";
    }

    public override function iterator(): hxd.impl.ArrayIterator.ArrayIterator_hxd_fs_FileEntry {
        return new hxd.impl.ArrayIterator.ArrayIterator_hxd_fs_FileEntry(new Array());
    }
}
