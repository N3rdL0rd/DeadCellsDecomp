// This file has been completely decompiled.
package ui;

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
        this.flow.set_maxHeight(Std.int(((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())) * 0.9));
        this.flow.set_multiline(true);
        DebugPopUp.ALL.push(this);
        this.controller = Boot.ME.controller.createAccess("popUp", true);
        this.root.set_visible(true);
        this.ctrap = new h2d.Interactive(128.0, 128.0, this.root, null);
        this.root.under(this.ctrap);
        var var26: Null<Float> = 0.7;
        if (var26 == null) {
            var26 = 1.0;
        }
        var bgCol: Int = Std.int(cast(var26, Float) * 255.0) << 24 | 3354959;
        this.ctrap.backgroundColor = bgCol;
        this.ctrap.propagateEvents = true;
        this.ctrap.onPush = function(_arg: hxd.Event) {
        if (this.cancelable && !this.cd.fastCheck.exists(746586112)) {
            this.close();
        }
    };
        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.ctrap.alpha; }, function(_setV: Dynamic): Void { this.ctrap.alpha = cast(_setV, Float); }, cast 0, 1.0, null, cast 300);
        var var125: Null<Int> = 0;
        var var127: Null<Float> = 0.25;
        var var129: Null<Float> = 0.5;
        var zzSmooth0: Null<Bool> = null;
        var win2: h2d.Object<Dynamic> = this.win;
        if (var129 == null) {
            var129 = 0.0;
        }
        if (var127 == null) {
            var127 = 0.0;
        }
        if (var125 == null) {
            var125 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiArrow", var125);
        if (win2 != null) {
            win2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var127, Float);
        pivot2.centerFactorY = cast(var129, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.focusSpr = hSprite;
        var focusSpr2: HSprite = this.focusSpr;
        focusSpr2.posChanged = true;
        focusSpr2.scaleX *= 2.0;
        focusSpr2.posChanged = true;
        focusSpr2.scaleY *= 2.0;
        var zzSmooth1: Null<Bool> = null;
        var win3: h2d.Object<Dynamic> = this.win;
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "uiCorner", 0);
        if (win3 != null) {
            win3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.fc0 = hSprite2;
        var fc02: HSprite = this.fc0;
        fc02.posChanged = true;
        fc02.scaleX = 1.0;
        fc02.posChanged = true;
        fc02.scaleY = 1.0;
        var zzSmooth2: Null<Bool> = null;
        var win4: h2d.Object<Dynamic> = this.win;
        var hSprite3: HSprite = new HSprite(Assets.gameElements, "uiCorner", 0);
        if (win4 != null) {
            win4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.fc1 = hSprite3;
        var fc12: HSprite = this.fc1;
        fc12.posChanged = true;
        fc12.scaleX = 1.0;
        fc12.posChanged = true;
        fc12.scaleY = 1.0;
        var fc13: HSprite = this.fc1;
        fc13.posChanged = true;
        fc13.scaleX *= -1.0;
        var zzSmooth3: Null<Bool> = null;
        var win5: h2d.Object<Dynamic> = this.win;
        var hSprite4: HSprite = new HSprite(Assets.gameElements, "uiCorner", 0);
        if (win5 != null) {
            win5.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.fc2 = hSprite4;
        var fc22: HSprite = this.fc2;
        fc22.posChanged = true;
        fc22.scaleX = 1.0;
        fc22.posChanged = true;
        fc22.scaleY = 1.0;
        var fc23: HSprite = this.fc2;
        fc23.posChanged = true;
        fc23.scaleX *= -1.0;
        var fc24: HSprite = this.fc2;
        fc24.posChanged = true;
        fc24.scaleY *= -1.0;
        var zzSmooth4: Null<Bool> = null;
        var win6: h2d.Object<Dynamic> = this.win;
        var hSprite5: HSprite = new HSprite(Assets.gameElements, "uiCorner", 0);
        if (win6 != null) {
            win6.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite5.smooth = zzSmooth4;
        }
        this.fc3 = hSprite5;
        var fc32: HSprite = this.fc3;
        fc32.posChanged = true;
        fc32.scaleX = 1.0;
        fc32.posChanged = true;
        fc32.scaleY = 1.0;
        var fc33: HSprite = this.fc3;
        fc33.posChanged = true;
        fc33.scaleY *= -1.0;
        this.uSpacing = 1;
        super.onResize();
        this.cd._setCd(746586112, 0.15 * this.cd.baseFps, false, null);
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
        var var26: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        ctrap.posChanged = true;
        ctrap.scaleX = var26 / this.ctrap.width;
        var ctrap2: h2d.Interactive = this.ctrap;
        var var33: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        ctrap2.posChanged = true;
        ctrap2.scaleY = var33 / this.ctrap.height;
        var b: h2d.col.Bounds = this.flow.getSize(null);
        var win: Wrapper = this.win;
        var var54: Float = Std.int((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) * 0.5 - (b.xMax - b.xMin) * 0.5);
        win.posChanged = true;
        win.x = var54;
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.win.y; }, function(_setV: Dynamic) {
        var win2: Wrapper = this.win;
        win2.posChanged = true;
        win2.y = cast(_setV, Float);
    }, null, (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) * 0.5 - (b.yMax - b.yMin) * 0.5, cast 150);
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
        this.focusSpr.set_visible(this.focus != null);
        this.fc0.set_visible(this.fc1.set_visible(this.fc2.set_visible(this.fc3.set_visible(this.focusSpr.visible))));
        if (this.focusSpr.visible) {
            var x: Float = this.flow.x + this.focus.root.x;
            var y: Float = this.flow.y + this.focus.root.y;
            var focusSpr2: HSprite = this.focusSpr;
            var var41: Float = Math.cos(this.ftime * 0.3) * 8.0;
            focusSpr2.posChanged = true;
            focusSpr2.x = x - (var41 < 0.0 ? -var41 : var41);
            var focusSpr3: HSprite = this.focusSpr;
            var focus2: WindowElement = this.focus;
            var var62: Float = focusSpr3.y + (y + (focus2.contentWrapper.get_innerHeight() + focus2.contentWrapper.paddingTop + focus2.contentWrapper.paddingBottom) * 0.5 - this.focusSpr.y) * 0.6;
            focusSpr3.posChanged = true;
            focusSpr3.y = var62;
            var p: Int = 3;
            var fc02: HSprite = this.fc0;
            fc02.posChanged = true;
            fc02.x = x - p;
            fc02.posChanged = true;
            fc02.y = y - p;
            var fc12: HSprite = this.fc1;
            var focus3: WindowElement = this.focus;
            var var83: Float = x + (focus3.contentWrapper.get_innerWidth() + focus3.contentWrapper.paddingLeft + focus3.contentWrapper.paddingRight) + p;
            fc12.posChanged = true;
            fc12.x = var83;
            fc12.posChanged = true;
            fc12.y = y - p;
            var fc22: HSprite = this.fc2;
            var focus4: WindowElement = this.focus;
            var var101: Float = x + (focus4.contentWrapper.get_innerWidth() + focus4.contentWrapper.paddingLeft + focus4.contentWrapper.paddingRight) + p;
            var focus5: WindowElement = this.focus;
            var var114: Float = y + (focus5.contentWrapper.get_innerHeight() + focus5.contentWrapper.paddingTop + focus5.contentWrapper.paddingBottom) + p;
            fc22.posChanged = true;
            fc22.x = var101;
            fc22.posChanged = true;
            fc22.y = var114;
            var fc32: HSprite = this.fc3;
            var focus6: WindowElement = this.focus;
            var var130: Float = y + (focus6.contentWrapper.get_innerHeight() + focus6.contentWrapper.paddingTop + focus6.contentWrapper.paddingBottom) + p;
            fc32.posChanged = true;
            fc32.x = x - p;
            fc32.posChanged = true;
            fc32.y = var130;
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
            var var153: Bool = controller2.isDownDir(10);
            if (var153 && !this.cd.fastCheck.exists(54525952)) {
                this.setFocus(this.getPreviousInteractive(this.focus));
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var350: Bool = controller3.isDownDir(12);
            if (var350 && !this.cd.fastCheck.exists(54525952)) {
                this.setFocus(this.getNextInteractive(this.focus));
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var559: Bool = controller4.isDownDir(12);
            var var661: Bool;
            if (!var559) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var var658: Bool = controller5.isDownDir(10);
                var661 = !var658;
            } else {
                var661 = false;
            }
            if (var661) {
                var cd6: Cooldown;
                cd6 = this.cd;
                for (var668 in cd6.cdList) {
                    if (var668.k == 218103808) {
                        cd6.cdList.remove(var668);
                        var668.frames = 0.0;
                        var668.cb = null;
                        cd6.fastCheck.remove(var668.k);
                        break;
                    }
                }
            }
            var controller14: tool.Controller.ControllerAccess = this.controller;
            var var757: Bool = controller14.isPressed(22);
            if (var757) {
                this.onPrev();
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var839: Bool = controller6.isPressed(23);
            if (var839) {
                this.onNext();
            }
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var var921: Bool = controller7.isPressed(20);
            if (var921) {
                this.onSwap();
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var var1003: Bool = controller8.isPressed(21);
            if (var1003) {
                this.onSwapAlt();
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var1085: Bool = controller9.isPressed(21);
            if (var1085) {
                this.onSwapAlt();
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var var1167: Bool = controller10.isPressed(9);
            if (var1167) {
                this.onMap();
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var var1269: Bool = controller11.isPressedDir(13);
            if (var1269) {
                this.setFocus(this.getRightInteractive(this.focus));
                var cdRecv3 = this.cd;
                var cdFps3 = this.cd;
                cdRecv3._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps3.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var var1474: Bool = controller12.isPressedDir(11);
            if (var1474) {
                this.setFocus(this.getLeftInteractive(this.focus));
                var cdRecv4 = this.cd;
                var cdFps4 = this.cd;
                cdRecv4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps4.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller13: tool.Controller.ControllerAccess = this.controller;
            var var1659: Bool = controller13.isPressed(14);
            if (var1659 && this.focus != null) {
                this.focus.onActivate();
            }
        }
        var var1746: Bool;
        if (this.cancelable) {
            var controller15: tool.Controller.ControllerAccess = this.controller;
            var1746 = controller15.isPressed(16);
        } else {
            var1746 = false;
        }
        if (var1746) {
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
