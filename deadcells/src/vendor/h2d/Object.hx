package h2d;

class Object<T> {
    public static var nullDrawable: h2d.Drawable;

    public var children: Array<h2d.Object<Dynamic>>;
    public var parentContainer: h2d.Object<Dynamic>;
    public var parent: h2d.Object<Dynamic>;
    public var name: String;
    public var x: Float;
    public var y: Float;
    public var scaleX: Float;
    public var scaleY: Float;
    public var rotation: Float;
    public var visible: Bool;
    public var alpha: Float;
    public var filter: h2d.filter.Filter;
    public var blendMode: h2d.BlendMode;
    public var matA: Float;
    public var matB: Float;
    public var matC: Float;
    public var matD: Float;
    public var absX: Float;
    public var absY: Float;
    public var posChanged: Bool;
    public var allocated: Bool;
    public var lastFrame: Int;

    public function new(parent: h2d.Object<Dynamic>) {
        this.alpha = 1.0;
        this.matA = 1.0;
        this.matB = 0.0;
        this.matC = 0.0;
        this.matD = 1.0;
        this.absX = 0.0;
        this.absY = 0.0;
        this.posChanged = true;
        this.x = 0.0;
        this.posChanged = true;
        this.y = 0.0;
        this.posChanged = true;
        this.scaleX = 1.0;
        this.posChanged = true;
        this.scaleY = 1.0;
        this.posChanged = true;
        this.rotation = 0.0;
        this.blendMode = h2d.BlendMode.Alpha;
        this.posChanged = parent != null;
        this.set_visible(true);
        this.children = ([] : Array<h2d.Object<Dynamic>>);
        if (parent != null) {
            parent.addChild(this);
        }
    }

    public function getBounds(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds): h2d.col.Bounds {
        if (out == null) {
            out = new h2d.col.Bounds();
        } else {
            out.xMin = 1e+20;
            out.yMin = 1e+20;
            out.xMax = -1e+20;
            out.yMax = -1e+20;
        }
        if (relativeTo != null) {
            relativeTo.syncPos();
        }
        if (relativeTo != this) {
            this.syncPos();
        }
        this.getBoundsRec(relativeTo, out, false);
        if (out.xMin >= out.xMax || out.yMin >= out.yMax) {
            this.addBounds(relativeTo, out, -1.0, -1.0, 2.0, 2.0);
            var var20: Float = out.xMax + out.xMin;
            out.xMax = out.xMin = var20 * 0.5;
            var var25: Float = out.yMax + out.yMin;
            out.yMax = out.yMin = var25 * 0.5;
        }
        return out;
    }

    public function getSize(out: h2d.col.Bounds): h2d.col.Bounds {
        if (out == null) {
            out = new h2d.col.Bounds();
        } else {
            out.xMin = 1e+20;
            out.yMin = 1e+20;
            out.xMax = -1e+20;
            out.yMax = -1e+20;
        }
        this.syncPos();
        this.getBoundsRec(this.parent, out, true);
        if (out.xMin >= out.xMax || out.yMin >= out.yMax) {
            this.addBounds(this.parent, out, -1.0, -1.0, 2.0, 2.0);
            var var21: Float = out.xMax + out.xMin;
            out.xMax = out.xMin = var21 * 0.5;
            var var26: Float = out.yMax + out.yMin;
            out.yMax = out.yMin = var26 * 0.5;
        }
        var var30: Float = -this.x;
        var var32: Float = -this.y;
        out.xMin += var30;
        out.xMax += var30;
        out.yMin += var32;
        out.yMax += var32;
        return out;
    }

    public function find(f: ((h2d.Object<Dynamic>) -> Dynamic)): T {
        var v: Dynamic = f(this);
        if (v != null) {
            return v;
        }
        for (o in this.children) {
            v = o.find(f);
            if (v != null) {
                return v;
            }
        }
        return null;
    }

    public function set_filter(f: h2d.filter.Filter): h2d.filter.Filter {
        if (this.filter != null && this.allocated) {
            this.filter.unbind(this);
        }
        this.filter = f;
        if (f != null && this.allocated) {
            f.bind(this);
        }
        return f;
    }

