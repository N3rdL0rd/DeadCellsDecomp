package h3d.prim;

class Plane2D extends hxd.impl.Serializable.Primitive {
    public function new() {
    }

    public static function get(): Dynamic {
        var engine: h3d.Engine = h3d.Engine.CURRENT;
        var inst: Dynamic = engine.resCache.get(h3d.prim.Plane2D);
        if (inst == null) {
            inst = new h3d.prim.Plane2D();
            engine.resCache.set(h3d.prim.Plane2D, inst);
        }
        return inst;
    }

    public override function alloc(engine: h3d.Engine): Void {
        var v: Array<Single> = new Array<Single>();
        if (0 < 0 && v.length < 0) {
            var var8: Single = 0.0;
            v[0 - 1] = var8;
        }
        v.push((-1 : Single));
        v.push((-1 : Single));
        v.push((0 : Single));
        v.push((1 : Single));
        v.push((-1 : Single));
        v.push((1 : Single));
        v.push((0 : Single));
        v.push((0 : Single));
        v.push((1 : Single));
        v.push((-1 : Single));
        v.push((1 : Single));
        v.push((1 : Single));
        v.push((1 : Single));
        v.push((1 : Single));
        v.push((1 : Single));
        v.push((0 : Single));
        this.buffer = h3d.Buffer.ofFloats(v, 4, [h3d.BufferFlag.Quads, h3d.BufferFlag.RawFormat], null);
    }

    public override function render(engine: h3d.Engine): Void {
        if (this.buffer == null || this.buffer.isDisposed()) {
            this.alloc(engine);
        }
        engine.renderBuffer(this.buffer, engine.mem.quadIndexes, 2, 0, -1);
    }
}
