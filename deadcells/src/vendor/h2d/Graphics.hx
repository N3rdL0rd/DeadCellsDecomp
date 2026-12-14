package h2d;

class Graphics extends h2d.Drawable {
    public static var EARCUT: h2d.Graphics.Earcut = null;

    public var content: GraphicsContent;
    public var tmpPoints: Array<GPoint>;
    public var pindex: Int;
    public var curR: Float;
    public var curG: Float;
    public var curB: Float;
    public var curA: Float;
    public var lineSize: Float;
    public var lineR: Float;
    public var lineG: Float;
    public var lineB: Float;
    public var lineA: Float;
    public var doFill: Bool;
    public var xMin: Float;
    public var yMin: Float;
    public var xMax: Float;
    public var yMax: Float;
    public var ma: Float;
    public var mb: Float;
    public var mc: Float;
    public var md: Float;
    public var mx: Float;
    public var my: Float;
    public var tile: h2d.Tile;
    public var bevel: Float;

    public function new(parent: h2d.Object<Dynamic>) {
        this.bevel = 0.25;
        this.my = 0.0;
        this.mx = 0.0;
        this.md = 1.0;
        this.mc = 0.0;
        this.mb = 0.0;
        this.ma = 1.0;
        super(parent);
        this.content = new GraphicsContent();
        this.tile = h2d.Tile.fromColor(16777215, null, null, null, null);
        this.clear();
    }

    public override function onRemove(): Void {
        super.onRemove();
        this.clear();
    }

    public function clear(): Void {
        this.content.clear();
        this.tmpPoints = ([] : Array<GPoint>);
        this.pindex = 0;
        this.lineSize = 0.0;
        this.xMin = Math.POSITIVE_INFINITY;
        this.yMin = Math.POSITIVE_INFINITY;
        this.yMax = Math.NEGATIVE_INFINITY;
        this.xMax = Math.NEGATIVE_INFINITY;
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        super.getBoundsRec(relativeTo, out, forSize);
        if (this.tile != null) {
            super.addBounds(relativeTo, out, this.xMin, this.yMin, this.xMax - this.xMin, this.yMax - this.yMin);
        }
    }

    public function isConvex(points: Array<GPoint>): Bool {
        var p1: GPoint;
        var p2: GPoint;
        var p3: GPoint;
        var s: Bool;
        var first: Bool = true;
        var sign: Bool = false;
        var pointsLength: Int = points.length;
        for (i in 0...pointsLength) {
            p1 = points[i];
            p2 = points[((i + 1) : Int) % (points.length : Int)];
            p3 = points[((i + 2) : Int) % (points.length : Int)];
            s = (p2.x - p1.x) * (p3.y - p1.y) - (p2.y - p1.y) * (p3.x - p1.x) > 0.0;
            if (first) {
                first = false;
                sign = s;
            } else {
                if (sign != s) {
                    return false;
                }
            }
        }
        return true;
    }

    public function flushLine(start: Int): Void {
        var next: GPoint;
        var pY: Float;
        var nx1: Float;
        var prevX: Float;
        var ny1: Float;
        var ns1: Float;
        var pY2: Float;
        var nx2: Float;
        var pX: Float;
        var ny2: Float;
        var ns2: Float;
        var nx: Float;
        var ny: Float;
        var var120: Float;
        var ns: Float;
        var size: Float;
        var d: Float;
        var nny: Float;
        var content2: GraphicsContent;
        var var134: Float;
        var pR: Float;
        var pG: Float;
        var pB: Float;
        var pA: Float;
        var content3: GraphicsContent;
        var var163: Float;
        var pR2: Float;
        var pG3: Float;
        var pB3: Float;
        var pA3: Float;
        var pnext: Int;
        var n0x: Float;
        var n0y: Float;
        var sign: Float;
        var nnx: Float;
        var content4: GraphicsContent;
        var var249: Float;
        var pR3: Float;
        var pG2: Float;
        var pB2: Float;
        var pA2: Float;
        var content5: GraphicsContent;
        var var280: Float;
        var pR4: Float;
        var pG4: Float;
        var pB4: Float;
        var pA4: Float;
        var content6: GraphicsContent;
        var var315: Float;
        var pR5: Float;
        var pG5: Float;
        var pB5: Float;
        var pA5: Float;
        var content7: GraphicsContent;
        var var383: Float;
        var pR6: Float;
        var pG6: Float;
        var pB6: Float;
        var pA6: Float;
        var content8: GraphicsContent;
        var var418: Float;
        var pR7: Float;
        var pG7: Float;
        var pB7: Float;
        var pA7: Float;
        var content9: GraphicsContent;
        var var453: Float;
        var pR8: Float;
        var pG8: Float;
        var pB8: Float;
        var pA8: Float;
        var pts: Array<GPoint> = cast this.tmpPoints;
        var last: Int = pts.length - 1;
        var prev: GPoint = pts[last];
        var p: GPoint = pts[0];
        var closed: Bool = p.x == prev.x && p.y == prev.y;
        var count: Int = pts.length;
        if (!closed) {
            var prevLast: GPoint = pts[last - 1];
            if (prevLast == null) {
                prevLast = p;
            }
            pts.push(new GPoint(prev.x * 2.0 - prevLast.x, prev.y * 2.0 - prevLast.y, 0.0, 0.0, 0.0, 0.0));
            var pNext: GPoint = pts[1];
            if (pNext == null) {
                pNext = p;
            }
            prev = new GPoint(p.x * 2.0 - pNext.x, p.y * 2.0 - pNext.y, 0.0, 0.0, 0.0, 0.0);
        } else {
            if (p != prev) {
                count--;
                last--;
                prev = pts[last];
            }
        }
        for (i in 0...count) {
            next = pts[((i + 1) : Int) % (pts.length : Int)];
            pY = p.y;
            nx1 = prev.y - p.y;
            prevX = prev.x;
            ny1 = p.x - prev.x;
            ns1 = 1.0 / Math.sqrt(nx1 * nx1 + ny1 * ny1);
            pY2 = p.y;
            nx2 = p.y - next.y;
            pX = p.x;
            ny2 = next.x - p.x;
            ns2 = 1.0 / Math.sqrt(nx2 * nx2 + ny2 * ny2);
            nx = nx1 * ns1 + nx2 * ns2;
            ny = ny1 * ns1 + ny2 * ns2;
            var120 = Math.sqrt(nx * nx + ny * ny);
            ns = 1.0 / var120;
            nx *= ns;
            ny *= ns;
            size = nx * nx1 * ns1 + ny * ny1 * ns1;
            if (size < 0.1) {
                size = 0.1;
            }
            d = this.lineSize * 0.5 / size;
            nx *= d;
            nny = nx;
            ny *= d;
            if (this.bevel < size) {
                content2 = this.content;
                var134 = p.y + ny;
                pR = p.r;
                pG = p.g;
                pB = p.b;
                pA = p.a;
                content2.tmp.push(p.x + nx);
                content2.tmp.push(var134);
                content2.tmp.push((0 : Single));
                content2.tmp.push((0 : Single));
                content2.tmp.push(pR);
                content2.tmp.push(pG);
                content2.tmp.push(pB);
                content2.tmp.push(pA);
                content3 = this.content;
                var163 = p.y - ny;
                pR2 = p.r;
                pG3 = p.g;
                pB3 = p.b;
                pA3 = p.a;
                content3.tmp.push(p.x - nx);
                content3.tmp.push(var163);
                content3.tmp.push((0 : Single));
                content3.tmp.push((0 : Single));
                content3.tmp.push(pR2);
                content3.tmp.push(pG3);
                content3.tmp.push(pB3);
                content3.tmp.push(pA3);
                if (i == last) {
                    pnext = start;
                } else {
                    pnext = this.pindex + 2;
                }
                if (i < count - 1 || closed) {
                    this.content.index.push(this.pindex);
                    this.content.index.push(this.pindex + 1);
                    this.content.index.push(pnext);
                    this.content.index.push(this.pindex + 1);
                    this.content.index.push(pnext);
                    this.content.index.push(pnext + 1);
                }
                this.pindex += 2;
            } else {
                n0x = next.x - p.x;
                n0y = next.y - p.y;
                sign = n0x * nx + n0y * ny;
                nnx = -ny;
                size = nnx * nx1 * ns1 + nx * ny1 * ns1;
                d = this.lineSize * 0.5 / size;
                nnx *= d;
                nny = nx * d;
                if (i == last) {
                    pnext = start;
                } else {
                    pnext = this.pindex + 3;
                }
                if (sign > 0.0) {
                    content4 = this.content;
                    var249 = p.y + ny;
                    pR3 = p.r;
                    pG2 = p.g;
                    pB2 = p.b;
                    pA2 = p.a;
                    content4.tmp.push(p.x + nx);
                    content4.tmp.push(var249);
                    content4.tmp.push((0 : Single));
                    content4.tmp.push((0 : Single));
                    content4.tmp.push(pR3);
                    content4.tmp.push(pG2);
                    content4.tmp.push(pB2);
                    content4.tmp.push(pA2);
                    content5 = this.content;
                    var280 = p.y - nny;
                    pR4 = p.r;
                    pG4 = p.g;
                    pB4 = p.b;
                    pA4 = p.a;
                    content5.tmp.push(p.x - nnx);
                    content5.tmp.push(var280);
                    content5.tmp.push((0 : Single));
                    content5.tmp.push((0 : Single));
                    content5.tmp.push(pR4);
                    content5.tmp.push(pG4);
                    content5.tmp.push(pB4);
                    content5.tmp.push(pA4);
                    content6 = this.content;
                    var315 = p.y + nny;
                    pR5 = p.r;
                    pG5 = p.g;
                    pB5 = p.b;
                    pA5 = p.a;
                    content6.tmp.push(p.x + nnx);
                    content6.tmp.push(var315);
                    content6.tmp.push((0 : Single));
                    content6.tmp.push((0 : Single));
                    content6.tmp.push(pR5);
                    content6.tmp.push(pG5);
                    content6.tmp.push(pB5);
                    content6.tmp.push(pA5);
                    this.content.index.push(this.pindex);
                    this.content.index.push(pnext);
                    this.content.index.push(this.pindex + 2);
                    this.content.index.push(this.pindex + 2);
                    this.content.index.push(pnext);
                    this.content.index.push(pnext + 1);
                } else {
                    content7 = this.content;
                    var383 = p.y + nny;
                    pR6 = p.r;
                    pG6 = p.g;
                    pB6 = p.b;
                    pA6 = p.a;
                    content7.tmp.push(p.x + nnx);
                    content7.tmp.push(var383);
                    content7.tmp.push((0 : Single));
                    content7.tmp.push((0 : Single));
                    content7.tmp.push(pR6);
                    content7.tmp.push(pG6);
                    content7.tmp.push(pB6);
                    content7.tmp.push(pA6);
                    content8 = this.content;
                    var418 = p.y - ny;
                    pR7 = p.r;
                    pG7 = p.g;
                    pB7 = p.b;
                    pA7 = p.a;
                    content8.tmp.push(p.x - nx);
                    content8.tmp.push(var418);
                    content8.tmp.push((0 : Single));
                    content8.tmp.push((0 : Single));
                    content8.tmp.push(pR7);
                    content8.tmp.push(pG7);
                    content8.tmp.push(pB7);
                    content8.tmp.push(pA7);
                    content9 = this.content;
                    var453 = p.y - nny;
                    pR8 = p.r;
                    pG8 = p.g;
                    pB8 = p.b;
                    pA8 = p.a;
                    content9.tmp.push(p.x - nnx);
                    content9.tmp.push(var453);
                    content9.tmp.push((0 : Single));
                    content9.tmp.push((0 : Single));
                    content9.tmp.push(pR8);
                    content9.tmp.push(pG8);
                    content9.tmp.push(pB8);
                    content9.tmp.push(pA8);
                    this.content.index.push(this.pindex + 1);
                    this.content.index.push(pnext);
                    this.content.index.push(this.pindex + 2);
                    this.content.index.push(this.pindex + 1);
                    this.content.index.push(pnext);
                    this.content.index.push(pnext + 1);
                }
                this.content.index.push(this.pindex);
                this.content.index.push(this.pindex + 1);
                this.content.index.push(this.pindex + 2);
                this.pindex += 3;
            }
            prev = p;
            p = next;
        }
    }

