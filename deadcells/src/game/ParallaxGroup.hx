// This file has been completely decompiled.
import libs.RandDeck;

class ParallaxGroup extends h2d.TileGroup {
    public var scrollX: Float;
    public var scrollY: Float;
    public var bounds: h2d.col.Bounds;
    public var view: Viewport;
    public var vwid: Float;
    public var vhei: Float;
    public var limitBounds: h2d.col.Bounds;
    public var scrollMaxY: Int;
    public var autoScrollX: Float;
    public var curOffsetX: Float;
    public var maxOffsetX: Float;
    public var originX: Float;
    public var autoScrollY: Float;
    public var curOffsetY: Float;
    public var maxOffsetY: Float;
    public var originY: Float;
    public var levelX: Float;
    public var levelY: Float;

    public function new(t: h2d.Tile, bounds: h2d.col.Bounds, viewport: Viewport, scrollX: Null<Float> = 1.0, scrollY: Null<Float> = 1.0, p: h2d.Object, limitBounds: h2d.col.Bounds, scrollMaxY: Null<Int>, levelX: Null<Float> = 0.0, levelY: Null<Float> = 0.0) {
        this.levelY = 0.0;
        this.levelX = 0.0;
        this.originY = 0.0;
        this.maxOffsetY = 0.0;
        this.curOffsetY = 0.0;
        this.originX = 0.0;
        this.maxOffsetX = 0.0;
        this.curOffsetX = 0.0;
        super(t, p);
        this.scrollX = cast(scrollX, Float);
        this.scrollY = cast(scrollY, Float);
        this.view = viewport;
        this.vwid = Viewport.NATIVE_WIDTH;
        this.vhei = Viewport.NATIVE_HEIGHT;
        this.bounds = bounds;
        this.limitBounds = limitBounds;
        this.scrollMaxY = cast(scrollMaxY, Int);
        this.levelX = cast(levelX, Float);
        this.levelY = cast(levelY, Float);
    }

    public override function calcAbsPos(): Void {
        var oldPosChanged: Bool = this.posChanged;
        var computeAutoScroll: ((Float, Float, Float, Float, Float) -> Float) = function(autoScroll: Float, scroll: Float, curOffset: Float, maxOffset: Float, origin: Float): Float {
            curOffset += autoScroll * scroll * pr.Game.ME.tmod;
            var absCur: Float = Math.abs(curOffset + origin);
            var absMax: Float = Math.abs(maxOffset);
            if (absCur >= absMax) {
                var overflow: Float = absCur - absMax;
                curOffset = overflow * (autoScroll > 0.0 ? 1 : (autoScroll < 0.0 ? -1 : 0)) - origin;
            }
            return curOffset;
        };
        if (this.autoScrollX != 0.0) {
            this.curOffsetX = computeAutoScroll(this.autoScrollX, this.scrollX, this.curOffsetX, this.maxOffsetX, this.originX);
        }
        if (this.autoScrollY != 0.0) {
            this.curOffsetY = computeAutoScroll(this.autoScrollY, this.scrollY, this.curOffsetY, this.maxOffsetY, this.originY);
        }
        var bounds2: h2d.col.Bounds = this.bounds;
        var x0: Float = this.x / (bounds2.xMax - bounds2.xMin) * this.vwid + this.view.x - this.vwid * 0.5;
        var x1: Float = this.x;
        var bounds3: h2d.col.Bounds = this.bounds;
        var y0: Float = this.y / (bounds3.yMax - bounds3.yMin) * this.vhei + this.view.y - this.vhei * 0.5;
        var y1: Float = this.y;
        var newScrollX: Float = this.scrollX;
        var newScrollY: Float = this.scrollY;
        var newOffsetX: Float = this.curOffsetX;
        var newOffsetY: Float = this.curOffsetY;
        if (this.scrollMaxY != 0) {
            var bounds4: h2d.col.Bounds = this.bounds;
            var levelYOffset: Float = (1.0 - this.levelY) * (bounds4.yMax - bounds4.yMin);
            var oob: Bool = y0 > this.scrollMaxY - levelYOffset;
            if (oob) {
                newScrollY = 0.0;
            } else {
                var bounds5: h2d.col.Bounds;
                bounds5 = this.bounds;
                newOffsetY -= (bounds5.yMax - bounds5.yMin - this.scrollMaxY) * newScrollY;
            }
        }
        if (this.limitBounds == null) {
            var x: Float = Math.round((x1 - x0) * newScrollX + x0) + newOffsetX;
            this.posChanged = true;
            @:bypassAccessor this.x = x;
            var y: Float = Math.round((y1 - y0) * newScrollY + y0) + newOffsetY;
            this.posChanged = true;
            @:bypassAccessor this.y = y;
        } else {
            var limitBoundsXMin3: Float = Math.round((x1 - x0) * newScrollX + x0) + newOffsetX;
            var limitBoundsXMin: Float = this.limitBounds.xMin;
            var limitBoundsXMax: Float = this.limitBounds.xMax;
            this.posChanged = true;
            var limitBoundsXMin2: Float;
            if (limitBoundsXMin3 < limitBoundsXMin) {
                limitBoundsXMin2 = limitBoundsXMin;
            } else {
                if (limitBoundsXMax < limitBoundsXMin3) {
                    limitBoundsXMin2 = limitBoundsXMax;
                } else {
                    limitBoundsXMin2 = limitBoundsXMin3;
                }
            }
            @:bypassAccessor this.x = limitBoundsXMin2;
            var limitBoundsYMin3: Float = Math.round((y1 - y0) * newScrollY + y0) + newOffsetY;
            var limitBoundsYMin: Float = this.limitBounds.yMin;
            var limitBoundsYMax: Float = this.limitBounds.yMax;
            this.posChanged = true;
            var limitBoundsYMin2: Float;
            if (limitBoundsYMin3 < limitBoundsYMin) {
                limitBoundsYMin2 = limitBoundsYMin;
            } else {
                if (limitBoundsYMax < limitBoundsYMin3) {
                    limitBoundsYMin2 = limitBoundsYMax;
                } else {
                    limitBoundsYMin2 = limitBoundsYMin3;
                }
            }
            @:bypassAccessor this.y = limitBoundsYMin2;
        }
        super.calcAbsPos();
        this.posChanged = true;
        @:bypassAccessor this.x = x1;
        this.posChanged = true;
        @:bypassAccessor this.y = y1;
        this.posChanged = oldPosChanged;
    }

