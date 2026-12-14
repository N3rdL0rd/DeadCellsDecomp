package h2d;

class Scene extends h2d.Layers implements hxd.InteractiveScene {
    public var width: Int;
    public var height: Int;
    public var zoom: Int;
    public var fixedSize: Bool;
    public var interactive: Array<h2d.Interactive>;
    public var eventListeners: Array<((hxd.Event) -> Void)>;
    public var ctx: h2d.RenderContext;
    public var window: hxd.Window;
    public var events: hxd.SceneEvents;
    public var shapePoint: h2d.col.Point;

    public function new() {
        this.zoom = 0;
        super(null);
        var e: h3d.Engine = h3d.Engine.CURRENT;
        this.ctx = new h2d.RenderContext(this);
        this.width = e.width;
        this.height = e.height;
        this.interactive = new Array();
        this.eventListeners = new Array();
        this.shapePoint = new h2d.col.Point();
        this.window = hxd.Window.getInstance();
        this.posChanged = true;
    }

    public function setEvents(events: hxd.SceneEvents): Void {
        this.events = events;
    }

    public function set_zoom(v: Int): Int {
        var e: h3d.Engine = h3d.Engine.CURRENT;
        var twidth: Int = Math.ceil(this.window.get_width() / v);
        var theight: Int = Math.ceil(this.window.get_height() / v);
        var totalWidth: Int = twidth * v;
        var totalHeight: Int = theight * v;
        if (totalWidth != e.width || totalHeight != e.height) {
            e.resize(totalWidth, totalHeight);
        }
        this.setFixedSize(twidth, theight);
        this.zoom = v;
        return v;
    }

    public function setFixedSize(w: Int, h: Int): Void {
        this.width = w;
        this.height = h;
        this.fixedSize = true;
        this.posChanged = true;
    }

    public function checkResize(): Void {
        var scale: Int;
        if (this.fixedSize && this.zoom == 0) {
            return;
        }
        var engine: h3d.Engine = h3d.Engine.CURRENT;
        if (this.zoom == 0) {
            scale = 1;
        } else {
            scale = this.zoom;
        }
        var var11: Int = this.width * scale;
        if (var11 != engine.width || this.height * scale != engine.height) {
            this.width = engine.width;
            this.height = engine.height;
            this.posChanged = true;
            if (this.zoom != 0) {
                this.set_zoom(this.zoom);
            }
        }
    }

    public function dispatchListeners(event: hxd.Event): Void {
        this.screenToLocal(event);
        for (l in this.eventListeners) {
            l(event);
            if (!event.propagate) {
                break;
            }
        }
    }

    public function isInteractiveVisible(i: CrashlinkStructs.Rec281): Bool {
        var s: h2d.Object<Dynamic> = (cast i : h2d.Object<Dynamic>);
        while (s != null) {
            if (!s.visible) {
                return false;
            }
            s = s.parent;
        }
        return true;
    }

    public function screenToLocal(e: hxd.Event): Void {
        var x: Float = e.relX * this.width / (this.window.get_width() * this.scaleX) - this.x;
        var y: Float = e.relY * this.height / (this.window.get_height() * this.scaleY) - this.y;
        var rx: Float = x * this.matA + y * this.matB + this.absX;
        var ry: Float = x * this.matC + y * this.matD + this.absY;
        e.relX = rx;
        e.relY = ry;
    }

    public function dispatchEvent(event: hxd.Event, to: CrashlinkStructs.Rec281): Void {
        var i: h2d.Interactive = (cast to : h2d.Interactive);
        this.screenToLocal(event);
        var rx: Float = event.relX;
        var ry: Float = event.relY;
        var dx: Float = rx - i.absX;
        var dy: Float = ry - i.absY;
        var w1: Float = i.width * i.matA;
        var h1: Float = i.width * i.matC;
        var ky: Float = h1 * dx + w1 * dy;
        var w2: Float = i.height * i.matB;
        var h2: Float = i.height * i.matD;
        var kx: Float = w2 * dy + h2 * dx;
        var max: Float = w1 * h2 - h1 * w2;
        event.relX = kx / max * i.width;
        event.relY = ky / max * i.height;
        i.handleEvent(event);
    }

    public function handleEvent(event: hxd.Event, last: CrashlinkStructs.Rec281): CrashlinkStructs.Rec281 {
        var index: Int;
        var i: h2d.Interactive;
        var dx: Float;
        var dy: Float;
        var w1: Float;
        var h1: Float;
        var ky: Float;
        var w2: Float;
        var h2: Float;
        var kx: Float;
        var max: Float;
        var visible: Bool;
        var p: h2d.Object<Dynamic>;
        this.screenToLocal(event);
        var rx: Float = event.relX;
        var ry: Float = event.relY;
        if (last == null) {
            index = 0;
        } else {
            index = this.interactive.indexOf((cast last : h2d.Interactive), null) + 1;
        }
        var pt: h2d.col.Point = this.shapePoint;
        var interactiveLength: Int = this.interactive.length;
        for (idx in index...interactiveLength) {
            i = this.interactive[idx];
            if (i == null) {
                break;
            }
            dx = rx - i.absX;
            dy = ry - i.absY;
            if (i.shape != null) {
                pt.x = (dx * i.matD - dy * i.matC) * i.invDet + i.shapeX;
                pt.y = (-dx * i.matB + dy * i.matA) * i.invDet + i.shapeY;
                if (!i.shape.contains(pt)) {
                    continue;
                }
                dx = pt.x - i.shapeX;
                dy = pt.y - i.shapeY;
            } else {
                w1 = i.width * i.matA;
                h1 = i.width * i.matC;
                ky = h1 * dx + w1 * dy;
                if (ky < 0.0) {
                    continue;
                }
                w2 = i.height * i.matB;
                h2 = i.height * i.matD;
                kx = w2 * dy + h2 * dx;
                if (kx < 0.0) {
                    continue;
                }
                max = w1 * h2 - h1 * w2;
                if (!(ky >= max) && !(kx >= max)) {
                    dx = kx / max * i.width;
                    dy = ky / max * i.height;
                } else {
                    continue;
                }
            }
            visible = true;
            p = i;
            while (p != null) {
                if (!p.visible) {
                    visible = false;
                    break;
                }
                p = p.parent;
            }
            if (!visible) {
                continue;
            }
            event.relX = dx;
            event.relY = dy;
            i.handleEvent(event);
            if (event.cancel) {
                event.cancel = false;
                event.propagate = false;
            } else {
                return i;
            }
        }
        return null;
    }

