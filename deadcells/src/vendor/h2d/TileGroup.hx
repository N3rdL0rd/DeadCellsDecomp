package h2d;

class TileGroup extends h2d.Drawable {
    public var content: h2d.TileGroup.TileLayerContent;
    public var curColor: h3d.Vector;
    public var tile: h2d.Tile;
    public var rangeMin: Int;
    public var rangeMax: Int;

    public function new(t: h2d.Tile, parent: h2d.Object<Dynamic>) {
        super(parent);
        this.tile = t;
        this.rangeMin = this.rangeMax = -1;
        this.curColor = new h3d.Vector(cast 1, cast 1, cast 1, cast 1);
        this.content = new h2d.TileGroup.TileLayerContent();
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        super.getBoundsRec(relativeTo, out, forSize);
        super.addBounds(relativeTo, out, this.content.xMin, this.content.yMin, this.content.xMax - this.content.xMin, this.content.yMax - this.content.yMin);
    }

    public function clear(): Void {
        this.content.clear();
    }

    public function invalidate(): Void {
        this.content.dispose();
    }

    public function count(): Int {
        return this.content.triCount() >> 1;
    }

    public override function onRemove(): Void {
        this.content.dispose();
        super.onRemove();
    }

    public function setDefaultColor(rgb: Int, alpha: Float = 1.0): Void {
        this.curColor.x = (rgb >> 16 & 255) / 255.0;
        this.curColor.y = (rgb >> 8 & 255) / 255.0;
        this.curColor.z = (rgb & 255) / 255.0;
        this.curColor.w = alpha;
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        this.drawWith(ctx, this);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        var content2: h2d.TileGroup.TileLayerContent = this.content;
        if (content2.buffer == null || content2.buffer.isDisposed()) {
            content2.alloc(h3d.Engine.CURRENT);
        }
    }

    public function drawWith(ctx: h2d.RenderContext, obj: h2d.Drawable): Void {
        var min: Int;
        var max: Int = this.content.triCount();
        if (max == 0) {
            return;
        }
        if (!ctx.beginDrawObject(obj, this.tile.innerTex)) {
            return;
        }
        if (this.rangeMin < 0) {
            min = 0;
        } else {
            min = this.rangeMin * 2;
        }
        if (this.rangeMax > 0 && this.rangeMax < max * 2) {
            max = this.rangeMax * 2;
        }
        this.content.doRender(ctx.engine, min, max - min);
    }
}

@:native("h2d._TileGroup.TileLayerContent")
class TileLayerContent extends hxd.impl.Serializable.Primitive {
    public var tmp: Array<Single>;
    public var xMin: Float;
    public var yMin: Float;
    public var xMax: Float;
    public var yMax: Float;

    public function new() {
        this.clear();
    }

    public function clear(): Void {
        var arrayBytes_Single: Array<Single> = new Array<Single>();
        if (0 < 0 && arrayBytes_Single.length < 0) {
            var var7: Single = 0.0;
            arrayBytes_Single[0 - 1] = var7;
        }
        this.tmp = arrayBytes_Single;
        if (this.buffer != null) {
            this.buffer.dispose();
        }
        this.buffer = null;
        this.xMin = Math.POSITIVE_INFINITY;
        this.yMin = Math.POSITIVE_INFINITY;
        this.xMax = Math.NEGATIVE_INFINITY;
        this.yMax = Math.NEGATIVE_INFINITY;
    }

    public function isEmpty(): Bool {
        return this.triCount() == 0;
    }

    public function triCount(): Int {
        if (this.buffer == null) {
            return this.tmp.length >> 4;
        }
        return this.buffer.totalVertices() >> 1;
    }

