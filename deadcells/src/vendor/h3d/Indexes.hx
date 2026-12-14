package h3d;

class Indexes {
    public var mem: h3d.impl.ManagedBuffer.MemoryManager;
    public var ibuf: { @:optional var b: Null<Int>; var is32: Bool; };
    public var is32: Bool;
    public var count: Int;

    public function new(count: Int, is32: Bool = false) {
        this.mem = h3d.Engine.CURRENT.mem;
        this.count = count;
        this.is32 = is32;
        this.mem.allocIndexes(this);
    }

    public static function alloc(i: Array<hl.UI16>, startPos: Int = 0, length: Int = -1): h3d.Indexes {
        if (length < 0) {
            length = i.length;
        }
        var idx: h3d.Indexes = new h3d.Indexes(length);
        idx.upload(i, 0, length);
        return idx;
    }

    public function isDisposed(): Bool {
        return this.ibuf == null;
    }

    public function upload(indexes: Array<hl.UI16>, pos: Int, count: Int, bufferPos: Int = 0): Void {
        this.mem.driver.uploadIndexBuffer(this.ibuf, pos, count, indexes, bufferPos);
    }

    public function dispose(): Void {
        if (this.ibuf != null) {
            this.mem.deleteIndexes(this);
        }
    }
}
