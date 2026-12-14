package h3d.impl;

class ManagedBuffer {
    public var mem: h3d.impl.ManagedBuffer.MemoryManager;
    public var stride: Int;
    public var size: Int;
    public var flags: Int;
    public var vbuf: { @:optional var b: Null<Int>; var stride: Int; };
    public var freeList: FreeCell;
    public var next: h3d.impl.ManagedBuffer;

    public function new(stride: Int, size: Int, flags: Array<h3d.BufferFlag>) {
        this.flags = 0;
        if (flags != null) {
            for (f in flags) {
                this.flags = this.flags | 1 << Type.enumIndex(f);
            }
        }
        this.size = size;
        this.stride = stride;
        this.freeList = new FreeCell(0, size, null);
        this.mem = h3d.Engine.CURRENT.mem;
        this.mem.allocManaged(this);
    }

    public function uploadVertexBuffer(start: Int, vertices: Int, buf: Array<Single>, bufPos: Int = 0): Void {
        this.mem.driver.uploadVertexBuffer(this.vbuf, start, vertices, buf, bufPos);
    }

    public function allocPosition(nvert: Int, align: Int): Int {
        var freePos: Int;
        var var16: Int;
        var freeCount: Int;
        var var18: Int;
        var freeNext2: FreeCell;
        var freeCell: FreeCell;
        var freeNext: FreeCell;
        var free: FreeCell = this.freeList;
        while (free != null) {
            if (free.count >= nvert) {
                var d: Int = ((align - (free.pos : Int) % align) : Int) % align;
                if (d == 0) {
                    break;
                }
                if (free.count >= nvert + d) {
                    freePos = free.pos;
                    var16 = free.pos + d;
                    freeCount = free.count;
                    var18 = free.count - d;
                    freeNext2 = free.next;
                    freeCell = new FreeCell(var16, var18, free.next);
                    free.next = freeCell;
                    free.count = d;
                    freeNext = free.next;
                    free = free.next;
                    break;
                }
            }
            free = free.next;
        }
        if (free == null) {
            return -1;
        }
        var pos: Int = free.pos;
        free.pos += nvert;
        free.count -= nvert;
        return pos;
    }

    public function allocBuffer(b: h3d.Buffer): Bool {
        var align: Int = (b.flags & 4 != 0 ? 4 : (b.flags & 2 != 0 ? 3 : 1));
        var p: Int = this.allocPosition(b.vertices, align);
        if (p < 0) {
            return false;
        }
        b.position = p;
        b.buffer = this;
        return true;
    }

    public function freeBuffer(b: h3d.Buffer): Void {
        var prevCount: Int;
        var fCount: Int;
        var n: FreeCell;
        var prev: FreeCell = null;
        var f: FreeCell = this.freeList;
        var nvert: Int = b.vertices;
        var end: Int = b.position + nvert;
        while (f != null) {
            if (f.pos == end) {
                f.pos -= nvert;
                f.count += nvert;
                if (prev != null && prev.pos + prev.count == f.pos) {
                    prevCount = prev.count;
                    fCount = f.count;
                    prev.count = prevCount + fCount;
                    prev.next = f.next;
                }
                nvert = 0;
                break;
            }
            if (end < f.pos) {
                if (prev != null && prev.pos + prev.count == b.position) {
                    prev.count += nvert;
                } else {
                    n = new FreeCell(b.position, nvert, f);
                    if (prev == null) {
                        this.freeList = n;
                    } else {
                        prev.next = n;
                    }
                }
                nvert = 0;
                break;
            }
            prev = f;
            f = f.next;
        }
        if (nvert != 0) {
            throw "assert";
        }
        if (this.freeList.count == this.size && this.flags & 8 == 0) {
            this.dispose();
        }
    }

    public function dispose(): Void {
        this.mem.freeManaged(this);
    }
}

class MemoryManager {
    public static var ALL_FLAGS: Array<h3d.BufferFlag> = Type.allEnums(h3d.BufferFlag);

