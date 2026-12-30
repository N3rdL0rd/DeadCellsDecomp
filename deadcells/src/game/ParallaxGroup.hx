// This file has been completely decompiled.
import libs.RandDeck;

enum __ClosureCtx_5685 {
    Ctx(arg0: Array<Dynamic>, arg1: Float, arg2: ((Float, Float, Int) -> Void), arg3: Float, arg4: Int, arg5: Array<Dynamic>, arg6: ParallaxGroup);
}

enum __ClosureCtx_5689 {
    Ctx(arg0: Array<Dynamic>, arg1: Array<Float>, arg2: ((Float, Float, Int) -> Void), arg3: Float, arg4: Float, arg5: Int, arg6: Array<Dynamic>, arg7: ParallaxGroup);
}

enum __ClosureCtx_5692 {
    Ctx(arg0: Array<Dynamic>, arg1: Float, arg2: ((Float, Float, Int) -> Void), arg3: h2d.Tile, arg4: Float, arg5: Array<Float>, arg6: Array<Int>, arg7: Int, arg8: Array<Dynamic>, arg9: ParallaxGroup);
}

enum __ClosureCtx_5698 {
    Ctx(arg0: Array<h2d.Tile>, arg1: Float, arg2: ((Float, Float, Int) -> Void), arg3: Float, arg4: Array<Int>, arg5: Int, arg6: Array<Dynamic>, arg7: ParallaxGroup);
}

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
        var computeAutoScroll: ((Float, Float, Float, Float, Float) -> Float) = __anon_8442;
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
            var var80: Float = Math.round((x1 - x0) * newScrollX + x0) + newOffsetX;
            this.posChanged = true;
            @:bypassAccessor this.x = var80;
            var var86: Float = Math.round((y1 - y0) * newScrollY + y0) + newOffsetY;
            this.posChanged = true;
            @:bypassAccessor this.y = var86;
        } else {
            var var93: Float = Math.round((x1 - x0) * newScrollX + x0) + newOffsetX;
            var limitBoundsXMin: Float = this.limitBounds.xMin;
            var limitBoundsXMax: Float = this.limitBounds.xMax;
            this.posChanged = true;
            var var99: Float;
            if (var93 < limitBoundsXMin) {
                var99 = limitBoundsXMin;
            } else {
                if (limitBoundsXMax < var93) {
                    var99 = limitBoundsXMax;
                } else {
                    var99 = var93;
                }
            }
            @:bypassAccessor this.x = var99;
            var var105: Float = Math.round((y1 - y0) * newScrollY + y0) + newOffsetY;
            var limitBoundsYMin: Float = this.limitBounds.yMin;
            var limitBoundsYMax: Float = this.limitBounds.yMax;
            this.posChanged = true;
            var var111: Float;
            if (var105 < limitBoundsYMin) {
                var111 = limitBoundsYMin;
            } else {
                if (limitBoundsYMax < var105) {
                    var111 = limitBoundsYMax;
                } else {
                    var111 = var105;
                }
            }
            @:bypassAccessor this.y = var111;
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
        var var18: Float = this.vwid / (bounds2.xMax - bounds2.xMin);
        var var10: Int = Math.round(x * ((1.0 - var18) * this.scrollX + var18));
        var bounds3: h2d.col.Bounds = this.bounds;
        var var28: Float = this.vhei / (bounds3.yMax - bounds3.yMin);
        var var12: Int = Math.round(y * ((1.0 - var28) * this.scrollY + var28));
        this.content.add(var10, var12, this.curColor.x, this.curColor.y, this.curColor.z, this.curColor.w, t);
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
        var var50: Float = this.vwid / (bounds4.xMax - bounds4.xMin);
        var var56: Int = Math.round(x * ((1.0 - var50) * this.scrollX + var50));
        var bounds5: h2d.col.Bounds = this.bounds;
        var var61: Float = this.vhei / (bounds5.yMax - bounds5.yMin);
        var var22: Int = Math.round(y * ((1.0 - var61) * this.scrollY + var61));
        this.content.addTransform(var56, var22, sx, sy, 0.0, this.curColor, t);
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
        var bounds2: h2d.col.Bounds = this.bounds;
        var var44: Float = this.vwid / (bounds2.xMax - bounds2.xMin);
        var scale: Float = (1.0 - var44) * this.scrollX + var44;
        var totalWid: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var targetWid: Float = totalWid * cast(density, Float);
        var curWid: Int = 0;
        var indices: Array<Null<Int>> = ([] : Array<Null<Int>>);
        var ideck: RandDeck = new RandDeck(rnd);
        for (i in 0...tiles.length) {
            ideck.push(i);
        }
        ideck.shuffle();
        var dx: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curX: Null<Float> = from;
        var addParallax: ((Int, Float) -> Null<Float>) = function(__lam0: Int, __lam1: Float): Null<Float> {
            this.parallaxAdd(cast(curX, Float), y, tiles[__lam0]);
            if (onAdd != null) {
                onAdd(cast(curX, Float), y, __lam0);
            }
            return curX += (tiles[__lam0].width + __lam1) * dx / scale;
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
        for (ti_it in indices) {
            ti = ti_it;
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
        var bounds2: h2d.col.Bounds = this.bounds;
        var var52: Float = this.vhei / (bounds2.yMax - bounds2.yMin);
        var scale: Float = (1.0 - var52) * this.scrollY + var52;
        var totalHei: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var targetHei: Float = totalHei * cast(density, Float);
        var curHei: Int = 0;
        var indices: Array<Null<Int>> = ([] : Array<Null<Int>>);
        var ideck: RandDeck = new RandDeck(rnd);
        for (i in 0...tiles.length) {
            ideck.push(i);
        }
        ideck.shuffle();
        var dy: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curY: Null<Float> = from;
        var addParallax: ((Int, Float) -> Null<Float>) = function(__lam0: Int, __lam1: Float): Null<Float> {
            var bounds2: h2d.col.Bounds = this.bounds;
            var var27: Float = this.vwid / (bounds2.xMax - bounds2.xMin);
            x += xOffset / ((1.0 - var27) * this.scrollX + var27);
            this.parallaxAdd(x, cast(curY, Float), tiles[__lam0]);
            if (onAdd != null) {
                onAdd(x, cast(curY, Float), __lam0);
            }
            return curY += (tiles[__lam0].height + __lam1) * dy / scale;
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
        for (ti_it in indices) {
            ti = ti_it;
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
        var bounds2: h2d.col.Bounds = this.bounds;
        var var53: Float = this.vwid / (bounds2.xMax - bounds2.xMin);
        var scale: Float = (1.0 - var53) * this.scrollX + var53;
        var totalWid: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var curWid: Float = 0.0;
        var ideck: RandDeck = new RandDeck(rnd);
        for (i in 0...tiles.length) {
            ideck.push(i);
        }
        ideck.shuffle();
        var parallaxesToAdd: Array<{ var space: Int; var ti: Int; }> = ([] : Array<{ var space: Int; var ti: Int; }>);
        var randomAdditionalTileIndex: Int = -1;
        var dx: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curX: Null<Float> = from;
        var addParallax: ((Int, Int, Int) -> Float) = function(__lam0: Int, __lam1: Int, __lam2: Int): Float {
            var tile: h2d.Tile;
            if (__lam0 == randomAdditionalTileIndex) {
                tile = randomAdditionalTile;
            } else {
                tile = tiles[__lam1];
            }
            this.parallaxAdd(cast(curX, Float), y, tile);
            if (onAdd != null) {
                onAdd(cast(curX, Float), y, __lam1);
            }
            curX += (tiles[__lam1].width + __lam2) * dx / scale;
            return curWid += tile.width + __lam2;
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
        for (parallaxToAdd_it in parallaxesToAdd) {
            parallaxToAdd = parallaxToAdd_it;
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
        var bounds2: h2d.col.Bounds = this.bounds;
        var var46: Float = this.vhei / (bounds2.yMax - bounds2.yMin);
        var scale: Float = (1.0 - var46) * this.scrollY + var46;
        var totalHeight: Float = Math.abs((cast(to, Float) - cast(from, Float)) * scale);
        var curHeight: Int = 0;
        var ideck: RandDeck = new RandDeck(rnd);
        for (i in 0...tiles.length) {
            ideck.push(i);
        }
        ideck.shuffle();
        var addedParallaxes: Array<{ var space: Int; var ti: Int; }> = ([] : Array<{ var space: Int; var ti: Int; }>);
        var dy: Int = (cast(from, Float) < cast(to, Float) ? 1 : -1);
        var curY: Null<Float> = from;
        var addParallax: ((Int, Int) -> Int) = function(__lam0: Int, __lam1: Int): Int {
            this.parallaxAdd(x, cast(curY, Float), tiles[__lam0]);
            if (onAdd != null) {
                onAdd(x, cast(curY, Float), __lam0);
            }
            curY += (tiles[__lam0].height + __lam1) * dy / scale;
            return curHeight += tiles[__lam0].height + __lam1;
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

    public static function __anon_8442(autoScroll: Float, scroll: Float, curOffset: Float, maxOffset: Float, origin: Float): Float {
        curOffset += autoScroll * scroll * pr.Game.ME.tmod;
        var absCur: Float = Math.abs(curOffset + origin);
        var absMax: Float = Math.abs(maxOffset);
        if (absCur >= absMax) {
            var overflow: Float = absCur - absMax;
            curOffset = overflow * (autoScroll > 0.0 ? 1 : (autoScroll < 0.0 ? -1 : 0)) - origin;
        }
        return curOffset;
    }

    public static function __anon_8443(tiles: __ClosureCtx_5685, y: Int, onAdd: Float): Null<Float> {
        (switch (tiles) { case __ClosureCtx_5685.Ctx(_, _, _, _, _, _, __param): __param; }).parallaxAdd(cast((switch (tiles) { case __ClosureCtx_5685.Ctx(_, _, _, _, _, __param, _): __param; })[0], Float), (switch (tiles) { case __ClosureCtx_5685.Ctx(_, __param, _, _, _, _, _): __param; }), (switch (tiles) { case __ClosureCtx_5685.Ctx(__param, _, _, _, _, _, _): __param; })[y]);
        if ((switch (tiles) { case __ClosureCtx_5685.Ctx(_, _, __param, _, _, _, _): __param; }) != null) {
            (switch (tiles) { case __ClosureCtx_5685.Ctx(_, _, __param, _, _, _, _): __param; })(cast((switch (tiles) { case __ClosureCtx_5685.Ctx(_, _, _, _, _, __param, _): __param; })[0], Float), (switch (tiles) { case __ClosureCtx_5685.Ctx(_, __param, _, _, _, _, _): __param; }), y);
        }
        var var33: Array<Dynamic> = (switch (tiles) { case __ClosureCtx_5685.Ctx(_, _, _, _, _, __param, _): __param; });
        var array2: hl.NativeArray<Dynamic> = (@:privateAccess (cast var33 : hl.types.ArrayObj<Dynamic>).array);
        var var37: Float = cast(array2[0], Float);
        var var46: Float = ((switch (tiles) { case __ClosureCtx_5685.Ctx(__param, _, _, _, _, _, _): __param; })[y].width + onAdd) * (switch (tiles) { case __ClosureCtx_5685.Ctx(_, _, _, _, __param, _, _): __param; }) / (switch (tiles) { case __ClosureCtx_5685.Ctx(_, _, _, __param, _, _, _): __param; });
        array2[0] = var37 + var46;
        return var33[0];
    }

    public static function __anon_8444(tiles: __ClosureCtx_5689, x: Int, onAdd: Float): Null<Float> {
        var bounds2: h2d.col.Bounds = (switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, _, _, _, _, __param): __param; }).bounds;
        var var27: Float = (switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, _, _, _, _, __param): __param; }).vwid / (bounds2.xMax - bounds2.xMin);
        var var9: Array<Float> = (switch (tiles) { case __ClosureCtx_5689.Ctx(_, __param, _, _, _, _, _, _): __param; });
        var var30: Float = var9[0];
        var var31: Float = (switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, __param, _, _, _, _): __param; });
        var var35: Float = (1.0 - var27) * (switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, _, _, _, _, __param): __param; }).scrollX + var27;
        var9[0] = var30 + var31 / var35;
        (switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, _, _, _, _, __param): __param; }).parallaxAdd((switch (tiles) { case __ClosureCtx_5689.Ctx(_, __param, _, _, _, _, _, _): __param; })[0], cast((switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, _, _, _, __param, _): __param; })[0], Float), (switch (tiles) { case __ClosureCtx_5689.Ctx(__param, _, _, _, _, _, _, _): __param; })[x]);
        if ((switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, __param, _, _, _, _, _): __param; }) != null) {
            (switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, __param, _, _, _, _, _): __param; })((switch (tiles) { case __ClosureCtx_5689.Ctx(_, __param, _, _, _, _, _, _): __param; })[0], cast((switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, _, _, _, __param, _): __param; })[0], Float), x);
        }
        var var68: Array<Dynamic> = (switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, _, _, _, __param, _): __param; });
        var array2: hl.NativeArray<Dynamic> = (@:privateAccess (cast var68 : hl.types.ArrayObj<Dynamic>).array);
        var var72: Float = cast(array2[0], Float);
        var var82: Float = ((switch (tiles) { case __ClosureCtx_5689.Ctx(__param, _, _, _, _, _, _, _): __param; })[x].height + onAdd) * (switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, _, _, __param, _, _): __param; }) / (switch (tiles) { case __ClosureCtx_5689.Ctx(_, _, _, _, __param, _, _, _): __param; });
        array2[0] = var72 + var82;
        return var68[0];
    }

    public static function __anon_8445(tiles: __ClosureCtx_5692, y: Int, onAdd: Int, randomAdditionalTile: Int): Float {
        var var25: Int = (switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, _, _, _, _, __param, _, _, _): __param; })[0];
        var tile: h2d.Tile = (y == var25 ? (switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, _, __param, _, _, _, _, _, _): __param; }) : (switch (tiles) { case __ClosureCtx_5692.Ctx(__param, _, _, _, _, _, _, _, _, _): __param; })[onAdd]);
        (switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, _, _, _, _, _, _, _, __param): __param; }).parallaxAdd(cast((switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, _, _, _, _, _, _, __param, _): __param; })[0], Float), (switch (tiles) { case __ClosureCtx_5692.Ctx(_, __param, _, _, _, _, _, _, _, _): __param; }), tile);
        if ((switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, __param, _, _, _, _, _, _, _): __param; }) != null) {
            (switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, __param, _, _, _, _, _, _, _): __param; })(cast((switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, _, _, _, _, _, _, __param, _): __param; })[0], Float), (switch (tiles) { case __ClosureCtx_5692.Ctx(_, __param, _, _, _, _, _, _, _, _): __param; }), onAdd);
        }
        var array2: hl.NativeArray<Dynamic> = (@:privateAccess (cast (switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, _, _, _, _, _, _, __param, _): __param; }) : hl.types.ArrayObj<Dynamic>).array);
        var var47: Float = cast(array2[0], Float);
        var var52: Int = (switch (tiles) { case __ClosureCtx_5692.Ctx(__param, _, _, _, _, _, _, _, _, _): __param; })[onAdd].width + randomAdditionalTile;
        var var53: Int = (switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, _, _, _, _, _, __param, _, _): __param; });
        var var22: Float = (switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, _, _, __param, _, _, _, _, _): __param; });
        array2[0] = var47 + var52 * var53 / var22;
        var var23: Array<Float> = (switch (tiles) { case __ClosureCtx_5692.Ctx(_, _, _, _, _, __param, _, _, _, _): __param; });
        var varrmw0: Float;
        varrmw0 = var23[0];
        var23[0] = varrmw0 + tile.width + randomAdditionalTile;
        return var23[0];
    }

    public static function __anon_8446(tiles: __ClosureCtx_5698, x: Int, onAdd: Int): Int {
        (switch (tiles) { case __ClosureCtx_5698.Ctx(_, _, _, _, _, _, _, __param): __param; }).parallaxAdd((switch (tiles) { case __ClosureCtx_5698.Ctx(_, __param, _, _, _, _, _, _): __param; }), cast((switch (tiles) { case __ClosureCtx_5698.Ctx(_, _, _, _, _, _, __param, _): __param; })[0], Float), (switch (tiles) { case __ClosureCtx_5698.Ctx(__param, _, _, _, _, _, _, _): __param; })[x]);
        if ((switch (tiles) { case __ClosureCtx_5698.Ctx(_, _, __param, _, _, _, _, _): __param; }) != null) {
            (switch (tiles) { case __ClosureCtx_5698.Ctx(_, _, __param, _, _, _, _, _): __param; })((switch (tiles) { case __ClosureCtx_5698.Ctx(_, __param, _, _, _, _, _, _): __param; }), cast((switch (tiles) { case __ClosureCtx_5698.Ctx(_, _, _, _, _, _, __param, _): __param; })[0], Float), x);
        }
        var array2: hl.NativeArray<Dynamic> = (@:privateAccess (cast (switch (tiles) { case __ClosureCtx_5698.Ctx(_, _, _, _, _, _, __param, _): __param; }) : hl.types.ArrayObj<Dynamic>).array);
        var var42: Float = cast(array2[0], Float);
        var var46: Int = (switch (tiles) { case __ClosureCtx_5698.Ctx(__param, _, _, _, _, _, _, _): __param; })[x].height + onAdd;
        var var47: Int = (switch (tiles) { case __ClosureCtx_5698.Ctx(_, _, _, _, _, __param, _, _): __param; });
        var var18: Float = (switch (tiles) { case __ClosureCtx_5698.Ctx(_, _, _, __param, _, _, _, _): __param; });
        array2[0] = var42 + var46 * var47 / var18;
        var var19: Array<Int> = (switch (tiles) { case __ClosureCtx_5698.Ctx(_, _, _, _, __param, _, _, _): __param; });
        var var21: Int = var19[0];
        var var58: h2d.Tile = (switch (tiles) { case __ClosureCtx_5698.Ctx(__param, _, _, _, _, _, _, _): __param; })[x];
        var19[0] = var21 + var58.height + onAdd;
        return var19[0];
    }
}
