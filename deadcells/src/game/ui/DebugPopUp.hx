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
        var flow2: h2d.Flow = this.flow;
        var var94: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var94 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var94 = hxd.Window.getInstance().get_height();
        }
        flow2.set_maxHeight(Std.int(var94 * 0.9));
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
        this.ctrap.backgroundColor = Std.int(cast(var26, Float) * 255.0) << 24 | 3354959;
        this.ctrap.propagateEvents = true;
        this.ctrap.onPush = function(_arg: hxd.Event) {
        if (this.cancelable && !this.cd.fastCheck.exists(746586112)) {
            this.close();
        }
    };
        var tw2: Tweenie = this.tw;
        var var31: (Void -> Dynamic) = () -> this.ctrap.alpha;
        var var32: (Void -> Float);
        if (var31 == null) {
            var32 = null;
        } else {
            var32 = () -> cast(var31(), Float);
        }
        var var33: ((Dynamic) -> Void) = (_setV) -> this.ctrap.alpha = cast(_setV, Float);
        var var34: ((Float) -> Void);
        var34 = var33;
        var _tween: Tween = tw2.create_(var32, var34, cast 0, 1.0, null, cast 300);
        var var125: Null<Int> = 0;
        var var127: Null<Float> = 0.25;
        var var129: Null<Float> = 0.5;
        var win2: Wrapper = this.win;
        if (var129 == null) {
            var129 = 0.0;
        }
        if (var127 == null) {
            var127 = 0.0;
        }
        if (var125 == null) {
            var125 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "uiArrow", var125, null);
        if (win2 != null) {
            win2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var127, Float);
        pivot2.centerFactorY = cast(var129, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.focusSpr = hSprite;
        var focusSpr2: HSprite = this.focusSpr;
        focusSpr2.posChanged = true;
        focusSpr2.scaleX *= 2.0;
        focusSpr2.posChanged = true;
        focusSpr2.scaleY *= 2.0;
        var win3: Wrapper = this.win;
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "uiCorner", 0, null);
        if (win3 != null) {
            win3.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.fc0 = hSprite2;
        var fc02: HSprite = this.fc0;
        fc02.posChanged = true;
        fc02.scaleX = 1.0;
        fc02.posChanged = true;
        fc02.scaleY = 1.0;
        var win4: Wrapper = this.win;
        var hSprite3: HSprite = new HSprite(Assets.gameElements, "uiCorner", 0, null);
        if (win4 != null) {
            win4.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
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
        var win5: Wrapper = this.win;
        var hSprite4: HSprite = new HSprite(Assets.gameElements, "uiCorner", 0, null);
        if (win5 != null) {
            win5.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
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
        var win6: Wrapper = this.win;
        var hSprite5: HSprite = new HSprite(Assets.gameElements, "uiCorner", 0, null);
        if (win6 != null) {
            win6.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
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
        var cd2: Cooldown = this.cd;
        cd2._setCd(746586112, 0.15 * this.cd.baseFps, null);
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
        var ctrap2: h2d.Interactive = this.ctrap;
        var var26: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var26 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var26 = hxd.Window.getInstance().get_width();
        }
        ctrap2.posChanged = true;
        ctrap2.scaleX = var26 / this.ctrap.width;
        var ctrap3: h2d.Interactive = this.ctrap;
        var var33: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var33 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var33 = hxd.Window.getInstance().get_height();
        }
        ctrap3.posChanged = true;
        ctrap3.scaleY = var33 / this.ctrap.height;
        var b: h2d.col.Bounds = this.flow.getSize(null);
        var win2: Wrapper = this.win;
        var var44: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var44 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var44 = hxd.Window.getInstance().get_width();
        }
        var var48: Float = var44 * 0.5;
        var var54: Int = Std.int(var48 - (b.xMax - b.xMin) * 0.5);
        win2.posChanged = true;
        win2.x = var54;
        var tw2: Tweenie = this.tw;
        var var17: (Void -> Dynamic) = () -> this.win.y;
        var var18: (Void -> Float);
        if (var17 == null) {
            var18 = null;
        } else {
            var18 = () -> cast(var17(), Float);
        }
        var var19: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Win: Wrapper = this.win;
        arg0Win.posChanged = true;
        arg0Win.y = cast(_setV, Float);
    };
        var var20: ((Float) -> Void);
        var20 = var19;
        var var61: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var61 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var61 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = Tweenie.inlineL357(tw2, var18, var20, null, var61 * 0.5 - (b.yMax - b.yMin) * 0.5, cast 150);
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
        var indexRightElement: Int = this.elements.indexOf(cur, null) - this.pageIncr;
        if (indexRightElement < 0) {
            return this.getFirstInteractive();
        }
        var element = this.elements[indexRightElement];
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
        var element = this.elements[indexRightElement];
        if (!element.isInteractive) {
            if (indexRightElement == this.elements.length - 1) {
                element = this.getLastInteractive();
                return element;
            }
            indexRightElement++;
        }
        element = this.elements[indexRightElement];
        return element;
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
            var var83: Float = x + focus3.contentWrapper.get_innerWidth() + focus3.contentWrapper.paddingLeft + focus3.contentWrapper.paddingRight + p;
            fc12.posChanged = true;
            fc12.x = var83;
            fc12.posChanged = true;
            fc12.y = y - p;
            var fc22: HSprite = this.fc2;
            var focus4: WindowElement = this.focus;
            var var101: Float = x + focus4.contentWrapper.get_innerWidth() + focus4.contentWrapper.paddingLeft + focus4.contentWrapper.paddingRight + p;
            var focus5: WindowElement = this.focus;
            var var114: Float = y + focus5.contentWrapper.get_innerHeight() + focus5.contentWrapper.paddingTop + focus5.contentWrapper.paddingBottom + p;
            fc22.posChanged = true;
            fc22.x = var101;
            fc22.posChanged = true;
            fc22.y = var114;
            var fc32: HSprite = this.fc3;
            var focus6: WindowElement = this.focus;
            var var130: Float = y + focus6.contentWrapper.get_innerHeight() + focus6.contentWrapper.paddingTop + focus6.contentWrapper.paddingBottom + p;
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
            var var153: Bool;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent2: tool.Controller;
                parent2 = controller2.parent;
                var var133: Bool;
                if (!parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10]) && !parent2.padIsDown(parent2.get_bindings().padC[10])) {
                    var var99: Int;
                    var99 = parent2.get_bindings().primary[10];
                    var var107: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var99 >= 0) {
                        var107 = hxd.Key.isDown(var99);
                    } else {
                        var107 = false;
                    }
                    var var19: Bool;
                    if (!var107) {
                        var var111: Int;
                        var111 = parent2.get_bindings().secondary[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var111 >= 0) {
                            var19 = hxd.Key.isDown(var111);
                        } else {
                            var19 = false;
                        }
                    } else {
                        var19 = true;
                    }
                    if (!var19) {
                        var var123: Int;
                        var123 = parent2.get_bindings().third[10];
                        var var21: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var123 >= 0) {
                            var21 = hxd.Key.isDown(var123);
                        } else {
                            var21 = false;
                        }
                        var133 = var21;
                    } else {
                        var133 = true;
                    }
                } else {
                    var133 = true;
                }
                var153 = var133 || parent2.padIsDown(parent2.defaultInputsForDir(10)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(10)[1]);
            } else {
                var153 = false;
            }
            if (var153 && !this.cd.fastCheck.exists(54525952)) {
                this.setFocus(this.getPreviousInteractive(this.focus));
                var cd2: Cooldown;
                cd2 = this.cd;
                cd2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd3: Cooldown;
                cd3 = this.cd;
                cd3._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var350: Bool;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = controller3.parent;
                var var330: Bool;
                if (!parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12]) && !parent3.padIsDown(parent3.get_bindings().padC[12])) {
                    var var293: Int;
                    var293 = parent3.get_bindings().primary[12];
                    var var303: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var293 >= 0) {
                        var303 = hxd.Key.isDown(var293);
                    } else {
                        var303 = false;
                    }
                    var var316: Bool;
                    if (!var303) {
                        var var307: Int;
                        var307 = parent3.get_bindings().secondary[12];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var307 >= 0) {
                            var316 = hxd.Key.isDown(var307);
                        } else {
                            var316 = false;
                        }
                    } else {
                        var316 = true;
                    }
                    if (!var316) {
                        var var320: Int;
                        var320 = parent3.get_bindings().third[12];
                        var var36: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var320 >= 0) {
                            var36 = hxd.Key.isDown(var320);
                        } else {
                            var36 = false;
                        }
                        var330 = var36;
                    } else {
                        var330 = true;
                    }
                } else {
                    var330 = true;
                }
                var350 = var330 || parent3.padIsDown(parent3.defaultInputsForDir(12)[0]) || parent3.padIsDown(parent3.defaultInputsForDir(12)[1]);
            } else {
                var350 = false;
            }
            if (var350 && !this.cd.fastCheck.exists(54525952)) {
                this.setFocus(this.getNextInteractive(this.focus));
                var cd4: Cooldown;
                cd4 = this.cd;
                cd4._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd5: Cooldown;
                cd5 = this.cd;
                cd5._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var559: Bool;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                var parent4: tool.Controller;
                parent4 = controller4.parent;
                var var539: Bool;
                if (!parent4.padIsDown(parent4.get_bindings().padA[12]) && !parent4.padIsDown(parent4.get_bindings().padB[12]) && !parent4.padIsDown(parent4.get_bindings().padC[12])) {
                    var var502: Int;
                    var502 = parent4.get_bindings().primary[12];
                    var var512: Bool;
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var502 >= 0) {
                        var512 = hxd.Key.isDown(var502);
                    } else {
                        var512 = false;
                    }
                    var var525: Bool;
                    if (!var512) {
                        var var516: Int;
                        var516 = parent4.get_bindings().secondary[12];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var516 >= 0) {
                            var525 = hxd.Key.isDown(var516);
                        } else {
                            var525 = false;
                        }
                    } else {
                        var525 = true;
                    }
                    if (!var525) {
                        var var529: Int;
                        var529 = parent4.get_bindings().third[12];
                        var var39: Bool;
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var529 >= 0) {
                            var39 = hxd.Key.isDown(var529);
                        } else {
                            var39 = false;
                        }
                        var539 = var39;
                    } else {
                        var539 = true;
                    }
                } else {
                    var539 = true;
                }
                var559 = var539 || parent4.padIsDown(parent4.defaultInputsForDir(12)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(12)[1]);
            } else {
                var559 = false;
            }
            var var661: Bool;
            if (!var559) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var var658: Bool;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    var parent5: tool.Controller;
                    parent5 = controller5.parent;
                    var var638: Bool;
                    if (!parent5.padIsDown(parent5.get_bindings().padA[10]) && !parent5.padIsDown(parent5.get_bindings().padB[10]) && !parent5.padIsDown(parent5.get_bindings().padC[10])) {
                        var var601: Int;
                        var601 = parent5.get_bindings().primary[10];
                        var var611: Bool;
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var601 >= 0) {
                            var611 = hxd.Key.isDown(var601);
                        } else {
                            var611 = false;
                        }
                        var var624: Bool;
                        if (!var611) {
                            var var615: Int;
                            var615 = parent5.get_bindings().secondary[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var615 >= 0) {
                                var624 = hxd.Key.isDown(var615);
                            } else {
                                var624 = false;
                            }
                        } else {
                            var624 = true;
                        }
                        if (!var624) {
                            var var628: Int;
                            var628 = parent5.get_bindings().third[10];
                            var var42: Bool;
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var628 >= 0) {
                                var42 = hxd.Key.isDown(var628);
                            } else {
                                var42 = false;
                            }
                            var638 = var42;
                        } else {
                            var638 = true;
                        }
                    } else {
                        var638 = true;
                    }
                    var658 = var638 || parent5.padIsDown(parent5.defaultInputsForDir(10)[0]) || parent5.padIsDown(parent5.defaultInputsForDir(10)[1]);
                } else {
                    var658 = false;
                }
                var661 = !var658;
            } else {
                var661 = false;
            }
            if (var661) {
                var cd6: Cooldown;
                cd6 = this.cd;
                for (var668 in cd6.cdList) {
                    if (var668.k == 218103808) {
                        var cdList2: Array<CdInst>;
                        cdList2 = cast cd6.cdList;
                        cd6.cdList.remove(var668);
                        var668.frames = 0.0;
                        var668.cb = null;
                        var k2: Int;
                        k2 = var668.k;
                        cd6.fastCheck.remove(var668.k);
                        break;
                    }
                }
            }
            var controller14: tool.Controller.ControllerAccess = this.controller;
            var var757: Bool;
            if (!controller14.manualLock && !controller14.parent.isLocked && (controller14.parent.exclusiveId == null || controller14.parent.exclusiveId == controller14.id) && !(Sys.time() < controller14.parent.suspendTimer)) {
                var parent6: tool.Controller;
                parent6 = controller14.parent;
                if (!parent6.padIsPressed(parent6.get_bindings().padA[22]) && !parent6.padIsPressed(parent6.get_bindings().padB[22]) && !parent6.padIsPressed(parent6.get_bindings().padC[22])) {
                    var var719: Int;
                    var719 = parent6.get_bindings().primary[22];
                    var var729: Bool;
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var719 >= 0) {
                        var729 = hxd.Key.isPressed(var719);
                    } else {
                        var729 = false;
                    }
                    var var743: Bool;
                    if (!var729) {
                        var var733: Int;
                        var733 = parent6.get_bindings().secondary[22];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var733 >= 0) {
                            var743 = hxd.Key.isPressed(var733);
                        } else {
                            var743 = false;
                        }
                    } else {
                        var743 = true;
                    }
                    if (!var743) {
                        var var747: Int;
                        var747 = parent6.get_bindings().third[22];
                        var var45: Bool;
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var747 >= 0) {
                            var45 = hxd.Key.isPressed(var747);
                        } else {
                            var45 = false;
                        }
                        var757 = var45;
                    } else {
                        var757 = true;
                    }
                } else {
                    var757 = true;
                }
            } else {
                var757 = false;
            }
            if (var757) {
                this.onPrev();
            }
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var839: Bool;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                var parent7: tool.Controller;
                parent7 = controller6.parent;
                if (!parent7.padIsPressed(parent7.get_bindings().padA[23]) && !parent7.padIsPressed(parent7.get_bindings().padB[23]) && !parent7.padIsPressed(parent7.get_bindings().padC[23])) {
                    var var802: Int;
                    var802 = parent7.get_bindings().primary[23];
                    var var812: Bool;
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var802 >= 0) {
                        var812 = hxd.Key.isPressed(var802);
                    } else {
                        var812 = false;
                    }
                    var var825: Bool;
                    if (!var812) {
                        var var816: Int;
                        var816 = parent7.get_bindings().secondary[23];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var816 >= 0) {
                            var825 = hxd.Key.isPressed(var816);
                        } else {
                            var825 = false;
                        }
                    } else {
                        var825 = true;
                    }
                    if (!var825) {
                        var var829: Int;
                        var829 = parent7.get_bindings().third[23];
                        var var48: Bool;
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var829 >= 0) {
                            var48 = hxd.Key.isPressed(var829);
                        } else {
                            var48 = false;
                        }
                        var839 = var48;
                    } else {
                        var839 = true;
                    }
                } else {
                    var839 = true;
                }
            } else {
                var839 = false;
            }
            if (var839) {
                this.onNext();
            }
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var var921: Bool;
            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                var parent8: tool.Controller;
                parent8 = controller7.parent;
                if (!parent8.padIsPressed(parent8.get_bindings().padA[20]) && !parent8.padIsPressed(parent8.get_bindings().padB[20]) && !parent8.padIsPressed(parent8.get_bindings().padC[20])) {
                    var var884: Int;
                    var884 = parent8.get_bindings().primary[20];
                    var var894: Bool;
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var884 >= 0) {
                        var894 = hxd.Key.isPressed(var884);
                    } else {
                        var894 = false;
                    }
                    var var907: Bool;
                    if (!var894) {
                        var var898: Int;
                        var898 = parent8.get_bindings().secondary[20];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var898 >= 0) {
                            var907 = hxd.Key.isPressed(var898);
                        } else {
                            var907 = false;
                        }
                    } else {
                        var907 = true;
                    }
                    if (!var907) {
                        var var911: Int;
                        var911 = parent8.get_bindings().third[20];
                        var var51: Bool;
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var911 >= 0) {
                            var51 = hxd.Key.isPressed(var911);
                        } else {
                            var51 = false;
                        }
                        var921 = var51;
                    } else {
                        var921 = true;
                    }
                } else {
                    var921 = true;
                }
            } else {
                var921 = false;
            }
            if (var921) {
                this.onSwap();
            }
            var controller8: tool.Controller.ControllerAccess = this.controller;
            var var1003: Bool;
            if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                var parent9: tool.Controller;
                parent9 = controller8.parent;
                if (!parent9.padIsPressed(parent9.get_bindings().padA[21]) && !parent9.padIsPressed(parent9.get_bindings().padB[21]) && !parent9.padIsPressed(parent9.get_bindings().padC[21])) {
                    var var966: Int;
                    var966 = parent9.get_bindings().primary[21];
                    var var976: Bool;
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var966 >= 0) {
                        var976 = hxd.Key.isPressed(var966);
                    } else {
                        var976 = false;
                    }
                    var var989: Bool;
                    if (!var976) {
                        var var980: Int;
                        var980 = parent9.get_bindings().secondary[21];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var980 >= 0) {
                            var989 = hxd.Key.isPressed(var980);
                        } else {
                            var989 = false;
                        }
                    } else {
                        var989 = true;
                    }
                    if (!var989) {
                        var var993: Int;
                        var993 = parent9.get_bindings().third[21];
                        var var54: Bool;
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var993 >= 0) {
                            var54 = hxd.Key.isPressed(var993);
                        } else {
                            var54 = false;
                        }
                        var1003 = var54;
                    } else {
                        var1003 = true;
                    }
                } else {
                    var1003 = true;
                }
            } else {
                var1003 = false;
            }
            if (var1003) {
                this.onSwapAlt();
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var1085: Bool;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                var parent10: tool.Controller;
                parent10 = controller9.parent;
                if (!parent10.padIsPressed(parent10.get_bindings().padA[21]) && !parent10.padIsPressed(parent10.get_bindings().padB[21]) && !parent10.padIsPressed(parent10.get_bindings().padC[21])) {
                    var var1048: Int;
                    var1048 = parent10.get_bindings().primary[21];
                    var var1058: Bool;
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1048 >= 0) {
                        var1058 = hxd.Key.isPressed(var1048);
                    } else {
                        var1058 = false;
                    }
                    var var1071: Bool;
                    if (!var1058) {
                        var var1062: Int;
                        var1062 = parent10.get_bindings().secondary[21];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1062 >= 0) {
                            var1071 = hxd.Key.isPressed(var1062);
                        } else {
                            var1071 = false;
                        }
                    } else {
                        var1071 = true;
                    }
                    if (!var1071) {
                        var var1075: Int;
                        var1075 = parent10.get_bindings().third[21];
                        var var57: Bool;
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1075 >= 0) {
                            var57 = hxd.Key.isPressed(var1075);
                        } else {
                            var57 = false;
                        }
                        var1085 = var57;
                    } else {
                        var1085 = true;
                    }
                } else {
                    var1085 = true;
                }
            } else {
                var1085 = false;
            }
            if (var1085) {
                this.onSwapAlt();
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var var1167: Bool;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                var parent11: tool.Controller;
                parent11 = controller10.parent;
                if (!parent11.padIsPressed(parent11.get_bindings().padA[9]) && !parent11.padIsPressed(parent11.get_bindings().padB[9]) && !parent11.padIsPressed(parent11.get_bindings().padC[9])) {
                    var var1130: Int;
                    var1130 = parent11.get_bindings().primary[9];
                    var var1140: Bool;
                    if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1130 >= 0) {
                        var1140 = hxd.Key.isPressed(var1130);
                    } else {
                        var1140 = false;
                    }
                    var var1153: Bool;
                    if (!var1140) {
                        var var1144: Int;
                        var1144 = parent11.get_bindings().secondary[9];
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1144 >= 0) {
                            var1153 = hxd.Key.isPressed(var1144);
                        } else {
                            var1153 = false;
                        }
                    } else {
                        var1153 = true;
                    }
                    if (!var1153) {
                        var var1157: Int;
                        var1157 = parent11.get_bindings().third[9];
                        var var60: Bool;
                        if (parent11.mode & tool.Controller.ENABLE_KEY != 0 && var1157 >= 0) {
                            var60 = hxd.Key.isPressed(var1157);
                        } else {
                            var60 = false;
                        }
                        var1167 = var60;
                    } else {
                        var1167 = true;
                    }
                } else {
                    var1167 = true;
                }
            } else {
                var1167 = false;
            }
            if (var1167) {
                this.onMap();
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var var1269: Bool;
            if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                var parent12: tool.Controller;
                parent12 = controller11.parent;
                var var1249: Bool;
                if (!parent12.padIsPressed(parent12.get_bindings().padA[13]) && !parent12.padIsPressed(parent12.get_bindings().padB[13]) && !parent12.padIsPressed(parent12.get_bindings().padC[13])) {
                    var var1212: Int;
                    var1212 = parent12.get_bindings().primary[13];
                    var var1222: Bool;
                    if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1212 >= 0) {
                        var1222 = hxd.Key.isPressed(var1212);
                    } else {
                        var1222 = false;
                    }
                    var var1235: Bool;
                    if (!var1222) {
                        var var1226: Int;
                        var1226 = parent12.get_bindings().secondary[13];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1226 >= 0) {
                            var1235 = hxd.Key.isPressed(var1226);
                        } else {
                            var1235 = false;
                        }
                    } else {
                        var1235 = true;
                    }
                    if (!var1235) {
                        var var1239: Int;
                        var1239 = parent12.get_bindings().third[13];
                        var var63: Bool;
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var1239 >= 0) {
                            var63 = hxd.Key.isPressed(var1239);
                        } else {
                            var63 = false;
                        }
                        var1249 = var63;
                    } else {
                        var1249 = true;
                    }
                } else {
                    var1249 = true;
                }
                var1269 = var1249 || parent12.padIsPressed(parent12.defaultInputsForDir(13)[0]) || parent12.padIsPressed(parent12.defaultInputsForDir(13)[1]);
            } else {
                var1269 = false;
            }
            if (var1269) {
                this.setFocus(this.getRightInteractive(this.focus));
                var cd7: Cooldown;
                cd7 = this.cd;
                cd7._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd8: Cooldown;
                cd8 = this.cd;
                cd8._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var controller12: tool.Controller.ControllerAccess = this.controller;
            var var1474: Bool;
            if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                var parent13: tool.Controller;
                parent13 = controller12.parent;
                var var1454: Bool;
                if (!parent13.padIsPressed(parent13.get_bindings().padA[11]) && !parent13.padIsPressed(parent13.get_bindings().padB[11]) && !parent13.padIsPressed(parent13.get_bindings().padC[11])) {
                    var var1417: Int;
                    var1417 = parent13.get_bindings().primary[11];
                    var var1427: Bool;
                    if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1417 >= 0) {
                        var1427 = hxd.Key.isPressed(var1417);
                    } else {
                        var1427 = false;
                    }
                    var var1440: Bool;
                    if (!var1427) {
                        var var1431: Int;
                        var1431 = parent13.get_bindings().secondary[11];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1431 >= 0) {
                            var1440 = hxd.Key.isPressed(var1431);
                        } else {
                            var1440 = false;
                        }
                    } else {
                        var1440 = true;
                    }
                    if (!var1440) {
                        var var1444: Int;
                        var1444 = parent13.get_bindings().third[11];
                        var var66: Bool;
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var1444 >= 0) {
                            var66 = hxd.Key.isPressed(var1444);
                        } else {
                            var66 = false;
                        }
                        var1454 = var66;
                    } else {
                        var1454 = true;
                    }
                } else {
                    var1454 = true;
                }
                var1474 = var1454 || parent13.padIsPressed(parent13.defaultInputsForDir(11)[0]) || parent13.padIsPressed(parent13.defaultInputsForDir(11)[1]);
            } else {
                var1474 = false;
            }
            if (var1474) {
                this.setFocus(this.getLeftInteractive(this.focus));
                var cd9: Cooldown;
                cd9 = this.cd;
                cd9._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd10: Cooldown;
                cd10 = this.cd;
                cd10._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var controller13: tool.Controller.ControllerAccess = this.controller;
            var var1659: Bool;
            if (!controller13.manualLock && !controller13.parent.isLocked && (controller13.parent.exclusiveId == null || controller13.parent.exclusiveId == controller13.id) && !(Sys.time() < controller13.parent.suspendTimer)) {
                var parent14: tool.Controller;
                parent14 = controller13.parent;
                if (!parent14.padIsPressed(parent14.get_bindings().padA[14]) && !parent14.padIsPressed(parent14.get_bindings().padB[14]) && !parent14.padIsPressed(parent14.get_bindings().padC[14])) {
                    var var1622: Int;
                    var1622 = parent14.get_bindings().primary[14];
                    var var1632: Bool;
                    if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1622 >= 0) {
                        var1632 = hxd.Key.isPressed(var1622);
                    } else {
                        var1632 = false;
                    }
                    var var1645: Bool;
                    if (!var1632) {
                        var var1636: Int;
                        var1636 = parent14.get_bindings().secondary[14];
                        if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1636 >= 0) {
                            var1645 = hxd.Key.isPressed(var1636);
                        } else {
                            var1645 = false;
                        }
                    } else {
                        var1645 = true;
                    }
                    if (!var1645) {
                        var var1649: Int;
                        var1649 = parent14.get_bindings().third[14];
                        var var68: Bool;
                        if (parent14.mode & tool.Controller.ENABLE_KEY != 0 && var1649 >= 0) {
                            var68 = hxd.Key.isPressed(var1649);
                        } else {
                            var68 = false;
                        }
                        var1659 = var68;
                    } else {
                        var1659 = true;
                    }
                } else {
                    var1659 = true;
                }
            } else {
                var1659 = false;
            }
            if (var1659 && this.focus != null) {
                this.focus.onActivate();
            }
        }
        var var1746: Bool;
        if (this.cancelable) {
            var controller15: tool.Controller.ControllerAccess = this.controller;
            if (!controller15.manualLock && !controller15.parent.isLocked && (controller15.parent.exclusiveId == null || controller15.parent.exclusiveId == controller15.id) && !(Sys.time() < controller15.parent.suspendTimer)) {
                var parent15: tool.Controller;
                parent15 = controller15.parent;
                if (!parent15.padIsPressed(parent15.get_bindings().padA[16]) && !parent15.padIsPressed(parent15.get_bindings().padB[16]) && !parent15.padIsPressed(parent15.get_bindings().padC[16])) {
                    var var1707: Int;
                    var1707 = parent15.get_bindings().primary[16];
                    var var1717: Bool;
                    if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1707 >= 0) {
                        var1717 = hxd.Key.isPressed(var1707);
                    } else {
                        var1717 = false;
                    }
                    var var1731: Bool;
                    if (!var1717) {
                        var var1721: Int;
                        var1721 = parent15.get_bindings().secondary[16];
                        if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1721 >= 0) {
                            var1731 = hxd.Key.isPressed(var1721);
                        } else {
                            var1731 = false;
                        }
                    } else {
                        var1731 = true;
                    }
                    if (!var1731) {
                        var var1735: Int;
                        var1735 = parent15.get_bindings().third[16];
                        var var1745: Bool;
                        if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1735 >= 0) {
                            var1745 = hxd.Key.isPressed(var1735);
                        } else {
                            var1745 = false;
                        }
                        var1746 = var1745;
                    } else {
                        var1746 = true;
                    }
                } else {
                    var1746 = true;
                }
            } else {
                var1746 = false;
            }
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
