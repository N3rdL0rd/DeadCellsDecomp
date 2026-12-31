// This file has been completely decompiled.
package uicore;

import libs.Process;
import libs.Cooldown;
import libs.Cooldown.CdInst;

class UIManager extends Process {
    public static var ME: UIManager;

    public var windows: Array<uicore.element.UIWindow>;
    public var controller: tool.Controller.ControllerAccess;

    public function new(parent: Process) {
        if (UIManager.ME != null) {
            throw "There already is a UIManager";
        }
        UIManager.ME = this;
        super(parent);
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        this.windows = ([] : Array<uicore.element.UIWindow>);
        this.controller = Boot.ME.controller.createAccess("UIManager", false);
    }

    public override function update(): Void {
        super.update();
        for (window in this.windows) {
            window.update(this.ftime);
        }
        this.handleActions();
    }

    public function handleActions(): Void {
        for (moveAct in ([10, 12, 11, 13, 26, 27])) {
            var controller2: tool.Controller.ControllerAccess;
            controller2 = this.controller;
            var flag: Bool;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent2: tool.Controller = controller2.parent;
                var isDown: Bool;
                if (!parent2.padIsDown(parent2.get_bindings().padA[moveAct]) && !parent2.padIsDown(parent2.get_bindings().padB[moveAct]) && !parent2.padIsDown(parent2.get_bindings().padC[moveAct])) {
                    var primary: Int = parent2.get_bindings().primary[moveAct];
                    var isDown2: Bool;
                    if (!((parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0 ? false : hxd.Key.isDown(primary)))) {
                        var secondary: Int = parent2.get_bindings().secondary[moveAct];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                            isDown2 = false;
                        } else {
                            isDown2 = hxd.Key.isDown(secondary);
                        }
                    } else {
                        isDown2 = true;
                    }
                    if (!isDown2) {
                        var third: Int = parent2.get_bindings().third[moveAct];
                        isDown = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isDown(third));
                    } else {
                        isDown = true;
                    }
                } else {
                    isDown = true;
                }
                flag = isDown || parent2.padIsDown(parent2.defaultInputsForDir(moveAct)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(moveAct)[1]);
            } else {
                flag = false;
            }
            if (flag && !this.cd.fastCheck.exists(54525952)) {
                var controller3: tool.Controller.ControllerAccess;
                controller3 = this.controller;
                var flag2: Bool;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    var parent3: tool.Controller = controller3.parent;
                    var isPressed: Bool;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[moveAct]) && !parent3.padIsPressed(parent3.get_bindings().padB[moveAct]) && !parent3.padIsPressed(parent3.get_bindings().padC[moveAct])) {
                        var primary2: Int = parent3.get_bindings().primary[moveAct];
                        var isPressed2: Bool;
                        if (!((parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0 ? false : hxd.Key.isPressed(primary2)))) {
                            var secondary2: Int = parent3.get_bindings().secondary[moveAct];
                            if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                                isPressed2 = false;
                            } else {
                                isPressed2 = hxd.Key.isPressed(secondary2);
                            }
                        } else {
                            isPressed2 = true;
                        }
                        if (!isPressed2) {
                            var third2: Int = parent3.get_bindings().third[moveAct];
                            isPressed = (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0 ? false : hxd.Key.isPressed(third2));
                        } else {
                            isPressed = true;
                        }
                    } else {
                        isPressed = true;
                    }
                    flag2 = isPressed || parent3.padIsPressed(parent3.defaultInputsForDir(moveAct)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(moveAct)[1]);
                } else {
                    flag2 = false;
                }
                this.handleAction(moveAct, flag2);
                var cdOwner: libs.Cooldown = this.cd;
                var cdFps: libs.Cooldown = this.cd;
                cdOwner._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
        }
        var act: Int = 14;
        var controller4: tool.Controller.ControllerAccess = this.controller;
        var isPressed3: Bool;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent4: tool.Controller = controller4.parent;
            if (!parent4.padIsPressed(parent4.get_bindings().padA[act]) && !parent4.padIsPressed(parent4.get_bindings().padB[act]) && !parent4.padIsPressed(parent4.get_bindings().padC[act])) {
                var primary3: Int = parent4.get_bindings().primary[act];
                var isPressed4: Bool;
                if (!((parent4.mode & tool.Controller.ENABLE_KEY == 0 || primary3 < 0 ? false : hxd.Key.isPressed(primary3)))) {
                    var secondary3: Int = parent4.get_bindings().secondary[act];
                    if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || secondary3 < 0) {
                        isPressed4 = false;
                    } else {
                        isPressed4 = hxd.Key.isPressed(secondary3);
                    }
                } else {
                    isPressed4 = true;
                }
                if (!isPressed4) {
                    var third3: Int = parent4.get_bindings().third[act];
                    isPressed3 = (parent4.mode & tool.Controller.ENABLE_KEY == 0 || third3 < 0 ? false : hxd.Key.isPressed(third3));
                } else {
                    isPressed3 = true;
                }
            } else {
                isPressed3 = true;
            }
        } else {
            isPressed3 = false;
        }
        if (isPressed3) {
            this.handleAction(act, true);
        }
        act = 16;
        var controller5: tool.Controller.ControllerAccess = this.controller;
        var isPressed5: Bool;
        if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
            var parent5: tool.Controller = controller5.parent;
            if (!parent5.padIsPressed(parent5.get_bindings().padA[act]) && !parent5.padIsPressed(parent5.get_bindings().padB[act]) && !parent5.padIsPressed(parent5.get_bindings().padC[act])) {
                var primary4: Int = parent5.get_bindings().primary[act];
                var isPressed6: Bool;
                if (!((parent5.mode & tool.Controller.ENABLE_KEY == 0 || primary4 < 0 ? false : hxd.Key.isPressed(primary4)))) {
                    var secondary4: Int = parent5.get_bindings().secondary[act];
                    if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || secondary4 < 0) {
                        isPressed6 = false;
                    } else {
                        isPressed6 = hxd.Key.isPressed(secondary4);
                    }
                } else {
                    isPressed6 = true;
                }
                if (!isPressed6) {
                    var third4: Int = parent5.get_bindings().third[act];
                    isPressed5 = (parent5.mode & tool.Controller.ENABLE_KEY == 0 || third4 < 0 ? false : hxd.Key.isPressed(third4));
                } else {
                    isPressed5 = true;
                }
            } else {
                isPressed5 = true;
            }
        } else {
            isPressed5 = false;
        }
        if (isPressed5) {
            this.handleAction(act, true);
        }
    }

    public function handleAction(action: Int, pressed: Bool): Void {
        var curActionStatus: { var handled: Bool; var mouse: Bool; var pressed: Bool; } = { pressed: pressed, mouse: false, handled: false };
        for (window in this.windows) {
            window.handleAction(action, curActionStatus);
        }
    }

    public override function onResize(): Void {
        super.onResize();
        for (window in this.windows) {
            window.resize();
        }
    }
}