    public var driver: h3d.impl.Driver;
    public var buffers: Array<h3d.impl.ManagedBuffer>;
    public var indexes: Array<h3d.Indexes>;
    public var textures: Array<h3d.mat.Texture>;
    public var depths: Array<h3d.mat.DepthBuffer>;
    public var triIndexes: h3d.Indexes;
    public var quadIndexes: h3d.Indexes;
    public var usedMemory: Float;
    public var texMemory: Float;
    public var bufferCount: Int;

    public function new(driver: h3d.impl.Driver) {
        this.bufferCount = 0;
        this.texMemory = 0.0;
        this.usedMemory = 0.0;
        this.driver = driver;
    }

    public function init(): Void {
        this.indexes = new Array();
        this.textures = new Array();
        this.buffers = new Array();
        this.depths = new Array();
        this.initIndexes();
    }

    public function initIndexes(): Void {
        var k: Int;
        var arrayBytes_hl_UI16: Array<hl.UI16> = new Array<hl.UI16>();
        if (0 < 0 && arrayBytes_hl_UI16.length < 0) {
            arrayBytes_hl_UI16[0 - 1] = 0;
        }
        var indices: Array<hl.UI16> = arrayBytes_hl_UI16;
        for (i in 0...65533) {
            indices.push(i);
        }
        this.triIndexes = h3d.Indexes.alloc(indices);
        var arrayBytes_hl_UI162: Array<hl.UI16> = new Array<hl.UI16>();
        if (0 < 0 && arrayBytes_hl_UI162.length < 0) {
            arrayBytes_hl_UI162[0 - 1] = 0;
        }
        indices = arrayBytes_hl_UI162;
        var p: Int = 0;
        for (i in 0...16383) {
            k = i << 2;
            indices.push(k);
            indices.push(k + 1);
            indices.push(k + 2);
            indices.push(k + 2);
            indices.push(k + 1);
            indices.push(k + 3);
        }
        indices.push(65533);
        this.quadIndexes = h3d.Indexes.alloc(indices);
    }

    public function cleanManagedBuffers(): Void {
        var b: h3d.impl.ManagedBuffer;
        var prev: h3d.impl.ManagedBuffer;
        var bFreeList: FreeCell;
        var buffersLength: Int = this.buffers.length;
        for (i in 1...buffersLength) {
            b = this.buffers[i];
            prev = null;
            while (b != null) {
                bFreeList = b.freeList;
                if (b.freeList.count == b.size) {
                    b.dispose();
                    if (prev == null) {
                        this.buffers[i] = b.next;
                    } else {
                        prev.next = b.next;
                    }
                } else {
                    prev = b;
                }
                b = b.next;
            }
        }
    }

    public function allocManaged(m: h3d.impl.ManagedBuffer): Void {
        var size: Float;
        if (m.vbuf != null) {
            return;
        }
        var mem: Int = m.size * m.stride * 4;
        if (mem == 0) {
            return;
        }
        while (true) {
            var var19: Float = this.usedMemory + mem;
            if (!(4294967296.0 < var19) && this.bufferCount < 65536) {
                var driverAllocVertexes: { @:optional var b: Null<Int>; var stride: Int; } = this.driver.allocVertexes(m);
                m.vbuf = driverAllocVertexes;
                if (driverAllocVertexes != null) {
                    this.usedMemory += mem;
                    this.bufferCount++;
                    return;
                }
            }
            if (this.driver.isDisposed()) {
                return;
            }
            size = this.usedMemory - this.freeMemorySize();
            this.garbage();
            this.cleanManagedBuffers();
            if (this.usedMemory - this.freeMemorySize() == size) {
                if (this.bufferCount >= 65536) {
                    throw "Too many buffers";
                }
                throw 'Memory full (${Math.fceil(size / 1024.0)} KB,${this.bufferCount} buffers)';
            }
        }
    }

    public function freeManaged(m: h3d.impl.ManagedBuffer): Void {
        if (m.vbuf == null) {
            return;
        }
        this.driver.disposeVertexes(m.vbuf);
        m.vbuf = null;
        this.usedMemory -= m.size * m.stride * 4;
        this.bufferCount--;
        if (m.flags & 8 == 0) {
            var c: h3d.impl.ManagedBuffer = this.buffers[0];
            var prev: h3d.impl.ManagedBuffer = null;
            while (c != null) {
                if (c == m) {
                    if (prev == null) {
                        this.buffers[0] = m.next;
                    } else {
                        prev.next = m.next;
                    }
                    break;
                }
                prev = c;
                c = c.next;
            }
        }
    }

