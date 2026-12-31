// This file has been completely decompiled.
package tool;

import libs.heaps.GamePad;

class Controller {
    public static var ENABLE_PAD: Int = 1;
    public static var ENABLE_KEY: Int = 2;
    public static var UNIQ_ID: Int = 0;
    public static var LONG_PRESS: Float = 0.7;
    public static var SHORT_PRESS: Float = 0.25;
    public static var ALL: Array<tool.Controller> = [];

    public var mode: Int;
    public var mainMode: tool.MainMode;
    public var exclusiveId: String;
    public var allGamepads: Array<GamePad>;
    public var activeGamepads: Array<GamePad>;
    public var gc: GamePad;
    public var suspendTimer: Float;
    public var isLocked: Bool;
    public var useCustomBindings: Bool;
    public var normalBindings: tool.Controller.BindingProfiles;
    public var customBindings: tool.Controller.BindingProfiles;
    public var exclusiveList: Array<tool.Controller.ControllerAccess>;
    public var controllerAccessList: Array<tool.Controller.ControllerAccess>;
    public var triggerDeadzone: Null<Float>;

    public dynamic function onPadEnabled(): Void {
    }

    public dynamic function onPadDisabled(): Void {
    }

    public dynamic function onChange(): Void {
    }

    public dynamic function onActPressed(act: Int, isKey: Bool): Void {
        for (ca in this.controllerAccessList) {
            ca.onActPressed(act, isKey);
        }
    }

    public var pressTimers: Array<Float>;
    public var framePresses: Array<Int>;
    public var needRelease: Array<Bool>;
    public var longPressLock: haxe.ds.IntMap<Dynamic>;
    public var hasAnyPress: Bool;

    public function new(s2d: h2d.Scene) {
        this.hasAnyPress = false;
        this.longPressLock = new haxe.ds.IntMap<Dynamic>();
        var needRelease: Array<Bool> = [];
        needRelease[37] = cast(null, Bool);
        this.needRelease = needRelease;
        var framePresses: Array<Int> = ([] : Array<Int>);
        framePresses[37] = cast(null, Int);
        this.framePresses = framePresses;
        var pressTimers: Array<Float> = ([] : Array<Float>);
        pressTimers[37] = cast(null, Float);
        this.pressTimers = pressTimers;
        this.customBindings = new tool.Controller.BindingProfiles();
        this.normalBindings = new tool.Controller.BindingProfiles();
        this.useCustomBindings = false;
        this.isLocked = false;
        this.suspendTimer = 0.0;
        this.activeGamepads = ([] : Array<GamePad>);
        this.allGamepads = ([] : Array<GamePad>);
        this.exclusiveId = null;
        this.mode = tool.Controller.ENABLE_PAD | tool.Controller.ENABLE_KEY;
        var mM_Keyboard: tool.MainMode = (this.mode & tool.Controller.ENABLE_KEY != 0 ? tool.MainMode.MM_Keyboard : tool.MainMode.MM_Gamepad);
        this.mainMode = mM_Keyboard;
        tool.Controller.ALL.push(this);
        this.exclusiveList = ([] : Array<tool.Controller.ControllerAccess>);
        this.controllerAccessList = ([] : Array<tool.Controller.ControllerAccess>);
        var gp: GamePad = new GamePad(0.4, this.onAnyPadEnabled);
        gp.onDisable = this.onAnyPadDisabled;
        this.allGamepads.push(gp);
        var gp1: GamePad = new GamePad(0.4, this.onAnyPadEnabled);
        gp1.onDisable = this.onAnyPadDisabled;
        this.allGamepads.push(gp1);
        var gp11: GamePad = new GamePad(0.4, this.onAnyPadEnabled);
        gp11.onDisable = this.onAnyPadDisabled;
        this.allGamepads.push(gp11);
        gp = new GamePad(0.4, this.onAnyPadEnabled);
        gp.onDisable = this.onAnyPadDisabled;
        this.allGamepads.push(gp);
        gp1 = new GamePad(0.4, this.onAnyPadEnabled);
        gp1.onDisable = this.onAnyPadDisabled;
        this.allGamepads.push(gp1);
        gp11 = new GamePad(0.4, this.onAnyPadEnabled);
        gp11.onDisable = this.onAnyPadDisabled;
        this.allGamepads.push(gp11);
        gp = new GamePad(0.4, this.onAnyPadEnabled);
        gp.onDisable = this.onAnyPadDisabled;
        this.allGamepads.push(gp);
        gp1 = new GamePad(0.4, this.onAnyPadEnabled);
        gp1.onDisable = this.onAnyPadDisabled;
        this.allGamepads.push(gp1);
        var pressTimersLength: Int = this.pressTimers.length;
        for (idx in 0...pressTimersLength) {
            this.pressTimers[idx] = -1.0;
        }
        var framePressesLength: Int = this.framePresses.length;
        for (idx in 0...framePressesLength) {
            this.framePresses[idx] = -1;
        }
        var needReleaseLength: Int = this.needRelease.length;
        for (idx in 0...needReleaseLength) {
            this.needRelease[idx] = false;
        }
        for (idx in 0...38) {
            var normalBindingsThird: Array<Int>;
            normalBindingsThird = this.normalBindings.third;
            normalBindingsThird[idx] = -1;
            var normalBindingsSecondary: Array<Int>;
            normalBindingsSecondary = this.normalBindings.secondary;
            normalBindingsSecondary[idx] = -1;
            var normalBindingsPrimary: Array<Int>;
            normalBindingsPrimary = this.normalBindings.primary;
            normalBindingsPrimary[idx] = -1;
            var normalBindingsPadC: Array<Int>;
            normalBindingsPadC = this.normalBindings.padC;
            normalBindingsPadC[idx] = -1;
            var normalBindingsPadB: Array<Int>;
            normalBindingsPadB = this.normalBindings.padB;
            normalBindingsPadB[idx] = -1;
            var normalBindingsPadA: Array<Int>;
            normalBindingsPadA = this.normalBindings.padA;
            normalBindingsPadA[idx] = -1;
            var customBindingsThird: Array<Int>;
            customBindingsThird = this.customBindings.third;
            customBindingsThird[idx] = -1;
            var customBindingsSecondary: Array<Int>;
            customBindingsSecondary = this.customBindings.secondary;
            customBindingsSecondary[idx] = -1;
            var customBindingsPrimary: Array<Int>;
            customBindingsPrimary = this.customBindings.primary;
            customBindingsPrimary[idx] = -1;
            var normalBindingsPadC2: Array<Int>;
            normalBindingsPadC2 = this.normalBindings.padC;
            normalBindingsPadC2[idx] = -1;
            var customBindingsPadB: Array<Int>;
            customBindingsPadB = this.customBindings.padB;
            customBindingsPadB[idx] = -1;
            var customBindingsPadA: Array<Int>;
            customBindingsPadA = this.customBindings.padA;
            customBindingsPadA[idx] = -1;
        }
    }

