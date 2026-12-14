// This file has been completely decompiled.
package uicore;

import libs.signals.Signal1;

class InteractiveComponent {
    public var parent: uicore.UIElement;
    public var interactive: h2d.Interactive;
    public var actionSignals: uicore.signals.ActionSignals;

    public function new(parent: uicore.UIElement) {
        this.parent = parent;
        this.actionSignals = new uicore.signals.ActionSignals();
        if (parent.canHaveMouseInputs) {
            this.initMouseInteractive();
        }
    }

    public function initMouseInteractive(): Void {
        if (this.interactive != null) {
            return;
        }
        this.interactive = new h2d.Interactive(0.0, 0.0, null, null);
        this.parent.root.addChildAt(this.interactive, 0);
        this.interactive.onPush = this.push;
        this.interactive.onClick = this.click;
        this.interactive.onOver = this.over;
        this.interactive.onWheel = this.wheel;
    }

    public function resize(): Void {
        this.resizeMouseInteractive();
    }

    public function resizeMouseInteractive(): Void {
        var var8: hxd.Cursor;
        if (this.interactive == null) {
            return;
        }
        var bounds: h2d.col.Bounds = this.parent.getMouseInteractiveBounds();
        var interactive2: h2d.Interactive = this.interactive;
        interactive2.posChanged = true;
        interactive2.x = bounds.xMin;
        var interactive3: h2d.Interactive = this.interactive;
        interactive3.posChanged = true;
        interactive3.y = bounds.yMin;
        this.interactive.width = bounds.xMax - bounds.xMin;
        this.interactive.height = bounds.yMax - bounds.yMin;
        var interactive4: h2d.Interactive = this.interactive;
        if (this.actionSignals.validateSignal.get_hasListeners()) {
            var8 = hxd.Cursor.Button;
        } else {
            var8 = hxd.Cursor.Default;
        }
        interactive4.set_cursor(var8);
    }

    public function getActionSignal(action: Int): Signal1 {
        switch (action) {
            case 10:
                return this.actionSignals.upSignal;
            case 11:
                return this.actionSignals.leftSignal;
            case 12:
                return this.actionSignals.downSignal;
            case 13:
                return this.actionSignals.rightSignal;
            case 14:
                return this.actionSignals.validateSignal;
            case 16:
                return this.actionSignals.cancelSignal;
            case 24:
                return this.actionSignals.scrollLeftSignal;
            case 25:
                return this.actionSignals.scrollRightSignal;
            case 26:
                return this.actionSignals.scrollUpSignal;
            case 27:
                return this.actionSignals.scrollDownSignal;
            default:
                return null;
        }
    }

    public function registerCallback(action: Int, cb: (({ var handled: Bool; var mouse: Bool; var pressed: Bool; }) -> Void)): Void {
        var var6: String;
        var signal: Signal1 = this.getActionSignal(action);
        if (signal == null) {
            var6 = switch (action) {
                case 0: "JUMP";
                case 1: "DODGE";
                case 2: "MAIN_WEAPON";
                case 3: "SIDE_WEAPON";
                case 4: "RIGHT_SKILL";
                case 5: "LEFT_SKILL";
                case 6: "ACTIVATE";
                case 7: "HEAL";
                case 8: "MENU";
                case 9: "MAP";
                case 10: "UP";
                case 11: "LEFT";
                case 12: "DOWN";
                case 13: "RIGHT";
                case 14: "VALIDATE";
                case 15: "MENU_SECONDARY";
                case 16: "CANCEL";
                case 17: "MAP_ZOOM_IN";
                case 18: "MAP_ZOOM_OUT";
                case 19: "MAP_FOCUS";
                case 20: "UI_SWAP";
                case 21: "UI_SWAP_ALT";
                case 22: "UI_PREV";
                case 23: "UI_NEXT";
                case 24: "MAP_LEFT";
                case 25: "MAP_RIGHT";
                case 26: "MAP_UP";
                case 27: "MAP_DOWN";
                case 28: "HOMUNCULUS";
                case 29: "CAM_UP";
                case 30: "CAM_LEFT";
                case 31: "CAM_DOWN";
                case 32: "CAM_RIGHT";
                case 33: "MAP_SWITCH";
                case 34: "UI_SWAP_BP";
                case 35: "LONG_ACTIVATE";
                case 36: "DIVE_ATTACK";
                case 37: "JUMP_DOWN";
                case 38: "LENGTH";
                default: null;
            }
        } else {
            signal.add(cb, null, null, null);
            return;
        }
        tool.log.LogUtils.logError("No signal for action " + var6, cast { fileName: "src/uicore/InteractiveComponent.hx", lineNumber: 92, className: "uicore.InteractiveComponent", methodName: "registerCallback" });
    }

    public function handleAction(action: Int, actionStatus: { var handled: Bool; var mouse: Bool; var pressed: Bool; }): Void {
        var signal: Signal1 = this.getActionSignal(action);
        if (signal == null) {
            return;
        }
        signal.dispatch(cast actionStatus);
    }

    public function selectFromMouse(event: hxd.Event, click: Bool): Bool {
        var selected: Bool = this.parent.selectFromMouse(click);
        event.propagate = !selected;
        return selected;
    }

    public function over(event: hxd.Event): Void {
        this.selectFromMouse(event, false);
    }

    public function click(event: hxd.Event): Void {
        if (!this.selectFromMouse(event, true)) {
            return;
        }
        var actionStatus: { var handled: Bool; var mouse: Bool; var pressed: Bool; } = { pressed: true, mouse: true, handled: false };
        this.parent.handleAction(14, actionStatus);
    }

    public function push(event: hxd.Event): Void {
        event.propagate = true;
    }

    public function wheel(event: hxd.Event): Void {
        this.selectFromMouse(event, false);
        var actionStatus: { var handled: Bool; var mouse: Bool; var pressed: Bool; } = { pressed: true, mouse: true, handled: false };
        if (event.wheelDelta > 0.0) {
            this.parent.handleAction(27, actionStatus);
        } else {
            this.parent.handleAction(26, actionStatus);
        }
        event.propagate = !actionStatus.handled;
    }
}