    public function flushFill(i0: Int): Void {
        var var15: Bool;
        if (this.tmpPoints.length < 3) {
            return;
        }
        var pts: Array<GPoint> = cast this.tmpPoints;
        var p0: GPoint = pts[0];
        var p1: GPoint = pts[pts.length - 1];
        var last: GPoint = null;
        var var36: Float = p0.x - p1.x;
        if ((var36 < 0.0 ? -var36 : var36) < 1e-09) {
            var var41: Float = p0.y - p1.y;
            var15 = (var41 < 0.0 ? -var41 : var41) < 1e-09;
        } else {
            var15 = false;
        }
        if (var15) {
            last = pts.pop();
        }
        if (this.isConvex(pts)) {
            var var48: Int = pts.length - 1;
            for (i in 1...var48) {
                this.content.index.push(i0);
                this.content.index.push(i0 + i);
                this.content.index.push(i0 + i + 1);
            }
        } else {
            var ear: h2d.Graphics.Earcut = h2d.Graphics.EARCUT;
            if (ear == null) {
                ear = new h2d.Graphics.Earcut();
                h2d.Graphics.EARCUT = ear;
            }
            for (i in ear.triangulate_h2d__Graphics_GPoint(pts, null)) {
                this.content.index.push(i + i0);
            }
        }
        if (last != null) {
            pts.push(last);
        }
    }

    public function flush(): Void {
        if (this.tmpPoints.length == 0) {
            return;
        }
        if (this.doFill) {
            this.flushFill(this.pindex);
            this.pindex += this.tmpPoints.length;
            if (this.content.next()) {
                this.pindex = 0;
            }
        }
        if (this.lineSize > 0.0) {
            this.flushLine(this.pindex);
            if (this.content.next()) {
                this.pindex = 0;
            }
        }
        this.tmpPoints = ([] : Array<GPoint>);
    }

    public function beginFill(color: Int = 0, alpha: Float = 1.0): Void {
        this.flush();
        this.curA = alpha;
        this.curR = (color >> 16 & 255) / 255.0;
        this.curG = (color >> 8 & 255) / 255.0;
        this.curB = (color & 255) / 255.0;
        this.doFill = true;
    }

    public function lineStyle(size: Float = 0.0, color: Int = 0, alpha: Float = 1.0): Void {
        this.flush();
        this.lineSize = size;
        this.lineA = alpha;
        this.lineR = (color >> 16 & 255) / 255.0;
        this.lineG = (color >> 8 & 255) / 255.0;
        this.lineB = (color & 255) / 255.0;
    }

    public function endFill(): Void {
        this.flush();
        this.doFill = false;
    }

    public function drawRect(x: Float, y: Float, w: Float, h: Float): Void {
        this.flush();
        this.addVertex(x, y, this.curR, this.curG, this.curB, this.curA, x * this.ma + y * this.mc + this.mx, x * this.mb + y * this.md + this.my);
        var var6: Float = x + w;
        this.addVertex(var6, y, this.curR, this.curG, this.curB, this.curA, var6 * this.ma + y * this.mc + this.mx, var6 * this.mb + y * this.md + this.my);
        var var41: Float = x + w;
        var var7: Float = y + h;
        this.addVertex(var41, var7, this.curR, this.curG, this.curB, this.curA, var41 * this.ma + var7 * this.mc + this.mx, var41 * this.mb + var7 * this.md + this.my);
        var var54: Float = y + h;
        this.addVertex(x, var54, this.curR, this.curG, this.curB, this.curA, x * this.ma + var54 * this.mc + this.mx, x * this.mb + var54 * this.md + this.my);
        this.addVertex(x, y, this.curR, this.curG, this.curB, this.curA, x * this.ma + y * this.mc + this.mx, x * this.mb + y * this.md + this.my);
        this.flush();
    }