    public static function beforeUpdate(): Void {
        GamePad.update();
        for (c in tool.Controller.ALL) {
            if (c.gc == null) {
                var keyA: Int;
                keyA = c.get_bindings().padA[14];
                var keyB: Int;
                keyB = c.get_bindings().padB[14];
                var keyC: Int;
                keyC = c.get_bindings().padC[14];
                for (gp in c.activeGamepads) {
                    if (!gp.isPressed(keyA) && !gp.isPressed(keyB) && !gp.isPressed(keyC)) {
                        continue;
                    }
                    c.gc = gp;
                    break;
                }
            }
            if (c.hasAnyPress) {
                c.hasAnyPress = false;
                var framePressesLength: Int;
                framePressesLength = c.framePresses.length;
                for (idx in 0...framePressesLength) {
                    c.framePresses[idx] = -1;
                }
            }
            c.updateLongPress(0);
            c.updateLongPress(1);
            c.updateLongPress(2);
            c.updateLongPress(3);
            c.updateLongPress(6);
            c.updateLongPress(8);
            c.updateLongPress(9);
            c.updateLongPress(7);
            c.updateMainMode();
        }
    }

    public function get_bindings(): tool.Controller.BindingProfiles {
        if (this.useCustomBindings) {
            return this.customBindings;
        }
        return this.normalBindings;
    }

    public function onAnyPadEnabled(pad: GamePad): Void {
        this.activeGamepads.push(pad);
        if (this.activeGamepads.length == 1) {
            this.mainMode = tool.MainMode.MM_Gamepad;
            this.onPadEnabled();
            this.onChange();
        }
        this.syncTriggerDeadzone();
    }