    public function allocBuffer(b: h3d.Buffer, stride: Int): Void {
        var flags: Array<h3d.BufferFlag>;
        var m: h3d.impl.ManagedBuffer;
        var size1: Int;
        var allocBuffer3: Bool;
        var max: Int = (b.flags & 4 != 0 ? 65532 : (b.flags & 2 != 0 ? 65533 : 65534));
        if (max < b.vertices) {
            if (max == 65534) {
                throw "Cannot split buffer with " + b.vertices + " vertices if it's not Quads/Triangles";
            }
            var rem: Int = b.vertices - max;
            b.vertices = max;
            this.allocBuffer(b, stride);
            var n: h3d.Buffer = b;
            while (n.next != null) {
                n = n.next;
            }
            flags = ([] : Array<h3d.BufferFlag>);
            for (f in h3d.impl.ManagedBuffer.MemoryManager.ALL_FLAGS) {
                if (b.flags & 1 << Type.enumIndex(f) != 0) {
                    flags.push(f);
                }
            }
            n.next = new h3d.Buffer(rem, stride, flags, null);
            return;
        }
        if (b.flags & 8 == 0) {
            flags = null;
            if (b.flags & 1 != 0) {
                if (flags == null) {
                    flags = ([] : Array<h3d.BufferFlag>);
                }
                flags.push(h3d.BufferFlag.Dynamic);
            }
            if (b.flags & 64 != 0) {
                if (flags == null) {
                    flags = ([] : Array<h3d.BufferFlag>);
                }
                flags.push(h3d.BufferFlag.UniformBuffer);
            }
            m = new h3d.impl.ManagedBuffer(stride, b.vertices, flags);
            m.next = this.buffers[0];
            this.buffers[0] = m;
            if (!m.allocBuffer(b)) {
                throw "assert";
            }
            return;
        }
        m = this.buffers[stride];
        var prev: h3d.impl.ManagedBuffer = null;
        while (m != null) {
            var allocBuffer2: Bool = m.allocBuffer(b);
            if (allocBuffer2) {
                return;
            }
            prev = m;
            m = m.next;
        }
        var align: Int = (b.flags & 2 != 0 ? 3 : (b.flags & 4 != 0 ? 4 : 0));
        if (m == null && align > 0) {
            var total: Int = b.vertices;
            var size: Int = total;
            while (size > 2048) {
                m = this.buffers[stride];
                size1 = size >> 1;
                size1 -= ((size >> 1) : Int) % align;
                size = size1;
                b.vertices = size1;
                while (m != null) {
                    allocBuffer3 = m.allocBuffer(b);
                    if (allocBuffer3) {
                        flags = ([] : Array<h3d.BufferFlag>);
                        for (f in h3d.impl.ManagedBuffer.MemoryManager.ALL_FLAGS) {
                            if (b.flags & 1 << Type.enumIndex(f) != 0) {
                                flags.push(f);
                            }
                        }
                        b.next = new h3d.Buffer(total - size, stride, flags, null);
                        return;
                    }
                    m = m.next;
                }
            }
            b.vertices = total;
        }
        m = new h3d.impl.ManagedBuffer(stride, 65533, [h3d.BufferFlag.Managed]);
        if (prev == null) {
            this.buffers[stride] = m;
        } else {
            prev.next = m;
        }
        if (!m.allocBuffer(b)) {
            throw "assert";
        }
    }

    public function deleteIndexes(i: h3d.Indexes): Void {
        this.indexes.remove(i);
        this.driver.disposeIndexes(i.ibuf);
        i.ibuf = null;
        this.usedMemory -= i.count * (i.is32 ? 4 : 2);
    }

    public function allocIndexes(i: h3d.Indexes): Void {
        i.ibuf = this.driver.allocIndexes(i.count, i.is32);
        this.indexes.push(i);
        this.usedMemory += i.count * (i.is32 ? 4 : 2);
    }

    public function bpp(t: h3d.mat.Texture): Int {
        return 4;
    }

