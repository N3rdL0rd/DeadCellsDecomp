package hxd;

class SceneEvents {
    public var window: hxd.Window;
    public var scenes: Array<CrashlinkStructs.Rec286>;
    public var currentOver: CrashlinkStructs.Rec281;
    public var currentFocus: hxd.Interactive;
    public var pendingEvents: Array<hxd.Event>;
    public var pushList: Array<CrashlinkStructs.Rec281>;
    public var currentDrag: { @:optional var f: ((hxd.Event) -> Void); @:optional var onCancel: (Void -> Void); @:optional var ref: Null<Int>; };
    public var mouseX: Float;
    public var mouseY: Float;
    public var lastTouch: Int;
    public var focusLost: hxd.Event;
    public var checkPos: hxd.Event;
    public var onOut: hxd.Event;
    public var isOut: Bool;

    public function new(window: hxd.Window) {
        this.isOut = false;
        this.onOut = new hxd.Event(hxd.EventKind.EOut);
        this.checkPos = new hxd.Event(hxd.EventKind.ECheck);
        this.focusLost = new hxd.Event(hxd.EventKind.EFocusLost);
        this.lastTouch = 0;
        this.mouseY = -1.0;
        this.mouseX = -1.0;
        this.scenes = ([] : Array<CrashlinkStructs.Rec286>);
        this.pendingEvents = ([] : Array<hxd.Event>);
        this.pushList = ([] : Array<CrashlinkStructs.Rec281>);
        if (window == null) {
            window = hxd.Window.getInstance();
        }
        this.window = window;
        window.addEventTarget(this.onEvent);
    }

    public function onRemove(i: hxd.Interactive): Void {
        if (i == this.currentFocus) {
            this.currentFocus = null;
        }
        if (i == this.currentOver) {
            this.currentOver = null;
            hxd.System.setCursor(hxd.Cursor.Default);
        }
        this.pushList.remove(i);
    }

    public function addScene(s: hxd.InteractiveScene, index: Null<Int>): Void {
        s.setEvents(this);
        if (index == null) {
            this.scenes.push(s);
        } else {
            this.scenes.insert(cast(index, Int), s);
        }
    }

    public function focus(i: hxd.Interactive): Void {
        if (this.currentFocus == i) {
            return;
        }
        if (i == null) {
            this.blur();
            return;
        }
        if (this.currentFocus != null) {
            this.blur();
            if (this.currentFocus != null) {
                return;
            }
        }
        var e: hxd.Event = new hxd.Event(hxd.EventKind.EFocus);
        i.handleEvent(e);
        if (!e.cancel) {
            this.currentFocus = i;
        }
    }

    public function blur(): Void {
        if (this.currentFocus == null) {
            return;
        }
        this.focusLost.cancel = false;
        this.currentFocus.handleEvent(this.focusLost);
        if (!this.focusLost.cancel) {
            this.currentFocus = null;
        }
    }

    public function checkFocus(): Void {
        if (this.currentFocus == null) {
            return;
        }
        var s: CrashlinkStructs.Rec286 = this.currentFocus.getInteractiveScene();
        if (s == null) {
            this.currentFocus = null;
            return;
        }
        if (!s.isInteractiveVisible(this.currentFocus)) {
            this.blur();
        }
    }