    public function onAnyPadDisabled(pad: GamePad): Void {
        this.activeGamepads.remove(pad);
        if (this.gc != null && this.gc == pad) {
            if (this.mainMode == tool.MainMode.MM_Gamepad) {
                this.onPadDisabled();
            }
            this.gc = null;
        }
    }

    public function bind(k: Int, padKeyA: Null<Int>, padKeyB: Null<Int>, padKeyC: Null<Int>, keyboardKey: Null<Int>, alternate1: Null<Int>, alternate2: Null<Int>, forceBindings_normal: Null<Bool>): Void {
        var b: tool.Controller.BindingProfiles;
        if (forceBindings_normal == null) {
            b = this.get_bindings();
        } else {
            if (cast(forceBindings_normal, Bool)) {
                b = this.normalBindings;
            } else {
                b = this.customBindings;
            }
        }
        b.padA[k] = (padKeyA == null ? -1 : cast(padKeyA, Int));
        b.padB[k] = (padKeyB == null ? -1 : cast(padKeyB, Int));
        b.padC[k] = (padKeyC == null ? -1 : cast(padKeyC, Int));
        b.primary[k] = (keyboardKey == null ? -1 : cast(keyboardKey, Int));
        b.secondary[k] = (alternate1 == null ? -1 : cast(alternate1, Int));
        b.third[k] = (alternate2 == null ? -1 : cast(alternate2, Int));
    }

    public function lock(): Void {
        this.isLocked = true;
    }

    public function unlock(): Void {
        if (this.isLocked) {
            this.isLocked = false;
            this.suspendTimer = Sys.time() + 0.07;
        }
    }

    public function createAccess(id: String, exclusive: Null<Bool> = false): tool.Controller.ControllerAccess {
        var ca: tool.Controller.ControllerAccess = new tool.Controller.ControllerAccess(this, id, exclusive);
        this.controllerAccessList.push(ca);
        return ca;
    }

    public function padIsDown(key: Int): Bool {
        if (this.mode & tool.Controller.ENABLE_PAD != 0 && key >= 0) {
            var padKeyA: Int = key;
            if (this.gc != null) {
                var gc2: GamePad;
                gc2 = this.gc;
                var toggle: Int;
                if (gc2.device != null) {
                    toggle = gc2.toggles[key];
                } else {
                    return false;
                }
                return toggle > 0;
            }
            for (gp in this.activeGamepads) {
                if (gp.device != null && gp.device != null) {
                    if (gp.toggles[key] > 0) {
                        return true;
                    }
                }
            }
            return false;
        }
        return false;
    }

    public function padIsPressed(key: Int): Bool {
        if (this.mode & tool.Controller.ENABLE_PAD != 0 && key >= 0) {
            var padKeyA: Int = key;
            if (this.gc != null) {
                return this.gc.isPressed(key);
            }
            for (gp in this.activeGamepads) {
                if (gp.device != null && gp.isPressed(padKeyA)) {
                    return true;
                }
            }
            return false;
        }
        return false;
    }

    public function defaultInputsForDir(act: Int): Array<Int> {
        switch (act) {
            case 10:
                return [12, 21];
            case 11:
                return [14, 17];
            case 12:
                return [13, 20];
            case 13:
                return [15, 18];
            default:
                return ([] : Array<Int>);
        }
    }

