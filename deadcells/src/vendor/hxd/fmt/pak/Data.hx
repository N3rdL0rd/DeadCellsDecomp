package hxd.fmt.pak;

class Data {
    public var version: Int;
    public var root: hxd.fmt.pak.Data.File;
    public var headerSize: Int;
    public var dataSize: Int;
    public var stampHash: String;

    public function new() {
    }
}

class File {
    public var name: String;
    public var isDirectory: Bool;
    public var content: Array<hxd.fmt.pak.Data.File>;
    public var dataPosition: Int;
    public var dataSize: Int;
    public var checksum: Int;

    public function new() {
    }
}