    public function startDrag(onEvent: ((hxd.Event) -> Void), onCancel: (Void -> Void), refEvent: hxd.Event): Void {
        this.events.startDrag((this_) -> {
        this.screenToLocal(this_);
        onEvent(this_);
        return;
    }, onCancel, refEvent);
    }

    public function stopDrag(): Void {
        this.events.stopDrag();
    }

    public function addEventTarget(i: h2d.Interactive): Void {
        var i1: h2d.Object<Dynamic>;
        var i2: h2d.Object<Dynamic>;
        var lv1: Int;
        var var17: h2d.Object<Dynamic>;
        var var30: Int;
        var parent3: h2d.Object<Dynamic>;
        var lv2: Int;
        var p1: h2d.Object<Dynamic>;
        var p2: h2d.Object<Dynamic>;
        var p1Parent: h2d.Object<Dynamic>;
        var p2Parent: h2d.Object<Dynamic>;
        var p1Parent2: h2d.Object<Dynamic>;
        var var21: Int;
        var p1Children: Array<Dynamic>;
        var childrenLength: Int;
        var var40: Int;
        var p2Children: Array<Dynamic>;
        var childrenLength2: Int;
        var var3: h2d.Object<Dynamic> = i;
        var var5: Int = 0;
        while (var3 != null) {
            var parent2: h2d.Object<Dynamic> = var3.parent;
            var3 = var3.parent;
            var5++;
        }
        var interactiveLength: Int = this.interactive.length;
        for (index in 0...interactiveLength) {
            i1 = i;
            i2 = this.interactive[index];
            lv1 = var5;
            var17 = i2;
            var30 = 0;
            while (var17 != null) {
                parent3 = var17.parent;
                var17 = var17.parent;
                var30++;
            }
            lv2 = var30;
            p1 = i;
            p2 = i2;
            while (lv2 < lv1) {
                i1 = p1;
                p1Parent = p1.parent;
                p1 = p1.parent;
                lv1--;
            }
            while (lv1 < lv2) {
                i2 = p2;
                p2Parent = p2.parent;
                p2 = p2.parent;
                lv2--;
            }
            while (p1 != p2) {
                i1 = p1;
                p1Parent2 = p1.parent;
                p1 = p1.parent;
                i2 = p2;
                p2 = p2.parent;
            }
            var21 = -1;
            p1Children = p1.children;
            childrenLength = p1.children.length;
            for (var25 in 0...childrenLength) {
                if (p1.children[var25] == i1) {
                    var21 = var25;
                    break;
                }
            }
            var40 = -1;
            p2Children = p2.children;
            childrenLength2 = p2.children.length;
            for (var43 in 0...childrenLength2) {
                if (p2.children[var43] == i2) {
                    var40 = var43;
                    break;
                }
            }
            if (var40 < var21) {
                this.interactive.insert(index, i);
                return;
            }
        }
        this.interactive.push(i);
    }

    public function removeEventTarget(i: h2d.Interactive, notify: Bool = false): Void {
        this.interactive.remove(i);
        if (notify && this.events != null) {
            this.events.onRemove(i);
        }
    }

    public function dispose(): Void {
        if (this.allocated) {
            super.onRemove();
        }
        this.ctx.dispose();
    }

    public function setElapsedTime(v: Float): Void {
        this.ctx.elapsedTime = v;
    }

    public function drawImplTo(s: h2d.Object<Dynamic>, t: h3d.mat.Texture): Void {
        if (t.flags & 1 == 0) {
            throw "Can only draw to texture created with Target flag";
        }
        var needClear: Bool = t.flags & 256 == 0;
        this.ctx.engine = h3d.Engine.CURRENT;
        this.ctx.engine.begin();
        this.ctx.globalAlpha = this.alpha;
        this.ctx.begin();
        this.ctx.pushTarget(t);
        if (needClear) {
            this.ctx.engine.clear(0, null, null);
        }
        s.drawRec(this.ctx);
        this.ctx.popTarget();
    }

    public function render(engine: h3d.Engine): Void {
        this.ctx.engine = engine;
        var ctx2: h2d.RenderContext = this.ctx;
        ctx2.frame++;
        var ctx3: h2d.RenderContext = this.ctx;
        ctx3.time += this.ctx.elapsedTime;
        this.ctx.globalAlpha = this.alpha;
        this.sync(this.ctx);
        if (this.children.length == 0) {
            return;
        }
        this.ctx.begin();
        this.ctx.drawScene();
        this.ctx.end();
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        if (!this.allocated) {
            super.onAdd();
        }
        this.checkResize();
        super.sync(ctx);
    }
}