    public function drawCircle(cx: Float, cy: Float, radius: Float, nsegments: Int = 0): Void {
        var a: Float;
        var var38: Float;
        var var40: Float;
        var var19: Float;
        this.flush();
        if (nsegments == 0) {
            var var28: Float = radius * 3.14 * 2.0 / 4.0;
            nsegments = Math.ceil((var28 < 0.0 ? -var28 : var28));
        }
        if (nsegments < 3) {
            nsegments = 3;
        }
        var angle: Float = 6.283185307179586 / nsegments;
        var var35: Int = nsegments + 1;
        for (i in 0...var35) {
            a = i * angle;
            var38 = cx + Math.cos(a) * radius;
            var40 = cy + Math.sin(a) * radius;
            var19 = var38 * this.ma;
            var19 += var40 * this.mc;
            var19 += this.mx;
            this.addVertex(var38, var40, this.curR, this.curG, this.curB, this.curA, var19, var38 * this.mb + var40 * this.md + this.my);
        }
        this.flush();
    }

    public function addVertex(x: Float, y: Float, r: Float, g: Float, b: Float, a: Float, u: Float = 0.0, v: Float = 0.0): Void {
        if (x < this.xMin) {
            this.xMin = x;
        }
        if (y < this.yMin) {
            this.yMin = y;
        }
        if (this.xMax < x) {
            this.xMax = x;
        }
        if (this.yMax < y) {
            this.yMax = y;
        }
        if (this.doFill) {
            var content2: GraphicsContent = this.content;
            content2.tmp.push(x);
            content2.tmp.push(y);
            content2.tmp.push(u);
            content2.tmp.push(v);
            content2.tmp.push(r);
            content2.tmp.push(g);
            content2.tmp.push(b);
            content2.tmp.push(a);
        }
        this.tmpPoints.push(new GPoint(x, y, this.lineR, this.lineG, this.lineB, this.lineA));
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        if (!ctx.beginDrawObject(this, this.tile.innerTex)) {
            return;
        }
        this.content.render(ctx.engine);
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        this.flush();
        var content2: GraphicsContent = this.content;
        if (content2.buffer == null || content2.buffer.isDisposed()) {
            content2.alloc(h3d.Engine.CURRENT);
        }
    }
}

private class GPoint {
    public var x: Float;
    public var y: Float;
    public var r: Float;
    public var g: Float;
    public var b: Float;
    public var a: Float;

    public function new(x: Float, y: Float, r: Float, g: Float, b: Float, a: Float) {
        this.x = x;
        this.y = y;
        this.r = r;
        this.g = g;
        this.b = b;
        this.a = a;
    }
}

private class GraphicsContent extends hxd.impl.Serializable.Primitive {
    public var tmp: Array<Single>;
    public var index: Array<hl.UI16>;
    public var buffers: Array<{ var buf: Array<Single>; var ibuf: h3d.Indexes; var idx: Array<hl.UI16>; var vbuf: h3d.Buffer; }>;

    public function new() {
        this.buffers = ([] : Array<{ var buf: Array<Single>; var ibuf: h3d.Indexes; var idx: Array<hl.UI16>; var vbuf: h3d.Buffer; }>);
    }

    public function next(): Bool {
        var nvect: Int = this.tmp.length >> 3;
        if (nvect < 32768) {
            return false;
        }
        this.buffers.push(cast { buf: this.tmp, idx: this.index, vbuf: null, ibuf: null });
        var arrayBytes_Single: Array<Single> = new Array<Single>();
        if (0 < 0 && arrayBytes_Single.length < 0) {
            var var14: Single = 0.0;
            arrayBytes_Single[0 - 1] = var14;
        }
        this.tmp = arrayBytes_Single;
        var arrayBytes_hl_UI16: Array<hl.UI16> = new Array<hl.UI16>();
        if (0 < 0 && arrayBytes_hl_UI16.length < 0) {
            arrayBytes_hl_UI16[0 - 1] = 0;
        }
        this.index = arrayBytes_hl_UI16;
        super.dispose();
        return true;
    }

    public override function alloc(engine: h3d.Engine): Void {
        if (this.index.length <= 0) {
            return;
        }
        this.buffer = h3d.Buffer.ofFloats(this.tmp, 8, [h3d.BufferFlag.RawFormat], null);
        this.indexes = h3d.Indexes.alloc(this.index);
        for (b in this.buffers) {
            if (b.vbuf == null || b.vbuf.isDisposed()) {
                b.vbuf = h3d.Buffer.ofFloats(b.buf, 8, [h3d.BufferFlag.RawFormat], null);
            }
            if (b.ibuf != null && !b.ibuf.isDisposed()) {
                continue;
            }
            b.ibuf = h3d.Indexes.alloc(b.idx);
        }
    }

    public override function render(engine: h3d.Engine): Void {
        if (this.index.length <= 0) {
            return;
        }
        if (this.buffer == null || this.buffer.isDisposed()) {
            this.alloc(h3d.Engine.CURRENT);
        }
        for (b in this.buffers) {
            engine.renderIndexed(b.vbuf, b.ibuf);
        }
        super.render(engine);
    }

    public override function dispose(): Void {
        for (b in this.buffers) {
            if (b.vbuf != null) {
                b.vbuf.dispose();
            }
            if (b.ibuf != null) {
                b.ibuf.dispose();
            }
            b.vbuf = null;
            b.ibuf = null;
        }
        super.dispose();
    }

    public function clear(): Void {
        this.dispose();
        var arrayBytes_Single: Array<Single> = new Array<Single>();
        if (0 < 0 && arrayBytes_Single.length < 0) {
            var var7: Single = 0.0;
            arrayBytes_Single[0 - 1] = var7;
        }
        this.tmp = arrayBytes_Single;
        var arrayBytes_hl_UI16: Array<hl.UI16> = new Array<hl.UI16>();
        if (0 < 0 && arrayBytes_hl_UI16.length < 0) {
            arrayBytes_hl_UI16[0 - 1] = 0;
        }
        this.index = arrayBytes_hl_UI16;
        this.buffers = ([] : Array<{ var buf: Array<Single>; var ibuf: h3d.Indexes; var idx: Array<hl.UI16>; var vbuf: h3d.Buffer; }>);
    }
}

@:native("hxd.earcut.Earcut")
class Earcut {
    public var triangles: Array<Int>;
    public var cache: hxd.earcut.Earcut.EarNode;
    public var allocated: hxd.earcut.Earcut.EarNode;
    public var minX: Float;
    public var minY: Float;
    public var size: Float;
    public var hasSize: Bool;

    public function new() {
    }

    public function triangulate_h2d__Graphics_GPoint(points: Array<GPoint>, holes: Array<Int>): Array<Int> {
        var outerLen: Int;
        var hasHoles: Bool = holes != null && holes.length > 0;
        if (hasHoles) {
            outerLen = holes[0];
        } else {
            outerLen = points.length;
        }
        if (outerLen < 3) {
            return ([] : Array<Int>);
        }
        var root: hxd.earcut.Earcut.EarNode = this.setLinkedList_triangulate_T((cast points : Array<Dynamic>), 0, outerLen, true);
        if (holes != null) {
            root = this.eliminateHoles_triangulate_T((cast points : Array<Dynamic>), holes, root);
        }
        return this.triangulateNode(root, points.length > 80);
    }

    public function eliminateHoles_triangulate_T<T>(points: Array<T>, holes: Array<Int>, root: hxd.earcut.Earcut.EarNode): hxd.earcut.Earcut.EarNode {
        var s: Int;
        var e: Int;
        var node: hxd.earcut.Earcut.EarNode;
        var var21: ((Dynamic, Dynamic) -> Int);
        var rootNext: hxd.earcut.Earcut.EarNode;
        var queue: Array<hxd.earcut.Earcut.EarNode> = ([] : Array<hxd.earcut.Earcut.EarNode>);
        var holesLength: Int = holes.length;
        for (i in 0...holesLength) {
            s = holes[i];
            if (i == holes.length - 1) {
                e = points.length;
            } else {
                e = holes[i + 1];
            }
            node = this.setLinkedList_eliminateHoles_T(points, s, e, false);
            if (node == node.next) {
                node.steiner = true;
            }
            queue.push(this.getLeftmost(node));
        }
        var compareX2: ((hxd.earcut.Earcut.EarNode, hxd.earcut.Earcut.EarNode) -> Int) = this.compareX;
        var21 = compareX2;
        queue.sort(var21);
        for (q in queue) {
            this.eliminateHole(q, root);
            rootNext = root.next;
            root = this.filterPoints(root, root.next);
        }
        return root;
    }