    public function emitEvent(event: hxd.Event): Void {
        var s: CrashlinkStructs.Rec286;
        var last: CrashlinkStructs.Rec281;
        var i: CrashlinkStructs.Rec281;
        var old: Bool;
        var oldKind: hxd.EventKind;
        var oldX: Float = event.relX;
        var oldY: Float = event.relY;
        var handled: Bool = false;
        var checkOver: Bool = false;
        var checkPush: Bool = false;
        var cancelFocus: Bool = false;
        var var10: Int = Type.enumIndex(event.kind);
        switch (var10) {
            case 0:
                cancelFocus = true;
                checkPush = true;
            case 1:
                checkPush = true;
            case 2, 12:
                checkOver = true;
            case 5, 8, 9, 11:
                if (this.currentFocus != null) {
                    event.relX = event.relY = 0.0;
                    this.currentFocus.handleEvent(event);
                    event.relX = oldX;
                    event.relY = oldY;
                    if (!event.propagate) {
                        return;
                    }
                }
        }
        var s: CrashlinkStructs.Rec286 = null;
        for (s_it in this.scenes) {
            s = s_it;
            last = null;
            while (true) {
                i = s.handleEvent(event, last);
                if (i == null) {
                    event.relX = oldX;
                    event.relY = oldY;
                    break;
                }
                if (checkOver) {
                    if (this.currentOver != i) {
                        this.onOut.cancel = false;
                        if (this.currentOver != null) {
                            this.currentOver.handleEvent(this.onOut);
                        }
                        if (!this.onOut.cancel) {
                            old = event.propagate;
                            oldKind = event.kind;
                            event.kind = hxd.EventKind.EOver;
                            event.cancel = false;
                            i.handleEvent(event);
                            if (event.cancel) {
                                this.currentOver = null;
                            } else {
                                this.currentOver = i;
                                checkOver = false;
                            }
                            event.kind = oldKind;
                            event.cancel = false;
                            event.propagate = old;
                        }
                    } else {
                        checkOver = false;
                    }
                } else {
                    if (checkPush) {
                        if (event.kind == hxd.EventKind.EPush) {
                            this.pushList.push(i);
                        } else {
                            this.pushList.remove(i);
                        }
                    }
                    if (cancelFocus && i == this.currentFocus) {
                        cancelFocus = false;
                    }
                }
                event.relX = oldX;
                event.relY = oldY;
                if (!event.propagate) {
                    handled = true;
                    break;
                }
                last = i;
                event.propagate = false;
            }
            if (handled) {
                break;
            }
        }
        if (cancelFocus && this.currentFocus != null) {
            this.blur();
        }
        if (checkOver && this.currentOver != null) {
            this.onOut.cancel = false;
            this.currentOver.handleEvent(this.onOut);
            if (!this.onOut.cancel) {
                this.currentOver = null;
            }
        }
        if (!handled && event != this.checkPos) {
            if (event.kind == hxd.EventKind.EPush) {
                this.pushList.push(null);
            } else {
                if (event.kind == hxd.EventKind.ERelease) {
                    this.pushList.remove(null);
                }
            }
            this.dispatchListeners(event);
        }
        if (event.kind == hxd.EventKind.ERelease && this.pushList.length > 0) {
            for (i in this.pushList) {
                if (i == null) {
                    this.dispatchListeners(event);
                } else {
                    s = i.getInteractiveScene();
                    if (s == null) {
                        continue;
                    }
                    event.kind = hxd.EventKind.EReleaseOutside;
                    s.dispatchEvent(event, i);
                    event.kind = hxd.EventKind.ERelease;
                    event.relX = oldX;
                    event.relY = oldY;
                }
            }
            this.pushList = new Array();
        }
    }