    public function add(x: Int, y: Int, r: Float, g: Float, b: Float, a: Float, t: h2d.Tile): Void {
        var sx: Int = x + t.dx;
        var sy: Int = y + t.dy;
        this.tmp.push(sx);
        this.tmp.push(sy);
        this.tmp.push(t.u);
        this.tmp.push(t.v);
        this.tmp.push(r);
        this.tmp.push(g);
        this.tmp.push(b);
        this.tmp.push(a);
        this.tmp.push(sx + t.width);
        this.tmp.push(sy);
        this.tmp.push(t.u2);
        this.tmp.push(t.v);
        this.tmp.push(r);
        this.tmp.push(g);
        this.tmp.push(b);
        this.tmp.push(a);
        this.tmp.push(sx);
        this.tmp.push(sy + t.height);
        this.tmp.push(t.u);
        this.tmp.push(t.v2);
        this.tmp.push(r);
        this.tmp.push(g);
        this.tmp.push(b);
        this.tmp.push(a);
        this.tmp.push(sx + t.width);
        this.tmp.push(sy + t.height);
        this.tmp.push(t.u2);
        this.tmp.push(t.v2);
        this.tmp.push(r);
        this.tmp.push(g);
        this.tmp.push(b);
        this.tmp.push(a);
        x += t.dx;
        y += t.dy;
        if (x < this.xMin) {
            this.xMin = x;
        }
        if (y < this.yMin) {
            this.yMin = y;
        }
        x += t.width;
        y += t.height;
        if (this.xMax < x) {
            this.xMax = x;
        }
        if (this.yMax < y) {
            this.yMax = y;
        }
    }

    public function addTransform(x: Int, y: Int, sx: Float, sy: Float, r: Float, c: h3d.Vector, t: h2d.Tile): Void {
        var ca: Float = Math.cos(r);
        var sa: Float = Math.sin(r);
        var hx: Int = t.width;
        var hy: Int = t.height;
        var dx: Float = t.dx * sx;
        var dy: Float = t.dy * sy;
        var px: Float = dx * ca - dy * sa + x;
        var py: Float = dy * ca + dx * sa + y;
        this.tmp.push(px);
        this.tmp.push(py);
        this.tmp.push(t.u);
        this.tmp.push(t.v);
        this.tmp.push(c.x);
        this.tmp.push(c.y);
        this.tmp.push(c.z);
        this.tmp.push(c.w);
        if (px < this.xMin) {
            this.xMin = px;
        }
        if (py < this.yMin) {
            this.yMin = py;
        }
        if (this.xMax < px) {
            this.xMax = px;
        }
        if (this.yMax < py) {
            this.yMax = py;
        }
        dx = (t.dx + hx) * sx;
        dy = t.dy * sy;
        px = dx * ca - dy * sa + x;
        py = dy * ca + dx * sa + y;
        this.tmp.push(px);
        this.tmp.push(py);
        this.tmp.push(t.u2);
        this.tmp.push(t.v);
        this.tmp.push(c.x);
        this.tmp.push(c.y);
        this.tmp.push(c.z);
        this.tmp.push(c.w);
        if (px < this.xMin) {
            this.xMin = px;
        }
        if (py < this.yMin) {
            this.yMin = py;
        }
        if (this.xMax < px) {
            this.xMax = px;
        }
        if (this.yMax < py) {
            this.yMax = py;
        }
        dx = t.dx * sx;
        dy = (t.dy + hy) * sy;
        px = dx * ca - dy * sa + x;
        py = dy * ca + dx * sa + y;
        this.tmp.push(px);
        this.tmp.push(py);
        this.tmp.push(t.u);
        this.tmp.push(t.v2);
        this.tmp.push(c.x);
        this.tmp.push(c.y);
        this.tmp.push(c.z);
        this.tmp.push(c.w);
        if (px < this.xMin) {
            this.xMin = px;
        }
        if (py < this.yMin) {
            this.yMin = py;
        }
        if (this.xMax < px) {
            this.xMax = px;
        }
        if (this.yMax < py) {
            this.yMax = py;
        }
        dx = (t.dx + hx) * sx;
        dy = (t.dy + hy) * sy;
        px = dx * ca - dy * sa + x;
        py = dy * ca + dx * sa + y;
        this.tmp.push(px);
        this.tmp.push(py);
        this.tmp.push(t.u2);
        this.tmp.push(t.v2);
        this.tmp.push(c.x);
        this.tmp.push(c.y);
        this.tmp.push(c.z);
        this.tmp.push(c.w);
        if (px < this.xMin) {
            this.xMin = px;
        }
        if (py < this.yMin) {
            this.yMin = py;
        }
        if (this.xMax < px) {
            this.xMax = px;
        }
        if (this.yMax < py) {
            this.yMax = py;
        }
    }

    public override function alloc(engine: h3d.Engine): Void {
        if (this.tmp == null) {
            this.clear();
        }
        if (this.tmp.length > 0) {
            this.buffer = h3d.Buffer.ofFloats(this.tmp, 8, [h3d.BufferFlag.Quads, h3d.BufferFlag.RawFormat], null);
        }
    }

