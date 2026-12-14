package h2d;

class SpriteBatch extends h2d.Drawable {
    public var tile: h2d.Tile;
    public var hasRotationScale: Bool;
    public var hasUpdate: Bool;
    public var first: h2d.SpriteBatch.BatchElement;
    public var last: h2d.SpriteBatch.BatchElement;
    public var tmpBuf: Array<Single>;
    public var buffer: h3d.Buffer;
    public var bufferVertices: Int;

    public function new(t: h2d.Tile, parent: h2d.Object<Dynamic>) {
        super(parent);
        this.tile = t;
    }

    public function add(e: h2d.SpriteBatch.BatchElement, before: Bool = false): h2d.SpriteBatch.BatchElement {
        e.batch = this;
        if (this.first == null) {
            this.last = e;
            this.first = e;
            e.prev = e.next = null;
        } else {
            if (before) {
                e.prev = null;
                e.next = this.first;
                this.first.prev = e;
                this.first = e;
            } else {
                this.last.next = e;
                e.prev = this.last;
                e.next = null;
                this.last = e;
            }
        }
        return e;
    }

    public function alloc(t: h2d.Tile): h2d.SpriteBatch.BatchElement {
        var batchElement: h2d.SpriteBatch.BatchElement = new h2d.SpriteBatch.BatchElement(t);
        return this.add(batchElement);
    }

    public function delete(e: h2d.SpriteBatch.BatchElement): Void {
        if (e.prev == null) {
            if (this.first == e) {
                this.first = e.next;
            }
        } else {
            e.prev.next = e.next;
        }
        if (e.next == null) {
            if (this.last == e) {
                this.last = e.prev;
            }
        } else {
            e.next.prev = e.prev;
        }
        e.batch = null;
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        var eUpdate: Bool;
        super.sync(ctx);
        if (this.hasUpdate) {
            var e: h2d.SpriteBatch.BatchElement = this.first;
            while (e != null) {
                eUpdate = e.update(ctx.elapsedTime);
                if (!eUpdate) {
                    e.remove();
                }
                e = e.next;
            }
        }
        this.flush();
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        super.getBoundsRec(relativeTo, out, forSize);
        var e: h2d.SpriteBatch.BatchElement = this.first;
        while (e != null) {
            var t: h2d.Tile = e.t;
            if (this.hasRotationScale) {
                var ca: Float = Math.cos(e.rotation);
                var sa: Float = Math.sin(e.rotation);
                var hx: Int = t.width;
                var hy: Int = t.height;
                var px: Float = t.dx * e.scaleX;
                var py: Float = t.dy * e.scaleY;
                var x: Float = px * ca - py * sa + e.x;
                var y: Float = py * ca + px * sa + e.y;
                super.addBounds(relativeTo, out, x, y, 1e-10, 1e-10);
                var px1: Float = (t.dx + hx) * e.scaleX;
                var py1: Float = t.dy * e.scaleY;
                x = px1 * ca - py1 * sa + e.x;
                y = py1 * ca + px1 * sa + e.y;
                super.addBounds(relativeTo, out, x, y, 1e-10, 1e-10);
                px1 = t.dx * e.scaleX;
                py1 = (t.dy + hy) * e.scaleY;
                x = px1 * ca - py1 * sa + e.x;
                y = py1 * ca + px1 * sa + e.y;
                super.addBounds(relativeTo, out, x, y, 1e-10, 1e-10);
                px1 = (t.dx + hx) * e.scaleX;
                py1 = (t.dy + hy) * e.scaleY;
                x = px1 * ca - py1 * sa + e.x;
                y = py1 * ca + px1 * sa + e.y;
                super.addBounds(relativeTo, out, x, y, 1e-10, 1e-10);
            } else {
                super.addBounds(relativeTo, out, e.x + t.dx, e.y + t.dy, t.width, t.height);
            }
            e = e.next;
        }
    }