    public function cleanTextures(force: Bool = true): Bool {
        var var6: ((Dynamic, Dynamic) -> Int);
        var textures2: Array<h3d.mat.Texture> = cast this.textures;
        var sortByLRU2: ((h3d.mat.Texture, h3d.mat.Texture) -> Int) = this.sortByLRU;
        var6 = sortByLRU2;
        textures2.sort(var6);
        for (t in this.textures) {
            if (t.realloc == null || !force && t.lastFrame >= hxd.Timer.frameCount - 3600) {
                continue;
            }
            t.dispose();
            return true;
        }
        return false;
    }

    public function sortByLRU(t1: h3d.mat.Texture, t2: h3d.mat.Texture): Int {
        return t1.lastFrame - t2.lastFrame;
    }

    public function deleteTexture(t: h3d.mat.Texture): Void {
        if (!this.textures.remove(t)) {
            return;
        }
        this.driver.disposeTexture(t);
        this.texMemory -= t.width * t.height * this.bpp(t);
    }

    public function allocTexture(t: h3d.mat.Texture): Void {
        var free: Bool = this.cleanTextures(false);
        t.t = this.driver.allocTexture(t);
        if (t.t == null) {
            if (this.driver.isDisposed()) {
                return;
            }
            if (!this.cleanTextures(true)) {
                throw "Maximum texture memory reached";
            }
            this.allocTexture(t);
            return;
        }
        this.textures.push(t);
        this.texMemory += t.width * t.height * this.bpp(t);
    }

    public function allocDepth(b: h3d.mat.DepthBuffer): Void {
        var free: Bool = this.cleanTextures(false);
        b.b = this.driver.allocDepthBuffer(b);
        if (b.b == null) {
            if (this.driver.isDisposed()) {
                return;
            }
            if (!this.cleanTextures(true)) {
                throw "Maximum texture memory reached";
            }
            this.allocDepth(b);
            return;
        }
        this.depths.push(b);
        this.texMemory += b.width * b.height * 4;
    }

    public function deleteDepth(b: h3d.mat.DepthBuffer): Void {
        if (!this.depths.remove(b)) {
            return;
        }
        this.driver.disposeDepthBuffer(b);
        this.texMemory -= b.width * b.height * 4;
    }

    public function onContextLost(): Void {
        this.dispose();
        this.initIndexes();
    }

    public function dispose(): Void {
        this.triIndexes.dispose();
        this.quadIndexes.dispose();
        this.triIndexes = null;
        this.quadIndexes = null;
        for (t in this.textures.copy()) {
            t.dispose();
        }
        for (b in this.depths.copy()) {
            b.dispose();
        }
        var var27: Int = 0;
        var copy2: Array<h3d.impl.ManagedBuffer> = cast this.buffers.copy();
        while (var27 < copy2.length) {
            var b1: h3d.impl.ManagedBuffer = copy2[var27];
            var27++;
            while (b1 != null) {
                b1.dispose();
                b1 = b1.next;
            }
        }
        for (i in this.indexes.copy()) {
            i.dispose();
        }
        this.buffers = ([] : Array<h3d.impl.ManagedBuffer>);
        this.indexes = ([] : Array<h3d.Indexes>);
        this.textures = ([] : Array<h3d.mat.Texture>);
        this.bufferCount = 0;
        this.usedMemory = 0.0;
        this.texMemory = 0.0;
    }

    public function freeMemorySize(): Int {
        var size: Int = 0;
        var var2: Int = 0;
        var buffers2: Array<h3d.impl.ManagedBuffer> = cast this.buffers;
        while (var2 < buffers2.length) {
            var b: h3d.impl.ManagedBuffer = buffers2[var2];
            var2++;
            while (b != null) {
                var free: FreeCell = b.freeList;
                while (free != null) {
                    var freeCount: Int = free.count;
                    size += free.count * b.stride * 4;
                    free = free.next;
                }
                b = b.next;
            }
        }
        return size;
    }

    public dynamic function garbage(): Void {
    }
}

private class FreeCell {
    public var pos: Int;
    public var count: Int;
    public var next: FreeCell;

    public function new(pos: Int, count: Int, next: FreeCell) {
        this.pos = pos;
        this.count = count;
        this.next = next;
    }
}