    public function updateMainMode(): Void {
        if (this.mode & tool.Controller.ENABLE_KEY != 0 && (this.mode & tool.Controller.ENABLE_PAD == 0 || this.activeGamepads.length <= 0) && this.mainMode != tool.MainMode.MM_Keyboard) {
            this.mainMode = tool.MainMode.MM_Keyboard;
            this.onChange();
            return;
        }
        var idx: Int;
        if (this.mainMode == tool.MainMode.MM_Keyboard && this.mode & tool.Controller.ENABLE_PAD != 0) {
            for (idx in 0...38) {
                var padB: Int;
                if (!this.padIsPressed(this.get_bindings().padA[idx])) {
                    padB = this.get_bindings().padB[idx];
                } else {
                    this.mainMode = tool.MainMode.MM_Gamepad;
                    this.onChange();
                    return;
                }
                var padIsPressed: Bool;
                padIsPressed = this.padIsPressed(padB);
                var padC: Int;
                if (!padIsPressed) {
                    padC = this.get_bindings().padC[idx];
                } else {
                    this.mainMode = tool.MainMode.MM_Gamepad;
                    this.onChange();
                    return;
                }
                if (this.padIsPressed(padC)) {
                    this.mainMode = tool.MainMode.MM_Gamepad;
                    this.onChange();
                    return;
                }
            }
        } else {
            if (this.mainMode == tool.MainMode.MM_Gamepad && this.mode & tool.Controller.ENABLE_KEY != 0) {
                for (idx in 0...38) {
                    var primary: Int;
                    primary = this.get_bindings().primary[idx];
                    var isPressed: Bool;
                    if (this.mode & tool.Controller.ENABLE_KEY != 0 && primary >= 0) {
                        isPressed = hxd.Key.isPressed(primary);
                    } else {
                        isPressed = false;
                    }
                    var isPressed2: Bool;
                    if (!isPressed) {
                        var secondary: Int;
                        secondary = this.get_bindings().secondary[idx];
                        if (this.mode & tool.Controller.ENABLE_KEY != 0 && secondary >= 0) {
                            isPressed2 = hxd.Key.isPressed(secondary);
                        } else {
                            isPressed2 = false;
                        }
                    } else {
                        isPressed2 = true;
                    }
                    var isPressed3: Bool;
                    if (!isPressed2) {
                        var third: Int;
                        third = this.get_bindings().third[idx];
                        if (this.mode & tool.Controller.ENABLE_KEY != 0 && third >= 0) {
                            isPressed3 = hxd.Key.isPressed(third);
                        } else {
                            isPressed3 = false;
                        }
                    } else {
                        isPressed3 = true;
                    }
                    if (isPressed3) {
                        this.mainMode = tool.MainMode.MM_Keyboard;
                        this.onChange();
                        return;
                    }
                }
            }
        }
        var act: Int;
        if (this.mainMode == tool.MainMode.MM_Gamepad) {
            var n: Int = 0;
            while (n < 38) {
                idx = n;
                act = idx;
                act = idx;
                n++;
                if (!this.padIsPressed(this.get_bindings().padA[idx])) {
                    if (!this.padIsPressed(this.get_bindings().padB[idx])) {
                        if (!this.padIsPressed(this.get_bindings().padC[idx])) {
                        } else {
                            this.onActPressed(idx, false);
                            return;
                        }
                    } else {
                        this.onActPressed(idx, false);
                        return;
                    }
                } else {
                    this.onActPressed(idx, false);
                    return;
                }
            }
        } else {
            if (this.mainMode == tool.MainMode.MM_Keyboard) {
                var n2: Int;
                n2 = 0;
                while (n2 < 38) {
                    idx = n2;
                    act = idx;
                    act = idx;
                    n2++;
                    var primary2: Int;
                    primary2 = this.get_bindings().primary[idx];
                    var isPressed4: Bool;
                    if (this.mode & tool.Controller.ENABLE_KEY != 0 && primary2 >= 0) {
                        isPressed4 = hxd.Key.isPressed(primary2);
                    } else {
                        isPressed4 = false;
                    }
                    var isPressed5: Bool;
                    if (!isPressed4) {
                        var secondary2: Int;
                        secondary2 = this.get_bindings().secondary[idx];
                        if (this.mode & tool.Controller.ENABLE_KEY != 0 && secondary2 >= 0) {
                            isPressed5 = hxd.Key.isPressed(secondary2);
                        } else {
                            isPressed5 = false;
                        }
                    } else {
                        isPressed5 = true;
                    }
                    var isPressed6: Bool;
                    if (!isPressed5) {
                        var third2: Int;
                        third2 = this.get_bindings().third[idx];
                        if (this.mode & tool.Controller.ENABLE_KEY != 0 && third2 >= 0) {
                            isPressed6 = hxd.Key.isPressed(third2);
                        } else {
                            isPressed6 = false;
                        }
                    } else {
                        isPressed6 = true;
                    }
                    if (isPressed6) {
                        this.onActPressed(idx, true);
                        return;
                    }
                }
            }
        }
    }

