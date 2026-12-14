// This file has been completely decompiled.
package light;

class LightGraphics extends h2d.Drawable {
    public var content: light.LightGraphics.LightGraphicsContent;
    public var tile: h2d.Tile;
    public var col: h3d.Vector;

    public function new(parent: h2d.Object<Dynamic>) {
        super(parent);
        this.content = new light.LightGraphics.LightGraphicsContent();
        this.tile = h2d.Tile.fromColor(16777215, null, null, null, null);
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        if (!ctx.beginDrawObject(this, this.tile.innerTex)) {
            return;
        }
        this.content.render(ctx.engine);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        this.content.flush();
    }

    public override function onRemove(): Void {
        super.onRemove();
        if (this.content != null) {
            this.content.dispose();
        }
    }
}

@:native("light._LightGraphics.LightGraphicsContent")
class LightGraphicsContent extends hxd.impl.Serializable.Primitive {
    public var tmp: Array<Single>;
    public var index: Array<hl.UI16>;
    public var pos: Int;
    public var ipos: Int;
    public var flushNeeded: Bool;

    public function new() {
        this.flushNeeded = false;
        this.ipos = 0;
        this.pos = 0;
        var arrayBytes_Single: Array<Single> = new Array<Single>();
        if (0 < 0 && arrayBytes_Single.length < 0) {
            var var8: Single = 0.0;
            arrayBytes_Single[0 - 1] = var8;
        }
        this.tmp = arrayBytes_Single;
        var arrayBytes_hl_UI16: Array<hl.UI16> = new Array<hl.UI16>();
        if (0 < 0 && arrayBytes_hl_UI16.length < 0) {
            arrayBytes_hl_UI16[0 - 1] = 0;
        }
        this.index = arrayBytes_hl_UI16;
    }

    public function reset(): Void {
        this.pos = 0;
        this.ipos = 0;
        this.flushNeeded = true;
    }

    public override function render(engine: h3d.Engine): Void {
        if (this.ipos <= 0) {
            return;
        }
        if (this.buffer != null && this.buffer.isDisposed()) {
            this.buffer = null;
            this.flushNeeded = true;
        }
        if (this.indexes != null && this.indexes.isDisposed()) {
            this.indexes = null;
            this.flushNeeded = true;
        }
        if (this.flushNeeded) {
            this.flush();
        }
        engine.renderIndexed(this.buffer, this.indexes, 0, Std.int(this.ipos / 3.0));
    }

    public override function dispose(): Void {
        super.dispose();
        this.flushNeeded = true;
    }

    public function flush(): Void {
        if (this.ipos <= 0 || !this.flushNeeded) {
            return;
        }
        this.flushNeeded = false;
        if (this.buffer != null && this.buffer.vertices < this.pos >> 3) {
            this.buffer.dispose();
            this.buffer = null;
        }
        if (this.buffer == null) {
            this.buffer = h3d.Buffer.ofFloats(this.tmp, 8, [h3d.BufferFlag.RawFormat], null);
        } else {
            this.buffer.uploadVector(this.tmp, 0, this.pos >> 3);
        }
        if (this.indexes != null && this.indexes.count < this.ipos) {
            this.indexes.dispose();
            this.indexes = null;
        }
        if (this.indexes == null) {
            this.indexes = h3d.Indexes.alloc(this.index);
        } else {
            this.indexes.upload(this.index, 0, this.ipos);
        }
    }
}