    public function flush(): Void {
        var var9: Single;
        var var55: Single;
        var ca: Float;
        var sa: Float;
        var hx: Int;
        var hy: Int;
        var px: Float;
        var py: Float;
        var var73: Int;
        var var28: Single;
        var var79: Int;
        var var85: Single;
        var var89: Int;
        var var93: Int;
        var var97: Int;
        var var101: Int;
        var var105: Int;
        var var109: Int;
        var px1: Float;
        var py1: Float;
        var var119: Int;
        var var124: Single;
        var var128: Int;
        var var134: Single;
        var var138: Int;
        var var142: Int;
        var var146: Int;
        var var150: Int;
        var var154: Int;
        var var158: Int;
        var var168: Int;
        var var173: Single;
        var var177: Int;
        var var183: Single;
        var var187: Int;
        var var191: Int;
        var var195: Int;
        var var199: Int;
        var var203: Int;
        var var207: Int;
        var var218: Int;
        var var223: Single;
        var var227: Int;
        var var233: Single;
        var var237: Int;
        var var241: Int;
        var var245: Int;
        var var249: Int;
        var var253: Int;
        var var257: Int;
        var var264: Float;
        var var268: Float;
        var var269: Int;
        var var273: Single;
        var var274: Int;
        var var278: Single;
        var var279: Int;
        var var283: Int;
        var var287: Int;
        var var291: Int;
        var var295: Int;
        var var299: Int;
        var var303: Int;
        var var309: Single;
        var var313: Int;
        var var317: Single;
        var var318: Int;
        var var322: Int;
        var var326: Int;
        var var330: Int;
        var var334: Int;
        var var338: Int;
        var var342: Int;
        var var346: Single;
        var var347: Int;
        var var353: Single;
        var var357: Int;
        var var361: Int;
        var var365: Int;
        var var369: Int;
        var var373: Int;
        var var377: Int;
        var var381: Int;
        var var387: Single;
        var var391: Int;
        var var397: Single;
        var var401: Int;
        var var405: Int;
        var var409: Int;
        var var413: Int;
        var var417: Int;
        var var421: Int;
        if (this.first == null) {
            this.bufferVertices = 0;
            return;
        }
        if (this.tmpBuf == null) {
            var arrayBytes_Single: Array<Single> = new Array<Single>();
            if (0 < 0 && arrayBytes_Single.length < 0) {
                var9 = 0.0;
                arrayBytes_Single[0 - 1] = var9;
            }
            this.tmpBuf = arrayBytes_Single;
        }
        var pos: Int = 0;
        var e: h2d.SpriteBatch.BatchElement = this.first;
        var tmp: Array<Single> = this.tmpBuf;
        while (e != null) {
            if (!e.visible) {
                e = e.next;
            } else {
                var t: h2d.Tile = e.t;
                if (tmp.length < pos + 32) {
                    var55 = 0.0;
                    tmp[pos + 32 - 1] = var55;
                }
                var eR: Float = e.r;
                var r: Single = e.r;
                var eG: Float = e.g;
                var g: Single = e.g;
                var eB: Float = e.b;
                var b: Single = e.b;
                var eA: Float = e.a;
                var a: Single = e.a;
                var u: Single = t.u;
                var v: Single = t.v;
                var u2: Single = t.u2;
                var v2: Single = t.v2;
                if (this.hasRotationScale) {
                    ca = Math.cos(e.rotation);
                    sa = Math.sin(e.rotation);
                    hx = t.width;
                    hy = t.height;
                    px = t.dx * e.scaleX;
                    py = t.dy * e.scaleY;
                    var73 = pos;
                    pos++;
                    var28 = px * ca - py * sa + e.x;
                    tmp[var73] = var28;
                    var79 = pos;
                    pos++;
                    var85 = py * ca + px * sa + e.y;
                    tmp[var79] = var85;
                    var89 = pos;
                    pos++;
                    tmp[var89] = u;
                    var93 = pos;
                    pos++;
                    tmp[var93] = v;
                    var97 = pos;
                    pos++;
                    tmp[var97] = r;
                    var101 = pos;
                    pos++;
                    tmp[var101] = g;
                    var105 = pos;
                    pos++;
                    tmp[var105] = b;
                    var109 = pos;
                    pos++;
                    tmp[var109] = a;
                    px1 = (t.dx + hx) * e.scaleX;
                    py1 = t.dy * e.scaleY;
                    var119 = pos;
                    pos++;
                    var124 = px1 * ca - py1 * sa + e.x;
                    tmp[var119] = var124;
                    var128 = pos;
                    pos++;
                    var134 = py1 * ca + px1 * sa + e.y;
                    tmp[var128] = var134;
                    var138 = pos;
                    pos++;
                    tmp[var138] = u2;
                    var142 = pos;
                    pos++;
                    tmp[var142] = v;
                    var146 = pos;
                    pos++;
                    tmp[var146] = r;
                    var150 = pos;
                    pos++;
                    tmp[var150] = g;
                    var154 = pos;
                    pos++;
                    tmp[var154] = b;
                    var158 = pos;
                    pos++;
                    tmp[var158] = a;
                    px1 = t.dx * e.scaleX;
                    py1 = (t.dy + hy) * e.scaleY;
                    var168 = pos;
                    pos++;
                    var173 = px1 * ca - py1 * sa + e.x;
                    tmp[var168] = var173;
                    var177 = pos;
                    pos++;
                    var183 = py1 * ca + px1 * sa + e.y;
                    tmp[var177] = var183;
                    var187 = pos;
                    pos++;
                    tmp[var187] = u;
                    var191 = pos;
                    pos++;
                    tmp[var191] = v2;
                    var195 = pos;
                    pos++;
                    tmp[var195] = r;
                    var199 = pos;
                    pos++;
                    tmp[var199] = g;
                    var203 = pos;
                    pos++;
                    tmp[var203] = b;
                    var207 = pos;
                    pos++;
                    tmp[var207] = a;
                    px1 = (t.dx + hx) * e.scaleX;
                    py1 = (t.dy + hy) * e.scaleY;
                    var218 = pos;
                    pos++;
                    var223 = px1 * ca - py1 * sa + e.x;
                    tmp[var218] = var223;
                    var227 = pos;
                    pos++;
                    var233 = py1 * ca + px1 * sa + e.y;
                    tmp[var227] = var233;
                    var237 = pos;
                    pos++;
                    tmp[var237] = u2;
                    var241 = pos;
                    pos++;
                    tmp[var241] = v2;
                    var245 = pos;
                    pos++;
                    tmp[var245] = r;
                    var249 = pos;
                    pos++;
                    tmp[var249] = g;
                    var253 = pos;
                    pos++;
                    tmp[var253] = b;
                    var257 = pos;
                    pos++;
                    tmp[var257] = a;
                } else {
                    var264 = e.x + t.dx;
                    var268 = e.y + t.dy;
                    var269 = pos;
                    pos++;
                    var273 = var264;
                    tmp[var269] = var273;
                    var274 = pos;
                    pos++;
                    var278 = var268;
                    tmp[var274] = var278;
                    var279 = pos;
                    pos++;
                    tmp[var279] = u;
                    var283 = pos;
                    pos++;
                    tmp[var283] = v;
                    var287 = pos;
                    pos++;
                    tmp[var287] = r;
                    var291 = pos;
                    pos++;
                    tmp[var291] = g;
                    var295 = pos;
                    pos++;
                    tmp[var295] = b;
                    var299 = pos;
                    pos++;
                    tmp[var299] = a;
                    var303 = pos;
                    pos++;
                    var309 = var264 + t.width + 0.1;
                    tmp[var303] = var309;
                    var313 = pos;
                    pos++;
                    var317 = var268;
                    tmp[var313] = var317;
                    var318 = pos;
                    pos++;
                    tmp[var318] = u2;
                    var322 = pos;
                    pos++;
                    tmp[var322] = v;
                    var326 = pos;
                    pos++;
                    tmp[var326] = r;
                    var330 = pos;
                    pos++;
                    tmp[var330] = g;
                    var334 = pos;
                    pos++;
                    tmp[var334] = b;
                    var338 = pos;
                    pos++;
                    tmp[var338] = a;
                    var342 = pos;
                    pos++;
                    var346 = var264;
                    tmp[var342] = var346;
                    var347 = pos;
                    pos++;
                    var353 = var268 + t.height + 0.1;
                    tmp[var347] = var353;
                    var357 = pos;
                    pos++;
                    tmp[var357] = u;
                    var361 = pos;
                    pos++;
                    tmp[var361] = v2;
                    var365 = pos;
                    pos++;
                    tmp[var365] = r;
                    var369 = pos;
                    pos++;
                    tmp[var369] = g;
                    var373 = pos;
                    pos++;
                    tmp[var373] = b;
                    var377 = pos;
                    pos++;
                    tmp[var377] = a;
                    var381 = pos;
                    pos++;
                    var387 = var264 + t.width + 0.1;
                    tmp[var381] = var387;
                    var391 = pos;
                    pos++;
                    var397 = var268 + t.height + 0.1;
                    tmp[var391] = var397;
                    var401 = pos;
                    pos++;
                    tmp[var401] = u2;
                    var405 = pos;
                    pos++;
                    tmp[var405] = v2;
                    var409 = pos;
                    pos++;
                    tmp[var409] = r;
                    var413 = pos;
                    pos++;
                    tmp[var413] = g;
                    var417 = pos;
                    pos++;
                    tmp[var417] = b;
                    var421 = pos;
                    pos++;
                    tmp[var421] = a;
                }
                e = e.next;
            }
        }
        this.bufferVertices = pos >> 3;
        if (this.buffer != null && !this.buffer.isDisposed()) {
            if (this.buffer.vertices >= this.bufferVertices) {
                this.buffer.uploadVector(this.tmpBuf, 0, this.bufferVertices);
                return;
            }
            this.buffer.dispose();
            this.buffer = null;
        }
        if (this.bufferVertices > 0) {
            this.buffer = h3d.Buffer.ofSubFloats(this.tmpBuf, 8, this.bufferVertices, [h3d.BufferFlag.Dynamic, h3d.BufferFlag.Quads, h3d.BufferFlag.RawFormat], null);
        }
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        this.drawWith(ctx, this);
    }