    public function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        var c: h2d.Object<Dynamic>;
        if (this.posChanged) {
            this.calcAbsPos();
            for (c in this.children) {
                c.posChanged = true;
            }
            this.posChanged = false;
        }
        var n: Int = this.children.length;
        if (n == 0) {
            out.xMin = 1e+20;
            out.yMin = 1e+20;
            out.xMax = -1e+20;
            out.yMax = -1e+20;
            return;
        }
        if (n == 1) {
            c = this.children[0];
            if (c.visible) {
                c.getBoundsRec(relativeTo, out, forSize);
            } else {
                out.xMin = 1e+20;
                out.yMin = 1e+20;
                out.xMax = -1e+20;
                out.yMax = -1e+20;
            }
            return;
        }
        var xmin: Float = Math.POSITIVE_INFINITY;
        var ymin: Float = Math.POSITIVE_INFINITY;
        var xmax: Float = Math.NEGATIVE_INFINITY;
        var ymax: Float = Math.NEGATIVE_INFINITY;
        for (c in this.children) {
            if (!c.visible) {
                continue;
            }
            c.getBoundsRec(relativeTo, out, forSize);
            if (out.xMin < xmin) {
                xmin = out.xMin;
            }
            if (out.yMin < ymin) {
                ymin = out.yMin;
            }
            if (xmax < out.xMax) {
                xmax = out.xMax;
            }
            if (ymax < out.yMax) {
                ymax = out.yMax;
            }
        }
        out.xMin = xmin;
        out.yMin = ymin;
        out.xMax = xmax;
        out.yMax = ymax;
    }

    public function addBounds(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, dx: Float, dy: Float, width: Float, height: Float): Void {
        var var27: Float;
        var var33: Float;
        var var45: Float;
        var var53: Float;
        var var65: Float;
        var var73: Float;
        var var86: Float;
        var var95: Float;
        if (!(0.0 >= width) && !(0.0 >= height)) {
            if (relativeTo == null) {
                var27 = dx * this.matA + dy * this.matC + this.absX;
                var33 = dx * this.matB + dy * this.matD + this.absY;
                if (var27 < out.xMin) {
                    out.xMin = var27;
                }
                if (out.xMax < var27) {
                    out.xMax = var27;
                }
                if (var33 < out.yMin) {
                    out.yMin = var33;
                }
                if (out.yMax < var33) {
                    out.yMax = var33;
                }
                var45 = (dx + width) * this.matA + dy * this.matC + this.absX;
                var53 = (dx + width) * this.matB + dy * this.matD + this.absY;
                if (var45 < out.xMin) {
                    out.xMin = var45;
                }
                if (out.xMax < var45) {
                    out.xMax = var45;
                }
                if (var53 < out.yMin) {
                    out.yMin = var53;
                }
                if (out.yMax < var53) {
                    out.yMax = var53;
                }
                var65 = dx * this.matA + (dy + height) * this.matC + this.absX;
                var73 = dx * this.matB + (dy + height) * this.matD + this.absY;
                if (var65 < out.xMin) {
                    out.xMin = var65;
                }
                if (out.xMax < var65) {
                    out.xMax = var65;
                }
                if (var73 < out.yMin) {
                    out.yMin = var73;
                }
                if (out.yMax < var73) {
                    out.yMax = var73;
                }
                var86 = (dx + width) * this.matA + (dy + height) * this.matC + this.absX;
                var95 = (dx + width) * this.matB + (dy + height) * this.matD + this.absY;
                if (var86 < out.xMin) {
                    out.xMin = var86;
                }
                if (out.xMax < var86) {
                    out.xMax = var86;
                }
                if (var95 < out.yMin) {
                    out.yMin = var95;
                }
                if (out.yMax < var95) {
                    out.yMax = var95;
                }
                return;
            }
            if (relativeTo == this) {
                if (dx < out.xMin) {
                    out.xMin = dx;
                }
                if (dy < out.yMin) {
                    out.yMin = dy;
                }
                if (out.xMax < dx + width) {
                    out.xMax = dx + width;
                }
                if (out.yMax < dy + height) {
                    out.yMax = dy + height;
                }
                return;
            }
            var r: Float = relativeTo.matA * relativeTo.matD - relativeTo.matB * relativeTo.matC;
            if (r == 0.0) {
                return;
            }
            var det: Float = 1.0 / r;
            var rA: Float = relativeTo.matD * det;
            var rB: Float = -relativeTo.matB * det;
            var rC: Float = -relativeTo.matC * det;
            var rD: Float = relativeTo.matA * det;
            var rX: Float = this.absX - relativeTo.absX;
            var rY: Float = this.absY - relativeTo.absY;
            var x: Float = dx * this.matA + dy * this.matC + rX;
            var y: Float = dx * this.matB + dy * this.matD + rY;
            var var130: Float = x * rA + y * rC;
            var var132: Float = x * rB + y * rD;
            if (var130 < out.xMin) {
                out.xMin = var130;
            }
            if (out.xMax < var130) {
                out.xMax = var130;
            }
            if (var132 < out.yMin) {
                out.yMin = var132;
            }
            if (out.yMax < var132) {
                out.yMax = var132;
            }
            x = (dx + width) * this.matA + dy * this.matC + rX;
            y = (dx + width) * this.matB + dy * this.matD + rY;
            var var152: Float = x * rA + y * rC;
            var var155: Float = x * rB + y * rD;
            if (var152 < out.xMin) {
                out.xMin = var152;
            }
            if (out.xMax < var152) {
                out.xMax = var152;
            }
            if (var155 < out.yMin) {
                out.yMin = var155;
            }
            if (out.yMax < var155) {
                out.yMax = var155;
            }
            x = dx * this.matA + (dy + height) * this.matC + rX;
            y = dx * this.matB + (dy + height) * this.matD + rY;
            var var176: Float = x * rA + y * rC;
            var var179: Float = x * rB + y * rD;
            if (var176 < out.xMin) {
                out.xMin = var176;
            }
            if (out.xMax < var176) {
                out.xMax = var176;
            }
            if (var179 < out.yMin) {
                out.yMin = var179;
            }
            if (out.yMax < var179) {
                out.yMax = var179;
            }
            x = (dx + width) * this.matA + (dy + height) * this.matC + rX;
            y = (dx + width) * this.matB + (dy + height) * this.matD + rY;
            var var202: Float = x * rA + y * rC;
            var var205: Float = x * rB + y * rD;
            if (var202 < out.xMin) {
                out.xMin = var202;
            }
            if (out.xMax < var202) {
                out.xMax = var202;
            }
            if (var205 < out.yMin) {
                out.yMin = var205;
            }
            if (out.yMax < var205) {
                out.yMax = var205;
            }
            return;
        }
    }

    public function getObjectsCount(): Int {
        var k: Int = 0;
        for (c in this.children) {
            k += c.getObjectsCount() + 1;
        }
        return k;
    }

    public function localToGlobal(pt: h2d.col.Point): h2d.col.Point {
        this.syncPos();
        if (pt == null) {
            pt = new h2d.col.Point();
        }
        var px: Float = pt.x * this.matA + pt.y * this.matC + this.absX;
        var py: Float = pt.x * this.matB + pt.y * this.matD + this.absY;
        pt.x = px;
        pt.y = py;
        return pt;
    }

    public function globalToLocal(pt: h2d.col.Point): h2d.col.Point {
        this.syncPos();
        pt.x -= this.absX;
        pt.y -= this.absY;
        var invDet: Float = 1.0 / (this.matA * this.matD - this.matB * this.matC);
        var px: Float = (pt.x * this.matD - pt.y * this.matC) * invDet;
        var py: Float = (-pt.x * this.matB + pt.y * this.matA) * invDet;
        pt.x = px;
        pt.y = py;
        return pt;
    }

    public function getScene(): h2d.Scene {
        var p: h2d.Object<Dynamic> = this;
        while (p.parent != null) {
            p = p.parent;
        }
        return Std.downcast(p, h2d.Scene);
    }

    public function set_visible(b: Bool): Bool {
        if (this.visible == b) {
            return b;
        }
        this.visible = b;
        if (this.parentContainer != null) {
            this.parentContainer.contentChanged(this);
        }
        return b;
    }

    public function addChild(s: h2d.Object<Dynamic>): Void {
        this.addChildAt(s, this.children.length);
    }

    public function addChildAt(s: h2d.Object<Dynamic>, pos: Int): Void {
        if (pos < 0) {
            pos = 0;
        }
        if (this.children.length < pos) {
            pos = this.children.length;
        }
        var p: h2d.Object<Dynamic> = this;
        while (p != null) {
            if (p == s) {
                throw "Recursive addChild";
            }
            p = p.parent;
        }
        if (s.parent != null) {
            var old: Bool = s.allocated;
            s.allocated = false;
            s.parent.removeChild(s);
            s.allocated = old;
        }
        this.children.insert(pos, s);
        if (!this.allocated && s.allocated) {
            s.onRemove();
        }
        s.parent = this;
        s.parentContainer = this.parentContainer;
        s.posChanged = true;
        if (this.allocated) {
            if (!s.allocated) {
                s.onAdd();
            } else {
                s.onParentChanged();
            }
        }
        if (this.parentContainer != null) {
            this.parentContainer.contentChanged(this);
        }
    }

    public function onParentChanged(): Void {
        for (c in this.children) {
            c.onParentChanged();
        }
    }

    public function onAdd(): Void {
        this.allocated = true;
        if (this.filter != null) {
            this.filter.bind(this);
        }
        for (c in this.children) {
            c.onAdd();
        }
    }

    public function onRemove(): Void {
        this.allocated = false;
        if (this.filter != null) {
            this.filter.unbind(this);
        }
        for (c in this.children) {
            c.onRemove();
        }
    }

    public function removeChild(s: h2d.Object<Dynamic>): Void {
        if (this.children.remove(s)) {
            if (s.allocated) {
                s.onRemove();
            }
            s.parent = null;
            if (s.parentContainer != null) {
                s.setParentContainer(null);
            }
            s.posChanged = true;
            if (this.parentContainer != null) {
                this.parentContainer.contentChanged(this);
            }
        }
    }

    public function setParentContainer(c: h2d.Object<Dynamic>): Void {
        this.parentContainer = c;
        for (s in this.children) {
            s.setParentContainer(c);
        }
    }

    public function removeChildren(): Void {
        while (this.children.length > 0) {
            this.removeChild(this.children[0]);
        }
    }

    public function remove(): Void {
        if (this.parent != null) {
            this.parent.removeChild(this);
        }
    }

    public function drawTo(t: h3d.mat.Texture): Void {
        var s: h2d.Scene = this.getScene();
        var needDispose: Bool = s == null;
        if (s == null) {
            s = new h2d.Scene();
        }
        s.drawImplTo(this, t);
        if (needDispose) {
            s.dispose();
        }
    }

    public function draw(ctx: h2d.RenderContext): Void {
    }

    public function sync(ctx: h2d.RenderContext): Void {
        var c: h2d.Object<Dynamic>;
        var var13: h2d.Object<Dynamic>;
        var changed: Bool = this.posChanged;
        if (changed) {
            this.calcAbsPos();
            this.posChanged = false;
        }
        this.lastFrame = ctx.frame;
        var p: Int = 0;
        var len: Int = this.children.length;
        while (p < len) {
            c = this.children[p];
            if (c == null) {
                break;
            }
            if (c.lastFrame != ctx.frame) {
                if (changed) {
                    c.posChanged = true;
                }
                c.sync(ctx);
            }
            var13 = this.children[p];
            if (var13 != c) {
                p = 0;
                len = this.children.length;
            } else {
                p++;
            }
        }
    }

    public function syncPos(): Void {
        if (this.parent != null) {
            this.parent.syncPos();
        }
        if (this.posChanged) {
            this.calcAbsPos();
            for (c in this.children) {
                c.posChanged = true;
            }
            this.posChanged = false;
        }
    }

    public function calcAbsPos(): Void {
        var cr: Float;
        var sr: Float;
        var parentMatA: Float;
        var parentMatB: Float;
        var parentMatC: Float;
        var parentMatD: Float;
        var sr1: Float;
        var var50: Float;
        var tmpB: Float;
        var tmpC: Float;
        var tmpD: Float;
        if (this.parent == null) {
            if (this.rotation == 0.0) {
                cr = 1.0;
                sr = 0.0;
                this.matA = this.scaleX;
                this.matB = 0.0;
                this.matC = 0.0;
                this.matD = this.scaleY;
            } else {
                cr = Math.cos(this.rotation);
                sr = Math.sin(this.rotation);
                this.matA = this.scaleX * cr;
                this.matB = this.scaleX * sr;
                this.matC = this.scaleY * -sr;
                this.matD = this.scaleY * cr;
            }
            this.absX = this.x;
            this.absY = this.y;
        } else {
            if (this.rotation == 0.0) {
                parentMatA = this.parent.matA;
                this.matA = this.scaleX * parentMatA;
                parentMatB = this.parent.matB;
                this.matB = this.scaleX * parentMatB;
                parentMatC = this.parent.matC;
                this.matC = this.scaleY * parentMatC;
                parentMatD = this.parent.matD;
                this.matD = this.scaleY * parentMatD;
            } else {
                cr = Math.cos(this.rotation);
                sr1 = Math.sin(this.rotation);
                var50 = this.scaleX * cr;
                tmpB = this.scaleX * sr1;
                tmpC = this.scaleY * -sr1;
                tmpD = this.scaleY * cr;
                this.matA = var50 * this.parent.matA + tmpB * this.parent.matC;
                this.matB = var50 * this.parent.matB + tmpB * this.parent.matD;
                this.matC = tmpC * this.parent.matA + tmpD * this.parent.matC;
                this.matD = tmpC * this.parent.matB + tmpD * this.parent.matD;
            }
            var var86: Float = this.x * this.parent.matA + this.y * this.parent.matC;
            var parentAbsX: Float = this.parent.absX;
            this.absX = var86 + parentAbsX;
            var var98: Float = this.x * this.parent.matB + this.y * this.parent.matD;
            var parentAbsY: Float = this.parent.absY;
            this.absY = var98 + parentAbsY;
        }
    }

    public function emitTile(ctx: h2d.RenderContext, tile: h2d.Tile): Void {
        if (h2d.Object.nullDrawable == null) {
            h2d.Object.nullDrawable = new h2d.Drawable(null);
        }
        h2d.Object.nullDrawable.absX = this.absX;
        h2d.Object.nullDrawable.absY = this.absY;
        h2d.Object.nullDrawable.matA = this.matA;
        h2d.Object.nullDrawable.matB = this.matB;
        h2d.Object.nullDrawable.matC = this.matC;
        h2d.Object.nullDrawable.matD = this.matD;
        ctx.drawTile(h2d.Object.nullDrawable, tile);
    }

    public function clipBounds(ctx: h2d.RenderContext, bounds: h2d.col.Bounds): Void {
        var matA: Float;
        var matB: Float;
        var matC: Float;
        var matD: Float;
        var absX: Float;
        var absY: Float;
        var var232: Float;
        var var235: Float;
        var var28: Float;
        var var30: Float;
        var view: h2d.col.Bounds = ctx.tmpBounds;
        if (ctx.inFilter != null) {
            var f1: h3d.Vector = ctx.baseShader.filterMatrixA__;
            var f2: h3d.Vector = ctx.baseShader.filterMatrixB__;
            matA = this.matA * f1.x + this.matB * f1.y;
            matB = this.matA * f2.x + this.matB * f2.y;
            matC = this.matC * f1.x + this.matD * f1.y;
            matD = this.matC * f2.x + this.matD * f2.y;
            absX = this.absX * f1.x + this.absY * f1.y + f1.z;
            absY = this.absX * f2.x + this.absY * f2.y + f2.z;
        } else {
            matA = this.matA;
            matB = this.matB;
            matC = this.matC;
            matD = this.matD;
            absX = this.absX;
            absY = this.absY;
        }
        view.xMin = 1e+20;
        view.yMin = 1e+20;
        view.xMax = -1e+20;
        view.yMax = -1e+20;
        var boundsXMin: Float = bounds.xMin;
        var boundsYMin: Float = bounds.yMin;
        var var84: Float = boundsXMin * matA + boundsYMin * matC + absX;
        var var87: Float = boundsXMin * matB + boundsYMin * matD + absY;
        if (var84 < view.xMin) {
            view.xMin = var84;
        }
        if (view.xMax < var84) {
            view.xMax = var84;
        }
        if (var87 < view.yMin) {
            view.yMin = var87;
        }
        if (view.yMax < var87) {
            view.yMax = var87;
        }
        var boundsXMax: Float = bounds.xMax;
        var boundsYMin2: Float = bounds.yMin;
        var var96: Float = boundsXMax * matA + boundsYMin2 * matC + absX;
        var var100: Float = boundsXMax * matB + boundsYMin2 * matD + absY;
        if (var96 < view.xMin) {
            view.xMin = var96;
        }
        if (view.xMax < var96) {
            view.xMax = var96;
        }
        if (var100 < view.yMin) {
            view.yMin = var100;
        }
        if (view.yMax < var100) {
            view.yMax = var100;
        }
        var boundsXMin2: Float = bounds.xMin;
        var boundsYMax: Float = bounds.yMax;
        var var110: Float = boundsXMin2 * matA + boundsYMax * matC + absX;
        var var114: Float = boundsXMin2 * matB + boundsYMax * matD + absY;
        if (var110 < view.xMin) {
            view.xMin = var110;
        }
        if (view.xMax < var110) {
            view.xMax = var110;
        }
        if (var114 < view.yMin) {
            view.yMin = var114;
        }
        if (view.yMax < var114) {
            view.yMax = var114;
        }
        var boundsXMax2: Float = bounds.xMax;
        var boundsYMax2: Float = bounds.yMax;
        var var124: Float = boundsXMax2 * matA + boundsYMax2 * matC + absX;
        var var128: Float = boundsXMax2 * matB + boundsYMax2 * matD + absY;
        if (var124 < view.xMin) {
            view.xMin = var124;
        }
        if (view.xMax < var124) {
            view.xMax = var124;
        }
        if (var128 < view.yMin) {
            view.yMin = var128;
        }
        if (view.yMax < var128) {
            view.yMax = var128;
        }
        var viewXMin: Float = view.xMin;
        if (viewXMin < ctx.curX) {
            view.xMin = ctx.curX;
        }
        var viewYMin: Float = view.yMin;
        if (viewYMin < ctx.curY) {
            view.yMin = ctx.curY;
        }
        if (ctx.curX + ctx.curWidth < view.xMax) {
            view.xMax = ctx.curX + ctx.curWidth;
        }
        if (ctx.curY + ctx.curHeight < view.yMax) {
            view.yMax = ctx.curY + ctx.curHeight;
        }
        var invDet: Float = 1.0 / (matA * matD - matB * matC);
        var sxMin: Float = view.xMin;
        var syMin: Float = view.yMin;
        var sxMax: Float = view.xMax;
        var syMax: Float = view.yMax;
        view.xMin = 1e+20;
        view.yMin = 1e+20;
        view.xMax = -1e+20;
        view.yMax = -1e+20;
        var var167: Float = sxMin - absX;
        var var171: Float = (var167 * matD - (syMin - absY) * matC) * invDet;
        var var175: Float = (-var167 * matB + (syMin - absY) * matA) * invDet;
        if (var171 < view.xMin) {
            view.xMin = var171;
        }
        if (view.xMax < var171) {
            view.xMax = var171;
        }
        if (var175 < view.yMin) {
            view.yMin = var175;
        }
        if (view.yMax < var175) {
            view.yMax = var175;
        }
        var var180: Float = sxMax - absX;
        var var186: Float = (var180 * matD - (syMin - absY) * matC) * invDet;
        var var191: Float = (-var180 * matB + (syMin - absY) * matA) * invDet;
        if (var186 < view.xMin) {
            view.xMin = var186;
        }
        if (view.xMax < var186) {
            view.xMax = var186;
        }
        if (var191 < view.yMin) {
            view.yMin = var191;
        }
        if (view.yMax < var191) {
            view.yMax = var191;
        }
        var var197: Float = sxMin - absX;
        var var203: Float = (var197 * matD - (syMax - absY) * matC) * invDet;
        var var208: Float = (-var197 * matB + (syMax - absY) * matA) * invDet;
        if (var203 < view.xMin) {
            view.xMin = var203;
        }
        if (view.xMax < var203) {
            view.xMax = var203;
        }
        if (var208 < view.yMin) {
            view.yMin = var208;
        }
        if (view.yMax < var208) {
            view.yMax = var208;
        }
        var var214: Float = sxMax - absX;
        var var220: Float = (var214 * matD - (syMax - absY) * matC) * invDet;
        var var225: Float = (-var214 * matB + (syMax - absY) * matA) * invDet;
        if (var220 < view.xMin) {
            view.xMin = var220;
        }
        if (view.xMax < var220) {
            view.xMax = var220;
        }
        if (var225 < view.yMin) {
            view.yMin = var225;
        }
        if (view.yMax < var225) {
            view.yMax = var225;
        }
        var boundsXMin3: Float = bounds.xMin;
        var viewXMin2: Float = view.xMin;
        if (boundsXMin3 < viewXMin2) {
            var232 = viewXMin2;
        } else {
            var232 = boundsXMin3;
        }
        bounds.xMin = var232;
        var boundsYMin3: Float = bounds.yMin;
        var viewYMin2: Float = view.yMin;
        if (boundsYMin3 < viewYMin2) {
            var235 = viewYMin2;
        } else {
            var235 = boundsYMin3;
        }
        bounds.yMin = var235;
        var boundsXMax3: Float = bounds.xMax;
        var viewXMax: Float = view.xMax;
        if (viewXMax < boundsXMax3) {
            var28 = viewXMax;
        } else {
            var28 = boundsXMax3;
        }
        bounds.xMax = var28;
        var boundsYMax3: Float = bounds.yMax;
        var viewYMax: Float = view.yMax;
        if (viewYMax < boundsYMax3) {
            var30 = viewYMax;
        } else {
            var30 = boundsYMax3;
        }
        bounds.yMax = var30;
    }

    public function drawFilters(ctx: h2d.RenderContext): Void {
        if (!ctx.pushFilter(this)) {
            return;
        }
        var bounds: h2d.col.Bounds = ctx.tmpBounds;
        var total: h2d.col.Bounds = new h2d.col.Bounds();
        var maxExtent: Float = -1.0;
        this.filter.sync(ctx, this);
        if (this.filter.autoBounds) {
            maxExtent = this.filter.boundsExtend;
        } else {
            this.filter.getBounds(this, bounds);
            if (bounds.xMin < total.xMin) {
                total.xMin = bounds.xMin;
            }
            if (total.xMax < bounds.xMax) {
                total.xMax = bounds.xMax;
            }
            if (bounds.yMin < total.yMin) {
                total.yMin = bounds.yMin;
            }
            if (total.yMax < bounds.yMax) {
                total.yMax = bounds.yMax;
            }
        }
        if (maxExtent >= 0.0) {
            this.getBounds(this, bounds);
            bounds.xMin -= maxExtent;
            bounds.yMin -= maxExtent;
            bounds.xMax += maxExtent;
            bounds.yMax += maxExtent;
            if (bounds.xMin < total.xMin) {
                total.xMin = bounds.xMin;
            }
            if (total.xMax < bounds.xMax) {
                total.xMax = bounds.xMax;
            }
            if (bounds.yMin < total.yMin) {
                total.yMin = bounds.yMin;
            }
            if (total.yMax < bounds.yMax) {
                total.yMax = bounds.yMax;
            }
        }
        this.clipBounds(ctx, total);
        var xMin: Int = Math.floor(total.xMin + 1e-10);
        var yMin: Int = Math.floor(total.yMin + 1e-10);
        var width: Int = Math.ceil(total.xMax - xMin - 1e-10);
        var height: Int = Math.ceil(total.yMax - yMin - 1e-10);
        if (width <= 0 || height <= 0 || total.xMax < total.xMin) {
            return;
        }
        var t: h3d.mat.Texture = ctx.textures.allocTarget("filterTemp", width, height, false, null, null);
        ctx.pushTarget(t, xMin, yMin, width, height);
        ctx.engine.clear(0, null, null);
        var oldAlpha: Float = ctx.globalAlpha;
        var shader_: h3d.shader.Base2d = ctx.baseShader;
        var shader_FilterMatrixA__: h3d.Vector = shader_.filterMatrixA__;
        var x3: Float = shader_FilterMatrixA__.x;
        var y2: Float = shader_FilterMatrixA__.y;
        var z2: Float = shader_FilterMatrixA__.z;
        var w2: Float = shader_FilterMatrixA__.w;
        var shader_FilterMatrixB__: h3d.Vector = shader_.filterMatrixB__;
        var x2: Float = shader_FilterMatrixB__.x;
        var y3: Float = shader_FilterMatrixB__.y;
        var z3: Float = shader_FilterMatrixB__.z;
        var w3: Float = shader_FilterMatrixB__.w;
        var oldF: h2d.Object<Dynamic> = ctx.inFilter;
        var invDet: Float = 1.0 / (this.matA * this.matD - this.matB * this.matC);
        var invA: Float = this.matD * invDet;
        var invB: Float = -this.matB * invDet;
        var invC: Float = -this.matC * invDet;
        var invD: Float = this.matA * invDet;
        var invX: Float = -(this.absX * invA + this.absY * invC);
        var invY: Float = -(this.absX * invB + this.absY * invD);
        var shader_FilterMatrixA__2: h3d.Vector = shader_.filterMatrixA__;
        shader_FilterMatrixA__2.x = invA;
        shader_FilterMatrixA__2.y = invC;
        shader_FilterMatrixA__2.z = invX;
        shader_FilterMatrixA__2.w = 1.0;
        var shader_FilterMatrixB__2: h3d.Vector = shader_.filterMatrixB__;
        shader_FilterMatrixB__2.x = invB;
        shader_FilterMatrixB__2.y = invD;
        shader_FilterMatrixB__2.z = invY;
        shader_FilterMatrixB__2.w = 1.0;
        ctx.globalAlpha = 1.0;
        this.draw(ctx);
        var children2: Array<h2d.Object<Dynamic>> = cast this.children;
        for (c in children2) {
            c.drawRec(ctx);
        }
        var finalTile: h2d.Tile = h2d.Tile.fromTexture(t);
        finalTile.dx = xMin;
        finalTile.dy = yMin;
        var prev: h2d.Tile = finalTile;
        finalTile = this.filter.draw(ctx, finalTile);
        if (finalTile != prev && finalTile != null) {
            finalTile.dx += xMin;
            finalTile.dy += yMin;
        }
        var shader_FilterMatrixA__3: h3d.Vector = shader_.filterMatrixA__;
        shader_FilterMatrixA__3.x = x3;
        shader_FilterMatrixA__3.y = y2;
        shader_FilterMatrixA__3.z = z2;
        shader_FilterMatrixA__3.w = w2;
        var shader_FilterMatrixB__3: h3d.Vector = shader_.filterMatrixB__;
        shader_FilterMatrixB__3.x = x2;
        shader_FilterMatrixB__3.y = y3;
        shader_FilterMatrixB__3.z = z3;
        shader_FilterMatrixB__3.w = w3;
        ctx.popTarget();
        ctx.popFilter();
        if (finalTile == null) {
            return;
        }
        ctx.currentBlend = null;
        ctx.inFilterBlend = this.blendMode;
        ctx.globalAlpha = oldAlpha * this.alpha;
        this.emitTile(ctx, finalTile);
        ctx.globalAlpha = oldAlpha;
        ctx.inFilterBlend = null;
        ctx.currentBlend = null;
    }

    public function drawRec(ctx: h2d.RenderContext): Void {
        var nchilds: Int;
        if (!this.visible) {
            return;
        }
        if (this.posChanged) {
            this.calcAbsPos();
            for (c in this.children) {
                c.posChanged = true;
            }
            this.posChanged = false;
        }
        if (this.filter != null) {
            this.drawFilters(ctx);
        } else {
            var old: Float = ctx.globalAlpha;
            ctx.globalAlpha *= this.alpha;
            if (ctx.front2back) {
                nchilds = this.children.length;
                for (i in 0...nchilds) {
                    this.children[nchilds - 1 - i].drawRec(ctx);
                }
                this.draw(ctx);
            } else {
                this.draw(ctx);
                for (c in this.children) {
                    c.drawRec(ctx);
                }
            }
            ctx.globalAlpha = old;
        }
    }

    public function getChildIndex(o: h2d.Object<Dynamic>): Int {
        var childrenLength: Int = this.children.length;
        for (i in 0...childrenLength) {
            if (this.children[i] == o) {
                return i;
            }
        }
        return -1;
    }

    public function getObjectByName(name: String): h2d.Object<Dynamic> {
        var o: h2d.Object<Dynamic>;
        if (this.name == name) {
            return this;
        }
        for (c in this.children) {
            o = c.getObjectByName(name);
            if (o != null) {
                return o;
            }
        }
        return null;
    }

    public function toString(): String {
        var c: String = Type.getClassName(Type.getClass(this));
        if (this.name == null) {
            return c;
        }
        return this.name + "(" + c + ")";
    }

    public function contentChanged(s: h2d.Object<Dynamic>): Void {
    }

    public function constraintSize(maxWidth: Float, maxHeight: Float): Void {
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }
}
