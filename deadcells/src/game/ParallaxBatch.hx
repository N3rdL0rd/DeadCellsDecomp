// This file has been completely decompiled.
import libs.RandDeck;
import libs.heaps.slib.HSpriteBatch;

class ParallaxBatch extends HSpriteBatch {
    public var layers: Array<ParallaxLayer>;
    public var bounds: h2d.col.Bounds;
    public var view: Viewport;
    public var vwid: Float;
    public var vhei: Float;

    public function new(tile: h2d.Tile, bounds: h2d.col.Bounds, viewport: Viewport, p: h2d.Object<Dynamic>) {
        super(tile, p);
        this.bounds = bounds;
        this.view = viewport;
        this.vwid = Viewport.NATIVE_WIDTH;
        this.vhei = Viewport.NATIVE_HEIGHT;
        this.layers = ([] : Array<ParallaxLayer>);
    }

    public static function sortLayers(a: ParallaxLayer, b: ParallaxLayer): Int {
        return a.prio - b.prio;
    }

    public function createLayer(prio: Int, scrollX: Null<Float> = 1.0, scrollY: Null<Float> = 1.0): ParallaxLayer {
        var l: ParallaxLayer = new ParallaxLayer(this, prio);
        l.scrollX = cast(scrollX, Float);
        l.scrollY = cast(scrollY, Float);
        this.layers.push(l);
        var layers2: Array<ParallaxLayer> = cast this.layers;
        var var10: ((Dynamic, Dynamic) -> Int);
        if (ParallaxBatch.sortLayers == null) {
            var10 = null;
        } else {
            var10 = ParallaxBatch.sortLayers;
        }
        layers2.sort(var10);
        return l;
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        if (this.layers.length == 0) {
            this.first = this.last = null;
            super.sync(ctx);
            return;
        }
        var l: ParallaxLayer = null;
        for (l_it in this.layers) {
            l = l_it;
            l.update();
        }
        this.first = null;
        this.last = null;
        var l: ParallaxLayer = null;
        for (l_it in this.layers) {
            l = l_it;
            if (l.first == null) {
                continue;
            }
            if (this.first == null) {
                this.first = l.first;
            }
            if (this.last != null) {
                this.last.next = l.first;
                l.first.prev = this.last;
            }
            this.last = l.last;
        }
        super.sync(ctx);
        for (l in this.layers) {
            if (l.first == null) {
                continue;
            }
            l.first.prev = null;
            l.last.next = null;
        }
    }
}

class ParallaxElement extends h2d.SpriteBatch.BatchElement {
    public var layer: ParallaxLayer;
    public var px: Float;
    public var py: Float;
    public var px0: Float;
    public var py0: Float;
    public var cullX: Float;
    public var cullY: Float;
    public var cullW: Float;
    public var cullH: Float;

    public function new(t: h2d.Tile) {
        super(t);
        this.px = 0.0;
        this.py = 0.0;
        this.cullX = this.t.dx * this.scaleX;
        this.cullY = this.t.dy * this.scaleY;
        this.cullW = this.t.width * this.scaleX;
        this.cullH = this.t.height * this.scaleY;
    }

    public override function remove(): Void {
        if (this.layer != null) {
            this.layer.delete(this);
        }
    }

    public function setPosition(x: Float, y: Float): Void {
        this.px = x;
        this.py = y;
        var parent: ParallaxBatch = this.layer.parent;
        var parentBounds: h2d.col.Bounds = parent.bounds;
        this.px0 = this.px / (parentBounds.xMax - parentBounds.xMin) * parent.vwid - parent.vwid * 0.5;
        var parentBounds2: h2d.col.Bounds = parent.bounds;
        this.py0 = this.py / (parentBounds2.yMax - parentBounds2.yMin) * parent.vhei - parent.vhei * 0.5;
    }

    public function scaleTo(w: Float, h: Float): Void {
        var sxWorld: Float = w / this.t.width;
        var syWorld: Float = h / this.t.height;
        var parentBounds: h2d.col.Bounds = this.layer.parent.bounds;
        var sxView: Float = w * this.layer.parent.vwid / (parentBounds.xMax - parentBounds.xMin) / this.t.width;
        var parentBounds2: h2d.col.Bounds = this.layer.parent.bounds;
        var syView: Float = h * this.layer.parent.vhei / (parentBounds2.yMax - parentBounds2.yMin) / this.t.height;
        this.scaleX = (sxWorld - sxView) * this.layer.scrollX + sxView;
        this.scaleY = (syWorld - syView) * this.layer.scrollY + syView;
        this.cullX = this.t.dx * this.scaleX;
        this.cullY = this.t.dy * this.scaleY;
        this.cullW = this.t.width * this.scaleX;
        this.cullH = this.t.height * this.scaleY;
    }
}

