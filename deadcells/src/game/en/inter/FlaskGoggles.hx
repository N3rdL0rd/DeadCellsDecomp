// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.GamePad;
import libs.misc.Tweenie;
import ui.FlaskGogglesUI;

class FlaskGoggles extends en.Interactive {
    public static var __eclids: Array<Int> = [42140, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.FlaskGoggles);

    public var isActivated: Bool;
    public var price: Int;
    public var camSpeed: Float;
    public var paddings: haxe.ds.EnumValueMap<Dynamic,Int>;
    public var flaskMarkers: Array<Marker>;
    public var camBounds: tool.Area;
    public var ui: FlaskGogglesUI;
    public var controller: tool.Controller.ControllerAccess;

    public function new(lvl: pr.Level, x: Int, y: Int, markers: Array<Marker>) {
        var enumValueMap: haxe.ds.EnumValueMap<Dynamic,Int> = new haxe.ds.EnumValueMap<Dynamic,Int>();
        enumValueMap.set(Direction.Left, 3);
        enumValueMap.set(Direction.Right, 3);
        enumValueMap.set(Direction.Up, 0);
        enumValueMap.set(Direction.Down, 2);
        this.paddings = enumValueMap;
        this.camSpeed = 5.0;
        this.price = 1;
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
        this.isAlwaysUpdated = true;
        this.flaskMarkers = markers;
        this.colLayer = 16;
    }

