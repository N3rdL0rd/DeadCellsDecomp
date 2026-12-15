// This file has been completely decompiled.
package libs.heaps;

class GamePad {
    public static var ALL: Array<libs.heaps.GamePad> = [];
    public static var AVAILABLE_DEVICES: Array<hxd.Pad>;
    public static var MAPPING: Array<Int>;  // initializer not recovered

    public var device: hxd.Pad;
    public var toggles: Array<Int>;
    public var deadZone: Float;
    public var axisAsButtonDeadZone: Float;
    public var triggerDeadzone: Float;
    public var lastActivity: Float;

    public function new(deadZone: Null<Float>, onEnable: ((libs.heaps.GamePad) -> Void)) {
        this.triggerDeadzone = 0.18;
        this.axisAsButtonDeadZone = 0.7;
        this.deadZone = 0.18;
        libs.heaps.GamePad.ALL.push(this);
        this.toggles = cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0);
        if (deadZone != null) {
            this.deadZone = cast(deadZone, Float);
        }
        if (onEnable != null) {
            this.onEnable = onEnable;
        }
        if (libs.heaps.GamePad.AVAILABLE_DEVICES == null) {
            libs.heaps.GamePad.AVAILABLE_DEVICES = ([] : Array<hxd.Pad>);
            hxd.Pad.wait(libs.heaps.GamePad.onDevice);
        } else {
            if (libs.heaps.GamePad.AVAILABLE_DEVICES.length > 0) {
                this.enableDevice(libs.heaps.GamePad.AVAILABLE_DEVICES[0]);
            }
        }
        this.lastActivity = Sys.time();
    }

    public static function onDevice(p: hxd.Pad): Void {
        for (i in libs.heaps.GamePad.ALL) {
            if (i.device == null) {
                i.enableDevice(p);
                return;
            }
        }
        libs.heaps.GamePad.AVAILABLE_DEVICES.push(p);
        p.onDisconnect = function() {
            libs.heaps.GamePad.AVAILABLE_DEVICES.remove(p);
        };
    }

    public static function update(): Void {
        var hasToggle: Bool;
        var var12: Int;
        var var17: Float;
        var var20: Float;
        var var38: Float;
        var eAxisAsButtonDeadZone2: Float;
        var var100: Int;
        var var111: Float;
        var var116: Float;
        var var119: Float;
        var eAxisAsButtonDeadZone: Float;
        var var73: Int;
        var var84: Float;
        var var89: Float;
        var var92: Float;
        var eTriggerDeadzone: Float;
        var var46: Int;
        var var57: Float;
        var var62: Float;
        var var65: Float;
        for (e in libs.heaps.GamePad.ALL) {
            hasToggle = false;
            if (e.device != null) {
                for (i in 0...28) {
                    switch (i) {
                        case 6, 7:
                        case 17, 20, 23, 26:
                            eAxisAsButtonDeadZone2 = e.axisAsButtonDeadZone;
                            if (e.device != null) {
                                var100 = libs.heaps.GamePad.MAPPING[i];
                                if (var100 > -1 && var100 < e.device.values.length) {
                                    var111 = e.device.values[var100];
                                } else {
                                    var111 = 0.0;
                                }
                                if (eAxisAsButtonDeadZone2 < 0.0) {
                                    var116 = e.deadZone;
                                } else {
                                    var116 = eAxisAsButtonDeadZone2;
                                }
                                var119 = (var111 < -var116 ? -1.0 : (var116 < var111 ? 1.0 : 0.0));
                            } else {
                                var119 = 0.0;
                            }
                            if (var119 < 0.0) {
                                hasToggle = true;
                                if (e.toggles[i] >= 1) {
                                    e.toggles[i] = 2;
                                    continue;
                                }
                                e.toggles[i] = 1;
                                continue;
                            }
                            e.toggles[i] = 0;
                            continue;
                        case 18, 21, 24, 27:
                            eAxisAsButtonDeadZone = e.axisAsButtonDeadZone;
                            if (e.device != null) {
                                var73 = libs.heaps.GamePad.MAPPING[i];
                                if (var73 > -1 && var73 < e.device.values.length) {
                                    var84 = e.device.values[var73];
                                } else {
                                    var84 = 0.0;
                                }
                                if (eAxisAsButtonDeadZone < 0.0) {
                                    var89 = e.deadZone;
                                } else {
                                    var89 = eAxisAsButtonDeadZone;
                                }
                                var92 = (var84 < -var89 ? -1.0 : (var89 < var84 ? 1.0 : 0.0));
                            } else {
                                var92 = 0.0;
                            }
                            if (var92 > 0.0) {
                                hasToggle = true;
                                if (e.toggles[i] >= 1) {
                                    e.toggles[i] = 2;
                                    continue;
                                }
                                e.toggles[i] = 1;
                                continue;
                            }
                            e.toggles[i] = 0;
                            continue;
                        default:
                            if (e.device != null) {
                                var12 = libs.heaps.GamePad.MAPPING[i];
                                if (var12 > -1 && var12 < e.device.values.length) {
                                    var17 = e.device.values[var12];
                                } else {
                                    var17 = 0.0;
                                }
                                if (-1.0 < 0.0) {
                                    var20 = e.deadZone;
                                } else {
                                    var20 = -1.0;
                                }
                                var38 = (var17 < -var20 ? -1.0 : (var20 < var17 ? 1.0 : 0.0));
                            } else {
                                var38 = 0.0;
                            }
                            if (var38 != 0.0) {
                                hasToggle = true;
                                if (e.toggles[i] >= 1) {
                                    e.toggles[i] = 2;
                                    continue;
                                }
                                e.toggles[i] = 1;
                                continue;
                            }
                            e.toggles[i] = 0;
                            continue;
                    }
                    eTriggerDeadzone = e.triggerDeadzone;
                    if (e.device != null) {
                        var46 = libs.heaps.GamePad.MAPPING[i];
                        if (var46 > -1 && var46 < e.device.values.length) {
                            var57 = e.device.values[var46];
                        } else {
                            var57 = 0.0;
                        }
                        if (eTriggerDeadzone < 0.0) {
                            var62 = e.deadZone;
                        } else {
                            var62 = eTriggerDeadzone;
                        }
                        var65 = (var57 < -var62 ? -1.0 : (var62 < var57 ? 1.0 : 0.0));
                    } else {
                        var65 = 0.0;
                    }
                    if (var65 > 0.0) {
                        hasToggle = true;
                        if (e.toggles[i] >= 1) {
                            e.toggles[i] = 2;
                        } else {
                            e.toggles[i] = 1;
                        }
                    } else {
                        e.toggles[i] = 0;
                    }
                }
            }
            if (hasToggle) {
                e.lastActivity = Sys.time();
            }
        }
    }

    public function enableDevice(p: hxd.Pad): Void {
        if (this.device == null) {
            libs.heaps.GamePad.AVAILABLE_DEVICES.remove(p);
            p.onDisconnect = () -> this.disable();
            this.device = p;
            this.onEnable(this);
        }
    }

    public function disable(): Void {
        if (this.device != null) {
            this.device = null;
            this.onDisable(this);
        }
    }

    public function rumble(strength: Float, time_s: Float): Void {
        if (this.device != null) {
            this.device.rumble(strength, time_s);
        }
    }

    public function isPressed(k: Int): Bool {
        var var5: Int;
        if (this.device != null) {
            var5 = this.toggles[k];
        } else {
            return false;
        }
        return var5 == 1;
    }

    public dynamic function onEnable(pad: libs.heaps.GamePad): Void {
    }
    public dynamic function onDisable(pad: libs.heaps.GamePad): Void {
    }

}
