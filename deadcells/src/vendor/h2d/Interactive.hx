package h2d;

class Interactive extends h2d.Drawable implements hxd.Interactive {
    public var width: Float;
    public var height: Float;
    public var cursor: hxd.Cursor;
    public var isEllipse: Bool;
    public var cancelEvents: Bool;
    public var propagateEvents: Bool;
    public var backgroundColor: Null<Int>;
    public var enableRightButton: Bool;
    public var scene: h2d.Scene;
    public var mouseDownButton: Int;
    public var parentMask: h2d.Mask;
    public var invDet: Float;
    public var shape: { function contains(a0: h2d.col.Point): Bool; };
    public var shapeX: Float;
    public var shapeY: Float;

    public function new(width: Float, height: Float, parent: h2d.Object<Dynamic>, shape: { function contains(a0: h2d.col.Point): Bool; }) {
        this.shapeY = 0.0;
        this.shapeX = 0.0;
        this.mouseDownButton = -1;
        this.propagateEvents = false;
        this.cancelEvents = false;
        super(parent);
        this.width = width;
        this.height = height;
        this.shape = shape;
        this.set_cursor(hxd.Cursor.Button);
    }

    public override function onAdd(): Void {
        this.scene = super.getScene();
        if (this.scene != null) {
            this.scene.addEventTarget(this);
        }
        this.updateMask();
        super.onAdd();
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        if (this.backgroundColor != null) {
            super.emitTile(ctx, h2d.Tile.fromColor(cast(this.backgroundColor, Int), Std.int(this.width), Std.int(this.height), (cast(this.backgroundColor, Int) >>> 24) / 255.0, null));
        }
    }

    public override function getBoundsRec(relativeTo: h2d.Object<Dynamic>, out: h2d.col.Bounds, forSize: Bool): Void {
        super.getBoundsRec(relativeTo, out, forSize);
        if (this.backgroundColor != null || forSize) {
            super.addBounds(relativeTo, out, 0.0, 0.0, Std.int(this.width), Std.int(this.height));
        }
    }

    public override function onParentChanged(): Void {
        super.onParentChanged();
        if (this.scene != null) {
            this.scene.removeEventTarget(this);
            this.scene.addEventTarget(this);
        }
        this.updateMask();
    }

    public function updateMask(): Void {
        var m: h2d.Mask;
        this.parentMask = null;
        var p: h2d.Object<Dynamic> = this.parent;
        while (p != null) {
            var check: Bool = Std.is(p, h2d.Mask);
            if (check) {
                m = (cast p : h2d.Mask);
            } else {
                m = null;
            }
            if (m != null) {
                this.parentMask = m;
                break;
            }
            p = p.parent;
        }
    }

    public override function onRemove(): Void {
        if (this.scene != null) {
            this.scene.removeEventTarget(this, true);
            this.scene = null;
        }
        super.onRemove();
    }

    public function checkBounds(e: hxd.Event): Bool {
        var var2: Int = Type.enumIndex(e.kind);
        switch (var2) {
            case 4, 6, 7, 10:
            default:
                return true;
        }
        return false;
    }

    public function getInteractiveScene(): CrashlinkStructs.Rec286 {
        return this.scene;
    }

    public function handleEvent(e: hxd.Event): Void {
        if (this.parentMask != null && this.checkBounds(e)) {
            var p: h2d.Mask = this.parentMask;
            var pt: h2d.col.Point = new h2d.col.Point(e.relX, e.relY);
            super.localToGlobal(pt);
            var saveX: Float = pt.x;
            var saveY: Float = pt.y;
            while (p != null) {
                pt.x = saveX;
                pt.y = saveY;
                pt = p.globalToLocal(pt);
                if (!(pt.x < 0.0) && !(pt.y < 0.0) && !(p.width < pt.x) && !(p.height < pt.y)) {
                    p = p.parentMask;
                } else {
                    e.cancel = true;
                    return;
                }
            }
        }
        if (this.shape == null && this.isEllipse && this.checkBounds(e) && (e.relX - this.width * 0.5) / (this.width * 0.5) * ((e.relX - this.width * 0.5) / (this.width * 0.5)) + (e.relY - this.height * 0.5) / (this.height * 0.5) * ((e.relY - this.height * 0.5) / (this.height * 0.5)) > 1.0) {
            e.cancel = true;
            return;
        }
        if (this.propagateEvents) {
            e.propagate = true;
        }
        if (this.cancelEvents) {
            e.cancel = true;
        }
        var var51: Int = Type.enumIndex(e.kind);
        switch (var51) {
            case 0:
                if (this.enableRightButton || e.button == 0) {
                    this.mouseDownButton = e.button;
                    this.onPush(e);
                }
            case 1:
                if (this.enableRightButton || e.button == 0) {
                    this.onRelease(e);
                    if (this.mouseDownButton == e.button) {
                        this.onClick(e);
                    }
                }
                this.mouseDownButton = -1;
            case 2:
                this.onMove(e);
            case 3:
                this.onOver(e);
                if (!e.cancel && this.cursor != null) {
                    hxd.System.setCursor(this.cursor);
                }
            case 4:
                this.mouseDownButton = -1;
                this.onOut(e);
                if (!e.cancel) {
                    hxd.System.setCursor(hxd.Cursor.Default);
                }
            case 5:
                this.onWheel(e);
            case 6:
                this.onFocus(e);
            case 7:
                this.onFocusLost(e);
            case 8:
                this.onKeyDown(e);
            case 9:
                this.onKeyUp(e);
            case 10:
                if (this.enableRightButton || e.button == 0) {
                    e.kind = hxd.EventKind.ERelease;
                    this.onRelease(e);
                    e.kind = hxd.EventKind.EReleaseOutside;
                }
                this.mouseDownButton = -1;
            case 11:
                this.onTextInput(e);
            case 12:
                this.onCheck(e);
        }
    }

    public override function calcAbsPos(): Void {
        super.calcAbsPos();
        this.invDet = 1.0 / (this.matA * this.matD - this.matB * this.matC);
    }

    public function set_cursor(c: hxd.Cursor): hxd.Cursor {
        this.cursor = c;
        if (this.isOver() && this.cursor != null) {
            hxd.System.setCursor(this.cursor);
        }
        return c;
    }

    public function focus(): Void {
        if (this.scene == null || this.scene.events == null) {
            return;
        }
        this.scene.events.focus(this);
    }

    public function blur(): Void {
        if (this.hasFocus()) {
            this.scene.events.blur();
        }
    }

    public function isOver(): Bool {
        return this.scene != null && this.scene.events != null && this.scene.events.currentOver == this;
    }

    public function hasFocus(): Bool {
        return this.scene != null && this.scene.events != null && this.scene.events.currentFocus == this;
    }

    public dynamic function onOver(e: hxd.Event): Void {
    }

    public dynamic function onOut(e: hxd.Event): Void {
    }

    public dynamic function onPush(e: hxd.Event): Void {
    }

    public dynamic function onRelease(e: hxd.Event): Void {
    }

    public dynamic function onClick(e: hxd.Event): Void {
    }

    public dynamic function onMove(e: hxd.Event): Void {
    }

    public dynamic function onWheel(e: hxd.Event): Void {
    }

    public dynamic function onFocus(e: hxd.Event): Void {
    }

    public dynamic function onFocusLost(e: hxd.Event): Void {
    }

    public dynamic function onKeyUp(e: hxd.Event): Void {
    }

    public dynamic function onKeyDown(e: hxd.Event): Void {
    }

    public dynamic function onCheck(e: hxd.Event): Void {
    }

    public dynamic function onTextInput(e: hxd.Event): Void {
    }
}