    public function updateLongPress(act: Int): Void {
        if (Sys.time() < this.suspendTimer) {
            if (!this.needRelease[act]) {
                this.needRelease[act] = true;
                this.pressTimers[act] = -1.0;
                this.framePresses[act] = -1;
                return;
            }
        }
        var ctlTmp2: Bool;
        if (!this.padIsDown(this.get_bindings().padA[act]) && !this.padIsDown(this.get_bindings().padB[act]) && !this.padIsDown(this.get_bindings().padC[act])) {
            var primary: Int = this.get_bindings().primary[act];
            var isDown: Bool;
            if (this.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                isDown = false;
            } else {
                isDown = hxd.Key.isDown(primary);
            }
            var isDown2: Bool;
            if (!isDown) {
                var secondary: Int;
                secondary = this.get_bindings().secondary[act];
                if (this.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                    isDown2 = false;
                } else {
                    isDown2 = hxd.Key.isDown(secondary);
                }
            } else {
                isDown2 = true;
            }
            if (!isDown2) {
                var third: Int;
                third = this.get_bindings().third[act];
                var isDown3: Bool;
                if (this.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                    isDown3 = false;
                } else {
                    isDown3 = hxd.Key.isDown(third);
                }
                var ctlTmp: Bool = isDown3;
                ctlTmp2 = ctlTmp;
            } else {
                ctlTmp2 = true;
            }
        } else {
            ctlTmp2 = true;
        }
        if (ctlTmp2) {
            if (!this.needRelease[act]) {
                if (this.pressTimers[act] == -1.0) {
                    this.pressTimers[act] = Sys.time();
                }
                if (Sys.time() - this.pressTimers[act] >= tool.Controller.LONG_PRESS && !this.longPressLock.exists(act)) {
                    this.framePresses[act] = 2;
                    this.hasAnyPress = true;
                    this.longPressLock.set(act, true);
                }
            }
        } else {
            var value: Float;
            if (Sys.time() >= this.suspendTimer && this.needRelease[act]) {
                this.needRelease[act] = false;
            } else {
                if (this.longPressLock.exists(act)) {
                    this.longPressLock.remove(act);
                }
                if (this.pressTimers[act] != -1.0) {
                    if (this.framePresses[act] < 0) {
                        if (Sys.time() - this.pressTimers[act] <= tool.Controller.SHORT_PRESS) {
                            this.hasAnyPress = true;
                            this.framePresses[act] = 1;
                        }
                    }
                    this.pressTimers[act] = -1.0;
                }
            }
        }
    }

    public function syncTriggerDeadzone(): Void {
        for (gamepad in this.activeGamepads) {
            gamepad.triggerDeadzone = cast(this.triggerDeadzone, Float);
        }
    }

    extern public inline function keyIsDown(key: Int): Bool {
        return (this.mode & tool.Controller.ENABLE_KEY == 0 || key < 0 ? false : hxd.Key.isDown(key));
    }

    extern public inline function isDown(act: Int): Bool {
        return (this.padIsDown(this.get_bindings().padA[act]) || this.padIsDown(this.get_bindings().padB[act]) || this.padIsDown(this.get_bindings().padC[act])) || ((this.keyIsDown(this.get_bindings().primary[act]) || this.keyIsDown(this.get_bindings().secondary[act])) || this.keyIsDown(this.get_bindings().third[act]));
    }

    extern public inline function isDownDir(act: Int): Bool {
        return this.isDown(act) || this.padIsDown(this.defaultInputsForDir(act)[0]) || this.padIsDown(this.defaultInputsForDir(act)[1]);
    }

    extern public inline function keyIsPressed(key: Int): Bool {
        return (this.mode & tool.Controller.ENABLE_KEY == 0 || key < 0 ? false : hxd.Key.isPressed(key));
    }

    extern public inline function isPressed(act: Int): Bool {
        return (this.padIsPressed(this.get_bindings().padA[act]) || this.padIsPressed(this.get_bindings().padB[act]) || this.padIsPressed(this.get_bindings().padC[act])) || ((this.keyIsPressed(this.get_bindings().primary[act]) || this.keyIsPressed(this.get_bindings().secondary[act])) || this.keyIsPressed(this.get_bindings().third[act]));
    }

    extern public inline function isPressedDir(act: Int): Bool {
        return this.isPressed(act) || this.padIsPressed(this.defaultInputsForDir(act)[0]) || this.padIsPressed(this.defaultInputsForDir(act)[1]);
    }

    extern public inline function isHeld(act: Int): Bool {
        return (((this.keyIsDown(this.get_bindings().primary[act]) || this.keyIsDown(this.get_bindings().secondary[act])) || this.keyIsDown(this.get_bindings().third[act])) || this.padIsDown(this.get_bindings().padA[act]) || this.padIsDown(this.get_bindings().padB[act])) || this.padIsDown(this.get_bindings().padC[act]);
    }