class ParallaxLayer {
    public var scrollX: Float;
    public var scrollY: Float;
    public var prio: Int;
    public var parent: ParallaxBatch;
    public var first: h2d.SpriteBatch.BatchElement;
    public var last: h2d.SpriteBatch.BatchElement;
    public var offsetX: Float;
    public var offsetY: Float;

    public function new(p: ParallaxBatch, prio: Int) {
        this.parent = p;
        this.prio = prio;
        this.offsetX = this.offsetY = 0.0;
    }

    public function add(e: ParallaxElement): ParallaxElement {
        e.layer = this;
        if (this.first == null) {
            this.last = e;
            this.first = e;
            e.prev = e.next = null;
        } else {
            this.last.next = e;
            e.prev = this.last;
            e.next = null;
            this.last = e;
        }
        return e;
    }

    public function delete(e: ParallaxElement): Void {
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

    public function alloc(t: h2d.Tile): ParallaxElement {
        return this.add(new ParallaxElement(t));
    }

    public function hfill(tiles: Array<h2d.Tile>, y: Float, from: Null<Float>, to: Null<Float>, density: Null<Float> = 1.0, rnd: ((Int) -> Int), onAdd: ((ParallaxElement, Int) -> Void)): Void {
        var bounds: h2d.col.Bounds = this.parent.bounds;
        if (rnd == null) {
            rnd = Std.random;
        }
        if (from == null) {
            from = bounds.xMin;
        }
        if (to == null) {
            to = bounds.xMax;
        }
        var parentBounds: h2d.col.Bounds = this.parent.bounds;
        var var44: Float = this.parent.vwid / (parentBounds.xMax - parentBounds.xMin);
        var scale: Float = (1.0 - var44) * this.scrollX + var44;
        var totalWid: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var targetWid: Float = totalWid * cast(density, Float);
        var curWid: Int = 0;
        var indices: Array<Null<Int>> = ([] : Array<Null<Int>>);
        var ideck: RandDeck = new RandDeck(rnd);
        var tilesLength: Int = tiles.length;
        for (i in 0...tilesLength) {
            ideck.push(i);
        }
        ideck.shuffle();
        var ti: Null<Int>;
        while (true) {
            var var54: Float = curWid;
            if (!(var54 < targetWid)) {
                break;
            }
            ti = ideck.pop();
            indices.push(ti);
            curWid += tiles[cast(ti, Int)].width;
        }
        var space: Float = (totalWid - curWid) / indices.length;
        if (space < 0.0) {
            space = 0.0;
        }
        var dx: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curX: Null<Float> = from;
        for (ti in indices) {
            var e: ParallaxElement;
            e = this.alloc(tiles[cast(ti, Int)]);
            e.setPosition(cast(curX, Float), y);
            if (onAdd != null) {
                onAdd(e, cast(ti, Int));
            }
            var var78: Float;
            var78 = cast(curX, Float);
            var eT: h2d.Tile;
            eT = e.t;
            curX = var78 + (e.t.width + space) * dx / scale;
        }
    }

    public function vfill(tiles: Array<h2d.Tile>, x: Float, from: Null<Float>, to: Null<Float>, density: Null<Float> = 1.0, rnd: ((Int) -> Int), onAdd: ((ParallaxElement, Int) -> Void)): Void {
        var bounds: h2d.col.Bounds = this.parent.bounds;
        if (rnd == null) {
            rnd = Std.random;
        }
        if (from == null) {
            from = bounds.yMin;
        }
        if (to == null) {
            to = bounds.yMax;
        }
        var parentBounds: h2d.col.Bounds = this.parent.bounds;
        var var44: Float = this.parent.vhei / (parentBounds.yMax - parentBounds.yMin);
        var scale: Float = (1.0 - var44) * this.scrollY + var44;
        var totalHei: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var targetHei: Float = totalHei * cast(density, Float);
        var curHei: Int = 0;
        var indices: Array<Null<Int>> = ([] : Array<Null<Int>>);
        var ideck: RandDeck = new RandDeck(rnd);
        var tilesLength: Int = tiles.length;
        for (i in 0...tilesLength) {
            ideck.push(i);
        }
        ideck.shuffle();
        var ti: Null<Int>;
        while (true) {
            var var54: Float = curHei;
            if (!(var54 < targetHei)) {
                break;
            }
            ti = ideck.pop();
            indices.push(ti);
            curHei += tiles[cast(ti, Int)].height;
        }
        var space: Float = (totalHei - curHei) / indices.length;
        if (space < 0.0) {
            space = 0.0;
        }
        var dy: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curY: Null<Float> = from;
        for (ti in indices) {
            var e: ParallaxElement;
            e = this.alloc(tiles[cast(ti, Int)]);
            e.setPosition(x, cast(curY, Float));
            if (onAdd != null) {
                onAdd(e, cast(ti, Int));
            }
            var var78: Float;
            var78 = cast(curY, Float);
            var eT: h2d.Tile;
            eT = e.t;
            curY = var78 + (e.t.height + space) * dy / scale;
        }
    }

    public function hfillRand(tiles: Array<h2d.Tile>, y: Float, from: Null<Float>, to: Null<Float>, minSpace: Int, maxSpace: Int, rnd: ((Int) -> Int)): Void {
        var bounds: h2d.col.Bounds = this.parent.bounds;
        if (rnd == null) {
            rnd = Std.random;
        }
        if (from == null) {
            from = bounds.xMin;
        }
        if (to == null) {
            to = bounds.xMax;
        }
        var parentBounds: h2d.col.Bounds = this.parent.bounds;
        var var38: Float = this.parent.vwid / (parentBounds.xMax - parentBounds.xMin);
        var scale: Float = (1.0 - var38) * this.scrollX + var38;
        var totalWid: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var ideck: RandDeck = new RandDeck(rnd);
        var tilesLength: Int = tiles.length;
        for (i in 0...tilesLength) {
            ideck.push(i);
        }
        ideck.shuffle();
        var dx: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curX: Null<Float> = from;
        while (true) {
            var var26: Bool;
            if (dx > 0) {
                var26 = cast(curX, Float) < cast(to, Float);
            } else {
                var26 = cast(curX, Float) > cast(to, Float);
            }
            if (!var26) {
                break;
            }
            var ti: Null<Int> = ideck.pop();
            var e: ParallaxElement = this.alloc(tiles[cast(ti, Int)]);
            e.setPosition(cast(curX, Float), y);
            var space: Int = rnd(maxSpace - minSpace) + minSpace;
            var var58: Float = cast(curX, Float);
            curX = var58 + (tiles[cast(ti, Int)].width + space) * dx / scale;
        }
    }

    public function update(): Void {
        var first2: h2d.SpriteBatch.BatchElement = this.first;
        var e: ParallaxElement = Std.downcast(first2, ParallaxElement);
        var pvx: Float = this.parent.view.x;
        var pvy: Float = this.parent.view.y;
        var sx: Float = this.scrollX;
        var sy: Float = this.scrollY;
        var ox: Float = this.offsetX;
        var oy: Float = this.offsetY;
        while (e != null) {
            var x1: Float = e.px;
            var ePx0: Float = e.px0;
            var x0: Float = e.px0 + pvx;
            var y1: Float = e.py;
            var ePy0: Float = e.py0;
            var y0: Float = e.py0 + pvy;
            e.x = Math.round(x0 + sx * (x1 - x0) + ox);
            e.y = Math.round(y0 + sy * (y1 - y0) + oy);
            var parentView: Viewport = this.parent.view;
            var eCullX: Float = e.cullX;
            var var41: Float = e.x + e.cullX;
            var eCullY: Float = e.cullY;
            var var44: Float = e.y + e.cullY;
            e.visible = !(parentView.x + (parentView.wid >> 1) + (cast 100) < var41) && !(var41 + e.cullW < parentView.x - (parentView.wid >> 1) - (cast 100)) && !(parentView.y + (parentView.hei >> 1) + (cast 100) < var44) && !(var44 + e.cullH < parentView.y - (parentView.hei >> 1) - (cast 100));
            var eNext: h2d.SpriteBatch.BatchElement = e.next;
            e = Std.downcast(eNext, ParallaxElement);
        }
    }
}