    public function setLinkedList_eliminateHoles_T(points: Array<Dynamic>, start: Int, end: Int, clockwise: Bool): hxd.earcut.Earcut.EarNode {
        var i: Int;
        var dyn: Dynamic;
        var x2: Float;
        var pointsDyn: Dynamic;
        var x3: Float;
        var var28: Float;
        var y3: Float;
        var pointsDyn2: Dynamic;
        var y2: Float;
        var p: Dynamic;
        var pX: Float;
        var pY: Float;
        var var23: hxd.earcut.Earcut.EarNode;
        var earNode2: hxd.earcut.Earcut.EarNode;
        var pX2: Float;
        var pY2: Float;
        var var55: hxd.earcut.Earcut.EarNode;
        var earNode3: hxd.earcut.Earcut.EarNode;
        var sum: Float = 0.0;
        var j: Int = end - 1;
        for (i in start...end) {
            dyn = points[j];
            x2 = dyn.x;
            pointsDyn = points[i];
            x3 = pointsDyn.x;
            var28 = x2 - pointsDyn.x;
            y3 = (points[i] : Dynamic).y;
            pointsDyn2 = points[j];
            y2 = pointsDyn2.y;
            sum += var28 * (y3 + pointsDyn2.y);
            j = i;
        }
        var var18: hxd.earcut.Earcut.EarNode = this.cache;
        if (var18 == null) {
            var earNode: hxd.earcut.Earcut.EarNode = new hxd.earcut.Earcut.EarNode();
            var18 = earNode;
            earNode.allocNext = this.allocated;
            this.allocated = earNode;
        } else {
            this.cache = var18.next;
        }
        var18.i = -1;
        var18.z = -1;
        var18.x = 0.0;
        var18.y = 0.0;
        var18.next = null;
        var18.prev = null;
        var18.steiner = false;
        var18.prevZ = null;
        var18.nextZ = null;
        if (null != null) {
            null.next = var18;
        }
        var node: hxd.earcut.Earcut.EarNode = var18;
        var first: hxd.earcut.Earcut.EarNode = node;
        if (clockwise == (sum > 0.0)) {
            for (i in start...end) {
                p = points[i];
                pX = p.x;
                pY = p.y;
                var23 = this.cache;
                if (var23 == null) {
                    earNode2 = new hxd.earcut.Earcut.EarNode();
                    var23 = earNode2;
                    earNode2.allocNext = this.allocated;
                    this.allocated = earNode2;
                } else {
                    this.cache = var23.next;
                }
                var23.i = i;
                var23.z = -1;
                var23.x = pX;
                var23.y = pY;
                var23.next = null;
                var23.prev = node;
                var23.steiner = false;
                var23.prevZ = null;
                var23.nextZ = null;
                if (node != null) {
                    node.next = var23;
                }
                node = var23;
            }
        } else {
            i = end - 1;
            while (i >= start) {
                p = points[i];
                pX2 = p.x;
                pY2 = p.y;
                var55 = this.cache;
                if (var55 == null) {
                    earNode3 = new hxd.earcut.Earcut.EarNode();
                    var55 = earNode3;
                    earNode3.allocNext = this.allocated;
                    this.allocated = earNode3;
                } else {
                    this.cache = var55.next;
                }
                var55.i = i;
                var55.z = -1;
                var55.x = pX2;
                var55.y = pY2;
                var55.next = null;
                var55.prev = node;
                var55.steiner = false;
                var55.prevZ = null;
                var55.nextZ = null;
                if (node != null) {
                    node.next = var55;
                }
                node = var55;
                i--;
            }
        }
        node.next = first.next;
        node.next.prev = node;
        return node;
    }

    public function setLinkedList_triangulate_T<T>(points: Array<T>, start: Int, end: Int, clockwise: Bool): hxd.earcut.Earcut.EarNode {
        var i: Int;
        var dyn: Dynamic;
        var x2: Float;
        var pointsDyn: Dynamic;
        var x3: Float;
        var var28: Float;
        var y3: Float;
        var pointsDyn2: Dynamic;
        var y2: Float;
        var p: Dynamic;
        var pX: Float;
        var pY: Float;
        var var23: hxd.earcut.Earcut.EarNode;
        var earNode2: hxd.earcut.Earcut.EarNode;
        var pX2: Float;
        var pY2: Float;
        var var55: hxd.earcut.Earcut.EarNode;
        var earNode3: hxd.earcut.Earcut.EarNode;
        var sum: Float = 0.0;
        var j: Int = end - 1;
        for (i in start...end) {
            dyn = points[j];
            x2 = dyn.x;
            pointsDyn = points[i];
            x3 = pointsDyn.x;
            var28 = x2 - pointsDyn.x;
            y3 = (points[i] : Dynamic).y;
            pointsDyn2 = points[j];
            y2 = pointsDyn2.y;
            sum += var28 * (y3 + pointsDyn2.y);
            j = i;
        }
        var var18: hxd.earcut.Earcut.EarNode = this.cache;
        if (var18 == null) {
            var earNode: hxd.earcut.Earcut.EarNode = new hxd.earcut.Earcut.EarNode();
            var18 = earNode;
            earNode.allocNext = this.allocated;
            this.allocated = earNode;
        } else {
            this.cache = var18.next;
        }
        var18.i = -1;
        var18.z = -1;
        var18.x = 0.0;
        var18.y = 0.0;
        var18.next = null;
        var18.prev = null;
        var18.steiner = false;
        var18.prevZ = null;
        var18.nextZ = null;
        if (null != null) {
            null.next = var18;
        }
        var node: hxd.earcut.Earcut.EarNode = var18;
        var first: hxd.earcut.Earcut.EarNode = node;
        if (clockwise == (sum > 0.0)) {
            for (i in start...end) {
                p = points[i];
                pX = p.x;
                pY = p.y;
                var23 = this.cache;
                if (var23 == null) {
                    earNode2 = new hxd.earcut.Earcut.EarNode();
                    var23 = earNode2;
                    earNode2.allocNext = this.allocated;
                    this.allocated = earNode2;
                } else {
                    this.cache = var23.next;
                }
                var23.i = i;
                var23.z = -1;
                var23.x = pX;
                var23.y = pY;
                var23.next = null;
                var23.prev = node;
                var23.steiner = false;
                var23.prevZ = null;
                var23.nextZ = null;
                if (node != null) {
                    node.next = var23;
                }
                node = var23;
            }
        } else {
            i = end - 1;
            while (i >= start) {
                p = points[i];
                pX2 = p.x;
                pY2 = p.y;
                var55 = this.cache;
                if (var55 == null) {
                    earNode3 = new hxd.earcut.Earcut.EarNode();
                    var55 = earNode3;
                    earNode3.allocNext = this.allocated;
                    this.allocated = earNode3;
                } else {
                    this.cache = var55.next;
                }
                var55.i = i;
                var55.z = -1;
                var55.x = pX2;
                var55.y = pY2;
                var55.next = null;
                var55.prev = node;
                var55.steiner = false;
                var55.prevZ = null;
                var55.nextZ = null;
                if (node != null) {
                    node.next = var55;
                }
                node = var55;
                i--;
            }
        }
        node.next = first.next;
        node.next.prev = node;
        return node;
    }

    public function triangulateNode(root: hxd.earcut.Earcut.EarNode, useZOrder: Bool): Array<Int> {
        var x: Float;
        var y: Float;
        var var24: Float;
        this.triangles = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        var filterPoints2: hxd.earcut.Earcut.EarNode = this.filterPoints(root, null);
        root = filterPoints2;
        if (useZOrder && root != null) {
            var maxX: Float = filterPoints2.x;
            this.minX = maxX;
            var maxY: Float = filterPoints2.y;
            this.minY = maxY;
            var p: hxd.earcut.Earcut.EarNode = filterPoints2.next;
            while (p != root) {
                x = p.x;
                y = p.y;
                if (x < this.minX) {
                    this.minX = x;
                }
                if (y < this.minY) {
                    this.minY = y;
                }
                if (maxX < x) {
                    maxX = x;
                }
                if (maxY < y) {
                    maxY = y;
                }
                p = p.next;
            }
            var var12: Float = maxX - this.minX;
            var minY2: Float = this.minY;
            var var23: Float = maxY - minY2;
            if (var12 < maxY - minY2) {
                var24 = var23;
            } else {
                var24 = var12;
            }
            this.size = var24;
            this.hasSize = true;
        } else {
            this.hasSize = false;
        }
        this.earcutLinked(root);
        var result: Array<Int> = this.triangles;
        this.triangles = null;
        var n: hxd.earcut.Earcut.EarNode = this.allocated;
        if (this.cache != null) {
            while (n != this.cache) {
                n = n.allocNext;
            }
            n = n.allocNext;
        }
        while (n != null) {
            n.next = this.cache;
            this.cache = n;
            n = n.allocNext;
        }
        return result;
    }