    /** 0 to 1 while a button is held past a short press towards a long one. */
    extern public inline function getLongPressRatio(act: Int): Float {
        return if (this.framePresses[act] <= 0 && !(this.pressTimers[act] < 0.0)) {
            libs.MLib.fclamp((Sys.time() - this.pressTimers[act] - tool.Controller.SHORT_PRESS) / (tool.Controller.LONG_PRESS - tool.Controller.SHORT_PRESS), 0.0, 1.0);
        } else {
            0.0;
        }
    }
}

class BindingProfiles {
    public var padA: Array<Int>;
    public var padB: Array<Int>;
    public var padC: Array<Int>;
    public var primary: Array<Int>;
    public var secondary: Array<Int>;
    public var third: Array<Int>;

    public function new() {
        var third: Array<Int> = ([] : Array<Int>);
        third[37] = cast(null, Int);
        this.third = third;
        var secondary: Array<Int> = ([] : Array<Int>);
        secondary[37] = cast(null, Int);
        this.secondary = secondary;
        var primary: Array<Int> = ([] : Array<Int>);
        primary[37] = cast(null, Int);
        this.primary = primary;
        var padC: Array<Int> = ([] : Array<Int>);
        padC[37] = cast(null, Int);
        this.padC = padC;
        var padB: Array<Int> = ([] : Array<Int>);
        padB[37] = cast(null, Int);
        this.padB = padB;
        var padA: Array<Int> = ([] : Array<Int>);
        padA[37] = cast(null, Int);
        this.padA = padA;
    }
}

class ControllerAccess {
    public var parent: tool.Controller;
    public var id: String;
    public var manualLock: Bool;
    public var leftDeadZone: Null<Float>;
    public var rightDeadZone: Null<Float>;

    public function new(parent: tool.Controller, id: String, exclusive: Null<Bool> = false) {
        this.manualLock = false;
        this.parent = parent;
        var uniqId: Int = tool.Controller.UNIQ_ID;
        tool.Controller.UNIQ_ID = uniqId + 1;
        this.id = id + uniqId;
        var value: Null<Float> = 0.1;
        if (value == null) {
            value = 0.07;
        }
        parent.suspendTimer = Sys.time() + cast(value, Float);
        if (cast(exclusive, Bool)) {
            this.parent.exclusiveList.remove(this);
            this.parent.exclusiveList.push(this);
            this.parent.exclusiveId = this.id;
        }
        if (Main.ME != null && Main.ME.options != null) {
            this.leftDeadZone = Main.ME.options.leftStickDeadzone;
            this.rightDeadZone = Main.ME.options.rightStickDeadzone;
            this.setAnalogButtonThreshold(Main.ME.options.triggerDeadzone);
        }
    }

    public function setUseCustomBindings(v: Bool): Void {
        this.parent.useCustomBindings = v;
    }

    public function isAnyActionDown(): Bool {
        if (this.manualLock || this.parent.isLocked || this.parent.exclusiveId != null && this.parent.exclusiveId != this.id || Sys.time() < this.parent.suspendTimer) {
            return false;
        }
        var n: Int = 0;
        for (act in 0...38) {
            var parent: tool.Controller = this.parent;
            var bindings: tool.Controller.BindingProfiles;
            bindings = parent.get_bindings();
            var padA2: Array<Int>;
            padA2 = bindings.padA;
            var isDown: Bool;
            if (!parent.padIsDown(bindings.padA[act]) && !parent.padIsDown(parent.get_bindings().padB[act]) && !parent.padIsDown(parent.get_bindings().padC[act])) {
                var primary: Int = parent.get_bindings().primary[act];
                var isDown2: Bool;
                if (parent.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                    isDown2 = false;
                } else {
                    isDown2 = hxd.Key.isDown(primary);
                }
                var isDown3: Bool;
                if (!isDown2) {
                    var secondary: Int = parent.get_bindings().secondary[act];
                    if (parent.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                        isDown3 = false;
                    } else {
                        isDown3 = hxd.Key.isDown(secondary);
                    }
                } else {
                    isDown3 = true;
                }
                if (!isDown3) {
                    var third: Int = parent.get_bindings().third[act];
                    isDown = (parent.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isDown(third));
                } else {
                    isDown = true;
                }
            } else {
                isDown = true;
            }
            if (isDown) {
                return true;
            }
        }
        return false;
    }