    public override function init(): Void {
        super.init();
        if (this.isActivated) {
            this.controller = Boot.ME.controller.createAccess("flaskGoggles", true);
        }
        var flaskMarkers2: Array<Marker> = cast this.flaskMarkers;
        var var11: ((Dynamic, Dynamic) -> Int);
        if (((a, b) -> Reflect.compare(a.cx, b.cx)) == null) {
            var11 = null;
        } else {
            var11 = (a, b) -> Reflect.compare(a.cx, b.cx);
        }
        flaskMarkers2.sort(var11);
        var topLeftX: Int = this.flaskMarkers[0].cx;
        var flaskMarkers6: Array<Marker> = cast this.flaskMarkers;
        var flaskMarkers3: Array<Marker> = cast this.flaskMarkers;
        var bottomRightX: Int = flaskMarkers6[flaskMarkers6.length - 1].cx + flaskMarkers3[flaskMarkers3.length - 1].width - 1;
        var flaskMarkers4: Array<Marker> = cast this.flaskMarkers;
        var var54: ((Dynamic, Dynamic) -> Int);
        if (((a, b) -> Reflect.compare(a.cy, b.cy)) == null) {
            var54 = null;
        } else {
            var54 = (a, b) -> Reflect.compare(a.cy, b.cy);
        }
        flaskMarkers4.sort(var54);
        var topLeftY: Int = this.flaskMarkers[0].cy;
        var flaskMarkers7: Array<Marker> = cast this.flaskMarkers;
        var flaskMarkers5: Array<Marker> = cast this.flaskMarkers;
        var bottomRightY: Int = flaskMarkers7[flaskMarkers7.length - 1].cy + flaskMarkers5[flaskMarkers5.length - 1].height - 1;
        var var81: Float = (topLeftX + bottomRightX) / 2.0 * 24.0;
        var var26: Room;
        if (this._level == null) {
            var26 = null;
        } else {
            var var28: LevelMap;
            if (this._level == null) {
                var28 = null;
            } else {
                var28 = this._level.map;
            }
            var26 = var28.getRoomAt(this.cx, this.cy);
        }
        var centerX: Float = var81 + var26.x * 24;
        var var94: Float = (topLeftY + bottomRightY) / 2.0 * 24.0;
        var var96: Room;
        if (this._level == null) {
            var96 = null;
        } else {
            var var98: LevelMap;
            if (this._level == null) {
                var98 = null;
            } else {
                var98 = this._level.map;
            }
            var96 = var98.getRoomAt(this.cx, this.cy);
        }
        var centerY: Float = var94 + var96.y * 24;
        var widPx: Int = (bottomRightX - topLeftX) * 24;
        var heiPx: Int = (bottomRightY - topLeftY) * 24;
        this.camBounds = new tool.Area(widPx, (heiPx : Float));
        this.camBounds.setAbsolutePos(centerX, centerY);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "binoculars", null, null, null, null, null, null);
    }

    public override function postDeserialize(): Void {
        if (this.isActivated) {
            this.leaveGoggles();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.isActivated) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var var159: Bool;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                var parent3: tool.Controller;
                parent3 = controller2.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[16]) && !parent3.padIsPressed(parent3.get_bindings().padB[16]) && !parent3.padIsPressed(parent3.get_bindings().padC[16])) {
                    var var125: Int;
                    var125 = parent3.get_bindings().primary[16];
                    var var133: Bool;
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var125 >= 0) {
                        var133 = hxd.Key.isPressed(var125);
                    } else {
                        var133 = false;
                    }
                    var var20: Bool;
                    if (!var133) {
                        var var137: Int;
                        var137 = parent3.get_bindings().secondary[16];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var137 >= 0) {
                            var20 = hxd.Key.isPressed(var137);
                        } else {
                            var20 = false;
                        }
                    } else {
                        var20 = true;
                    }
                    if (!var20) {
                        var var149: Int;
                        var149 = parent3.get_bindings().third[16];
                        var var22: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var149 >= 0) {
                            var22 = hxd.Key.isPressed(var149);
                        } else {
                            var22 = false;
                        }
                        var159 = var22;
                    } else {
                        var159 = true;
                    }
                } else {
                    var159 = true;
                }
            } else {
                var159 = false;
            }
            if (var159) {
                this.leaveGoggles();
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var164: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = controller3.getMovementSticks(null);
            var leftDeadZone2: Null<Float> = controller3.leftDeadZone;
            var var180: Float;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent4: tool.Controller;
                parent4 = controller3.parent;
                var var183: Int;
                var183 = parent4.get_bindings().primary[11];
                var var192: Bool;
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var183 >= 0) {
                    var192 = hxd.Key.isDown(var183);
                } else {
                    var192 = false;
                }
                var var205: Bool;
                if (!var192) {
                    var var196: Int;
                    var196 = parent4.get_bindings().secondary[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var196 >= 0) {
                        var205 = hxd.Key.isDown(var196);
                    } else {
                        var205 = false;
                    }
                } else {
                    var205 = true;
                }
                var var33: Bool;
                if (!var205) {
                    var var209: Int;
                    var209 = parent4.get_bindings().third[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var209 >= 0) {
                        var33 = hxd.Key.isDown(var209);
                    } else {
                        var33 = false;
                    }
                } else {
                    var33 = true;
                }
                if (!(!var33 && !parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11])) || parent4.padIsDown(parent4.get_bindings().padC[11])) {
                    var180 = -1.0 * var164;
                } else {
                    var parent2: tool.Controller;
                    parent2 = controller3.parent;
                    var var248: Int;
                    var248 = parent2.get_bindings().primary[13];
                    var var258: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var248 >= 0) {
                        var258 = hxd.Key.isDown(var248);
                    } else {
                        var258 = false;
                    }
                    var var35: Bool;
                    if (!var258) {
                        var var262: Int;
                        var262 = parent2.get_bindings().secondary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var262 >= 0) {
                            var35 = hxd.Key.isDown(var262);
                        } else {
                            var35 = false;
                        }
                    } else {
                        var35 = true;
                    }
                    var var37: Bool;
                    if (!var35) {
                        var var274: Int;
                        var274 = parent2.get_bindings().third[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var274 >= 0) {
                            var37 = hxd.Key.isDown(var274);
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = true;
                    }
                    if (!(!var37 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                        var180 = 1.0 * var164;
                    } else {
                        if (controller3.parent.gc == null) {
                            var180 = 0.0;
                        } else {
                            var var312: Float;
                            var312 = 0.0;
                            for (var316 in movementSticks) {
                                var parent5: tool.Controller;
                                parent5 = controller3.parent;
                                var parentGc: GamePad;
                                parentGc = controller3.parent.gc;
                                var var322: Float;
                                if (leftDeadZone2 == null) {
                                    var322 = -1.0;
                                } else {
                                    var var323: Float;
                                    var323 = cast(leftDeadZone2, Float);
                                    var322 = (var323 < 0.0 ? 0.0 : (var323 > 1.0 ? 1.0 : var323));
                                }
                                var var341: Float;
                                if (parentGc.device != null) {
                                    var var326: Int;
                                    var326 = GamePad.MAPPING[var316];
                                    var var335: Float;
                                    if (var326 > -1 && var326 < parentGc.device.values.length) {
                                        var device2: hxd.Pad;
                                        device2 = parentGc.device;
                                        var335 = parentGc.device.values[var326];
                                    } else {
                                        var335 = 0.0;
                                    }
                                    var var340: Float;
                                    if (var322 < 0.0) {
                                        var340 = parentGc.deadZone;
                                    } else {
                                        var340 = var322;
                                    }
                                    var341 = (-var340 < var335 && var335 < var340 ? 0.0 : var335);
                                } else {
                                    var341 = 0.0;
                                }
                                var312 += var341;
                            }
                            var180 = var312 * var164;
                        }
                    }
                }
            } else {
                var180 = 0.0;
            }
            var var346: Float = Math.abs(var180);
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var351: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks: Array<Int> = controller4.getCameraSticks(null);
            var rightDeadZone2: Null<Float> = controller4.rightDeadZone;
            var var368: Float;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                var parent6: tool.Controller;
                parent6 = controller4.parent;
                var var372: Int;
                var372 = parent6.get_bindings().primary[30];
                var var382: Bool;
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var372 >= 0) {
                    var382 = hxd.Key.isDown(var372);
                } else {
                    var382 = false;
                }
                var var396: Bool;
                if (!var382) {
                    var var386: Int;
                    var386 = parent6.get_bindings().secondary[30];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var386 >= 0) {
                        var396 = hxd.Key.isDown(var386);
                    } else {
                        var396 = false;
                    }
                } else {
                    var396 = true;
                }
                var var410: Bool;
                if (!var396) {
                    var var400: Int;
                    var400 = parent6.get_bindings().third[30];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var400 >= 0) {
                        var410 = hxd.Key.isDown(var400);
                    } else {
                        var410 = false;
                    }
                } else {
                    var410 = true;
                }
                if (!(!var410 && !parent6.padIsDown(parent6.get_bindings().padA[30]) && !parent6.padIsDown(parent6.get_bindings().padB[30])) || parent6.padIsDown(parent6.get_bindings().padC[30])) {
                    var368 = -1.0 * var351;
                } else {
                    var parent7: tool.Controller;
                    parent7 = controller4.parent;
                    var var442: Int;
                    var442 = parent7.get_bindings().primary[32];
                    var var452: Bool;
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var442 >= 0) {
                        var452 = hxd.Key.isDown(var442);
                    } else {
                        var452 = false;
                    }
                    var var465: Bool;
                    if (!var452) {
                        var var456: Int;
                        var456 = parent7.get_bindings().secondary[32];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var456 >= 0) {
                            var465 = hxd.Key.isDown(var456);
                        } else {
                            var465 = false;
                        }
                    } else {
                        var465 = true;
                    }
                    var var479: Bool;
                    if (!var465) {
                        var var469: Int;
                        var469 = parent7.get_bindings().third[32];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var469 >= 0) {
                            var479 = hxd.Key.isDown(var469);
                        } else {
                            var479 = false;
                        }
                    } else {
                        var479 = true;
                    }
                    if (!(!var479 && !parent7.padIsDown(parent7.get_bindings().padA[32]) && !parent7.padIsDown(parent7.get_bindings().padB[32])) || parent7.padIsDown(parent7.get_bindings().padC[32])) {
                        var368 = 1.0 * var351;
                    } else {
                        if (controller4.parent.gc == null) {
                            var368 = 0.0;
                        } else {
                            var var510: Float;
                            var510 = 0.0;
                            for (var514 in cameraSticks) {
                                var parent8: tool.Controller;
                                parent8 = controller4.parent;
                                var parentGc2: GamePad;
                                parentGc2 = controller4.parent.gc;
                                var var521: Float;
                                if (rightDeadZone2 == null) {
                                    var521 = -1.0;
                                } else {
                                    var var522: Float;
                                    var522 = cast(rightDeadZone2, Float);
                                    var521 = (var522 < 0.0 ? 0.0 : (var522 > 1.0 ? 1.0 : var522));
                                }
                                var var545: Float;
                                if (parentGc2.device != null) {
                                    var var529: Int;
                                    var529 = GamePad.MAPPING[var514];
                                    var var539: Float;
                                    if (var529 > -1 && var529 < parentGc2.device.values.length) {
                                        var device3: hxd.Pad;
                                        device3 = parentGc2.device;
                                        var539 = parentGc2.device.values[var529];
                                    } else {
                                        var539 = 0.0;
                                    }
                                    var var544: Float;
                                    if (var521 < 0.0) {
                                        var544 = parentGc2.deadZone;
                                    } else {
                                        var544 = var521;
                                    }
                                    var545 = (-var544 < var539 && var539 < var544 ? 0.0 : var539);
                                } else {
                                    var545 = 0.0;
                                }
                                var510 += var545;
                            }
                            var368 = var510 * var351;
                        }
                    }
                }
            } else {
                var368 = 0.0;
            }
            var finalTx: Float;
            if (Math.abs(var368) < var346) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var var555: Int;
                var555 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks2: Array<Int>;
                movementSticks2 = controller5.getMovementSticks(null);
                var leftDeadZone3: Null<Float>;
                leftDeadZone3 = controller5.leftDeadZone;
                var var572: Float;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    var parent9: tool.Controller;
                    parent9 = controller5.parent;
                    var var576: Int;
                    var576 = parent9.get_bindings().primary[11];
                    var var586: Bool;
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var576 >= 0) {
                        var586 = hxd.Key.isDown(var576);
                    } else {
                        var586 = false;
                    }
                    var var600: Bool;
                    if (!var586) {
                        var var590: Int;
                        var590 = parent9.get_bindings().secondary[11];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var590 >= 0) {
                            var600 = hxd.Key.isDown(var590);
                        } else {
                            var600 = false;
                        }
                    } else {
                        var600 = true;
                    }
                    var var614: Bool;
                    if (!var600) {
                        var var604: Int;
                        var604 = parent9.get_bindings().third[11];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var604 >= 0) {
                            var614 = hxd.Key.isDown(var604);
                        } else {
                            var614 = false;
                        }
                    } else {
                        var614 = true;
                    }
                    if (!(!var614 && !parent9.padIsDown(parent9.get_bindings().padA[11]) && !parent9.padIsDown(parent9.get_bindings().padB[11])) || parent9.padIsDown(parent9.get_bindings().padC[11])) {
                        var572 = -1.0 * var555;
                    } else {
                        var parent10: tool.Controller;
                        parent10 = controller5.parent;
                        var var646: Int;
                        var646 = parent10.get_bindings().primary[13];
                        var var656: Bool;
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var646 >= 0) {
                            var656 = hxd.Key.isDown(var646);
                        } else {
                            var656 = false;
                        }
                        var var669: Bool;
                        if (!var656) {
                            var var660: Int;
                            var660 = parent10.get_bindings().secondary[13];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var660 >= 0) {
                                var669 = hxd.Key.isDown(var660);
                            } else {
                                var669 = false;
                            }
                        } else {
                            var669 = true;
                        }
                        var var683: Bool;
                        if (!var669) {
                            var var673: Int;
                            var673 = parent10.get_bindings().third[13];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var673 >= 0) {
                                var683 = hxd.Key.isDown(var673);
                            } else {
                                var683 = false;
                            }
                        } else {
                            var683 = true;
                        }
                        if (!(!var683 && !parent10.padIsDown(parent10.get_bindings().padA[13]) && !parent10.padIsDown(parent10.get_bindings().padB[13])) || parent10.padIsDown(parent10.get_bindings().padC[13])) {
                            var572 = 1.0 * var555;
                        } else {
                            if (controller5.parent.gc == null) {
                                var572 = 0.0;
                            } else {
                                var var714: Float;
                                var714 = 0.0;
                                for (var718 in movementSticks2) {
                                    var parent11: tool.Controller;
                                    parent11 = controller5.parent;
                                    var parentGc3: GamePad;
                                    parentGc3 = controller5.parent.gc;
                                    var var725: Float;
                                    if (leftDeadZone3 == null) {
                                        var725 = -1.0;
                                    } else {
                                        var var726: Float;
                                        var726 = cast(leftDeadZone3, Float);
                                        var725 = (var726 < 0.0 ? 0.0 : (var726 > 1.0 ? 1.0 : var726));
                                    }
                                    var var750: Float;
                                    if (parentGc3.device != null) {
                                        var var733: Int;
                                        var733 = GamePad.MAPPING[var718];
                                        var var743: Float;
                                        if (var733 > -1 && var733 < parentGc3.device.values.length) {
                                            var device4: hxd.Pad;
                                            device4 = parentGc3.device;
                                            var743 = parentGc3.device.values[var733];
                                        } else {
                                            var743 = 0.0;
                                        }
                                        var var748: Float;
                                        if (var725 < 0.0) {
                                            var748 = parentGc3.deadZone;
                                        } else {
                                            var748 = var725;
                                        }
                                        var750 = (-var748 < var743 && var743 < var748 ? 0.0 : var743);
                                    } else {
                                        var750 = 0.0;
                                    }
                                    var714 += var750;
                                }
                                var572 = var714 * var555;
                            }
                        }
                    }
                } else {
                    var572 = 0.0;
                }
                finalTx = var572;
            } else {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                var var760: Int;
                var760 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int>;
                cameraSticks2 = controller8.getCameraSticks(null);
                var rightDeadZone4: Null<Float>;
                rightDeadZone4 = controller8.rightDeadZone;
                var var778: Float;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    var parent12: tool.Controller;
                    parent12 = controller8.parent;
                    var var783: Int;
                    var783 = parent12.get_bindings().primary[30];
                    var var793: Bool;
                    if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var783 >= 0) {
                        var793 = hxd.Key.isDown(var783);
                    } else {
                        var793 = false;
                    }
                    var var807: Bool;
                    if (!var793) {
                        var var797: Int;
                        var797 = parent12.get_bindings().secondary[30];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var797 >= 0) {
                            var807 = hxd.Key.isDown(var797);
                        } else {
                            var807 = false;
                        }
                    } else {
                        var807 = true;
                    }
                    var var821: Bool;
                    if (!var807) {
                        var var811: Int;
                        var811 = parent12.get_bindings().third[30];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var811 >= 0) {
                            var821 = hxd.Key.isDown(var811);
                        } else {
                            var821 = false;
                        }
                    } else {
                        var821 = true;
                    }
                    if (!(!var821 && !parent12.padIsDown(parent12.get_bindings().padA[30]) && !parent12.padIsDown(parent12.get_bindings().padB[30])) || parent12.padIsDown(parent12.get_bindings().padC[30])) {
                        var778 = -1.0 * var760;
                    } else {
                        var parent13: tool.Controller;
                        parent13 = controller8.parent;
                        var var853: Int;
                        var853 = parent13.get_bindings().primary[32];
                        var var863: Bool;
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var853 >= 0) {
                            var863 = hxd.Key.isDown(var853);
                        } else {
                            var863 = false;
                        }
                        var var877: Bool;
                        if (!var863) {
                            var var867: Int;
                            var867 = parent13.get_bindings().secondary[32];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var867 >= 0) {
                                var877 = hxd.Key.isDown(var867);
                            } else {
                                var877 = false;
                            }
                        } else {
                            var877 = true;
                        }
                        var var891: Bool;
                        if (!var877) {
                            var var881: Int;
                            var881 = parent13.get_bindings().third[32];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var881 >= 0) {
                                var891 = hxd.Key.isDown(var881);
                            } else {
                                var891 = false;
                            }
                        } else {
                            var891 = true;
                        }
                        if (!(!var891 && !parent13.padIsDown(parent13.get_bindings().padA[32]) && !parent13.padIsDown(parent13.get_bindings().padB[32])) || parent13.padIsDown(parent13.get_bindings().padC[32])) {
                            var778 = 1.0 * var760;
                        } else {
                            if (controller8.parent.gc == null) {
                                var778 = 0.0;
                            } else {
                                var var922: Float;
                                var922 = 0.0;
                                for (var926 in cameraSticks2) {
                                    var parent14: tool.Controller;
                                    parent14 = controller8.parent;
                                    var parentGc4: GamePad;
                                    parentGc4 = controller8.parent.gc;
                                    var var933: Float;
                                    if (rightDeadZone4 == null) {
                                        var933 = -1.0;
                                    } else {
                                        var var934: Float;
                                        var934 = cast(rightDeadZone4, Float);
                                        var933 = (var934 < 0.0 ? 0.0 : (var934 > 1.0 ? 1.0 : var934));
                                    }
                                    var var960: Float;
                                    if (parentGc4.device != null) {
                                        var var942: Int;
                                        var942 = GamePad.MAPPING[var926];
                                        var var953: Float;
                                        if (var942 > -1 && var942 < parentGc4.device.values.length) {
                                            var device5: hxd.Pad;
                                            device5 = parentGc4.device;
                                            var953 = parentGc4.device.values[var942];
                                        } else {
                                            var953 = 0.0;
                                        }
                                        var var958: Float;
                                        if (var933 < 0.0) {
                                            var958 = parentGc4.deadZone;
                                        } else {
                                            var958 = var933;
                                        }
                                        var960 = (-var958 < var953 && var953 < var958 ? 0.0 : var953);
                                    } else {
                                        var960 = 0.0;
                                    }
                                    var922 += var960;
                                }
                                var778 = var922 * var760;
                            }
                        }
                    }
                } else {
                    var778 = 0.0;
                }
                finalTx = var778;
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var970: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks3: Array<Int> = controller9.getMovementSticks(true);
            var leftDeadZone5: Null<Float> = controller9.leftDeadZone;
            var var989: Float;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                var parent15: tool.Controller;
                parent15 = controller9.parent;
                var var994: Int;
                var994 = parent15.get_bindings().primary[12];
                var var1004: Bool;
                if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var994 >= 0) {
                    var1004 = hxd.Key.isDown(var994);
                } else {
                    var1004 = false;
                }
                var var1018: Bool;
                if (!var1004) {
                    var var1008: Int;
                    var1008 = parent15.get_bindings().secondary[12];
                    if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1008 >= 0) {
                        var1018 = hxd.Key.isDown(var1008);
                    } else {
                        var1018 = false;
                    }
                } else {
                    var1018 = true;
                }
                var var1032: Bool;
                if (!var1018) {
                    var var1022: Int;
                    var1022 = parent15.get_bindings().third[12];
                    if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1022 >= 0) {
                        var1032 = hxd.Key.isDown(var1022);
                    } else {
                        var1032 = false;
                    }
                } else {
                    var1032 = true;
                }
                if (!(!var1032 && !parent15.padIsDown(parent15.get_bindings().padA[12]) && !parent15.padIsDown(parent15.get_bindings().padB[12])) || parent15.padIsDown(parent15.get_bindings().padC[12])) {
                    var989 = -1.0 * var970;
                } else {
                    var parent16: tool.Controller;
                    parent16 = controller9.parent;
                    var var1064: Int;
                    var1064 = parent16.get_bindings().primary[10];
                    var var1074: Bool;
                    if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1064 >= 0) {
                        var1074 = hxd.Key.isDown(var1064);
                    } else {
                        var1074 = false;
                    }
                    var var1088: Bool;
                    if (!var1074) {
                        var var1078: Int;
                        var1078 = parent16.get_bindings().secondary[10];
                        if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1078 >= 0) {
                            var1088 = hxd.Key.isDown(var1078);
                        } else {
                            var1088 = false;
                        }
                    } else {
                        var1088 = true;
                    }
                    var var1102: Bool;
                    if (!var1088) {
                        var var1092: Int;
                        var1092 = parent16.get_bindings().third[10];
                        if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1092 >= 0) {
                            var1102 = hxd.Key.isDown(var1092);
                        } else {
                            var1102 = false;
                        }
                    } else {
                        var1102 = true;
                    }
                    if (!(!var1102 && !parent16.padIsDown(parent16.get_bindings().padA[10]) && !parent16.padIsDown(parent16.get_bindings().padB[10])) || parent16.padIsDown(parent16.get_bindings().padC[10])) {
                        var989 = 1.0 * var970;
                    } else {
                        if (controller9.parent.gc == null) {
                            var989 = 0.0;
                        } else {
                            var var1133: Float;
                            var1133 = 0.0;
                            for (var1137 in movementSticks3) {
                                var parent17: tool.Controller;
                                parent17 = controller9.parent;
                                var parentGc5: GamePad;
                                parentGc5 = controller9.parent.gc;
                                var var1144: Float;
                                if (leftDeadZone5 == null) {
                                    var1144 = -1.0;
                                } else {
                                    var var1145: Float;
                                    var1145 = cast(leftDeadZone5, Float);
                                    var1144 = (var1145 < 0.0 ? 0.0 : (var1145 > 1.0 ? 1.0 : var1145));
                                }
                                var var1172: Float;
                                if (parentGc5.device != null) {
                                    var var1153: Int;
                                    var1153 = GamePad.MAPPING[var1137];
                                    var var1164: Float;
                                    if (var1153 > -1 && var1153 < parentGc5.device.values.length) {
                                        var device6: hxd.Pad;
                                        device6 = parentGc5.device;
                                        var1164 = parentGc5.device.values[var1153];
                                    } else {
                                        var1164 = 0.0;
                                    }
                                    var var1169: Float;
                                    if (var1144 < 0.0) {
                                        var1169 = parentGc5.deadZone;
                                    } else {
                                        var1169 = var1144;
                                    }
                                    var1172 = (-var1169 < var1164 && var1164 < var1169 ? 0.0 : var1164);
                                } else {
                                    var1172 = 0.0;
                                }
                                var1133 += var1172;
                            }
                            var989 = var1133 * var970;
                        }
                    }
                }
            } else {
                var989 = 0.0;
            }
            var var1177: Float = Math.abs(var989);
            var controller6: tool.Controller.ControllerAccess = this.controller;
            var var1182: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
            var cameraSticks3: Array<Int> = controller6.getCameraSticks(true);
            var rightDeadZone3: Null<Float> = controller6.rightDeadZone;
            var var1200: Float;
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                var parent18: tool.Controller;
                parent18 = controller6.parent;
                var var1204: Int;
                var1204 = parent18.get_bindings().primary[31];
                var var1214: Bool;
                if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1204 >= 0) {
                    var1214 = hxd.Key.isDown(var1204);
                } else {
                    var1214 = false;
                }
                var var1228: Bool;
                if (!var1214) {
                    var var1218: Int;
                    var1218 = parent18.get_bindings().secondary[31];
                    if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1218 >= 0) {
                        var1228 = hxd.Key.isDown(var1218);
                    } else {
                        var1228 = false;
                    }
                } else {
                    var1228 = true;
                }
                var var1242: Bool;
                if (!var1228) {
                    var var1232: Int;
                    var1232 = parent18.get_bindings().third[31];
                    if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1232 >= 0) {
                        var1242 = hxd.Key.isDown(var1232);
                    } else {
                        var1242 = false;
                    }
                } else {
                    var1242 = true;
                }
                if (!(!var1242 && !parent18.padIsDown(parent18.get_bindings().padA[31]) && !parent18.padIsDown(parent18.get_bindings().padB[31])) || parent18.padIsDown(parent18.get_bindings().padC[31])) {
                    var1200 = -1.0 * var1182;
                } else {
                    var parent19: tool.Controller;
                    parent19 = controller6.parent;
                    var var1274: Int;
                    var1274 = parent19.get_bindings().primary[29];
                    var var1284: Bool;
                    if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1274 >= 0) {
                        var1284 = hxd.Key.isDown(var1274);
                    } else {
                        var1284 = false;
                    }
                    var var1297: Bool;
                    if (!var1284) {
                        var var1288: Int;
                        var1288 = parent19.get_bindings().secondary[29];
                        if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1288 >= 0) {
                            var1297 = hxd.Key.isDown(var1288);
                        } else {
                            var1297 = false;
                        }
                    } else {
                        var1297 = true;
                    }
                    var var1311: Bool;
                    if (!var1297) {
                        var var1301: Int;
                        var1301 = parent19.get_bindings().third[29];
                        if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1301 >= 0) {
                            var1311 = hxd.Key.isDown(var1301);
                        } else {
                            var1311 = false;
                        }
                    } else {
                        var1311 = true;
                    }
                    if (!(!var1311 && !parent19.padIsDown(parent19.get_bindings().padA[29]) && !parent19.padIsDown(parent19.get_bindings().padB[29])) || parent19.padIsDown(parent19.get_bindings().padC[29])) {
                        var1200 = 1.0 * var1182;
                    } else {
                        if (controller6.parent.gc == null) {
                            var1200 = 0.0;
                        } else {
                            var var1342: Float;
                            var1342 = 0.0;
                            for (var1346 in cameraSticks3) {
                                var parent20: tool.Controller;
                                parent20 = controller6.parent;
                                var parentGc6: GamePad;
                                parentGc6 = controller6.parent.gc;
                                var var1353: Float;
                                if (rightDeadZone3 == null) {
                                    var1353 = -1.0;
                                } else {
                                    var var1354: Float;
                                    var1354 = cast(rightDeadZone3, Float);
                                    var1353 = (var1354 < 0.0 ? 0.0 : (var1354 > 1.0 ? 1.0 : var1354));
                                }
                                var var1377: Float;
                                if (parentGc6.device != null) {
                                    var var1361: Int;
                                    var1361 = GamePad.MAPPING[var1346];
                                    var var1371: Float;
                                    if (var1361 > -1 && var1361 < parentGc6.device.values.length) {
                                        var device7: hxd.Pad;
                                        device7 = parentGc6.device;
                                        var1371 = parentGc6.device.values[var1361];
                                    } else {
                                        var1371 = 0.0;
                                    }
                                    var var1376: Float;
                                    if (var1353 < 0.0) {
                                        var1376 = parentGc6.deadZone;
                                    } else {
                                        var1376 = var1353;
                                    }
                                    var1377 = (-var1376 < var1371 && var1371 < var1376 ? 0.0 : var1371);
                                } else {
                                    var1377 = 0.0;
                                }
                                var1342 += var1377;
                            }
                            var1200 = var1342 * var1182;
                        }
                    }
                }
            } else {
                var1200 = 0.0;
            }
            var finalTy: Float;
            if (Math.abs(var1200) < var1177) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var var1387: Int;
                var1387 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks4: Array<Int>;
                movementSticks4 = controller7.getMovementSticks(true);
                var leftDeadZone4: Null<Float>;
                leftDeadZone4 = controller7.leftDeadZone;
                var var1405: Float;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    var parent21: tool.Controller;
                    parent21 = controller7.parent;
                    var var1409: Int;
                    var1409 = parent21.get_bindings().primary[12];
                    var var1419: Bool;
                    if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var1409 >= 0) {
                        var1419 = hxd.Key.isDown(var1409);
                    } else {
                        var1419 = false;
                    }
                    var var1433: Bool;
                    if (!var1419) {
                        var var1423: Int;
                        var1423 = parent21.get_bindings().secondary[12];
                        if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var1423 >= 0) {
                            var1433 = hxd.Key.isDown(var1423);
                        } else {
                            var1433 = false;
                        }
                    } else {
                        var1433 = true;
                    }
                    var var1447: Bool;
                    if (!var1433) {
                        var var1437: Int;
                        var1437 = parent21.get_bindings().third[12];
                        if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var1437 >= 0) {
                            var1447 = hxd.Key.isDown(var1437);
                        } else {
                            var1447 = false;
                        }
                    } else {
                        var1447 = true;
                    }
                    if (!(!var1447 && !parent21.padIsDown(parent21.get_bindings().padA[12]) && !parent21.padIsDown(parent21.get_bindings().padB[12])) || parent21.padIsDown(parent21.get_bindings().padC[12])) {
                        var1405 = -1.0 * var1387;
                    } else {
                        var parent22: tool.Controller;
                        parent22 = controller7.parent;
                        var var1479: Int;
                        var1479 = parent22.get_bindings().primary[10];
                        var var1489: Bool;
                        if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var1479 >= 0) {
                            var1489 = hxd.Key.isDown(var1479);
                        } else {
                            var1489 = false;
                        }
                        var var1502: Bool;
                        if (!var1489) {
                            var var1493: Int;
                            var1493 = parent22.get_bindings().secondary[10];
                            if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var1493 >= 0) {
                                var1502 = hxd.Key.isDown(var1493);
                            } else {
                                var1502 = false;
                            }
                        } else {
                            var1502 = true;
                        }
                        var var1516: Bool;
                        if (!var1502) {
                            var var1506: Int;
                            var1506 = parent22.get_bindings().third[10];
                            if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var1506 >= 0) {
                                var1516 = hxd.Key.isDown(var1506);
                            } else {
                                var1516 = false;
                            }
                        } else {
                            var1516 = true;
                        }
                        if (!(!var1516 && !parent22.padIsDown(parent22.get_bindings().padA[10]) && !parent22.padIsDown(parent22.get_bindings().padB[10])) || parent22.padIsDown(parent22.get_bindings().padC[10])) {
                            var1405 = 1.0 * var1387;
                        } else {
                            if (controller7.parent.gc == null) {
                                var1405 = 0.0;
                            } else {
                                var var1547: Float;
                                var1547 = 0.0;
                                for (var1551 in movementSticks4) {
                                    var parent23: tool.Controller;
                                    parent23 = controller7.parent;
                                    var parentGc7: GamePad;
                                    parentGc7 = controller7.parent.gc;
                                    var var1558: Float;
                                    if (leftDeadZone4 == null) {
                                        var1558 = -1.0;
                                    } else {
                                        var var1559: Float;
                                        var1559 = cast(leftDeadZone4, Float);
                                        var1558 = (var1559 < 0.0 ? 0.0 : (var1559 > 1.0 ? 1.0 : var1559));
                                    }
                                    var var1583: Float;
                                    if (parentGc7.device != null) {
                                        var var1566: Int;
                                        var1566 = GamePad.MAPPING[var1551];
                                        var var1576: Float;
                                        if (var1566 > -1 && var1566 < parentGc7.device.values.length) {
                                            var device8: hxd.Pad;
                                            device8 = parentGc7.device;
                                            var1576 = parentGc7.device.values[var1566];
                                        } else {
                                            var1576 = 0.0;
                                        }
                                        var var1581: Float;
                                        if (var1558 < 0.0) {
                                            var1581 = parentGc7.deadZone;
                                        } else {
                                            var1581 = var1558;
                                        }
                                        var1583 = (-var1581 < var1576 && var1576 < var1581 ? 0.0 : var1576);
                                    } else {
                                        var1583 = 0.0;
                                    }
                                    var1547 += var1583;
                                }
                                var1405 = var1547 * var1387;
                            }
                        }
                    }
                } else {
                    var1405 = 0.0;
                }
                finalTy = var1405;
            } else {
                var controller10: tool.Controller.ControllerAccess;
                controller10 = this.controller;
                var var1593: Int;
                var1593 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks4: Array<Int>;
                cameraSticks4 = controller10.getCameraSticks(true);
                var rightDeadZone5: Null<Float>;
                rightDeadZone5 = controller10.rightDeadZone;
                var var1612: Float;
                if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                    var parent24: tool.Controller;
                    parent24 = controller10.parent;
                    var var1617: Int;
                    var1617 = parent24.get_bindings().primary[31];
                    var var1627: Bool;
                    if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var1617 >= 0) {
                        var1627 = hxd.Key.isDown(var1617);
                    } else {
                        var1627 = false;
                    }
                    var var1641: Bool;
                    if (!var1627) {
                        var var1631: Int;
                        var1631 = parent24.get_bindings().secondary[31];
                        if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var1631 >= 0) {
                            var1641 = hxd.Key.isDown(var1631);
                        } else {
                            var1641 = false;
                        }
                    } else {
                        var1641 = true;
                    }
                    var var1655: Bool;
                    if (!var1641) {
                        var var1645: Int;
                        var1645 = parent24.get_bindings().third[31];
                        if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var1645 >= 0) {
                            var1655 = hxd.Key.isDown(var1645);
                        } else {
                            var1655 = false;
                        }
                    } else {
                        var1655 = true;
                    }
                    if (!(!var1655 && !parent24.padIsDown(parent24.get_bindings().padA[31]) && !parent24.padIsDown(parent24.get_bindings().padB[31])) || parent24.padIsDown(parent24.get_bindings().padC[31])) {
                        var1612 = -1.0 * var1593;
                    } else {
                        var parent25: tool.Controller;
                        parent25 = controller10.parent;
                        var var1687: Int;
                        var1687 = parent25.get_bindings().primary[29];
                        var var1697: Bool;
                        if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var1687 >= 0) {
                            var1697 = hxd.Key.isDown(var1687);
                        } else {
                            var1697 = false;
                        }
                        var var1711: Bool;
                        if (!var1697) {
                            var var1701: Int;
                            var1701 = parent25.get_bindings().secondary[29];
                            if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var1701 >= 0) {
                                var1711 = hxd.Key.isDown(var1701);
                            } else {
                                var1711 = false;
                            }
                        } else {
                            var1711 = true;
                        }
                        var var1725: Bool;
                        if (!var1711) {
                            var var1715: Int;
                            var1715 = parent25.get_bindings().third[29];
                            if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var1715 >= 0) {
                                var1725 = hxd.Key.isDown(var1715);
                            } else {
                                var1725 = false;
                            }
                        } else {
                            var1725 = true;
                        }
                        if (!(!var1725 && !parent25.padIsDown(parent25.get_bindings().padA[29]) && !parent25.padIsDown(parent25.get_bindings().padB[29])) || parent25.padIsDown(parent25.get_bindings().padC[29])) {
                            var1612 = 1.0 * var1593;
                        } else {
                            if (controller10.parent.gc == null) {
                                var1612 = 0.0;
                            } else {
                                var var1756: Float;
                                var1756 = 0.0;
                                for (var1760 in cameraSticks4) {
                                    var parent26: tool.Controller;
                                    parent26 = controller10.parent;
                                    var parentGc8: GamePad;
                                    parentGc8 = controller10.parent.gc;
                                    var var1767: Float;
                                    if (rightDeadZone5 == null) {
                                        var1767 = -1.0;
                                    } else {
                                        var var1768: Float;
                                        var1768 = cast(rightDeadZone5, Float);
                                        var1767 = (var1768 < 0.0 ? 0.0 : (var1768 > 1.0 ? 1.0 : var1768));
                                    }
                                    var var1794: Float;
                                    if (parentGc8.device != null) {
                                        var var1776: Int;
                                        var1776 = GamePad.MAPPING[var1760];
                                        var var1787: Float;
                                        if (var1776 > -1 && var1776 < parentGc8.device.values.length) {
                                            var device9: hxd.Pad;
                                            device9 = parentGc8.device;
                                            var1787 = parentGc8.device.values[var1776];
                                        } else {
                                            var1787 = 0.0;
                                        }
                                        var var1792: Float;
                                        if (var1767 < 0.0) {
                                            var1792 = parentGc8.deadZone;
                                        } else {
                                            var1792 = var1767;
                                        }
                                        var1794 = (-var1792 < var1787 && var1787 < var1792 ? 0.0 : var1787);
                                    } else {
                                        var1794 = 0.0;
                                    }
                                    var1756 += var1794;
                                }
                                var1612 = var1756 * var1593;
                            }
                        }
                    }
                } else {
                    var1612 = 0.0;
                }
                finalTy = var1612;
            }
            finalTx *= this.camSpeed;
            finalTy *= this.camSpeed;
            var camBounds2: tool.Area = this.camBounds;
            var var1803: Float;
            if (camBounds2.relativeTo == null) {
                var1803 = camBounds2.x;
            } else {
                var relativeTo2: Entity;
                relativeTo2 = camBounds2.relativeTo;
                var1803 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + camBounds2.x * camBounds2.relativeTo.dir;
            }
            var leftLimit: Float = var1803 - camBounds2.widPx * 0.5 + this._level.viewport.wid / 2.0 - (cast(this.paddings.get(Direction.Left), Int) : Int) * 24;
            var camBounds3: tool.Area = this.camBounds;
            var var1829: Float;
            if (camBounds3.relativeTo == null) {
                var1829 = camBounds3.x;
            } else {
                var relativeTo3: Entity;
                relativeTo3 = camBounds3.relativeTo;
                var1829 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + camBounds3.x * camBounds3.relativeTo.dir;
            }
            var rightLimit: Float = var1829 + camBounds3.widPx * 0.5 - this._level.viewport.wid / 2.0 + (cast(this.paddings.get(Direction.Right), Int) : Int) * 24;
            if (leftLimit < rightLimit) {
                if (!(this._level.viewport.x + finalTx < leftLimit) && !(rightLimit < this._level.viewport.x + finalTx)) {
                    var viewport3: Viewport;
                    viewport3 = this._level.viewport;
                    viewport3.tx += finalTx;
                } else {
                    var viewportTx: Float;
                    viewportTx = this._level.viewport.tx;
                    var viewport2: Viewport;
                    viewport2 = this._level.viewport;
                    var var1874: Float;
                    if (viewportTx < leftLimit) {
                        var1874 = leftLimit;
                    } else {
                        if (rightLimit < viewportTx) {
                            var1874 = rightLimit;
                        } else {
                            var1874 = viewportTx;
                        }
                    }
                    viewport2.tx = var1874;
                }
            }
            var camBounds4: tool.Area = this.camBounds;
            var var1880: Float;
            if (camBounds4.relativeTo == null) {
                var1880 = camBounds4.y;
            } else {
                if (camBounds4.relativeTo.affects[0].length > 0) {
                    var relativeTo4: Entity;
                    relativeTo4 = camBounds4.relativeTo;
                    var1880 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - camBounds4.relativeTo.hei * 0.5 + camBounds4.y;
                } else {
                    var relativeTo5: Entity;
                    relativeTo5 = camBounds4.relativeTo;
                    var1880 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + camBounds4.y;
                }
            }
            var topLimit: Float = var1880 - camBounds4.heiPx * 0.5 + this._level.viewport.hei / 2.0 - (cast(this.paddings.get(Direction.Up), Int) : Int) * 24;
            var camBounds5: tool.Area = this.camBounds;
            var var1933: Float;
            if (camBounds5.relativeTo == null) {
                var1933 = camBounds5.y;
            } else {
                if (camBounds5.relativeTo.affects[0].length > 0) {
                    var relativeTo6: Entity;
                    relativeTo6 = camBounds5.relativeTo;
                    var1933 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - camBounds5.relativeTo.hei * 0.5 + camBounds5.y;
                } else {
                    var relativeTo7: Entity;
                    relativeTo7 = camBounds5.relativeTo;
                    var1933 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + camBounds5.y;
                }
            }
            var botLimit: Float = var1933 + camBounds5.heiPx * 0.5 - this._level.viewport.hei / 2.0 + (cast(this.paddings.get(Direction.Down), Int) : Int) * 24;
            if (topLimit < botLimit) {
                if (!(botLimit < this._level.viewport.y - finalTy) && !(this._level.viewport.y - finalTy < topLimit)) {
                    var viewport5: Viewport;
                    viewport5 = this._level.viewport;
                    viewport5.ty -= finalTy;
                } else {
                    var viewportTy: Float;
                    viewportTy = this._level.viewport.ty;
                    var viewport4: Viewport;
                    viewport4 = this._level.viewport;
                    var var1998: Float;
                    if (viewportTy < topLimit) {
                        var1998 = topLimit;
                    } else {
                        if (botLimit < viewportTy) {
                            var1998 = botLimit;
                        } else {
                            var1998 = viewportTy;
                        }
                    }
                    viewport4.ty = var1998;
                }
            }
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isActivated;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate((Lang.t.untranslated(this.price + " " + "{iconCoin@img}" + " - ") : LocaleString).add(GetText.inlineL113(Lang.t, "Regarder", null)), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this._level.game.data.money >= this.price) {
            this._level.game.hero.substractMoney(this.price);
            this._level.game.hero.popText(Lang.t.get("-::n:: {iconCoin@img}", { _n: this.price }), 16744448);
            var audio: Audio = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audio.playUIEvent((cast loader.loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound), null);
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> gc.heroWalkUntil(this._level.game.hero, (this.cx + this.xr) * 24.0, null, 2.0, null), 0, null);
            gc.cm.__add(function() {}, 0, "walk");
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(function() { this._level.game.hero.spr.get_anim().play("idleThink", null, null); }, 0, null);
            gc.cm.__add(function() {}, 200, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            gc.disableBars();
            gc.disableShowHUD = true;
            gc.onDisposeCb = this.enterGoggles;
        } else {
            super.popError(GetText.inlineL113(Lang.t, "Pas assez d'or !", null), null);
            this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 2);
        }
    }

    public function enterGoggles(): Void {
        this.isActivated = true;
        this.controller = Boot.ME.controller.createAccess("flaskGoggles", true);
        this._level.game.hud.hide(null);
        this._level.game.hero.lockControlsS(99999.0);
        this._level.game.hero.toggleFullInvincibility(true);
        this._level.viewport.stopTracking();
        var camBounds2: tool.Area = this.camBounds;
        var var55: Float;
        if (camBounds2.relativeTo == null) {
            var55 = camBounds2.x;
        } else {
            var relativeTo2: Entity = camBounds2.relativeTo;
            var55 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + camBounds2.x * camBounds2.relativeTo.dir;
        }
        var camBounds3: tool.Area = this.camBounds;
        var var67: Float;
        if (camBounds3.relativeTo == null) {
            var67 = camBounds3.y;
        } else {
            if (camBounds3.relativeTo.affects[0].length > 0) {
                var relativeTo3: Entity;
                relativeTo3 = camBounds3.relativeTo;
                var67 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - camBounds3.relativeTo.hei * 0.5 + camBounds3.y;
            } else {
                var relativeTo4: Entity;
                relativeTo4 = camBounds3.relativeTo;
                var67 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + camBounds3.y;
            }
        }
        this._level.viewport.goTo(var55, var67 + 36.0, null);
        var camBounds4: tool.Area = this.camBounds;
        var var106: Float;
        if (camBounds4.relativeTo == null) {
            var106 = camBounds4.x;
        } else {
            var relativeTo5: Entity = camBounds4.relativeTo;
            var106 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + camBounds4.x * camBounds4.relativeTo.dir;
        }
        var camBounds5: tool.Area = this.camBounds;
        var var121: Float;
        if (camBounds5.relativeTo == null) {
            var121 = camBounds5.y;
        } else {
            if (camBounds5.relativeTo.affects[0].length > 0) {
                var relativeTo6: Entity;
                relativeTo6 = camBounds5.relativeTo;
                var121 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - camBounds5.relativeTo.hei * 0.5 + camBounds5.y;
            } else {
                var relativeTo7: Entity;
                relativeTo7 = camBounds5.relativeTo;
                var121 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + camBounds5.y;
            }
        }
        this._level.viewport.showFocus(var106, var121 + 36.0, 0.5);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var35: (Void -> Dynamic) = () -> viewport2.zoom;
        var var36: (Void -> Float);
        if (var35 == null) {
            var36 = null;
        } else {
            var36 = () -> cast(var35(), Float);
        }
        var var37: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var var38: ((Float) -> Void);
        var38 = var37;
        tw2.create_(var36, var38, null, 1.4, null, 200.0).update(viewport2.updateSizes);
        this.ui = new FlaskGogglesUI();
    }

    public function leaveGoggles(): Void {
        this.isActivated = false;
        this.controller.dispose();
        this._level.game.hud.show(null);
        this.delayer.addS(null, this._level.game.hero.unlockControls, 0.2);
        this._level.game.hero.toggleFullInvincibility(false);
        this._level.viewport.track(this._level.game.hero, null);
        this._level.viewport.closeFocus();
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var17: (Void -> Dynamic) = () -> viewport2.zoom;
        var var18: (Void -> Float);
        if (var17 == null) {
            var18 = null;
        } else {
            var18 = () -> cast(var17(), Float);
        }
        var var19: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var var20: ((Float) -> Void);
        var20 = var19;
        tw2.create_(var18, var20, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        if (this.ui != null) {
            this.ui.destroyed = true;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.FlaskGoggles.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.FlaskGoggles.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isActivated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var flaskMarkers2: Array<Marker> = cast this.flaskMarkers;
        if (flaskMarkers2 == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var var30: Int = flaskMarkers2.length + 1;
            if (var30 >= 0 && var30 < 128) {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var30;
            } else {
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out5.b);
                var pos5: Int;
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                var out6: haxe.io.BytesBuffer;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var30);
                @:privateAccess out6.pos += 4;
            }
            for (var11 in flaskMarkers2) {
                __ctx.addKnownRef(var11);
            }
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("flaskMarkers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("level.Marker") : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.FlaskGoggles.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.price = 1;
        this.camSpeed = 5.0;
        var enumValueMap: haxe.ds.EnumValueMap<Dynamic,Int> = new haxe.ds.EnumValueMap<Dynamic,Int>();
        enumValueMap.set(Direction.Left, 3);
        enumValueMap.set(Direction.Right, 3);
        enumValueMap.set(Direction.Up, 0);
        enumValueMap.set(Direction.Down, 2);
        this.paddings = enumValueMap;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isActivated = __ctx.input.get(__ctx.inPos++) != 0;
        var var26: Int = __ctx.input.get(__ctx.inPos++);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var9: Array<Marker>;
        if (var26 == 0) {
            var9 = null;
        } else {
            var9 = ([] : Array<Marker>);
            var var37: Int = var26 - 1;
            for (var12 in 0...var37) {
                var e0: Marker;
                e0 = (cast __ctx.getRef(Marker, Marker.__clid) : Marker);
                var9[var12] = e0;
            }
        }
        this.flaskMarkers = var9;
    }

    public static function __anon_23774(): Void {
    }

    public static function __anon_23775(): Void {
    }

    public static function __anon_23777(): Void {
    }
}