    public function checkEvents(): Void {
        var ox: Float;
        var oy: Float;
        var var29: Int;
        var old: Array<hxd.Event> = cast this.pendingEvents;
        var checkMoved: Bool = false;
        var checkFocused: Bool = this.currentFocus == null;
        if (old.length > 0) {
            this.pendingEvents = ([] : Array<hxd.Event>);
            for (e in old) {
                ox = e.relX;
                oy = e.relY;
                var29 = Type.enumIndex(e.kind);
                switch (var29) {
                    case 0, 1:
                    case 2:
                        checkMoved = true;
                        this.mouseX = e.relX;
                        this.mouseY = e.relY;
                        this.lastTouch = e.touchId;
                        if (this.currentDrag != null && (this.currentDrag.ref == null || this.currentDrag.ref == e.touchId)) {
                            e.propagate = false;
                            e.cancel = false;
                            this.currentDrag.f(e);
                            e.relX = ox;
                            e.relY = oy;
                            if (e.cancel || e.propagate) {
                                e.cancel = false;
                                e.propagate = false;
                                continue;
                            }
                        }
                        this.emitEvent(e);
                        continue;
                    case 3:
                        this.isOut = false;
                        continue;
                    case 4:
                        this.isOut = true;
                        if (this.currentOver != null) {
                            this.onOut.cancel = false;
                            this.currentOver.handleEvent(this.onOut);
                            if (!this.onOut.cancel) {
                                this.currentOver = null;
                                continue;
                            }
                            continue;
                        }
                        continue;
                    case 5, 8, 9, 11:
                        if (!checkFocused) {
                            checkFocused = true;
                            this.checkFocus();
                        }
                        if (this.currentDrag != null && (this.currentDrag.ref == null || this.currentDrag.ref == e.touchId)) {
                            e.propagate = false;
                            e.cancel = false;
                            this.currentDrag.f(e);
                            e.relX = ox;
                            e.relY = oy;
                            if (e.cancel || e.propagate) {
                                e.cancel = false;
                                e.propagate = false;
                                continue;
                            }
                        }
                        this.emitEvent(e);
                        continue;
                    default:
                        if (this.currentDrag != null && (this.currentDrag.ref == null || this.currentDrag.ref == e.touchId)) {
                            e.propagate = false;
                            e.cancel = false;
                            this.currentDrag.f(e);
                            e.relX = ox;
                            e.relY = oy;
                            if (e.cancel || e.propagate) {
                                e.cancel = false;
                                e.propagate = false;
                                continue;
                            }
                        }
                        this.emitEvent(e);
                        continue;
                }
                this.mouseX = e.relX;
                this.mouseY = e.relY;
                this.lastTouch = e.touchId;
                if (this.currentDrag != null && (this.currentDrag.ref == null || this.currentDrag.ref == e.touchId)) {
                    e.propagate = false;
                    e.cancel = false;
                    this.currentDrag.f(e);
                    e.relX = ox;
                    e.relY = oy;
                    if (e.cancel || e.propagate) {
                        e.cancel = false;
                        e.propagate = false;
                        continue;
                    }
                }
                this.emitEvent(e);
            }
        }
        if (!checkFocused) {
            this.checkFocus();
        }
        if (!checkMoved && !this.isOut && this.currentDrag == null) {
            this.checkPos.relX = this.mouseX;
            this.checkPos.relY = this.mouseY;
            this.checkPos.touchId = this.lastTouch;
            this.checkPos.cancel = false;
            this.checkPos.propagate = false;
            this.emitEvent(this.checkPos);
        }
    }

    public function startDrag(f: ((hxd.Event) -> Void), onCancel: (Void -> Void), refEvent: hxd.Event): Void {
        var var7: Null<Int>;
        if (this.currentDrag != null && this.currentDrag.onCancel != null) {
            this.currentDrag.onCancel();
        }
        var var12: { @:optional var f: ((hxd.Event) -> Void); @:optional var onCancel: (Void -> Void); @:optional var ref: Null<Int>; } = cast {};
        var12.f = f;
        if (refEvent == null) {
            var7 = null;
        } else {
            var7 = refEvent.touchId;
        }
        var12.ref = var7;
        var12.onCancel = onCancel;
        this.currentDrag = var12;
    }

    public function stopDrag(): Void {
        this.currentDrag = null;
    }

    public function onEvent(e: hxd.Event): Void {
        this.pendingEvents.push(e);
    }

    public function dispatchListeners(event: hxd.Event): Void {
        var ox: Float = event.relX;
        var oy: Float = event.relY;
        event.propagate = true;
        for (s in this.scenes) {
            event.cancel = false;
            s.dispatchListeners(event);
            event.relX = ox;
            event.relY = oy;
            if (!event.propagate) {
                break;
            }
        }
    }
}