    public function getMovementSticks(y: Null<Bool>): Array<Int> {
        var sticks: Array<Int> = ([] : Array<Int>);
        if (Main.ME.options.lstickFunction == 0) {
            sticks.push((cast(y, Bool) ? 21 : 18));
        }
        if (Main.ME.options.rstickFunction == 0) {
            sticks.push((cast(y, Bool) ? 27 : 24));
        }
        return sticks;
    }

    public function getCameraSticks(y: Null<Bool>): Array<Int> {
        var sticks: Array<Int> = ([] : Array<Int>);
        if (Main.ME.options.lstickFunction == 1) {
            sticks.push((cast(y, Bool) ? 21 : 18));
        }
        if (Main.ME.options.rstickFunction == 1) {
            sticks.push((cast(y, Bool) ? 27 : 24));
        }
        return sticks;
    }

    public function dispose(disableSuspendTemp: Bool = false): Void {
        this.parent.exclusiveList.remove(this);
        if (this.parent.exclusiveList.length > 0) {
            this.parent.exclusiveId = this.parent.exclusiveList[this.parent.exclusiveList.length - 1].id;
        } else {
            this.parent.exclusiveId = null;
        }
        if (!disableSuspendTemp) {
            var p = this.parent;
            p.suspendTimer = Sys.time() + 0.07;
        }
    }

    public function setAnalogButtonThreshold(threshold: Float): Void {
        this.parent.triggerDeadzone = threshold;
        this.parent.syncTriggerDeadzone();
    }

    public dynamic function onActPressed(act: Int, isKey: Bool): Void {
    }

    extern public inline function isInputLocked(): Bool {
        return this.manualLock || this.parent.isLocked || this.parent.exclusiveId != null && this.parent.exclusiveId != this.id || Sys.time() < this.parent.suspendTimer;
    }

    extern public inline function isDown(act: Int): Bool {
        var action: Int = act;
        return !this.isInputLocked() && this.parent.isDown(action);
    }

    extern public inline function isDownDir(act: Int): Bool {
        var action: Int = act;
        return !this.isInputLocked() && this.parent.isDownDir(action);
    }

    extern public inline function isPressed(act: Int): Bool {
        var action: Int = act;
        return !this.isInputLocked() && this.parent.isPressed(action);
    }

    extern public inline function isPressedDir(act: Int): Bool {
        var action: Int = act;
        return !this.isInputLocked() && this.parent.isPressedDir(action);
    }

    /** Reads a direction as -1 or 1 from its bindings, or else sums the given sticks. */
    extern public inline function axisValue(negative: Int, positive: Int, sticks: Array<Int>, deadZone: Null<Float>, scale: Float): Float {
        var back: Int = negative;
        var forward: Int = positive;
        return if (!this.isInputLocked()) {
            if (this.parent.isHeld(back)) {
                -1.0 * scale;
            } else if (this.parent.isHeld(forward)) {
                1.0 * scale;
            } else if (this.parent.gc == null) {
                0.0;
            } else {
                var total: Float = 0.0;
                for (stick in sticks) {
                    total += this.parent.gc.stickValue(stick, deadZone);
                }
                total * scale;
            }
        } else {
            0.0;
        }
    }

    /** -1 or 1 from the bindings of two directions, scaled. */
    extern public inline function digitalAxis(negative: Int, positive: Int, scale: Float): Float {
        var back: Int = negative;
        var forward: Int = positive;
        return if (!this.isInputLocked()) {
            if (this.parent.isHeld(back)) {
                -1.0 * scale;
            } else if (this.parent.isHeld(forward)) {
                1.0 * scale;
            } else {
                0.0;
            }
        } else {
            0.0;
        }
    }

    extern public inline function isKeyboardDown(key: Int): Bool {
        return !this.isInputLocked() && this.parent.keyIsDown(key);
    }

    extern public inline function isKeyboardPressed(key: Int): Bool {
        return !this.isInputLocked() && this.parent.keyIsPressed(key);
    }

    extern public inline function getLongPressRatio(act: Int): Float {
        return !this.isInputLocked() ? this.parent.getLongPressRatio(act) : 0.0;
    }

    extern public inline function isLongPressing(act: Int): Bool {
        return !this.isInputLocked() && this.parent.getLongPressRatio(act) > 0.0;
    }

    extern public inline function isLongPressed(act: Int): Bool {
        return !this.isInputLocked() && this.parent.framePresses[act] == 2;
    }
}