    public function eliminateHole(hole: hxd.earcut.Earcut.EarNode, root: hxd.earcut.Earcut.EarNode): Void {
        root = this.findHoleBridge(hole, root);
        if (root != null) {
            var b: hxd.earcut.Earcut.EarNode = this.splitPolygon(root, hole);
            this.filterPoints(b, b.next);
        }
    }

    public function findHoleBridge(hole: hxd.earcut.Earcut.EarNode, root: hxd.earcut.Earcut.EarNode): hxd.earcut.Earcut.EarNode {
        var var41: hxd.earcut.Earcut.EarNode;
        var var49: Float;
        var var17: Float;
        var var20: Bool;
        var var26: Bool;
        var pPrev2: hxd.earcut.Earcut.EarNode;
        var pPrev: hxd.earcut.Earcut.EarNode;
        var pNext2: hxd.earcut.Earcut.EarNode;
        var p: hxd.earcut.Earcut.EarNode = root;
        var hx: Float = hole.x;
        var hy: Float = hole.y;
        var qx: Float = Math.NEGATIVE_INFINITY;
        var m: hxd.earcut.Earcut.EarNode = null;
        while (true) {
            if (p.y >= hy && hy >= p.next.y) {
                var x: Float = p.x + (hy - p.y) * (p.next.x - p.x) / (p.next.y - p.y);
                if (hx >= x && qx < x) {
                    qx = x;
                    if (p.x < p.next.x) {
                        var41 = p;
                    } else {
                        var41 = p.next;
                    }
                    m = var41;
                }
            }
            var pNext: hxd.earcut.Earcut.EarNode = p.next;
            p = p.next;
            if (p == root) {
                break;
            }
        }
        if (m == null) {
            return null;
        }
        var stop: hxd.earcut.Earcut.EarNode = m;
        var tanMin: Float = Math.POSITIVE_INFINITY;
        p = m.next;
        while (p != stop) {
            if (hx >= p.x && p.x >= m.x) {
                if (hy < m.y) {
                    var49 = hx;
                } else {
                    var49 = qx;
                }
                var mX: Float = m.x;
                var mY: Float = m.y;
                if (hy < m.y) {
                    var17 = qx;
                } else {
                    var17 = hx;
                }
                var pX: Float = p.x;
                var pY: Float = p.y;
                var20 = (var17 - pX) * (hy - pY) - (var49 - pX) * (hy - pY) >= 0.0 && (var49 - pX) * (mY - pY) - (mX - pX) * (hy - pY) >= 0.0 && (mX - pX) * (hy - pY) - (var17 - pX) * (mY - pY) >= 0.0;
            } else {
                var20 = false;
            }
            if (var20) {
                var var75: Float = hy - p.y;
                var tan: Float = (var75 < 0.0 ? -var75 : var75) / (hx - p.x);
                if (!(tan < tanMin) && (tan != tanMin || !(m.x < p.x))) {
                    var26 = false;
                } else {
                    pPrev2 = p.prev;
                    if ((p.y - pPrev2.y) * (p.next.x - p.x) - (p.x - pPrev2.x) * (p.next.y - p.y) < 0.0) {
                        if ((hole.y - p.y) * (p.next.x - hole.x) - (hole.x - p.x) * (p.next.y - hole.y) >= 0.0) {
                            pPrev = p.prev;
                            var26 = (pPrev.y - p.y) * (hole.x - pPrev.x) - (pPrev.x - p.x) * (hole.y - pPrev.y) >= 0.0;
                        } else {
                            var26 = false;
                        }
                    } else {
                        if (!((hole.y - p.y) * (p.prev.x - hole.x) - (hole.x - p.x) * (p.prev.y - hole.y) < 0.0)) {
                            pNext2 = p.next;
                            var26 = (pNext2.y - p.y) * (hole.x - pNext2.x) - (pNext2.x - p.x) * (hole.y - pNext2.y) < 0.0;
                        } else {
                            var26 = true;
                        }
                    }
                }
                if (var26) {
                    m = p;
                    tanMin = tan;
                }
            }
            p = p.next;
        }
        return m;
    }

    public function getLeftmost(node: hxd.earcut.Earcut.EarNode): hxd.earcut.Earcut.EarNode {
        var p: hxd.earcut.Earcut.EarNode = node;
        var leftmost: hxd.earcut.Earcut.EarNode = node;
        while (true) {
            if (p.x < leftmost.x) {
                leftmost = p;
            }
            var pNext: hxd.earcut.Earcut.EarNode = p.next;
            p = p.next;
            if (p == node) {
                break;
            }
        }
        return leftmost;
    }

    public function compareX(a: hxd.earcut.Earcut.EarNode, b: hxd.earcut.Earcut.EarNode): Int {
        return (a.x - b.x > 0.0 ? 1 : -1);
    }

    public function filterPoints(start: hxd.earcut.Earcut.EarNode, end: hxd.earcut.Earcut.EarNode): hxd.earcut.Earcut.EarNode {
        var again: Bool;
        var var11: Bool;
        var pPrev: hxd.earcut.Earcut.EarNode;
        var pNext2: hxd.earcut.Earcut.EarNode;
        var var41: hxd.earcut.Earcut.EarNode;
        if (start == null) {
            return start;
        }
        if (end == null) {
            end = start;
        }
        var p: hxd.earcut.Earcut.EarNode = start;
        while (true) {
            again = false;
            if (!p.steiner) {
                var pNext: hxd.earcut.Earcut.EarNode = p.next;
                if (p.x == pNext.x && p.y == pNext.y) {
                    var11 = true;
                } else {
                    pPrev = p.prev;
                    pNext2 = p.next;
                    var11 = (p.y - pPrev.y) * (pNext2.x - p.x) - (p.x - pPrev.x) * (pNext2.y - p.y) == 0.0;
                }
            } else {
                var11 = false;
            }
            if (var11) {
                var pNext3: hxd.earcut.Earcut.EarNode = p.next;
                var pPrev2: hxd.earcut.Earcut.EarNode = p.prev;
                pNext3.prev = p.prev;
                var pPrev3: hxd.earcut.Earcut.EarNode = p.prev;
                var pNext4: hxd.earcut.Earcut.EarNode = p.next;
                pPrev3.next = p.next;
                if (p.prevZ != null) {
                    p.prevZ.nextZ = p.nextZ;
                }
                if (p.nextZ != null) {
                    p.nextZ.prevZ = p.prevZ;
                }
                var41 = p.prev;
                end = var41;
                p = end;
                if (end == end.next) {
                    return null;
                }
                again = true;
            } else {
                var41 = p.next;
                p = var41;
            }
            if (!again && var41 == end) {
                break;
            }
        }
        return end;
    }

    public function earcutLinked(ear: hxd.earcut.Earcut.EarNode, pass: Int = 0): Void {
        var var16: Bool;
        if (ear == null) {
            return;
        }
        if (pass == 0 && this.hasSize) {
            this.indexCurve(ear);
        }
        var stop: hxd.earcut.Earcut.EarNode = ear;
        while (ear.prev != ear.next) {
            var prev: hxd.earcut.Earcut.EarNode = ear.prev;
            var next: hxd.earcut.Earcut.EarNode = ear.next;
            if (this.hasSize) {
                var16 = this.isEarHashed(ear);
            } else {
                var16 = this.isEar(ear);
            }
            if (var16) {
                this.triangles.push(prev.i);
                var earI: Int = ear.i;
                this.triangles.push(ear.i);
                this.triangles.push(next.i);
                var earNext: hxd.earcut.Earcut.EarNode = ear.next;
                var earPrev: hxd.earcut.Earcut.EarNode = ear.prev;
                earNext.prev = ear.prev;
                var earPrev2: hxd.earcut.Earcut.EarNode = ear.prev;
                var earNext2: hxd.earcut.Earcut.EarNode = ear.next;
                earPrev2.next = ear.next;
                if (ear.prevZ != null) {
                    ear.prevZ.nextZ = ear.nextZ;
                }
                if (ear.nextZ != null) {
                    ear.nextZ.prevZ = ear.prevZ;
                }
                ear = next.next;
                stop = next.next;
            } else {
                ear = next;
                if (next == stop) {
                    switch (pass) {
                        case 0:
                            this.earcutLinked(this.filterPoints(next, null), 1);
                        case 1:
                            ear = this.cureLocalIntersections(next);
                            this.earcutLinked(ear, 2);
                        case 2:
                            this.splitEarcut(next);
                    }
                    break;
                }
            }
        }
    }