    public function doRender(engine: h3d.Engine, min: Int, len: Int): Void {
        if (this.buffer == null || this.buffer.isDisposed()) {
            this.alloc(h3d.Engine.CURRENT);
        }
        if (this.buffer != null) {
            engine.renderBuffer(this.buffer, engine.mem.quadIndexes, 2, min, len);
        }
    }
}

class ScaleGrid extends h2d.TileGroup {
    public var borderWidth: Int;
    public var borderHeight: Int;
    public var width: Int;
    public var height: Int;
    public var tileBorders: Bool;

    public function new(tile: h2d.Tile, borderW: Int, borderH: Int, parent: h2d.Object<Dynamic>) {
        super(tile, parent);
        this.set_borderWidth(borderW);
        this.set_borderHeight(borderH);
        this.set_width(tile.width);
        this.set_height(tile.height);
    }

    public function set_width(w: Int): Int {
        this.width = w;
        super.clear();
        return w;
    }

    public function set_height(h: Int): Int {
        this.height = h;
        super.clear();
        return h;
    }

    public function set_borderWidth(w: Int): Int {
        this.borderWidth = w;
        super.clear();
        return w;
    }

    public function set_borderHeight(h: Int): Int {
        this.borderHeight = h;
        super.clear();
        return h;
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        if (this.content.isEmpty()) {
            this.updateContent();
        }
        super.getBoundsRec(relativeTo, out, forSize);
    }

