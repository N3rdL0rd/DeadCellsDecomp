package h3d.prim;

class RawPrimitive extends hxd.impl.Serializable.Primitive {
    public var vcount: Int;
    public var tcount: Int;
    public var bounds: h3d.col.Bounds;
    public var onContextLost: (Void -> { @:optional var ibuf: Array<hl.UI16>; @:optional var quads: Null<Bool>; var stride: Int; @:optional var vbuf: Array<Single>; });

    public function new(inf: { @:optional var bounds: h3d.col.Bounds; @:optional var ibuf: Array<hl.UI16>; @:optional var quads: Null<Bool>; var stride: Int; @:optional var vbuf: Array<Single>; }, persist: Bool = false) {
        this.onContextLost = () -> inf;
        this.bounds = inf.bounds;
        this.alloc(null);
        if (!persist) {
            this.onContextLost = null;
        }
    }

    public override function alloc(engine: h3d.Engine): Void {
        var var12: h3d.BufferFlag;
        var var38: Int;
        if (this.onContextLost == null) {
            throw "Cannot realloc " + Std.string(this);
        }
        var inf: { @:optional var ibuf: Array<hl.UI16>; @:optional var quads: Null<Bool>; var stride: Int; @:optional var vbuf: Array<Single>; } = this.onContextLost();
        var flags: Array<h3d.BufferFlag> = ([] : Array<h3d.BufferFlag>);
        if (inf.ibuf == null) {
            if (cast(inf.quads, Bool)) {
                var12 = h3d.BufferFlag.Quads;
            } else {
                var12 = h3d.BufferFlag.Triangles;
            }
            flags.push(var12);
        }
        if (inf.stride < 8) {
            flags.push(h3d.BufferFlag.RawFormat);
        }
        this.buffer = h3d.Buffer.ofFloats(inf.vbuf, inf.stride, flags, null);
        this.vcount = this.buffer.vertices;
        if (inf.ibuf != null) {
            var38 = Std.int(inf.ibuf.length / 3.0);
        } else {
            if (cast(inf.quads, Bool)) {
                var38 = this.vcount >> 1;
            } else {
                var38 = Std.int(this.vcount / 3.0);
            }
        }
        this.tcount = var38;
        if (inf.ibuf != null) {
            this.indexes = h3d.Indexes.alloc(inf.ibuf);
        } else {
            if (this.indexes != null) {
                this.indexes.dispose();
                this.indexes = null;
            }
        }
    }

    public override function getBounds(): h3d.col.Bounds {
        if (this.bounds == null) {
            throw "Bounds not defined for " + Std.string(this);
        }
        return this.bounds;
    }
}