    public function drawWith(ctx: h2d.RenderContext, obj: h2d.Drawable): Void {
        if (this.first != null && this.buffer != null && !this.buffer.isDisposed() && this.bufferVertices != 0) {
            if (!ctx.beginDrawObject(obj, this.tile.innerTex)) {
                return;
            }
            var ctxEngine: h3d.Engine = ctx.engine;
            ctxEngine.renderBuffer(this.buffer, ctxEngine.mem.quadIndexes, 2, 0, this.bufferVertices >> 1);
            return;
        }
    }

    public override function onRemove(): Void {
        super.onRemove();
        if (this.buffer != null) {
            this.buffer.dispose();
            this.buffer = null;
        }
    }
}

class BatchElement {
    public var x: Float;
    public var y: Float;
    public var scaleX: Float;
    public var scaleY: Float;
    public var rotation: Float;
    public var r: Float;
    public var g: Float;
    public var b: Float;
    public var a: Float;
    public var t: h2d.Tile;
    public var visible: Bool;
    public var batch: h2d.SpriteBatch;
    public var prev: h2d.SpriteBatch.BatchElement;
    public var next: h2d.SpriteBatch.BatchElement;

    public function new(t: h2d.Tile) {
        this.x = 0.0;
        this.y = 0.0;
        this.r = 1.0;
        this.g = 1.0;
        this.b = 1.0;
        this.a = 1.0;
        this.rotation = 0.0;
        this.scaleX = this.scaleY = 1.0;
        this.visible = true;
        this.t = t;
    }

    public function update(et: Float): Bool {
        return true;
    }

    public function remove(): Void {
        if (this.batch != null) {
            this.batch.delete(this);
        }
    }
}
