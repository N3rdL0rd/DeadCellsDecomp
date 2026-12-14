package format.gz;

class Reader {
    public var i: haxe.io.Input;

    public function new(i: haxe.io.Input) {
        this.i = i;
    }

    public function read(): { var data: haxe.io.Bytes; var file: String; } {
        var h: { var comments: String; var extraData: haxe.io.Bytes; var fileName: String; } = this.readHeader();
        var o: haxe.io.BytesOutput = new haxe.io.BytesOutput();
        this.readData(o, null);
        return { file: h.fileName, data: o.getBytes() };
    }

    public function readHeader(): { var comments: String; var extraData: haxe.io.Bytes; var fileName: String; } {
        if (this.i.readByte() != 31 || this.i.readByte() != 139) {
            throw "Invalid GZ header";
        }
        if (this.i.readByte() != 8) {
            throw "Invalid compression method";
        }
        var flags: Int = this.i.readByte();
        var mtime: haxe.io.Bytes = this.i.read(4);
        var xflags: Int = this.i.readByte();
        var os: Int = this.i.readByte();
        var fname: String = null;
        var comments: String = null;
        var xdata: haxe.io.Bytes = null;
        if (flags & 4 != 0) {
            var xlen: Int = this.i.readUInt16();
            xdata = this.i.read(xlen);
        }
        if (flags & 8 != 0) {
            fname = this.i.readUntil(0);
        }
        if (flags & 16 != 0) {
            comments = this.i.readUntil(0);
        }
        if (flags & 2 != 0) {
            var hcrc: Int = this.i.readUInt16();
        }
        return { fileName: fname, comments: comments, extraData: xdata };
    }

    public function readData(o: haxe.io.Output, bufsize: Null<Int> = 65536): Int {
        var len: Int;
        var buf: haxe.io.Bytes = haxe.io.Bytes.alloc(cast(bufsize, Int));
        var tsize: Int = 0;
        var inflate: haxe.zip.InflateImpl = new haxe.zip.InflateImpl(this.i, false, false);
        while (true) {
            len = inflate.readBytes(buf, 0, cast(bufsize, Int));
            o.writeFullBytes(buf, 0, len);
            if (len < cast(bufsize, Int)) {
                break;
            }
            tsize += len;
        }
        return tsize;
    }
}
