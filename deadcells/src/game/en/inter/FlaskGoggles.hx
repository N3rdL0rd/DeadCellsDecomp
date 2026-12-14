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
        var var11: ((Dynamic, Dynamic) -> Int);
        var var54: ((Dynamic, Dynamic) -> Int);
        var var26: Room;
        var var28: LevelMap;
        var var96: Room;
        var var98: LevelMap;
        super.init();
        if (this.isActivated) {
            this.controller = Boot.ME.controller.createAccess("flaskGoggles", true);
        }
        var flaskMarkers2: Array<Marker> = cast this.flaskMarkers;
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
        if (this._level == null) {
            var26 = null;
        } else {
            if (this._level == null) {
                var28 = null;
            } else {
                var28 = this._level.map;
            }
            var26 = var28.getRoomAt(this.cx, this.cy);
        }
        var centerX: Float = var81 + var26.x * 24;
        var var94: Float = (topLeftY + bottomRightY) / 2.0 * 24.0;
        if (this._level == null) {
            var96 = null;
        } else {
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
        var parent3: tool.Controller;
        var var125: Int;
        var var133: Bool;
        var var137: Int;
        var var20: Bool;
        var var149: Int;
        var var22: Bool;
        var var159: Bool;
        var parent4: tool.Controller;
        var var183: Int;
        var var192: Bool;
        var var196: Int;
        var var205: Bool;
        var var209: Int;
        var var33: Bool;
        var var180: Float;
        var parent2: tool.Controller;
        var var248: Int;
        var var258: Bool;
        var var262: Int;
        var var35: Bool;
        var var274: Int;
        var var37: Bool;
        var var312: Float;
        var parent5: tool.Controller;
        var parentGc: GamePad;
        var var322: Float;
        var var323: Float;
        var var326: Int;
        var device2: hxd.Pad;
        var var335: Float;
        var var340: Float;
        var var341: Float;
        var parent6: tool.Controller;
        var var372: Int;
        var var382: Bool;
        var var386: Int;
        var var396: Bool;
        var var400: Int;
        var var410: Bool;
        var var368: Float;
        var parent7: tool.Controller;
        var var442: Int;
        var var452: Bool;
        var var456: Int;
        var var465: Bool;
        var var469: Int;
        var var479: Bool;
        var var510: Float;
        var parent8: tool.Controller;
        var parentGc2: GamePad;
        var var521: Float;
        var var522: Float;
        var var529: Int;
        var device3: hxd.Pad;
        var var539: Float;
        var var544: Float;
        var var545: Float;
        var controller5: tool.Controller.ControllerAccess;
        var var555: Int;
        var movementSticks2: Array<Int>;
        var leftDeadZone3: Null<Float>;
        var parent9: tool.Controller;
        var var576: Int;
        var var586: Bool;
        var var590: Int;
        var var600: Bool;
        var var604: Int;
        var var614: Bool;
        var var572: Float;
        var parent10: tool.Controller;
        var var646: Int;
        var var656: Bool;
        var var660: Int;
        var var669: Bool;
        var var673: Int;
        var var683: Bool;
        var var714: Float;
        var parent11: tool.Controller;
        var parentGc3: GamePad;
        var var725: Float;
        var var726: Float;
        var var733: Int;
        var device4: hxd.Pad;
        var var743: Float;
        var var748: Float;
        var var750: Float;
        var finalTx: Float;
        var controller8: tool.Controller.ControllerAccess;
        var var760: Int;
        var cameraSticks2: Array<Int>;
        var rightDeadZone4: Null<Float>;
        var parent12: tool.Controller;
        var var783: Int;
        var var793: Bool;
        var var797: Int;
        var var807: Bool;
        var var811: Int;
        var var821: Bool;
        var var778: Float;
        var parent13: tool.Controller;
        var var853: Int;
        var var863: Bool;
        var var867: Int;
        var var877: Bool;
        var var881: Int;
        var var891: Bool;
        var var922: Float;
        var parent14: tool.Controller;
        var parentGc4: GamePad;
        var var933: Float;
        var var934: Float;
        var var942: Int;
        var device5: hxd.Pad;
        var var953: Float;
        var var958: Float;
        var var960: Float;
        var parent15: tool.Controller;
        var var994: Int;
        var var1004: Bool;
        var var1008: Int;
        var var1018: Bool;
        var var1022: Int;
        var var1032: Bool;
        var var989: Float;
        var parent16: tool.Controller;
        var var1064: Int;
        var var1074: Bool;
        var var1078: Int;
        var var1088: Bool;
        var var1092: Int;
        var var1102: Bool;
        var var1133: Float;
        var parent17: tool.Controller;
        var parentGc5: GamePad;
        var var1144: Float;
        var var1145: Float;
        var var1153: Int;
        var device6: hxd.Pad;
        var var1164: Float;
        var var1169: Float;
        var var1172: Float;
        var parent18: tool.Controller;
        var var1204: Int;
        var var1214: Bool;
        var var1218: Int;
        var var1228: Bool;
        var var1232: Int;
        var var1242: Bool;
        var var1200: Float;
        var parent19: tool.Controller;
        var var1274: Int;
        var var1284: Bool;
        var var1288: Int;
        var var1297: Bool;
        var var1301: Int;
        var var1311: Bool;
        var var1342: Float;
        var parent20: tool.Controller;
        var parentGc6: GamePad;
        var var1353: Float;
        var var1354: Float;
        var var1361: Int;
        var device7: hxd.Pad;
        var var1371: Float;
        var var1376: Float;
        var var1377: Float;
        var controller7: tool.Controller.ControllerAccess;
        var var1387: Int;
        var movementSticks4: Array<Int>;
        var leftDeadZone4: Null<Float>;
        var parent21: tool.Controller;
        var var1409: Int;
        var var1419: Bool;
        var var1423: Int;
        var var1433: Bool;
        var var1437: Int;
        var var1447: Bool;
        var var1405: Float;
        var parent22: tool.Controller;
        var var1479: Int;
        var var1489: Bool;
        var var1493: Int;
        var var1502: Bool;
        var var1506: Int;
        var var1516: Bool;
        var var1547: Float;
        var parent23: tool.Controller;
        var parentGc7: GamePad;
        var var1558: Float;
        var var1559: Float;
        var var1566: Int;
        var device8: hxd.Pad;
        var var1576: Float;
        var var1581: Float;
        var var1583: Float;
        var finalTy: Float;
        var controller10: tool.Controller.ControllerAccess;
        var var1593: Int;
        var cameraSticks4: Array<Int>;
        var rightDeadZone5: Null<Float>;
        var parent24: tool.Controller;
        var var1617: Int;
        var var1627: Bool;
        var var1631: Int;
        var var1641: Bool;
        var var1645: Int;
        var var1655: Bool;
        var var1612: Float;
        var parent25: tool.Controller;
        var var1687: Int;
        var var1697: Bool;
        var var1701: Int;
        var var1711: Bool;
        var var1715: Int;
        var var1725: Bool;
        var var1756: Float;
        var parent26: tool.Controller;
        var parentGc8: GamePad;
        var var1767: Float;
        var var1768: Float;
        var var1776: Int;
        var device9: hxd.Pad;
        var var1787: Float;
        var var1792: Float;
        var var1794: Float;
        var var1803: Float;
        var relativeTo2: Entity;
        var var1829: Float;
        var relativeTo3: Entity;
        var viewport3: Viewport;
        var viewportTx: Float;
        var viewport2: Viewport;
        var var1874: Float;
        var var1880: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var1933: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var viewport5: Viewport;
        var viewportTy: Float;
        var viewport4: Viewport;
        var var1998: Float;
        super.postUpdate();
        if (this.isActivated) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent3 = controller2.parent;
                if (!parent3.padIsPressed(parent3.get_bindings().padA[16]) && !parent3.padIsPressed(parent3.get_bindings().padB[16]) && !parent3.padIsPressed(parent3.get_bindings().padC[16])) {
                    var125 = parent3.get_bindings().primary[16];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var125 >= 0) {
                        var133 = hxd.Key.isPressed(var125);
                    } else {
                        var133 = false;
                    }
                    if (!var133) {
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
                        var149 = parent3.get_bindings().third[16];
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
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                parent4 = controller3.parent;
                var183 = parent4.get_bindings().primary[11];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var183 >= 0) {
                    var192 = hxd.Key.isDown(var183);
                } else {
                    var192 = false;
                }
                if (!var192) {
                    var196 = parent4.get_bindings().secondary[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var196 >= 0) {
                        var205 = hxd.Key.isDown(var196);
                    } else {
                        var205 = false;
                    }
                } else {
                    var205 = true;
                }
                if (!var205) {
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
                    parent2 = controller3.parent;
                    var248 = parent2.get_bindings().primary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var248 >= 0) {
                        var258 = hxd.Key.isDown(var248);
                    } else {
                        var258 = false;
                    }
                    if (!var258) {
                        var262 = parent2.get_bindings().secondary[13];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var262 >= 0) {
                            var35 = hxd.Key.isDown(var262);
                        } else {
                            var35 = false;
                        }
                    } else {
                        var35 = true;
                    }
                    if (!var35) {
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
                            var312 = 0.0;
                            for (var316 in movementSticks) {
                                parent5 = controller3.parent;
                                parentGc = controller3.parent.gc;
                                if (leftDeadZone2 == null) {
                                    var322 = -1.0;
                                } else {
                                    var323 = cast(leftDeadZone2, Float);
                                    var322 = (var323 < 0.0 ? 0.0 : (var323 > 1.0 ? 1.0 : var323));
                                }
                                if (parentGc.device != null) {
                                    var326 = GamePad.MAPPING[var316];
                                    if (var326 > -1 && var326 < parentGc.device.values.length) {
                                        device2 = parentGc.device;
                                        var335 = parentGc.device.values[var326];
                                    } else {
                                        var335 = 0.0;
                                    }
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
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                parent6 = controller4.parent;
                var372 = parent6.get_bindings().primary[30];
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var372 >= 0) {
                    var382 = hxd.Key.isDown(var372);
                } else {
                    var382 = false;
                }
                if (!var382) {
                    var386 = parent6.get_bindings().secondary[30];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var386 >= 0) {
                        var396 = hxd.Key.isDown(var386);
                    } else {
                        var396 = false;
                    }
                } else {
                    var396 = true;
                }
                if (!var396) {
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
                    parent7 = controller4.parent;
                    var442 = parent7.get_bindings().primary[32];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var442 >= 0) {
                        var452 = hxd.Key.isDown(var442);
                    } else {
                        var452 = false;
                    }
                    if (!var452) {
                        var456 = parent7.get_bindings().secondary[32];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var456 >= 0) {
                            var465 = hxd.Key.isDown(var456);
                        } else {
                            var465 = false;
                        }
                    } else {
                        var465 = true;
                    }
                    if (!var465) {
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
                            var510 = 0.0;
                            for (var514 in cameraSticks) {
                                parent8 = controller4.parent;
                                parentGc2 = controller4.parent.gc;
                                if (rightDeadZone2 == null) {
                                    var521 = -1.0;
                                } else {
                                    var522 = cast(rightDeadZone2, Float);
                                    var521 = (var522 < 0.0 ? 0.0 : (var522 > 1.0 ? 1.0 : var522));
                                }
                                if (parentGc2.device != null) {
                                    var529 = GamePad.MAPPING[var514];
                                    if (var529 > -1 && var529 < parentGc2.device.values.length) {
                                        device3 = parentGc2.device;
                                        var539 = parentGc2.device.values[var529];
                                    } else {
                                        var539 = 0.0;
                                    }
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
            if (Math.abs(var368) < var346) {
                controller5 = this.controller;
                var555 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                movementSticks2 = controller5.getMovementSticks(null);
                leftDeadZone3 = controller5.leftDeadZone;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    parent9 = controller5.parent;
                    var576 = parent9.get_bindings().primary[11];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var576 >= 0) {
                        var586 = hxd.Key.isDown(var576);
                    } else {
                        var586 = false;
                    }
                    if (!var586) {
                        var590 = parent9.get_bindings().secondary[11];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var590 >= 0) {
                            var600 = hxd.Key.isDown(var590);
                        } else {
                            var600 = false;
                        }
                    } else {
                        var600 = true;
                    }
                    if (!var600) {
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
                        parent10 = controller5.parent;
                        var646 = parent10.get_bindings().primary[13];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var646 >= 0) {
                            var656 = hxd.Key.isDown(var646);
                        } else {
                            var656 = false;
                        }
                        if (!var656) {
                            var660 = parent10.get_bindings().secondary[13];
                            if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var660 >= 0) {
                                var669 = hxd.Key.isDown(var660);
                            } else {
                                var669 = false;
                            }
                        } else {
                            var669 = true;
                        }
                        if (!var669) {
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
                                var714 = 0.0;
                                for (var718 in movementSticks2) {
                                    parent11 = controller5.parent;
                                    parentGc3 = controller5.parent.gc;
                                    if (leftDeadZone3 == null) {
                                        var725 = -1.0;
                                    } else {
                                        var726 = cast(leftDeadZone3, Float);
                                        var725 = (var726 < 0.0 ? 0.0 : (var726 > 1.0 ? 1.0 : var726));
                                    }
                                    if (parentGc3.device != null) {
                                        var733 = GamePad.MAPPING[var718];
                                        if (var733 > -1 && var733 < parentGc3.device.values.length) {
                                            device4 = parentGc3.device;
                                            var743 = parentGc3.device.values[var733];
                                        } else {
                                            var743 = 0.0;
                                        }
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
                controller8 = this.controller;
                var760 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks2 = controller8.getCameraSticks(null);
                rightDeadZone4 = controller8.rightDeadZone;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    parent12 = controller8.parent;
                    var783 = parent12.get_bindings().primary[30];
                    if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var783 >= 0) {
                        var793 = hxd.Key.isDown(var783);
                    } else {
                        var793 = false;
                    }
                    if (!var793) {
                        var797 = parent12.get_bindings().secondary[30];
                        if (parent12.mode & tool.Controller.ENABLE_KEY != 0 && var797 >= 0) {
                            var807 = hxd.Key.isDown(var797);
                        } else {
                            var807 = false;
                        }
                    } else {
                        var807 = true;
                    }
                    if (!var807) {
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
                        parent13 = controller8.parent;
                        var853 = parent13.get_bindings().primary[32];
                        if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var853 >= 0) {
                            var863 = hxd.Key.isDown(var853);
                        } else {
                            var863 = false;
                        }
                        if (!var863) {
                            var867 = parent13.get_bindings().secondary[32];
                            if (parent13.mode & tool.Controller.ENABLE_KEY != 0 && var867 >= 0) {
                                var877 = hxd.Key.isDown(var867);
                            } else {
                                var877 = false;
                            }
                        } else {
                            var877 = true;
                        }
                        if (!var877) {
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
                                var922 = 0.0;
                                for (var926 in cameraSticks2) {
                                    parent14 = controller8.parent;
                                    parentGc4 = controller8.parent.gc;
                                    if (rightDeadZone4 == null) {
                                        var933 = -1.0;
                                    } else {
                                        var934 = cast(rightDeadZone4, Float);
                                        var933 = (var934 < 0.0 ? 0.0 : (var934 > 1.0 ? 1.0 : var934));
                                    }
                                    if (parentGc4.device != null) {
                                        var942 = GamePad.MAPPING[var926];
                                        if (var942 > -1 && var942 < parentGc4.device.values.length) {
                                            device5 = parentGc4.device;
                                            var953 = parentGc4.device.values[var942];
                                        } else {
                                            var953 = 0.0;
                                        }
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
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                parent15 = controller9.parent;
                var994 = parent15.get_bindings().primary[12];
                if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var994 >= 0) {
                    var1004 = hxd.Key.isDown(var994);
                } else {
                    var1004 = false;
                }
                if (!var1004) {
                    var1008 = parent15.get_bindings().secondary[12];
                    if (parent15.mode & tool.Controller.ENABLE_KEY != 0 && var1008 >= 0) {
                        var1018 = hxd.Key.isDown(var1008);
                    } else {
                        var1018 = false;
                    }
                } else {
                    var1018 = true;
                }
                if (!var1018) {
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
                    parent16 = controller9.parent;
                    var1064 = parent16.get_bindings().primary[10];
                    if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1064 >= 0) {
                        var1074 = hxd.Key.isDown(var1064);
                    } else {
                        var1074 = false;
                    }
                    if (!var1074) {
                        var1078 = parent16.get_bindings().secondary[10];
                        if (parent16.mode & tool.Controller.ENABLE_KEY != 0 && var1078 >= 0) {
                            var1088 = hxd.Key.isDown(var1078);
                        } else {
                            var1088 = false;
                        }
                    } else {
                        var1088 = true;
                    }
                    if (!var1088) {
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
                            var1133 = 0.0;
                            for (var1137 in movementSticks3) {
                                parent17 = controller9.parent;
                                parentGc5 = controller9.parent.gc;
                                if (leftDeadZone5 == null) {
                                    var1144 = -1.0;
                                } else {
                                    var1145 = cast(leftDeadZone5, Float);
                                    var1144 = (var1145 < 0.0 ? 0.0 : (var1145 > 1.0 ? 1.0 : var1145));
                                }
                                if (parentGc5.device != null) {
                                    var1153 = GamePad.MAPPING[var1137];
                                    if (var1153 > -1 && var1153 < parentGc5.device.values.length) {
                                        device6 = parentGc5.device;
                                        var1164 = parentGc5.device.values[var1153];
                                    } else {
                                        var1164 = 0.0;
                                    }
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
            if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                parent18 = controller6.parent;
                var1204 = parent18.get_bindings().primary[31];
                if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1204 >= 0) {
                    var1214 = hxd.Key.isDown(var1204);
                } else {
                    var1214 = false;
                }
                if (!var1214) {
                    var1218 = parent18.get_bindings().secondary[31];
                    if (parent18.mode & tool.Controller.ENABLE_KEY != 0 && var1218 >= 0) {
                        var1228 = hxd.Key.isDown(var1218);
                    } else {
                        var1228 = false;
                    }
                } else {
                    var1228 = true;
                }
                if (!var1228) {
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
                    parent19 = controller6.parent;
                    var1274 = parent19.get_bindings().primary[29];
                    if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1274 >= 0) {
                        var1284 = hxd.Key.isDown(var1274);
                    } else {
                        var1284 = false;
                    }
                    if (!var1284) {
                        var1288 = parent19.get_bindings().secondary[29];
                        if (parent19.mode & tool.Controller.ENABLE_KEY != 0 && var1288 >= 0) {
                            var1297 = hxd.Key.isDown(var1288);
                        } else {
                            var1297 = false;
                        }
                    } else {
                        var1297 = true;
                    }
                    if (!var1297) {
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
                            var1342 = 0.0;
                            for (var1346 in cameraSticks3) {
                                parent20 = controller6.parent;
                                parentGc6 = controller6.parent.gc;
                                if (rightDeadZone3 == null) {
                                    var1353 = -1.0;
                                } else {
                                    var1354 = cast(rightDeadZone3, Float);
                                    var1353 = (var1354 < 0.0 ? 0.0 : (var1354 > 1.0 ? 1.0 : var1354));
                                }
                                if (parentGc6.device != null) {
                                    var1361 = GamePad.MAPPING[var1346];
                                    if (var1361 > -1 && var1361 < parentGc6.device.values.length) {
                                        device7 = parentGc6.device;
                                        var1371 = parentGc6.device.values[var1361];
                                    } else {
                                        var1371 = 0.0;
                                    }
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
            if (Math.abs(var1200) < var1177) {
                controller7 = this.controller;
                var1387 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                movementSticks4 = controller7.getMovementSticks(true);
                leftDeadZone4 = controller7.leftDeadZone;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    parent21 = controller7.parent;
                    var1409 = parent21.get_bindings().primary[12];
                    if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var1409 >= 0) {
                        var1419 = hxd.Key.isDown(var1409);
                    } else {
                        var1419 = false;
                    }
                    if (!var1419) {
                        var1423 = parent21.get_bindings().secondary[12];
                        if (parent21.mode & tool.Controller.ENABLE_KEY != 0 && var1423 >= 0) {
                            var1433 = hxd.Key.isDown(var1423);
                        } else {
                            var1433 = false;
                        }
                    } else {
                        var1433 = true;
                    }
                    if (!var1433) {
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
                        parent22 = controller7.parent;
                        var1479 = parent22.get_bindings().primary[10];
                        if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var1479 >= 0) {
                            var1489 = hxd.Key.isDown(var1479);
                        } else {
                            var1489 = false;
                        }
                        if (!var1489) {
                            var1493 = parent22.get_bindings().secondary[10];
                            if (parent22.mode & tool.Controller.ENABLE_KEY != 0 && var1493 >= 0) {
                                var1502 = hxd.Key.isDown(var1493);
                            } else {
                                var1502 = false;
                            }
                        } else {
                            var1502 = true;
                        }
                        if (!var1502) {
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
                                var1547 = 0.0;
                                for (var1551 in movementSticks4) {
                                    parent23 = controller7.parent;
                                    parentGc7 = controller7.parent.gc;
                                    if (leftDeadZone4 == null) {
                                        var1558 = -1.0;
                                    } else {
                                        var1559 = cast(leftDeadZone4, Float);
                                        var1558 = (var1559 < 0.0 ? 0.0 : (var1559 > 1.0 ? 1.0 : var1559));
                                    }
                                    if (parentGc7.device != null) {
                                        var1566 = GamePad.MAPPING[var1551];
                                        if (var1566 > -1 && var1566 < parentGc7.device.values.length) {
                                            device8 = parentGc7.device;
                                            var1576 = parentGc7.device.values[var1566];
                                        } else {
                                            var1576 = 0.0;
                                        }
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
                controller10 = this.controller;
                var1593 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks4 = controller10.getCameraSticks(true);
                rightDeadZone5 = controller10.rightDeadZone;
                if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                    parent24 = controller10.parent;
                    var1617 = parent24.get_bindings().primary[31];
                    if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var1617 >= 0) {
                        var1627 = hxd.Key.isDown(var1617);
                    } else {
                        var1627 = false;
                    }
                    if (!var1627) {
                        var1631 = parent24.get_bindings().secondary[31];
                        if (parent24.mode & tool.Controller.ENABLE_KEY != 0 && var1631 >= 0) {
                            var1641 = hxd.Key.isDown(var1631);
                        } else {
                            var1641 = false;
                        }
                    } else {
                        var1641 = true;
                    }
                    if (!var1641) {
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
                        parent25 = controller10.parent;
                        var1687 = parent25.get_bindings().primary[29];
                        if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var1687 >= 0) {
                            var1697 = hxd.Key.isDown(var1687);
                        } else {
                            var1697 = false;
                        }
                        if (!var1697) {
                            var1701 = parent25.get_bindings().secondary[29];
                            if (parent25.mode & tool.Controller.ENABLE_KEY != 0 && var1701 >= 0) {
                                var1711 = hxd.Key.isDown(var1701);
                            } else {
                                var1711 = false;
                            }
                        } else {
                            var1711 = true;
                        }
                        if (!var1711) {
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
                                var1756 = 0.0;
                                for (var1760 in cameraSticks4) {
                                    parent26 = controller10.parent;
                                    parentGc8 = controller10.parent.gc;
                                    if (rightDeadZone5 == null) {
                                        var1767 = -1.0;
                                    } else {
                                        var1768 = cast(rightDeadZone5, Float);
                                        var1767 = (var1768 < 0.0 ? 0.0 : (var1768 > 1.0 ? 1.0 : var1768));
                                    }
                                    if (parentGc8.device != null) {
                                        var1776 = GamePad.MAPPING[var1760];
                                        if (var1776 > -1 && var1776 < parentGc8.device.values.length) {
                                            device9 = parentGc8.device;
                                            var1787 = parentGc8.device.values[var1776];
                                        } else {
                                            var1787 = 0.0;
                                        }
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
            if (camBounds2.relativeTo == null) {
                var1803 = camBounds2.x;
            } else {
                relativeTo2 = camBounds2.relativeTo;
                var1803 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + camBounds2.x * camBounds2.relativeTo.dir;
            }
            var leftLimit: Float = var1803 - camBounds2.widPx * 0.5 + this._level.viewport.wid / 2.0 - (cast(this.paddings.get(Direction.Left), Int) : Int) * 24;
            var camBounds3: tool.Area = this.camBounds;
            if (camBounds3.relativeTo == null) {
                var1829 = camBounds3.x;
            } else {
                relativeTo3 = camBounds3.relativeTo;
                var1829 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + camBounds3.x * camBounds3.relativeTo.dir;
            }
            var rightLimit: Float = var1829 + camBounds3.widPx * 0.5 - this._level.viewport.wid / 2.0 + (cast(this.paddings.get(Direction.Right), Int) : Int) * 24;
            if (leftLimit < rightLimit) {
                if (!(this._level.viewport.x + finalTx < leftLimit) && !(rightLimit < this._level.viewport.x + finalTx)) {
                    viewport3 = this._level.viewport;
                    viewport3.tx += finalTx;
                } else {
                    viewportTx = this._level.viewport.tx;
                    viewport2 = this._level.viewport;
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
            if (camBounds4.relativeTo == null) {
                var1880 = camBounds4.y;
            } else {
                if (camBounds4.relativeTo.affects[0].length > 0) {
                    relativeTo4 = camBounds4.relativeTo;
                    var1880 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - camBounds4.relativeTo.hei * 0.5 + camBounds4.y;
                } else {
                    relativeTo5 = camBounds4.relativeTo;
                    var1880 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + camBounds4.y;
                }
            }
            var topLimit: Float = var1880 - camBounds4.heiPx * 0.5 + this._level.viewport.hei / 2.0 - (cast(this.paddings.get(Direction.Up), Int) : Int) * 24;
            var camBounds5: tool.Area = this.camBounds;
            if (camBounds5.relativeTo == null) {
                var1933 = camBounds5.y;
            } else {
                if (camBounds5.relativeTo.affects[0].length > 0) {
                    relativeTo6 = camBounds5.relativeTo;
                    var1933 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - camBounds5.relativeTo.hei * 0.5 + camBounds5.y;
                } else {
                    relativeTo7 = camBounds5.relativeTo;
                    var1933 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + camBounds5.y;
                }
            }
            var botLimit: Float = var1933 + camBounds5.heiPx * 0.5 - this._level.viewport.hei / 2.0 + (cast(this.paddings.get(Direction.Down), Int) : Int) * 24;
            if (topLimit < botLimit) {
                if (!(botLimit < this._level.viewport.y - finalTy) && !(this._level.viewport.y - finalTy < topLimit)) {
                    viewport5 = this._level.viewport;
                    viewport5.ty -= finalTy;
                } else {
                    viewportTy = this._level.viewport.ty;
                    viewport4 = this._level.viewport;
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
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_buy.wav", hxd.res.Sound) : hxd.res.Sound), null);
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> gc.heroWalkUntil(this._level.game.hero, (this.cx + this.xr) * 24.0, null, 2.0, null), 0, null);
            gc.cm.__add(__anon_23774, 0, "walk");
            gc.cm.__add(__anon_23775, 100, null);
            gc.cm.__add(() -> this._level.game.hero.spr.get_anim().play("idleThink", null, null), 0, null);
            gc.cm.__add(__anon_23777, 200, null);
            gc.cm.__add(() -> gc.destroyed = true, 0, null);
            gc.disableBars();
            gc.disableShowHUD = true;
            gc.onDisposeCb = this.enterGoggles;
        } else {
            super.popError(GetText.inlineL113(Lang.t, "Pas assez d'or !", null), null);
            this._level.fx.refusal((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 2);
        }
    }

    public function enterGoggles(): Void {
        var var55: Float;
        var var67: Float;
        var relativeTo3: Entity;
        var relativeTo4: Entity;
        var var106: Float;
        var var121: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var36: (Void -> Float);
        var var38: ((Float) -> Void);
        this.isActivated = true;
        this.controller = Boot.ME.controller.createAccess("flaskGoggles", true);
        this._level.game.hud.hide(null);
        this._level.game.hero.lockControlsS(99999.0);
        this._level.game.hero.toggleFullInvincibility(true);
        this._level.viewport.stopTracking();
        var camBounds2: tool.Area = this.camBounds;
        if (camBounds2.relativeTo == null) {
            var55 = camBounds2.x;
        } else {
            var relativeTo2: Entity = camBounds2.relativeTo;
            var55 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + camBounds2.x * camBounds2.relativeTo.dir;
        }
        var camBounds3: tool.Area = this.camBounds;
        if (camBounds3.relativeTo == null) {
            var67 = camBounds3.y;
        } else {
            if (camBounds3.relativeTo.affects[0].length > 0) {
                relativeTo3 = camBounds3.relativeTo;
                var67 = (relativeTo3.cy + relativeTo3.yr) * 24.0 - camBounds3.relativeTo.hei * 0.5 + camBounds3.y;
            } else {
                relativeTo4 = camBounds3.relativeTo;
                var67 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - relativeTo4.hei * 0.5 + camBounds3.y;
            }
        }
        this._level.viewport.goTo(var55, var67 + 36.0, null);
        var camBounds4: tool.Area = this.camBounds;
        if (camBounds4.relativeTo == null) {
            var106 = camBounds4.x;
        } else {
            var relativeTo5: Entity = camBounds4.relativeTo;
            var106 = (relativeTo5.cx + relativeTo5.xr) * 24.0 + camBounds4.x * camBounds4.relativeTo.dir;
        }
        var camBounds5: tool.Area = this.camBounds;
        if (camBounds5.relativeTo == null) {
            var121 = camBounds5.y;
        } else {
            if (camBounds5.relativeTo.affects[0].length > 0) {
                relativeTo6 = camBounds5.relativeTo;
                var121 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - camBounds5.relativeTo.hei * 0.5 + camBounds5.y;
            } else {
                relativeTo7 = camBounds5.relativeTo;
                var121 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + camBounds5.y;
            }
        }
        this._level.viewport.showFocus(var106, var121 + 36.0, 0.5);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var35: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var35 == null) {
            var36 = null;
        } else {
            var36 = () -> cast(var35(), Float);
        }
        var var37: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var38 = var37;
        tw2.create_(var36, var38, null, 1.4, null, 200.0).update(viewport2.updateSizes);
        this.ui = new FlaskGogglesUI();
    }

    public function leaveGoggles(): Void {
        var var18: (Void -> Float);
        var var20: ((Float) -> Void);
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
        if (var17 == null) {
            var18 = null;
        } else {
            var18 = () -> cast(var17(), Float);
        }
        var var19: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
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
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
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
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var30;
            } else {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b5 = (@:privateAccess out5.b);
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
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
        var var9: Array<Marker>;
        var e0: Marker;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isActivated = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var24: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var26: Int = input3.get(inPos3);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var26 == 0) {
            var9 = null;
        } else {
            var9 = ([] : Array<Marker>);
            var var37: Int = var26 - 1;
            for (var12 in 0...var37) {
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
