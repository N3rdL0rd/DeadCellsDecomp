// This file has been completely decompiled.
package ui;

import tool.GameAction;
import libs.Process as Pkg_libs_Process;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Window.Wrapper;
import ui.WindowElement;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class DebugPopUp extends Window {
    public static var ALL: Array<DebugPopUp> = [];

    public var ctrap: h2d.Interactive;
    public var focus: WindowElement;
    public var focusSpr: HSprite;
    public var fc0: HSprite;
    public var fc1: HSprite;
    public var fc2: HSprite;
    public var fc3: HSprite;
    public var cancelable: Bool;
    public var controller: tool.Controller.ControllerAccess;
    public var pageIncr: Int;

    public function new(p: Pkg_libs_Process) {
        this.pageIncr = 25;
        super(p, null);
        this.flow.maxHeight = Std.int(((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height)) * 0.9);
        this.flow.multiline = true;
        DebugPopUp.ALL.push(this);
        this.controller = Boot.ME.controller.createAccess("popUp", true);
        this.root.visible = true;
        this.ctrap = new h2d.Interactive(128.0, 128.0, this.root, null);
        this.root.under(this.ctrap);
        var value: Null<Float> = 0.7;
        if (value == null) {
            value = 1.0;
        }
        var bgCol: Int = Std.int(cast(value, Float) * 255.0) << 24 | 3354959;
        this.ctrap.backgroundColor = bgCol;
        this.ctrap.propagateEvents = true;
        this.ctrap.onPush = function(_arg: hxd.Event) {
        if (this.cancelable && !this.cd.has("keyLock")) {
            this.close();
        }
    };
        this.tw.createMs(this.ctrap.alpha, 0>1.0, 300);
        var hSprite: HSprite = Assets.gameElements.h_get("uiArrow", 0, 0.25, 0.5, this.win);
        this.focusSpr = hSprite;
        var focusSpr: HSprite = this.focusSpr;
        focusSpr.scaleX *= 2.0;
        focusSpr.scaleY *= 2.0;
        var hSprite2: HSprite = Assets.gameElements.h_get("uiCorner", this.win);
        this.fc0 = hSprite2;
        var fc02: HSprite = this.fc0;
        fc02.scaleX = 1.0;
        fc02.scaleY = 1.0;
        var hSprite3: HSprite = Assets.gameElements.h_get("uiCorner", this.win);
        this.fc1 = hSprite3;
        var fc12: HSprite = this.fc1;
        fc12.scaleX = 1.0;
        fc12.scaleY = 1.0;
        var fc13: HSprite = this.fc1;
        fc13.scaleX *= -1.0;
        var hSprite4: HSprite = Assets.gameElements.h_get("uiCorner", this.win);
        this.fc2 = hSprite4;
        var fc22: HSprite = this.fc2;
        fc22.scaleX = 1.0;
        fc22.scaleY = 1.0;
        var fc23: HSprite = this.fc2;
        fc23.scaleX *= -1.0;
        var fc24: HSprite = this.fc2;
        fc24.scaleY *= -1.0;
        var hSprite5: HSprite = Assets.gameElements.h_get("uiCorner", this.win);
        this.fc3 = hSprite5;
        var fc32: HSprite = this.fc3;
        fc32.scaleX = 1.0;
        fc32.scaleY = 1.0;
        var fc33: HSprite = this.fc3;
        fc33.scaleY *= -1.0;
        this.uSpacing = 1;
        super.onResize();
        this.cd.setS("keyLock", 0.15, true, null);
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.hide(null);
        }
    }

    public override function close(): Void {
        super.close();
        this.controller.manualLock = true;
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.show(null);
        }
        this.onClose();
    }

    public override function onDispose(): Void {
        super.onDispose();
        DebugPopUp.ALL.remove(this);
        this.controller.dispose();
    }

    public override function render(): Void {
        super.render();
        var ctrap: h2d.Interactive = this.ctrap;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width);
        ctrap.scaleX = customStageWidth / this.ctrap.width;
        var ctrap2: h2d.Interactive = this.ctrap;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height);
        ctrap2.scaleY = customStageHeight / this.ctrap.height;
        var b: h2d.col.Bounds = this.flow.getSize(null);
        var win: Wrapper = this.win;
        var x: Float = Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().width) * 0.5 - (b.xMax - b.xMin) * 0.5);
        win.x = x;
        this.tw.createMs(this.win.y, (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().height) * 0.5 - (b.yMax - b.yMin) * 0.5, 150);
    }

    public function getFirstInteractive(): WindowElement {
        for (e in this.elements) {
            if (!e.isInteractive) {
                continue;
            }
            return e;
        }
        return null;
    }

    public function getLastInteractive(): WindowElement {
        var ar: Array<WindowElement> = cast this.elements.copy();
        ar.reverse();
        for (e in ar) {
            if (!e.isInteractive) {
                continue;
            }
            return e;
        }
        return null;
    }

    public function getPreviousInteractive(cur: WindowElement): WindowElement {
        var prev: WindowElement = null;
        for (e in this.elements) {
            if (!e.isInteractive) {
                continue;
            }
            if (cur == null) {
                return e;
            }
            if (e == cur && prev != null) {
                return prev;
            }
            prev = e;
        }
        return this.getLastInteractive();
    }

    public function getNextInteractive(cur: WindowElement): WindowElement {
        var next: Bool = false;
        var first: WindowElement = null;
        for (e in this.elements) {
            if (!e.isInteractive) {
                continue;
            }
            if (first == null) {
                first = e;
            }
            if (cur == null) {
                return e;
            }
            if (next) {
                return e;
            }
            if (e == cur) {
                next = true;
            }
        }
        return this.getFirstInteractive();
    }

    public function getLeftInteractive(cur: WindowElement): WindowElement {
        var element: WindowElement = null;
        var indexRightElement: Int = this.elements.indexOf(cur, null) - this.pageIncr;
        if (indexRightElement < 0) {
            return this.getFirstInteractive();
        }
        element = this.elements[indexRightElement];
        if (!element.isInteractive) {
            if (indexRightElement == 0) {
                element = this.getFirstInteractive();
                return element;
            }
            indexRightElement--;
        }
        element = this.elements[indexRightElement];
        return element;
    }

    public function getRightInteractive(cur: WindowElement): WindowElement {
        var indexRightElement: Int = this.elements.indexOf(cur, null) + this.pageIncr;
        if (this.elements.length - 1 < indexRightElement) {
            return this.getLastInteractive();
        }
        if (!this.elements[indexRightElement].isInteractive) {
            if (indexRightElement == this.elements.length - 1) {
                return this.getLastInteractive();
            }
            indexRightElement++;
        }
        return this.elements[indexRightElement];
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.focusSpr.visible = this.focus != null;
        this.fc0.visible = this.fc1.visible = this.fc2.visible = this.fc3.visible = this.focusSpr.visible;
        if (this.focusSpr.visible) {
            var x: Float = this.flow.x + this.focus.root.x;
            var y: Float = this.flow.y + this.focus.root.y;
            var focusSpr2: HSprite = this.focusSpr;
            var value: Float = Math.cos(this.ftime * 0.3) * 8.0;
            focusSpr2.x = x - (value < 0.0 ? -value : value);
            var focusSpr3: HSprite = this.focusSpr;
            var focus2: WindowElement = this.focus;
            var y2: Float = focusSpr3.y + (y + (focus2.contentWrapper.innerHeight + focus2.contentWrapper.paddingTop + focus2.contentWrapper.paddingBottom) * 0.5 - this.focusSpr.y) * 0.6;
            focusSpr3.y = y2;
            var p: Int = 3;
            var fc02: HSprite = this.fc0;
            fc02.x = x - p;
            fc02.y = y - p;
            var fc12: HSprite = this.fc1;
            var focus3: WindowElement = this.focus;
            var x2: Float = x + (focus3.contentWrapper.innerWidth + focus3.contentWrapper.paddingLeft + focus3.contentWrapper.paddingRight) + p;
            fc12.x = x2;
            fc12.y = y - p;
            var fc22: HSprite = this.fc2;
            var focus4: WindowElement = this.focus;
            var x3: Float = x + (focus4.contentWrapper.innerWidth + focus4.contentWrapper.paddingLeft + focus4.contentWrapper.paddingRight) + p;
            var focus5: WindowElement = this.focus;
            var y3: Float = y + (focus5.contentWrapper.innerHeight + focus5.contentWrapper.paddingTop + focus5.contentWrapper.paddingBottom) + p;
            fc22.x = x3;
            fc22.y = y3;
            var fc32: HSprite = this.fc3;
            var focus6: WindowElement = this.focus;
            var y4: Float = y + (focus6.contentWrapper.innerHeight + focus6.contentWrapper.paddingTop + focus6.contentWrapper.paddingBottom) + p;
            fc32.x = x - p;
            fc32.y = y4;
            this.win.over(this.fc0);
            this.win.over(this.fc1);
            this.win.over(this.fc2);
            this.win.over(this.fc3);
            this.win.over(this.focusSpr);
        }
    }

    public function setFocus(e: WindowElement): Void {
        if (this.focus != e) {
            if (this.focus != null) {
                this.focus.onBlur();
            }
            this.focus = e;
            this.focus.onFocus();
        }
    }

    public override function update(): Void {
        super.update();
        if (this.focus == null) {
            this.setFocus(this.getFirstInteractive());
        }
        if (this.focus != null) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isDownDir: Bool = controller2.isDownDir(GameAction.UP);
            if (isDownDir && !this.cd.has("moveLock")) {
                this.setFocus(this.getPreviousInteractive(this.focus));
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1.setF("moveLock", (this.cd.has("fast") ? Const.value1("MenuAutoFire") : Const.value0("MenuAutoFire")) * cdFps1.baseFps, true, null);
                this.cd.setS("fast", Const.value0("MenuAutoFireDelay"), true, null);
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var isDownDir2: Bool = controller3.isDownDir(GameAction.DOWN);
            if (isDownDir2 && !this.cd.has("moveLock")) {
                this.setFocus(this.getNextInteractive(this.focus));
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2.setF("moveLock", (this.cd.has("fast") ? Const.value1("MenuAutoFire") : Const.value0("MenuAutoFire")) * cdFps2.baseFps, true, null);
                this.cd.setS("fast", Const.value0("MenuAutoFireDelay"), true, null);
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var isDownDir3: Bool = controller4.isDownDir(GameAction.DOWN);
            var flag: Bool;
            if (!isDownDir3) {
                var controller5: tool.Controller.ControllerAccess = this.controller;
                var isDownDir4: Bool = controller5.isDownDir(GameAction.UP);
                flag = !isDownDir4;
            } else {
                flag = false;
            }
            if (flag) {
                this.cd.unset("fast");
            }
            var controller14: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller14.isPressed(GameAction.UI_PREV);
            if (isPressed) {
                this.onPrev();
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var isPressed2: Bool = controller6.isPressed(GameAction.UI_NEXT);
            if (isPressed2) {
                this.onNext();
            }
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var isPressed3: Bool = controller7.isPressed(GameAction.UI_SWAP);
            if (isPressed3) {
                this.onSwap();
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var isPressed4: Bool = controller8.isPressed(GameAction.UI_SWAP_ALT);
            if (isPressed4) {
                this.onSwapAlt();
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var isPressed5: Bool = controller9.isPressed(GameAction.UI_SWAP_ALT);
            if (isPressed5) {
                this.onSwapAlt();
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var isPressed6: Bool = controller10.isPressed(GameAction.MAP);
            if (isPressed6) {
                this.onMap();
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var isPressedDir: Bool = controller11.isPressedDir(GameAction.RIGHT);
            if (isPressedDir) {
                this.setFocus(this.getRightInteractive(this.focus));
                var cdRecv3 = this.cd;
                var cdFps3 = this.cd;
                cdRecv3.setF("moveLock", (this.cd.has("fast") ? Const.value1("MenuAutoFire") : Const.value0("MenuAutoFire")) * cdFps3.baseFps, true, null);
                this.cd.setS("fast", Const.value0("MenuAutoFireDelay"), true, null);
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var isPressedDir2: Bool = controller12.isPressedDir(GameAction.LEFT);
            if (isPressedDir2) {
                this.setFocus(this.getLeftInteractive(this.focus));
                var cdRecv4 = this.cd;
                var cdFps4 = this.cd;
                cdRecv4.setF("moveLock", (this.cd.has("fast") ? Const.value1("MenuAutoFire") : Const.value0("MenuAutoFire")) * cdFps4.baseFps, true, null);
                this.cd.setS("fast", Const.value0("MenuAutoFireDelay"), true, null);
            }
            var controller13: tool.Controller.ControllerAccess = this.controller;
            var isPressed7: Bool = controller13.isPressed(GameAction.VALIDATE);
            if (isPressed7 && this.focus != null) {
                this.focus.onActivate();
            }
        }
        var isPressed8: Bool = this.cancelable && this.controller.isPressed(GameAction.CANCEL);
        if (isPressed8) {
            this.close();
            this.onCancel();
        }
    }

    public dynamic function onCancel(): Void {
    }

    public dynamic function onClose(): Void {
    }

    public dynamic function onPrev(): Void {
    }

    public dynamic function onNext(): Void {
    }

    public dynamic function onSwap(): Void {
    }

    public dynamic function onSwapAlt(): Void {
    }

    public dynamic function onMap(): Void {
    }
}
