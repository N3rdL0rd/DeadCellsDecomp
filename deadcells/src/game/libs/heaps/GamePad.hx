// This file has been completely decompiled.
package libs.heaps;

class GamePad {
    public static var ALL: Array<libs.heaps.GamePad> = [];
    public static var AVAILABLE_DEVICES: Array<hxd.Pad>;
    /** The device value read for each `PadKey`, in order. **/
    public static var MAPPING: Array<Int> = [
        hxd.Pad.DEFAULT_CONFIG.A,
        hxd.Pad.DEFAULT_CONFIG.B,
        hxd.Pad.DEFAULT_CONFIG.X,
        hxd.Pad.DEFAULT_CONFIG.Y,
        hxd.Pad.DEFAULT_CONFIG.back,
        hxd.Pad.DEFAULT_CONFIG.start,
        hxd.Pad.DEFAULT_CONFIG.LT,
        hxd.Pad.DEFAULT_CONFIG.RT,
        hxd.Pad.DEFAULT_CONFIG.LB,
        hxd.Pad.DEFAULT_CONFIG.RB,
        hxd.Pad.DEFAULT_CONFIG.analogClick,
        hxd.Pad.DEFAULT_CONFIG.ranalogClick,
        hxd.Pad.DEFAULT_CONFIG.dpadUp,
        hxd.Pad.DEFAULT_CONFIG.dpadDown,
        hxd.Pad.DEFAULT_CONFIG.dpadLeft,
        hxd.Pad.DEFAULT_CONFIG.dpadRight,
        hxd.Pad.DEFAULT_CONFIG.analogX,
        hxd.Pad.DEFAULT_CONFIG.analogX,
        hxd.Pad.DEFAULT_CONFIG.analogX,
        hxd.Pad.DEFAULT_CONFIG.analogY,
        hxd.Pad.DEFAULT_CONFIG.analogY,
        hxd.Pad.DEFAULT_CONFIG.analogY,
        hxd.Pad.DEFAULT_CONFIG.ranalogX,
        hxd.Pad.DEFAULT_CONFIG.ranalogX,
        hxd.Pad.DEFAULT_CONFIG.ranalogX,
        hxd.Pad.DEFAULT_CONFIG.ranalogY,
        hxd.Pad.DEFAULT_CONFIG.ranalogY,
        hxd.Pad.DEFAULT_CONFIG.ranalogY,
    ];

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
        for (e in libs.heaps.GamePad.ALL) {
            var hasToggle: Bool = false;
            if (e.device != null) {
                for (i in 0...28) {
                    var pressed: Bool;
                    switch (i) {
                        default:
                            var ctlDead: Float = -1.0;
                            var ctlAxis: Float;
                        if (e.device != null) {
                            var ctlIndex: Int = libs.heaps.GamePad.MAPPING[i];
                            var ctlVal = ctlIndex > -1 && ctlIndex < e.device.values.length ? e.device.values[ctlIndex] : 0.0;
                            var ctlDz:Float = ctlDead < 0.0 ? e.deadZone : ctlDead;
                            ctlAxis = ctlVal < -ctlDz ? -1.0 : (ctlDz < ctlVal ? 1.0 : 0.0);
                        } else {
                            ctlAxis = 0.0;
                        }
                        pressed = ctlAxis != 0.0;
                        case 6, 7:
                            var ctlDead: Float = e.triggerDeadzone;
                            var ctlAxis: Float;
                        if (e.device != null) {
                            var ctlIndex: Int = libs.heaps.GamePad.MAPPING[i];
                            var ctlVal = ctlIndex > -1 && ctlIndex < e.device.values.length ? e.device.values[ctlIndex] : 0.0;
                            var ctlDz:Float = ctlDead < 0.0 ? e.deadZone : ctlDead;
                            ctlAxis = ctlVal < -ctlDz ? -1.0 : (ctlDz < ctlVal ? 1.0 : 0.0);
                        } else {
                            ctlAxis = 0.0;
                        }
                        pressed = ctlAxis > 0.0;
                        case 18, 21, 24, 27:
                            var ctlDead: Float = e.axisAsButtonDeadZone;
                            var ctlAxis: Float;
                        if (e.device != null) {
                            var ctlIndex: Int = libs.heaps.GamePad.MAPPING[i];
                            var ctlVal = ctlIndex > -1 && ctlIndex < e.device.values.length ? e.device.values[ctlIndex] : 0.0;
                            var ctlDz:Float = ctlDead < 0.0 ? e.deadZone : ctlDead;
                            ctlAxis = ctlVal < -ctlDz ? -1.0 : (ctlDz < ctlVal ? 1.0 : 0.0);
                        } else {
                            ctlAxis = 0.0;
                        }
                        pressed = ctlAxis > 0.0;
                        case 17, 20, 23, 26:
                            var ctlDead: Float = e.axisAsButtonDeadZone;
                            var ctlAxis: Float;
                        if (e.device != null) {
                            var ctlIndex: Int = libs.heaps.GamePad.MAPPING[i];
                            var ctlVal = ctlIndex > -1 && ctlIndex < e.device.values.length ? e.device.values[ctlIndex] : 0.0;
                            var ctlDz:Float = ctlDead < 0.0 ? e.deadZone : ctlDead;
                            ctlAxis = ctlVal < -ctlDz ? -1.0 : (ctlDz < ctlVal ? 1.0 : 0.0);
                        } else {
                            ctlAxis = 0.0;
                        }
                        pressed = ctlAxis < 0.0;
                    }
                    if (pressed) {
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

    inline static function axisValue(e: GamePad, i: Int, param: Float): Float {
        var result: Float = 0.0;
        if (e.device != null) {
            var idx: Int = 0;
            if (i < libs.heaps.GamePad.MAPPING.length) {
                idx = libs.heaps.GamePad.MAPPING[i];
            }
            var val: Float = 0.0;
            if (idx > -1 && idx < e.device.values.length) {
                val = e.device.values[idx];
            }
            var dz: Float = param < 0.0 ? e.deadZone : param;
            result = val < -dz ? -1.0 : (dz < val ? 1.0 : 0.0);
        }
        return result;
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
        var toggle: Int;
        if (this.device != null) {
            toggle = this.toggles[k];
        } else {
            return false;
        }
        return toggle == 1;
    }

    public dynamic function onEnable(pad: libs.heaps.GamePad): Void {
    }

    public dynamic function onDisable(pad: libs.heaps.GamePad): Void {
    }

    extern public inline function stickValue(stick: Int, limit: Null<Float>): Float {
        var requested: Float = limit == null ? -1.0 : libs.MLib.fclamp(cast(limit, Float), 0.0, 1.0);
        return if (this.device != null) {
            var index: Int = GamePad.MAPPING[stick];
            var value: Float = index > -1 && index < this.device.values.length ? this.device.values[index] : 0.0;
            var dead: Float = requested < 0.0 ? this.deadZone : requested;
            -dead < value && value < dead ? 0.0 : value;
        } else {
            0.0;
        }
    }
}