    public function isEar(ear: hxd.earcut.Earcut.EarNode): Bool {
        var var21: Bool;
        var a: hxd.earcut.Earcut.EarNode = ear.prev;
        var b: hxd.earcut.Earcut.EarNode = ear;
        var c: hxd.earcut.Earcut.EarNode = ear.next;
        if ((ear.y - a.y) * (c.x - ear.x) - (ear.x - a.x) * (c.y - ear.y) >= 0.0) {
            return false;
        }
        var p: hxd.earcut.Earcut.EarNode = ear.next.next;
        while (p != ear.prev) {
            var aX: Float = a.x;
            var aY: Float = a.y;
            var bX: Float = b.x;
            var bY: Float = b.y;
            var cX: Float = c.x;
            var cY: Float = c.y;
            var pX: Float = p.x;
            if ((cX - pX) * (aY - p.y) - (aX - pX) * (cY - p.y) >= 0.0 && (aX - pX) * (bY - p.y) - (bX - pX) * (aY - p.y) >= 0.0 && (bX - pX) * (cY - p.y) - (cX - pX) * (bY - p.y) >= 0.0) {
                var pPrev: hxd.earcut.Earcut.EarNode = p.prev;
                var pNext: hxd.earcut.Earcut.EarNode = p.next;
                var21 = (p.y - pPrev.y) * (pNext.x - p.x) - (p.x - pPrev.x) * (pNext.y - p.y) >= 0.0;
            } else {
                var21 = false;
            }
            if (var21) {
                return false;
            }
            p = p.next;
        }
        return true;
    }

    public function isEarHashed(ear: hxd.earcut.Earcut.EarNode): Bool {
        var minTX: Float;
        var minTY: Float;
        var maxTX: Float;
        var maxTY: Float;
        var var33: Bool;
        var var37: Bool;
        var var256: Bool;
        var var275: Bool;
        var a: hxd.earcut.Earcut.EarNode = ear.prev;
        var b: hxd.earcut.Earcut.EarNode = ear;
        var c: hxd.earcut.Earcut.EarNode = ear.next;
        if ((ear.y - a.y) * (c.x - ear.x) - (ear.x - a.x) * (c.y - ear.y) >= 0.0) {
            return false;
        }
        if (a.x < ear.x) {
            if (a.x < c.x) {
                minTX = a.x;
            } else {
                minTX = c.x;
            }
        } else {
            if (ear.x < c.x) {
                minTX = ear.x;
            } else {
                minTX = c.x;
            }
        }
        if (a.y < ear.y) {
            if (a.y < c.y) {
                minTY = a.y;
            } else {
                minTY = c.y;
            }
        } else {
            if (ear.y < c.y) {
                minTY = ear.y;
            } else {
                minTY = c.y;
            }
        }
        if (ear.x < a.x) {
            if (c.x < a.x) {
                maxTX = a.x;
            } else {
                maxTX = c.x;
            }
        } else {
            if (c.x < ear.x) {
                maxTX = ear.x;
            } else {
                maxTX = c.x;
            }
        }
        if (ear.y < a.y) {
            if (c.y < a.y) {
                maxTY = a.y;
            } else {
                maxTY = c.y;
            }
        } else {
            if (c.y < ear.y) {
                maxTY = ear.y;
            } else {
                maxTY = c.y;
            }
        }
        var var14: Int = Std.int(32767.0 * (minTX - this.minX) / this.size);
        var var16: Int = Std.int(32767.0 * (minTY - this.minY) / this.size);
        var var88: Int = var14 | var14 << 8 & 16711935 | (var14 | var14 << 8 & 16711935) << 4 & 252645135;
        var var93: Int = var88 | var88 << 2 & 858993459;
        var var99: Int = var93 | var93 << 1 & 1431655765;
        var var109: Int = var16 | var16 << 8 & 16711935 | (var16 | var16 << 8 & 16711935) << 4 & 252645135;
        var var114: Int = var109 | var109 << 2 & 858993459;
        var minZ: Int = var99 | (var114 | var114 << 1 & 1431655765) << 1;
        var var128: Int = Std.int(32767.0 * (maxTX - this.minX) / this.size);
        var var134: Int = Std.int(32767.0 * (maxTY - this.minY) / this.size);
        var var141: Int = var128 | var128 << 8 & 16711935 | (var128 | var128 << 8 & 16711935) << 4 & 252645135;
        var var146: Int = var141 | var141 << 2 & 858993459;
        var var152: Int = var146 | var146 << 1 & 1431655765;
        var var162: Int = var134 | var134 << 8 & 16711935 | (var134 | var134 << 8 & 16711935) << 4 & 252645135;
        var var167: Int = var162 | var162 << 2 & 858993459;
        var maxZ: Int = var152 | (var167 | var167 << 1 & 1431655765) << 1;
        var p: hxd.earcut.Earcut.EarNode = ear.nextZ;
        while (p != null) {
            if (maxZ < p.z) {
                break;
            }
            if (p != ear.prev && p != ear.next) {
                var aX: Float = a.x;
                var aY: Float = a.y;
                var bX: Float = b.x;
                var bY: Float = b.y;
                var cX: Float = c.x;
                var cY: Float = c.y;
                var pX: Float = p.x;
                var pY: Float = p.y;
                var33 = (cX - pX) * (aY - pY) - (aX - pX) * (cY - pY) >= 0.0 && (aX - pX) * (bY - pY) - (bX - pX) * (aY - pY) >= 0.0 && (bX - pX) * (cY - pY) - (cX - pX) * (bY - pY) >= 0.0;
            } else {
                var33 = false;
            }
            if (var33) {
                var pPrev: hxd.earcut.Earcut.EarNode = p.prev;
                var pNext: hxd.earcut.Earcut.EarNode = p.next;
                var37 = (p.y - pPrev.y) * (pNext.x - p.x) - (p.x - pPrev.x) * (pNext.y - p.y) >= 0.0;
            } else {
                var37 = false;
            }
            if (var37) {
                return false;
            }
            p = p.nextZ;
        }
        p = ear.prevZ;
        while (p != null) {
            if (p.z < minZ) {
                break;
            }
            if (p != ear.prev && p != ear.next) {
                var aX2: Float = a.x;
                var aY2: Float = a.y;
                var bX2: Float = b.x;
                var bY2: Float = b.y;
                var cX2: Float = c.x;
                var cY2: Float = c.y;
                var pX2: Float = p.x;
                var pY2: Float = p.y;
                var256 = (cX2 - pX2) * (aY2 - pY2) - (aX2 - pX2) * (cY2 - pY2) >= 0.0 && (aX2 - pX2) * (bY2 - pY2) - (bX2 - pX2) * (aY2 - pY2) >= 0.0 && (bX2 - pX2) * (cY2 - pY2) - (cX2 - pX2) * (bY2 - pY2) >= 0.0;
            } else {
                var256 = false;
            }
            if (var256) {
                var pPrev2: hxd.earcut.Earcut.EarNode = p.prev;
                var pNext2: hxd.earcut.Earcut.EarNode = p.next;
                var275 = (p.y - pPrev2.y) * (pNext2.x - p.x) - (p.x - pPrev2.x) * (pNext2.y - p.y) >= 0.0;
            } else {
                var275 = false;
            }
            if (var275) {
                return false;
            }
            p = p.prevZ;
        }
        return true;
    }