    public function updateContent(): Void {
        var t: h2d.Tile;
        var content6: h2d.TileGroup.TileLayerContent;
        var curColor10: h3d.Vector;
        var sub6: h2d.Tile;
        var w2: Float;
        var content7: h2d.TileGroup.TileLayerContent;
        var var165: Int;
        var curColor11: h3d.Vector;
        var sub7: h2d.Tile;
        var content8: h2d.TileGroup.TileLayerContent;
        var curColor12: h3d.Vector;
        var sub8: h2d.Tile;
        var content9: h2d.TileGroup.TileLayerContent;
        var var202: Int;
        var curColor13: h3d.Vector;
        var sub9: h2d.Tile;
        var content10: h2d.TileGroup.TileLayerContent;
        var curColor14: h3d.Vector;
        var sub10: h2d.Tile;
        var w3: Float;
        var content11: h2d.TileGroup.TileLayerContent;
        var var239: Int;
        var curColor15: h3d.Vector;
        var sub11: h2d.Tile;
        var content12: h2d.TileGroup.TileLayerContent;
        var curColor16: h3d.Vector;
        var sub12: h2d.Tile;
        var content13: h2d.TileGroup.TileLayerContent;
        var var276: Int;
        var curColor17: h3d.Vector;
        var sub13: h2d.Tile;
        var bw: Int = this.borderWidth;
        var bh: Int = this.borderHeight;
        var content2: h2d.TileGroup.TileLayerContent = this.content;
        var curColor2: h3d.Vector = this.curColor;
        var sub2: h2d.Tile = this.tile.sub(0, 0, bw, bh);
        content2.add(0, 0, curColor2.x, curColor2.y, curColor2.z, curColor2.w, sub2);
        var content3: h2d.TileGroup.TileLayerContent = this.content;
        var var37: Int = this.width - bw;
        var curColor3: h3d.Vector = this.curColor;
        var sub3: h2d.Tile = this.tile.sub(this.tile.width - bw, 0, bw, bh);
        content3.add(var37, 0, curColor3.x, curColor3.y, curColor3.z, curColor3.w, sub3);
        var content4: h2d.TileGroup.TileLayerContent = this.content;
        var var52: Int = this.height - bh;
        var curColor4: h3d.Vector = this.curColor;
        var sub4: h2d.Tile = this.tile.sub(0, this.tile.height - bh, bw, bh);
        content4.add(0, var52, curColor4.x, curColor4.y, curColor4.z, curColor4.w, sub4);
        var content5: h2d.TileGroup.TileLayerContent = this.content;
        var var69: Int = this.width - bw;
        var var71: Int = this.height - bh;
        var curColor5: h3d.Vector = this.curColor;
        var sub5: h2d.Tile = this.tile.sub(this.tile.width - bw, this.tile.height - bh, bw, bh);
        content5.add(var69, var71, curColor5.x, curColor5.y, curColor5.z, curColor5.w, sub5);
        var sizeX: Int = this.tile.width - bw * 2;
        var sizeY: Int = this.tile.height - bh * 2;
        if (!this.tileBorders) {
            var w: Int = this.width - bw * 2;
            var h: Int = this.height - bh * 2;
            t = this.tile.sub(bw, 0, sizeX, bh);
            t.scaleToSize(w, bh);
            var curColor6: h3d.Vector = this.curColor;
            this.content.add(bw, 0, curColor6.x, curColor6.y, curColor6.z, curColor6.w, t);
            var t1: h2d.Tile = this.tile.sub(bw, this.tile.height - bh, sizeX, bh);
            t1.scaleToSize(w, bh);
            var curColor7: h3d.Vector = this.curColor;
            this.content.add(bw, h + bh, curColor7.x, curColor7.y, curColor7.z, curColor7.w, t1);
            var t2: h2d.Tile = this.tile.sub(0, bh, bw, sizeY);
            t2.scaleToSize(bw, h);
            var curColor8: h3d.Vector = this.curColor;
            this.content.add(0, bh, curColor8.x, curColor8.y, curColor8.z, curColor8.w, t2);
            t2 = this.tile.sub(this.tile.width - bw, bh, bw, sizeY);
            t2.scaleToSize(bw, h);
            var curColor9: h3d.Vector = this.curColor;
            this.content.add(w + bw, bh, curColor9.x, curColor9.y, curColor9.z, curColor9.w, t2);
        } else {
            var rw: Int = Std.int((this.width - bw * 2) / sizeX);
            for (x in 0...rw) {
                content6 = this.content;
                curColor10 = this.curColor;
                sub6 = this.tile.sub(bw, 0, sizeX, bh);
                w2 = curColor10.w;
                content6.add(bw + x * sizeX, 0, curColor10.x, curColor10.y, curColor10.z, curColor10.w, sub6);
                content7 = this.content;
                var165 = this.height - bh;
                curColor11 = this.curColor;
                sub7 = this.tile.sub(bw, this.tile.height - bh, sizeX, bh);
                content7.add(bw + x * sizeX, var165, curColor11.x, curColor11.y, curColor11.z, curColor11.w, sub7);
            }
            var var184: Int = this.width - bw * 2 - rw * sizeX;
            if (var184 > 0) {
                content8 = this.content;
                curColor12 = this.curColor;
                sub8 = this.tile.sub(bw, 0, var184, bh);
                content8.add(bw + rw * sizeX, 0, curColor12.x, curColor12.y, curColor12.z, curColor12.w, sub8);
                content9 = this.content;
                var202 = this.height - bh;
                curColor13 = this.curColor;
                sub9 = this.tile.sub(bw, this.tile.height - bh, var184, bh);
                content9.add(bw + rw * sizeX, var202, curColor13.x, curColor13.y, curColor13.z, curColor13.w, sub9);
            }
            var rh: Int = Std.int((this.height - bh * 2) / sizeY);
            for (y in 0...rh) {
                content10 = this.content;
                curColor14 = this.curColor;
                sub10 = this.tile.sub(0, bh, bw, sizeY);
                w3 = curColor14.w;
                content10.add(0, bh + y * sizeY, curColor14.x, curColor14.y, curColor14.z, curColor14.w, sub10);
                content11 = this.content;
                var239 = this.width - bw;
                curColor15 = this.curColor;
                sub11 = this.tile.sub(this.tile.width - bw, bh, bw, sizeY);
                content11.add(var239, bh + y * sizeY, curColor15.x, curColor15.y, curColor15.z, curColor15.w, sub11);
            }
            var var258: Int = this.height - bh * 2 - rh * sizeY;
            if (var258 > 0) {
                content12 = this.content;
                curColor16 = this.curColor;
                sub12 = this.tile.sub(0, bh, bw, var258);
                content12.add(0, bh + rh * sizeY, curColor16.x, curColor16.y, curColor16.z, curColor16.w, sub12);
                content13 = this.content;
                var276 = this.width - bw;
                curColor17 = this.curColor;
                sub13 = this.tile.sub(this.tile.width - bw, bh, bw, var258);
                content13.add(var276, bh + rh * sizeY, curColor17.x, curColor17.y, curColor17.z, curColor17.w, sub13);
            }
        }
        t = this.tile.sub(bw, bh, sizeX, sizeY);
        t.scaleToSize(this.width - bw * 2, this.height - bh * 2);
        var curColor18: h3d.Vector = this.curColor;
        this.content.add(bw, bh, curColor18.x, curColor18.y, curColor18.z, curColor18.w, t);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        if (this.content.isEmpty()) {
            this.content.dispose();
            this.updateContent();
        }
        super.sync(ctx);
    }
}