    public function parallaxAdd(x: Float, y: Float, t: h2d.Tile): Void {
        var bounds2: h2d.col.Bounds = this.bounds;
        var value: Float = this.vwid / (bounds2.xMax - bounds2.xMin);
        var n: Int = Math.round(x * ((1.0 - value) * this.scrollX + value));
        var bounds3: h2d.col.Bounds = this.bounds;
        var value2: Float = this.vhei / (bounds3.yMax - bounds3.yMin);
        var n2: Int = Math.round(y * ((1.0 - value2) * this.scrollY + value2));
        this.content.add(n, n2, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
    }

    public function parallaxAddScaleTo(x: Float, y: Float, t: h2d.Tile, w: Int, h: Int): Void {
        var sxWorld: Float = w / t.width;
        var syWorld: Float = h / t.height;
        var bounds2: h2d.col.Bounds = this.bounds;
        var sxView: Float = w * this.vwid / (bounds2.xMax - bounds2.xMin) / t.width;
        var bounds3: h2d.col.Bounds = this.bounds;
        var syView: Float = h * this.vhei / (bounds3.yMax - bounds3.yMin) / t.height;
        var sx: Float = (sxWorld - sxView) * this.scrollX + sxView;
        var sy: Float = (syWorld - syView) * this.scrollY + syView;
        var bounds4: h2d.col.Bounds = this.bounds;
        var value: Float = this.vwid / (bounds4.xMax - bounds4.xMin);
        var n: Int = Math.round(x * ((1.0 - value) * this.scrollX + value));
        var bounds5: h2d.col.Bounds = this.bounds;
        var value2: Float = this.vhei / (bounds5.yMax - bounds5.yMin);
        var n2: Int = Math.round(y * ((1.0 - value2) * this.scrollY + value2));
        this.content.addTransform(n, n2, sx, sy, 0.0, this.curColor, t);
    }

    public function hfill(tiles: Array<h2d.Tile>, y: Float, from: Null<Float>, to: Null<Float>, density: Null<Float> = 1.0, rnd: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), scroll: Float = 0.0): Void {
        this.autoScrollX = scroll;
        if (rnd == null) {
            rnd = Std.random;
        }
        if (from == null) {
            from = this.bounds.xMin;
        }
        if (to == null) {
            to = this.bounds.xMax;
        }
        var bounds: h2d.col.Bounds = this.bounds;
        var value: Float = this.vwid / (bounds.xMax - bounds.xMin);
        var scale: Float = (1.0 - value) * this.scrollX + value;
        var totalWid: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var targetWid: Float = totalWid * cast(density, Float);
        var curWid: Int = 0;
        var indices: Array<Null<Int>> = ([] : Array<Null<Int>>);
        var ideck: RandDeck<Int> = new RandDeck(rnd);
        for (i in 0...tiles.length) {
            ideck.push(i);
        }
        ideck.shuffle();
        var dx: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curX: Null<Float> = from;
        var addParallax: ((Int, Float) -> Null<Float>) = function(ti: Int, space: Float): Null<Float> {
            this.parallaxAdd(cast(curX, Float), y, tiles[ti]);
            if (onAdd != null) {
                onAdd(cast(curX, Float), y, ti);
            }
            return curX += (tiles[ti].width + space) * dx / scale;
        };
        var ti: Null<Int>;
        while (true) {
            if (!(curWid < targetWid)) {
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
        var ti: Null<Int>;
        for (ti2 in indices) {
            ti = ti2;
            addParallax(cast(ti, Int), space);
        }
        if (scroll != 0.0) {
            this.maxOffsetX = curWid * (scroll > 0.0 ? 1 : (scroll < 0.0 ? -1 : 0));
        }
        if (scroll > 0.0) {
            this.originX = curWid;
            this.curOffsetX = -this.originX;
        }
        if (scroll != 0.0) {
            for (ti in indices) {
                addParallax(cast(ti, Int), space);
            }
        }
    }

    public function vfill(tiles: Array<h2d.Tile>, x: Float, from: Null<Float>, to: Null<Float>, density: Null<Float> = 1.0, rnd: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), xOffset: Float = 0.0, scroll: Float = 0.0): Void {
        this.autoScrollY = scroll;
        if (rnd == null) {
            rnd = Std.random;
        }
        if (from == null) {
            from = this.bounds.yMin;
        }
        if (to == null) {
            to = this.bounds.yMax;
        }
        var bounds: h2d.col.Bounds = this.bounds;
        var value: Float = this.vhei / (bounds.yMax - bounds.yMin);
        var scale: Float = (1.0 - value) * this.scrollY + value;
        var totalHei: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var targetHei: Float = totalHei * cast(density, Float);
        var curHei: Int = 0;
        var indices: Array<Null<Int>> = ([] : Array<Null<Int>>);
        var ideck: RandDeck<Int> = new RandDeck(rnd);
        for (i in 0...tiles.length) {
            ideck.push(i);
        }
        ideck.shuffle();
        var dy: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curY: Null<Float> = from;
        var addParallax: ((Int, Float) -> Null<Float>) = function(ti: Int, space: Float): Null<Float> {
            var bounds: h2d.col.Bounds = this.bounds;
            var value2: Float = this.vwid / (bounds.xMax - bounds.xMin);
            x += xOffset / ((1.0 - value2) * this.scrollX + value2);
            this.parallaxAdd(x, cast(curY, Float), tiles[ti]);
            if (onAdd != null) {
                onAdd(x, cast(curY, Float), ti);
            }
            return curY += (tiles[ti].height + space) * dy / scale;
        };
        var ti: Null<Int>;
        while (true) {
            if (!(curHei < targetHei)) {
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
        var ti: Null<Int> = null;
        for (ti2 in indices) {
            ti = ti2;
            addParallax(cast(ti, Int), space);
        }
        if (scroll != 0.0) {
            this.maxOffsetY = curHei * (scroll > 0.0 ? 1 : (scroll < 0.0 ? -1 : 0));
        }
        if (scroll > 0.0) {
            this.originY = curHei;
            this.curOffsetY = -this.originY;
        }
        if (scroll != 0.0) {
            for (ti in indices) {
                addParallax(cast(ti, Int), space);
            }
        }
    }

    public function hfillRand(tiles: Array<h2d.Tile>, y: Float, from: Null<Float>, to: Null<Float>, minSpace: Int, maxSpace: Int, rnd: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), scroll: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
        this.autoScrollX = scroll;
        if (rnd == null) {
            rnd = Std.random;
        }
        if (from == null) {
            from = this.bounds.xMin;
        }
        if (to == null) {
            to = this.bounds.xMax;
        }
        var bounds: h2d.col.Bounds = this.bounds;
        var value: Float = this.vwid / (bounds.xMax - bounds.xMin);
        var scale: Float = (1.0 - value) * this.scrollX + value;
        var totalWid: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var curWid: Float = 0.0;
        var ideck: RandDeck<Int> = new RandDeck(rnd);
        for (i in 0...tiles.length) {
            ideck.push(i);
        }
        ideck.shuffle();
        var parallaxesToAdd: Array<{ var space: Int; var ti: Int; }> = ([] : Array<{ var space: Int; var ti: Int; }>);
        var randomAdditionalTileIndex: Int = -1;
        var dx: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curX: Null<Float> = from;
        var addParallax: ((Int, Int, Int) -> Float) = function(i: Int, ti: Int, space: Int): Float {
            var tile: h2d.Tile;
            if (i == randomAdditionalTileIndex) {
                tile = randomAdditionalTile;
            } else {
                tile = tiles[ti];
            }
            this.parallaxAdd(cast(curX, Float), y, tile);
            if (onAdd != null) {
                onAdd(cast(curX, Float), y, ti);
            }
            curX += (tiles[ti].width + space) * dx / scale;
            return curWid += tile.width + space;
        };
        var fakeCurX: Null<Float> = curX;
        while (true) {
            if (!((dx > 0 ? cast(fakeCurX, Float) < cast(to, Float) : cast(fakeCurX, Float) < cast(to, Float)))) {
                break;
            }
            var ti: Null<Int> = ideck.pop();
            var space: Int = rnd(maxSpace - minSpace) + minSpace;
            parallaxesToAdd.push({ ti: ti, space: space });
            fakeCurX = cast(fakeCurX, Float) + (tiles[cast(ti, Int)].width + space) * dx / scale;
        }
        if (randomAdditionalTile != null) {
            randomAdditionalTileIndex = rnd(parallaxesToAdd.length);
        }
        var addedParallaxesCount: Int = 0;
        var parallaxToAdd: { var space: Int; var ti: Int; };
        for (parallaxToAdd2 in parallaxesToAdd) {
            parallaxToAdd = parallaxToAdd2;
            addedParallaxesCount++;
            addParallax(addedParallaxesCount, parallaxToAdd.ti, parallaxToAdd.space);
        }
        if (scroll > 0.0) {
            this.originX = curWid;
            this.curOffsetX = -this.originX;
        }
        if (scroll != 0.0) {
            this.maxOffsetX = curWid * (scroll > 0.0 ? 1 : (scroll < 0.0 ? -1 : 0));
            addedParallaxesCount = 0;
            for (parallaxToAdd in parallaxesToAdd) {
                addedParallaxesCount++;
                addParallax(addedParallaxesCount, parallaxToAdd.ti, parallaxToAdd.space);
            }
        }
    }

    public function vfillRand(tiles: Array<h2d.Tile>, x: Float, from: Null<Float>, to: Null<Float>, minSpace: Int, maxSpace: Int, rnd: ((Int) -> Int), onAdd: ((Float, Float, Int) -> Void), scroll: Float = 0.0, randomAdditionalTile: h2d.Tile): Void {
        this.autoScrollY = scroll;
        if (rnd == null) {
            rnd = Std.random;
        }
        if (from == null) {
            from = this.bounds.xMin;
        }
        if (to == null) {
            to = this.bounds.xMax;
        }
        var bounds: h2d.col.Bounds = this.bounds;
        var value: Float = this.vhei / (bounds.yMax - bounds.yMin);
        var scale: Float = (1.0 - value) * this.scrollY + value;
        var totalHeight: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var curHeight: Int = 0;
        var ideck: RandDeck<Int> = new RandDeck(rnd);
        for (i in 0...tiles.length) {
            ideck.push(i);
        }
        ideck.shuffle();
        var addedParallaxes: Array<{ var space: Int; var ti: Int; }> = ([] : Array<{ var space: Int; var ti: Int; }>);
        var dy: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curY: Null<Float> = from;
        var addParallax: ((Int, Int) -> Int) = function(ti: Int, space: Int): Int {
            this.parallaxAdd(x, cast(curY, Float), tiles[ti]);
            if (onAdd != null) {
                onAdd(x, cast(curY, Float), ti);
            }
            curY += (tiles[ti].height + space) * dy / scale;
            return curHeight += tiles[ti].height + space;
        };
        while (true) {
            if (!(curHeight < totalHeight)) {
                break;
            }
            var ti: Null<Int> = ideck.pop();
            var space: Int = rnd(maxSpace - minSpace) + minSpace;
            addParallax(cast(ti, Int), space);
            if (scroll != 0.0) {
                addedParallaxes.push({ ti: ti, space: space });
            }
        }
        if (scroll != 0.0) {
            this.maxOffsetY = curHeight * (scroll > 0.0 ? 1 : (scroll < 0.0 ? -1 : 0));
        }
        if (scroll > 0.0) {
            this.originY = curHeight;
            this.curOffsetY = -this.originY;
        }
        for (addedParallax in addedParallaxes) {
            addParallax(addedParallax.ti, addedParallax.space);
        }
    }
}