    public function cureLocalIntersections(start: hxd.earcut.Earcut.EarNode): hxd.earcut.Earcut.EarNode {
        var aPrev2: hxd.earcut.Earcut.EarNode;
        var var130: Bool;
        var aNext: hxd.earcut.Earcut.EarNode;
        var bPrev2: hxd.earcut.Earcut.EarNode;
        var var16: Bool;
        var bNext: hxd.earcut.Earcut.EarNode;
        var p: hxd.earcut.Earcut.EarNode = start;
        while (true) {
            var a: hxd.earcut.Earcut.EarNode = p.prev;
            var pNext: hxd.earcut.Earcut.EarNode = p.next;
            var b: hxd.earcut.Earcut.EarNode = p.next.next;
            var pNext2: hxd.earcut.Earcut.EarNode = p.next;
            var pY: Float = p.y;
            var var19: Float = p.y - a.y;
            var pX: Float = p.x;
            var var22: Float = var19 * (pNext2.x - p.x);
            var pX2: Float = p.x;
            var var25: Float = p.x - a.x;
            var pY2: Float = p.y;
            var var31: Bool = var22 - var25 * (pNext2.y - p.y) > 0.0;
            var pY3: Float = p.y;
            var var34: Float = p.y - a.y;
            var pX3: Float = p.x;
            var var38: Float = var34 * (b.x - p.x);
            var pX4: Float = p.x;
            var var41: Float = p.x - a.x;
            var pY4: Float = p.y;
            if (var31 != (var38 - var41 * (b.y - p.y) > 0.0) && ((b.y - pNext2.y) * (a.x - b.x) - (b.x - pNext2.x) * (a.y - b.y) > 0.0) != ((b.y - pNext2.y) * (p.x - b.x) - (b.x - pNext2.x) * (p.y - b.y) > 0.0)) {
                var aPrev: hxd.earcut.Earcut.EarNode = a.prev;
                if ((a.y - aPrev.y) * (a.next.x - a.x) - (a.x - aPrev.x) * (a.next.y - a.y) < 0.0) {
                    if ((b.y - a.y) * (a.next.x - b.x) - (b.x - a.x) * (a.next.y - b.y) >= 0.0) {
                        aPrev2 = a.prev;
                        var130 = (aPrev2.y - a.y) * (b.x - aPrev2.x) - (aPrev2.x - a.x) * (b.y - aPrev2.y) >= 0.0;
                    } else {
                        var130 = false;
                    }
                } else {
                    if (!((b.y - a.y) * (a.prev.x - b.x) - (b.x - a.x) * (a.prev.y - b.y) < 0.0)) {
                        aNext = a.next;
                        var130 = (aNext.y - a.y) * (b.x - aNext.x) - (aNext.x - a.x) * (b.y - aNext.y) < 0.0;
                    } else {
                        var130 = true;
                    }
                }
            } else {
                var130 = false;
            }
            if (var130) {
                var bPrev: hxd.earcut.Earcut.EarNode = b.prev;
                if ((b.y - bPrev.y) * (b.next.x - b.x) - (b.x - bPrev.x) * (b.next.y - b.y) < 0.0) {
                    if ((a.y - b.y) * (b.next.x - a.x) - (a.x - b.x) * (b.next.y - a.y) >= 0.0) {
                        bPrev2 = b.prev;
                        var16 = (bPrev2.y - b.y) * (a.x - bPrev2.x) - (bPrev2.x - b.x) * (a.y - bPrev2.y) >= 0.0;
                    } else {
                        var16 = false;
                    }
                } else {
                    if (!((a.y - b.y) * (b.prev.x - a.x) - (a.x - b.x) * (b.prev.y - a.y) < 0.0)) {
                        bNext = b.next;
                        var16 = (bNext.y - b.y) * (a.x - bNext.x) - (bNext.x - b.x) * (a.y - bNext.y) < 0.0;
                    } else {
                        var16 = true;
                    }
                }
            } else {
                var16 = false;
            }
            if (var16) {
                this.triangles.push(a.i);
                var pI: Int = p.i;
                this.triangles.push(p.i);
                this.triangles.push(b.i);
                var pNext3: hxd.earcut.Earcut.EarNode = p.next;
                var pPrev: hxd.earcut.Earcut.EarNode = p.prev;
                pNext3.prev = p.prev;
                var pPrev2: hxd.earcut.Earcut.EarNode = p.prev;
                var pNext4: hxd.earcut.Earcut.EarNode = p.next;
                pPrev2.next = p.next;
                if (p.prevZ != null) {
                    p.prevZ.nextZ = p.nextZ;
                }
                if (p.nextZ != null) {
                    p.nextZ.prevZ = p.prevZ;
                }
                var pNext5: hxd.earcut.Earcut.EarNode = p.next;
                pNext5.next.prev = pNext5.prev;
                pNext5.prev.next = pNext5.next;
                if (pNext5.prevZ != null) {
                    pNext5.prevZ.nextZ = pNext5.nextZ;
                }
                if (pNext5.nextZ != null) {
                    pNext5.nextZ.prevZ = pNext5.prevZ;
                }
                start = b;
                p = b;
            }
            var pNext6: hxd.earcut.Earcut.EarNode = p.next;
            p = p.next;
            if (p == start) {
                break;
            }
        }
        return p;
    }

    public function splitEarcut(start: hxd.earcut.Earcut.EarNode): Void {
        var a: hxd.earcut.Earcut.EarNode = start;
        while (true) {
            var aNext: hxd.earcut.Earcut.EarNode = a.next;
            var b: hxd.earcut.Earcut.EarNode = a.next.next;
            while (b != a.prev) {
                if (a.i != b.i && this.isValidDiagonal(a, b)) {
                    var c: hxd.earcut.Earcut.EarNode = this.splitPolygon(a, b);
                    var aNext2: hxd.earcut.Earcut.EarNode = a.next;
                    var filterPoints2: hxd.earcut.Earcut.EarNode = this.filterPoints(a, a.next);
                    a = filterPoints2;
                    var cNext: hxd.earcut.Earcut.EarNode = c.next;
                    var filterPoints3: hxd.earcut.Earcut.EarNode = this.filterPoints(c, c.next);
                    c = filterPoints3;
                    this.earcutLinked(a);
                    this.earcutLinked(c);
                    return;
                }
                b = b.next;
            }
            var aNext3: hxd.earcut.Earcut.EarNode = a.next;
            a = a.next;
            if (a == start) {
                break;
            }
        }
    }

    public function splitPolygon(a: hxd.earcut.Earcut.EarNode, b: hxd.earcut.Earcut.EarNode): hxd.earcut.Earcut.EarNode {
        var aI: Int = a.i;
        var aX: Float = a.x;
        var aY: Float = a.y;
        var a2: hxd.earcut.Earcut.EarNode = this.cache;
        if (a2 == null) {
            a2 = new hxd.earcut.Earcut.EarNode();
            a2.allocNext = this.allocated;
            this.allocated = a2;
        } else {
            this.cache = a2.next;
        }
        a2.i = aI;
        a2.z = -1;
        a2.x = aX;
        a2.y = aY;
        a2.next = null;
        a2.prev = null;
        a2.steiner = false;
        a2.prevZ = null;
        a2.nextZ = null;
        if (null != null) {
            null.next = a2;
        }
        var bI: Int = b.i;
        var bX: Float = b.x;
        var bY: Float = b.y;
        var b2: hxd.earcut.Earcut.EarNode = this.cache;
        if (b2 == null) {
            b2 = new hxd.earcut.Earcut.EarNode();
            b2.allocNext = this.allocated;
            this.allocated = b2;
        } else {
            this.cache = b2.next;
        }
        b2.i = bI;
        b2.z = -1;
        b2.x = bX;
        b2.y = bY;
        b2.next = null;
        b2.prev = null;
        b2.steiner = false;
        b2.prevZ = null;
        b2.nextZ = null;
        if (null != null) {
            null.next = b2;
        }
        var an: hxd.earcut.Earcut.EarNode = a.next;
        var bp: hxd.earcut.Earcut.EarNode = b.prev;
        a.next = b;
        b.prev = a;
        a2.next = an;
        an.prev = a2;
        b2.next = a2;
        a2.prev = b2;
        bp.next = b2;
        b2.prev = bp;
        return b2;
    }

