package h3d.scene;

class Interactive extends hxd.impl.Serializable.Object implements hxd.Interactive {
    public var shape: { function rayIntersection(a0: h3d.col.Ray, a1: Bool): Float; };
    public var preciseShape: { function rayIntersection(a0: h3d.col.Ray, a1: Bool): Float; };
    public var priority: Int;
    public var cursor: hxd.Cursor;
    public var cancelEvents: Bool;
    public var propagateEvents: Bool;
    public var enableRightButton: Bool;
    public var bestMatch: Bool;
    public var scene: h3d.scene.Scene;
    public var mouseDownButton: Int;
    public var hitPoint: h3d.Vector;

    public function new(shape: { function rayIntersection(a0: h3d.col.Ray, a1: Bool): Float; }, parent: hxd.impl.Serializable.Object) {
        this.hitPoint = new h3d.Vector();
        this.mouseDownButton = -1;
        this.propagateEvents = false;
        this.cancelEvents = false;
        super(parent);
        this.shape = shape;
        this.set_cursor(hxd.Cursor.Button);
    }

    public override function onAdd(): Void {
        this.scene = super.getScene();
        if (this.scene != null) {
            this.scene.addEventTarget(this);
        }
        super.onAdd();
    }

    public override function onRemove(): Void {
        if (this.scene != null) {
            this.scene.removeEventTarget(this);
            this.scene = null;
        }
        super.onRemove();
    }

    public function getInteractiveScene(): CrashlinkStructs.Rec286 {
        return this.scene;
    }

    public function handleEvent(e: hxd.Event): Void {
        if (this.propagateEvents) {
            e.propagate = true;
        }
        if (this.cancelEvents) {
            e.cancel = true;
        }
        var var4: Int = Type.enumIndex(e.kind);
        switch (var4) {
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

    public function set_cursor(c: hxd.Cursor): hxd.Cursor {
        this.cursor = c;
        if (this.isOver() && this.cursor != null) {
            hxd.System.setCursor(this.cursor);
        }
        return c;
    }

    public function isOver(): Bool {
        return this.scene != null && this.scene.events != null && this.scene.events.currentOver == this;
    }

    public dynamic function onTextInput(e: hxd.Event): Void {
    }

    public dynamic function onCheck(e: hxd.Event): Void {
    }

    public dynamic function onKeyDown(e: hxd.Event): Void {
    }

    public dynamic function onKeyUp(e: hxd.Event): Void {
    }

    public dynamic function onFocusLost(e: hxd.Event): Void {
    }

    public dynamic function onFocus(e: hxd.Event): Void {
    }

    public dynamic function onWheel(e: hxd.Event): Void {
    }

    public dynamic function onMove(e: hxd.Event): Void {
    }

    public dynamic function onClick(e: hxd.Event): Void {
    }

    public dynamic function onRelease(e: hxd.Event): Void {
    }

    public dynamic function onPush(e: hxd.Event): Void {
    }

    public dynamic function onOut(e: hxd.Event): Void {
    }

    public dynamic function onOver(e: hxd.Event): Void {
    }
}
