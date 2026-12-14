package hxd.fs;

class FileInput extends haxe.io.Input {
    public var f: hxd.fs.FileEntry;

    public function new(f: hxd.fs.FileEntry) {
        this.f = f;
        f.open();
    }

    public function skip(nbytes: Int): Void {
        this.f.skip(nbytes);
    }

    public override function readByte(): Int {
        return this.f.readByte();
    }

    public override function readBytes(b: haxe.io.Bytes, pos: Int, len: Int): Int {
        this.f.read(b, pos, len);
        return len;
    }

    public override function close(): Void {
        this.f.close();
    }
}