    public function isValidDiagonal(a: hxd.earcut.Earcut.EarNode, b: hxd.earcut.Earcut.EarNode): Bool {
        var aPrev: hxd.earcut.Earcut.EarNode;
        var var14: Bool;
        var aNext: hxd.earcut.Earcut.EarNode;
        var bPrev2: hxd.earcut.Earcut.EarNode;
        var var15: Bool;
        var bNext: hxd.earcut.Earcut.EarNode;
        if (a.x == b.x && a.y == b.y) {
            return true;
        }
        if (a.next.i != b.i && a.prev.i != b.i && !this.intersectsPolygon(a, b)) {
            var aPrev2: hxd.earcut.Earcut.EarNode = a.prev;
            if ((a.y - aPrev2.y) * (a.next.x - a.x) - (a.x - aPrev2.x) * (a.next.y - a.y) < 0.0) {
                if ((b.y - a.y) * (a.next.x - b.x) - (b.x - a.x) * (a.next.y - b.y) >= 0.0) {
                    aPrev = a.prev;
                    var14 = (aPrev.y - a.y) * (b.x - aPrev.x) - (aPrev.x - a.x) * (b.y - aPrev.y) >= 0.0;
                } else {
                    var14 = false;
                }
            } else {
                if (!((b.y - a.y) * (a.prev.x - b.x) - (b.x - a.x) * (a.prev.y - b.y) < 0.0)) {
                    aNext = a.next;
                    var14 = (aNext.y - a.y) * (b.x - aNext.x) - (aNext.x - a.x) * (b.y - aNext.y) < 0.0;
                } else {
                    var14 = true;
                }
            }
        } else {
            var14 = false;
        }
        if (var14) {
            var bPrev: hxd.earcut.Earcut.EarNode = b.prev;
            if ((b.y - bPrev.y) * (b.next.x - b.x) - (b.x - bPrev.x) * (b.next.y - b.y) < 0.0) {
                if ((a.y - b.y) * (b.next.x - a.x) - (a.x - b.x) * (b.next.y - a.y) >= 0.0) {
                    bPrev2 = b.prev;
                    var15 = (bPrev2.y - b.y) * (a.x - bPrev2.x) - (bPrev2.x - b.x) * (a.y - bPrev2.y) >= 0.0;
                } else {
                    var15 = false;
                }
            } else {
                if (!((a.y - b.y) * (b.prev.x - a.x) - (a.x - b.x) * (b.prev.y - a.y) < 0.0)) {
                    bNext = b.next;
                    var15 = (bNext.y - b.y) * (a.x - bNext.x) - (bNext.x - b.x) * (a.y - bNext.y) < 0.0;
                } else {
                    var15 = true;
                }
            }
        } else {
            var15 = false;
        }
        if (var15) {
            return this.middleInside(a, b);
        }
        return false;
    }

    public function middleInside(a: hxd.earcut.Earcut.EarNode, b: hxd.earcut.Earcut.EarNode): Bool {
        var p: hxd.earcut.Earcut.EarNode = a;
        var inside: Bool = false;
        var px: Float = (a.x + b.x) / 2.0;
        var py: Float = (a.y + b.y) / 2.0;
        while (true) {
            var var20: Bool = p.y > py;
            var pNext: hxd.earcut.Earcut.EarNode = p.next;
            if (var20 != (p.next.y > py) && px < (p.next.x - p.x) * (py - p.y) / (p.next.y - p.y) + p.x) {
                inside = !inside;
            }
            var pNext2: hxd.earcut.Earcut.EarNode = p.next;
            p = p.next;
            if (p == a) {
                break;
            }
        }
        return inside;
    }

    public function intersectsPolygon(a: hxd.earcut.Earcut.EarNode, b: hxd.earcut.Earcut.EarNode): Bool {
        var var84: Bool;
        var p: hxd.earcut.Earcut.EarNode = a;
        while (true) {
            if (p.i != a.i && p.next.i != a.i && p.i != b.i && p.next.i != b.i) {
                var pNext: hxd.earcut.Earcut.EarNode = p.next;
                var84 = ((pNext.y - p.y) * (a.x - pNext.x) - (pNext.x - p.x) * (a.y - pNext.y) > 0.0) != ((pNext.y - p.y) * (b.x - pNext.x) - (pNext.x - p.x) * (b.y - pNext.y) > 0.0) && ((b.y - a.y) * (p.x - b.x) - (b.x - a.x) * (p.y - b.y) > 0.0) != ((b.y - a.y) * (pNext.x - b.x) - (b.x - a.x) * (pNext.y - b.y) > 0.0);
            } else {
                var84 = false;
            }
            if (var84) {
                return true;
            }
            var pNext2: hxd.earcut.Earcut.EarNode = p.next;
            p = p.next;
            if (p == a) {
                break;
            }
        }
        return false;
    }

    public function indexCurve(start: hxd.earcut.Earcut.EarNode): Void {
        var p: hxd.earcut.Earcut.EarNode = start;
        while (true) {
            if (p.z < 0) {
                var var21: Int = Std.int(32767.0 * (p.x - this.minX) / this.size);
                var var27: Int = Std.int(32767.0 * (p.y - this.minY) / this.size);
                var var34: Int = var21 | var21 << 8 & 16711935 | (var21 | var21 << 8 & 16711935) << 4 & 252645135;
                var var37: Int = var34 | var34 << 2;
                var var45: Int = var37 & 858993459 | (var37 & 858993459) << 1 & 1431655765;
                var var55: Int = var27 | var27 << 8 & 16711935 | (var27 | var27 << 8 & 16711935) << 4 & 252645135;
                var var58: Int = var55 | var55 << 2;
                p.z = var45 | (var58 & 858993459 | (var58 & 858993459) << 1 & 1431655765) << 1;
            }
            var pPrev: hxd.earcut.Earcut.EarNode = p.prev;
            p.prevZ = p.prev;
            var pNext2: hxd.earcut.Earcut.EarNode = p.next;
            p.nextZ = p.next;
            var pNext: hxd.earcut.Earcut.EarNode = p.next;
            p = p.next;
            if (p == start) {
                break;
            }
        }
        p.prevZ.nextZ = null;
        p.prevZ = null;
        this.sortLinked(p);
    }

    public function sortLinked(list: hxd.earcut.Earcut.EarNode): hxd.earcut.Earcut.EarNode {
        var numMerges: Int;
        var e: hxd.earcut.Earcut.EarNode;
        var pNextZ2: hxd.earcut.Earcut.EarNode;
        var qNextZ3: hxd.earcut.Earcut.EarNode;
        var pNextZ: hxd.earcut.Earcut.EarNode;
        var inSize: Int = 1;
        while (true) {
            var p: hxd.earcut.Earcut.EarNode = list;
            list = null;
            var tail: hxd.earcut.Earcut.EarNode = null;
            numMerges = 0;
            while (p != null) {
                numMerges++;
                var q: hxd.earcut.Earcut.EarNode = p;
                var pSize: Int = 0;
                var i: Int = 0;
                while (i < inSize) {
                    i++;
                    pSize++;
                    var qNextZ: hxd.earcut.Earcut.EarNode = q.nextZ;
                    q = q.nextZ;
                    if (q == null) {
                        break;
                    }
                }
                var qSize: Int = inSize;
                while (pSize > 0 || qSize > 0 && q != null) {
                    if (pSize == 0) {
                        e = q;
                        var qNextZ2: hxd.earcut.Earcut.EarNode = q.nextZ;
                        q = q.nextZ;
                        qSize--;
                    } else {
                        if (qSize != 0 && q != null) {
                            if (q.z >= p.z) {
                                e = p;
                                pNextZ2 = p.nextZ;
                                p = p.nextZ;
                                pSize--;
                            } else {
                                e = q;
                                qNextZ3 = q.nextZ;
                                q = q.nextZ;
                                qSize--;
                            }
                        } else {
                            e = p;
                            pNextZ = p.nextZ;
                            p = p.nextZ;
                            pSize--;
                        }
                    }
                    if (tail != null) {
                        tail.nextZ = e;
                    } else {
                        list = e;
                    }
                    e.prevZ = tail;
                    tail = e;
                }
                p = q;
            }
            tail.nextZ = null;
            inSize *= 2;
            if (numMerges <= 1) {
                break;
            }
        }
        return list;
    }
}
