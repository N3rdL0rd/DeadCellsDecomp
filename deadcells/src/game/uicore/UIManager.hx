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
        var controller2: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var96: Int;
        var var104: Bool;
        var var108: Int;
        var var20: Bool;
        var var120: Int;
        var var22: Bool;
        var var130: Bool;
        var var150: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var193: Int;
        var var203: Bool;
        var var207: Int;
        var var217: Bool;
        var var221: Int;
        var var25: Bool;
        var var231: Bool;
        var var251: Bool;
        var cd2: Cooldown;
        var var263: Float;
        var var30: CdInst;
        var var282: CdInst;
        var cd3: Cooldown;
        var var307: Float;
        var var310: CdInst;
        var var331: CdInst;
        var var387: Int;
        var var397: Bool;
        var var401: Int;
        var var411: Bool;
        var var415: Int;
        var var425: Bool;
        var var426: Bool;
        var var471: Int;
        var var481: Bool;
        var var485: Int;
        var var495: Bool;
        var var499: Int;
        var var509: Bool;
        var var510: Bool;
        var moveAct_src = [10, 12, 11, 13, 26, 27];
        for (moveAct in moveAct_src) {
            controller2 = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent2 = controller2.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[moveAct]) && !parent2.padIsDown(parent2.get_bindings().padB[moveAct]) && !parent2.padIsDown(parent2.get_bindings().padC[moveAct])) {
                    var96 = parent2.get_bindings().primary[moveAct];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var96 >= 0) {
                        var104 = hxd.Key.isDown(var96);
                    } else {
                        var104 = false;
                    }
                    if (!var104) {
                        var108 = parent2.get_bindings().secondary[moveAct];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var108 >= 0) {
                            var20 = hxd.Key.isDown(var108);
                        } else {
                            var20 = false;
                        }
                    } else {
                        var20 = true;
                    }
                    if (!var20) {
                        var120 = parent2.get_bindings().third[moveAct];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var120 >= 0) {
                            var22 = hxd.Key.isDown(var120);
                        } else {
                            var22 = false;
                        }
                        var130 = var22;
                    } else {
                        var130 = true;
                    }
                } else {
                    var130 = true;
                }
                var150 = var130 || parent2.padIsDown(parent2.defaultInputsForDir(moveAct)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(moveAct)[1]);
            } else {
                var150 = false;
            }
            if (var150 && !this.cd.fastCheck.exists(54525952)) {
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                    parent3 = controller3.parent;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[moveAct]) && !parent3.padIsPressed(parent3.get_bindings().padB[moveAct]) && !parent3.padIsPressed(parent3.get_bindings().padC[moveAct])) {
                        var193 = parent3.get_bindings().primary[moveAct];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var193 >= 0) {
                            var203 = hxd.Key.isPressed(var193);
                        } else {
                            var203 = false;
                        }
                        if (!var203) {
                            var207 = parent3.get_bindings().secondary[moveAct];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var207 >= 0) {
                                var217 = hxd.Key.isPressed(var207);
                            } else {
                                var217 = false;
                            }
                        } else {
                            var217 = true;
                        }
                        if (!var217) {
                            var221 = parent3.get_bindings().third[moveAct];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var221 >= 0) {
                                var25 = hxd.Key.isPressed(var221);
                            } else {
                                var25 = false;
                            }
                            var231 = var25;
                        } else {
                            var231 = true;
                        }
                    } else {
                        var231 = true;
                    }
                    var251 = var231 || parent3.padIsPressed(parent3.defaultInputsForDir(moveAct)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(moveAct)[1]);
                } else {
                    var251 = false;
                }
                this.handleAction(moveAct, var251);
                cd2 = this.cd;
                var263 = Math.ffloor((this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
                var30 = cd2._getCdObject(54525952);
                if (var30 == null || !(var263 < var30.frames) || !false) {
                    if (var263 <= 0.0) {
                        if (var30 != null) {
                            cd2.cdList.remove(var30);
                            var30.frames = 0.0;
                            var30.cb = null;
                            cd2.fastCheck.remove(var30.k);
                        }
                    } else {
                        cd2.fastCheck.set(54525952, true);
                        if (var30 != null) {
                            var30.frames = var263;
                        } else {
                            cd2.cdList.push(new CdInst(54525952, var263));
                        }
                    }
                    var zzCb0: (Void -> Dynamic) = null;
                    if (zzCb0 != null) {
                        if (var263 <= 0.0) {
                            (zzCb0 : () -> Dynamic)();
                        } else {
                            var282 = cd2._getCdObject(54525952);
                            if (var282 == null) {
                                throw 'cannot bind onComplete(${54525952}): cooldown ${54525952} isn\'t running';
                            }
                            var282.cb = null;
                        }
                    }
                }
                cd3 = this.cd;
                var307 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var310 = cd3._getCdObject(218103808);
                if (var310 != null && var307 < var310.frames && false) {
                    continue;
                }
                if (var307 <= 0.0) {
                    if (var310 != null) {
                        cd3.cdList.remove(var310);
                        var310.frames = 0.0;
                        var310.cb = null;
                        cd3.fastCheck.remove(var310.k);
                    }
                } else {
                    cd3.fastCheck.set(218103808, true);
                    if (var310 != null) {
                        var310.frames = var307;
                    } else {
                        cd3.cdList.push(new CdInst(218103808, var307));
                    }
                }
                var zzCb1: (Void -> Dynamic) = null;
                if (zzCb1 != null) {
                    if (var307 <= 0.0) {
                        (zzCb1 : () -> Dynamic)();
                    } else {
                        var331 = cd3._getCdObject(218103808);
                        if (var331 == null) {
                            throw 'cannot bind onComplete(${218103808}): cooldown ${218103808} isn\'t running';
                        }
                        var331.cb = null;
                    }
                }
            }
        }
        var act: Int = 14;
        var controller4: tool.Controller.ControllerAccess = this.controller;
        if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
            var parent4: tool.Controller = controller4.parent;
            if (!parent4.padIsPressed(parent4.get_bindings().padA[act]) && !parent4.padIsPressed(parent4.get_bindings().padB[act]) && !parent4.padIsPressed(parent4.get_bindings().padC[act])) {
                var387 = parent4.get_bindings().primary[act];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var387 >= 0) {
                    var397 = hxd.Key.isPressed(var387);
                } else {
                    var397 = false;
                }
                if (!var397) {
                    var401 = parent4.get_bindings().secondary[act];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var401 >= 0) {
                        var411 = hxd.Key.isPressed(var401);
                    } else {
                        var411 = false;
                    }
                } else {
                    var411 = true;
                }
                if (!var411) {
                    var415 = parent4.get_bindings().third[act];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var415 >= 0) {
                        var425 = hxd.Key.isPressed(var415);
                    } else {
                        var425 = false;
                    }
                    var426 = var425;
                } else {
                    var426 = true;
                }
            } else {
                var426 = true;
            }
        } else {
            var426 = false;
        }
        if (var426) {
            this.handleAction(act, true);
        }
        act = 16;
        var controller5: tool.Controller.ControllerAccess = this.controller;
        if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
            var parent5: tool.Controller = controller5.parent;
            if (!parent5.padIsPressed(parent5.get_bindings().padA[act]) && !parent5.padIsPressed(parent5.get_bindings().padB[act]) && !parent5.padIsPressed(parent5.get_bindings().padC[act])) {
                var471 = parent5.get_bindings().primary[act];
                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var471 >= 0) {
                    var481 = hxd.Key.isPressed(var471);
                } else {
                    var481 = false;
                }
                if (!var481) {
                    var485 = parent5.get_bindings().secondary[act];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var485 >= 0) {
                        var495 = hxd.Key.isPressed(var485);
                    } else {
                        var495 = false;
                    }
                } else {
                    var495 = true;
                }
                if (!var495) {
                    var499 = parent5.get_bindings().third[act];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var499 >= 0) {
                        var509 = hxd.Key.isPressed(var499);
                    } else {
                        var509 = false;
                    }
                    var510 = var509;
                } else {
                    var510 = true;
                }
            } else {
                var510 = true;
            }
        } else {
            var510 = false;
        }
        if (var510) {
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
