package hxd.fmt.pak;

class Reader {
    public var i: haxe.io.Input;

    public function new(i: haxe.io.Input) {
        this.i = i;
    }

    public function readHeader(): hxd.fmt.pak.Data {
        if (this.i.readString(3, null) != "PAK") {
            throw "Invalid PAK file";
        }
        var pak: hxd.fmt.pak.Data = new hxd.fmt.pak.Data();
        pak.version = this.i.readByte();
        pak.headerSize = this.i.readInt32();
        pak.dataSize = this.i.readInt32();
        var headerLength: Int = pak.headerSize - 16;
        if (pak.version >= 1) {
            pak.stampHash = this.i.readString(64, null);
            headerLength -= 64;
        }
        var old: haxe.io.Input = this.i;
        var read2: haxe.io.Bytes = this.i.read(headerLength);
        this.i = new haxe.io.BytesInput(read2, null, null);
        pak.root = this.readFile();
        this.i = old;
        if (this.i.readString(4, null) != "DATA") {
            throw "Corrupted PAK header";
        }
        return pak;
    }

    public function readFile(): hxd.fmt.pak.Data.File {
        var f: hxd.fmt.pak.Data.File = new hxd.fmt.pak.Data.File();
        f.name = this.i.readString(this.i.readByte(), null);
        var flags: Int = this.i.readByte();
        if (flags & 1 != 0) {
            f.isDirectory = true;
            f.content = ([] : Array<hxd.fmt.pak.Data.File>);
            var i: Int = 0;
            var readInt322: Int = this.i.readInt32();
            while (i < readInt322) {
                i++;
                f.content.push(this.readFile());
            }
        } else {
            f.dataPosition = this.i.readInt32();
            f.dataSize = this.i.readInt32();
            f.checksum = this.i.readInt32();
        }
        return f;
    }
}
