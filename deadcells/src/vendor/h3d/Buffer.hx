package h3d;

class Buffer {
    public static var GUID: Int = 0;

    public var id: Int;
    public var buffer: h3d.impl.ManagedBuffer;
    public var position: Int;
    public var vertices: Int;
    public var next: h3d.Buffer;
    public var flags: Int;

    public function new(vertices: Int, stride: Int, flags: Array<h3d.BufferFlag>, allocPos: { var __alloc: Int; }) {
        this.id = h3d.Buffer.GUID++;
        this.vertices = vertices;
        this.flags = 0;
        if (flags != null) {
            for (f in flags) {
                this.flags = this.flags | 1 << Type.enumIndex(f);
            }
        }
        if (this.flags & 32 == 0) {
            h3d.Engine.CURRENT.mem.allocBuffer(this, stride);
        }
    }

    public static function ofSubFloats(v: Array<Single>, stride: Int, vertices: Int, flags: Array<h3d.BufferFlag>, allocPos: { var __alloc: Int; }): h3d.Buffer {
        var b: h3d.Buffer = new h3d.Buffer(vertices, stride, flags, allocPos);
        b.uploadVector(v, 0, vertices);
        return b;
    }

    public static function ofFloats(v: Array<Single>, stride: Int, flags: Array<h3d.BufferFlag>, allocPos: { var __alloc: Int; }): h3d.Buffer {
        var nvert: Int = Std.int(v.length / stride);
        var b: h3d.Buffer = new h3d.Buffer(nvert, stride, flags, allocPos);
        b.uploadVector(v, 0, nvert);
        return b;
    }

    public function isDisposed(): Bool {
        return this.buffer == null || this.buffer.vbuf == null;
    }

    public function dispose(): Void {
        if (this.buffer != null) {
            this.buffer.freeBuffer(this);
            this.buffer = null;
            if (this.next != null) {
                this.next.dispose();
            }
        }
    }

    public function totalVertices(): Int {
        var count: Int = 0;
        var b: h3d.Buffer = this;
        while (b != null) {
            var bVertices: Int = b.vertices;
            count += b.vertices;
            b = b.next;
        }
        return count;
    }

    public function uploadVector(buf: Array<Single>, bufPos: Int, vertices: Int, startVertice: Int = 0): Void {
        var count: Int;
        var cur: h3d.Buffer = this;
        while (cur != null) {
            if (startVertice < cur.vertices) {
                break;
            }
            var curVertices: Int = cur.vertices;
            startVertice -= cur.vertices;
            cur = cur.next;
        }
        while (vertices > 0) {
            if (cur == null) {
                throw "Too many vertices";
            }
            if (cur.vertices < vertices + startVertice) {
                count = cur.vertices - startVertice;
            } else {
                count = vertices;
            }
            var curPosition: Int = cur.position;
            cur.buffer.uploadVertexBuffer(cur.position + startVertice, count, buf, bufPos);
            startVertice = 0;
            var var25: Int = bufPos + count * this.buffer.stride;
            bufPos = var25;
            vertices -= count;
            cur = cur.next;
        }
    }
}
