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
        var var7: Array<Bool> = [];
        var7[37] = cast(null, Bool);
        this.needRelease = var7;
        var var14: Array<Int> = ([] : Array<Int>);
        var14[37] = cast(null, Int);
        this.framePresses = var14;
        var var18: Array<Float> = ([] : Array<Float>);
        var18[37] = cast(null, Float);
        this.pressTimers = var18;
        this.customBindings = new tool.Controller.BindingProfiles();
        this.normalBindings = new tool.Controller.BindingProfiles();
        this.useCustomBindings = false;
        this.isLocked = false;
        this.suspendTimer = 0.0;
        this.activeGamepads = ([] : Array<GamePad>);
        this.allGamepads = ([] : Array<GamePad>);
        this.exclusiveId = null;
        this.mode = tool.Controller.ENABLE_PAD | tool.Controller.ENABLE_KEY;
        var var24: tool.MainMode = (this.mode & tool.Controller.ENABLE_KEY != 0 ? tool.MainMode.MM_Keyboard : tool.MainMode.MM_Gamepad);
        this.mainMode = var24;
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
                var var10: Int;
                if (gc2.device != null) {
                    var10 = gc2.toggles[key];
                } else {
                    return false;
                }
                return var10 > 0;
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
                var var44: Int;
                if (!this.padIsPressed(this.get_bindings().padA[idx])) {
                    var44 = this.get_bindings().padB[idx];
                } else {
                    this.mainMode = tool.MainMode.MM_Gamepad;
                    this.onChange();
                    return;
                }
                var padIsPressed2: Bool;
                padIsPressed2 = this.padIsPressed(var44);
                var var52: Int;
                if (!padIsPressed2) {
                    var52 = this.get_bindings().padC[idx];
                } else {
                    this.mainMode = tool.MainMode.MM_Gamepad;
                    this.onChange();
                    return;
                }
                if (this.padIsPressed(var52)) {
                    this.mainMode = tool.MainMode.MM_Gamepad;
                    this.onChange();
                    return;
                }
            }
        } else {
            if (this.mainMode == tool.MainMode.MM_Gamepad && this.mode & tool.Controller.ENABLE_KEY != 0) {
                for (idx in 0...38) {
                    var var71: Int;
                    var71 = this.get_bindings().primary[idx];
                    var var80: Bool;
                    if (this.mode & tool.Controller.ENABLE_KEY != 0 && var71 >= 0) {
                        var80 = hxd.Key.isPressed(var71);
                    } else {
                        var80 = false;
                    }
                    var var17: Bool;
                    if (!var80) {
                        var var84: Int;
                        var84 = this.get_bindings().secondary[idx];
                        if (this.mode & tool.Controller.ENABLE_KEY != 0 && var84 >= 0) {
                            var17 = hxd.Key.isPressed(var84);
                        } else {
                            var17 = false;
                        }
                    } else {
                        var17 = true;
                    }
                    var var19: Bool;
                    if (!var17) {
                        var var96: Int;
                        var96 = this.get_bindings().third[idx];
                        if (this.mode & tool.Controller.ENABLE_KEY != 0 && var96 >= 0) {
                            var19 = hxd.Key.isPressed(var96);
                        } else {
                            var19 = false;
                        }
                    } else {
                        var19 = true;
                    }
                    if (var19) {
                        this.mainMode = tool.MainMode.MM_Keyboard;
                        this.onChange();
                        return;
                    }
                }
            }
        }
        var act: Int;
        if (this.mainMode == tool.MainMode.MM_Gamepad) {
            var var110: Int = 0;
            while (var110 < 38) {
                idx = var110;
                act = idx;
                act = idx;
                var110++;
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
                var var139: Int;
                var139 = 0;
                while (var139 < 38) {
                    idx = var139;
                    act = idx;
                    act = idx;
                    var139++;
                    var var144: Int;
                    var144 = this.get_bindings().primary[idx];
                    var var154: Bool;
                    if (this.mode & tool.Controller.ENABLE_KEY != 0 && var144 >= 0) {
                        var154 = hxd.Key.isPressed(var144);
                    } else {
                        var154 = false;
                    }
                    var var168: Bool;
                    if (!var154) {
                        var var158: Int;
                        var158 = this.get_bindings().secondary[idx];
                        if (this.mode & tool.Controller.ENABLE_KEY != 0 && var158 >= 0) {
                            var168 = hxd.Key.isPressed(var158);
                        } else {
                            var168 = false;
                        }
                    } else {
                        var168 = true;
                    }
                    var var182: Bool;
                    if (!var168) {
                        var var172: Int;
                        var172 = this.get_bindings().third[idx];
                        if (this.mode & tool.Controller.ENABLE_KEY != 0 && var172 >= 0) {
                            var182 = hxd.Key.isPressed(var172);
                        } else {
                            var182 = false;
                        }
                    } else {
                        var182 = true;
                    }
                    if (var182) {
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
        var var94: Bool;
        if (!this.padIsDown(this.get_bindings().padA[act]) && !this.padIsDown(this.get_bindings().padB[act]) && !this.padIsDown(this.get_bindings().padC[act])) {
            var var59: Int = this.get_bindings().primary[act];
            var var68: Bool;
            if (this.mode & tool.Controller.ENABLE_KEY != 0 && var59 >= 0) {
                var68 = hxd.Key.isDown(var59);
            } else {
                var68 = false;
            }
            var var17: Bool;
            if (!var68) {
                var var72: Int;
                var72 = this.get_bindings().secondary[act];
                if (this.mode & tool.Controller.ENABLE_KEY != 0 && var72 >= 0) {
                    var17 = hxd.Key.isDown(var72);
                } else {
                    var17 = false;
                }
            } else {
                var17 = true;
            }
            if (!var17) {
                var var84: Int;
                var84 = this.get_bindings().third[act];
                var var19: Bool;
                if (this.mode & tool.Controller.ENABLE_KEY != 0 && var84 >= 0) {
                    var19 = hxd.Key.isDown(var84);
                } else {
                    var19 = false;
                }
                var94 = var19;
            } else {
                var94 = true;
            }
        } else {
            var94 = true;
        }
        if (var94) {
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
            var var166: Float;
            if (Sys.time() >= this.suspendTimer) {
                if (this.needRelease[act]) {
                    this.needRelease[act] = false;
                } else {
                    if (this.longPressLock.exists(act)) {
                        this.longPressLock.remove(act);
                    }
                    if (this.pressTimers[act] != -1.0) {
                        if (this.framePresses[act] < 0) {
                            var166 = Sys.time();
                            if (tool.Controller.SHORT_PRESS >= var166 - this.pressTimers[act]) {
                                this.hasAnyPress = true;
                                this.framePresses[act] = 1;
                            }
                        }
                        this.pressTimers[act] = -1.0;
                    }
                }
            } else {
                if (this.longPressLock.exists(act)) {
                    this.longPressLock.remove(act);
                }
                if (this.pressTimers[act] != -1.0) {
                    if (this.framePresses[act] < 0) {
                        var166 = Sys.time();
                        if (tool.Controller.SHORT_PRESS >= var166 - this.pressTimers[act]) {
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
        var var1: Array<Int> = ([] : Array<Int>);
        var1[37] = cast(null, Int);
        this.third = var1;
        var var5: Array<Int> = ([] : Array<Int>);
        var5[37] = cast(null, Int);
        this.secondary = var5;
        var var9: Array<Int> = ([] : Array<Int>);
        var9[37] = cast(null, Int);
        this.primary = var9;
        var var10: Array<Int> = ([] : Array<Int>);
        var10[37] = cast(null, Int);
        this.padC = var10;
        var var11: Array<Int> = ([] : Array<Int>);
        var11[37] = cast(null, Int);
        this.padB = var11;
        var var12: Array<Int> = ([] : Array<Int>);
        var12[37] = cast(null, Int);
        this.padA = var12;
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
        var var9: Int = tool.Controller.UNIQ_ID;
        tool.Controller.UNIQ_ID = var9 + 1;
        this.id = id + var9;
        var var15: Null<Float> = 0.1;
        if (var15 == null) {
            var15 = 0.07;
        }
        parent.suspendTimer = Sys.time() + cast(var15, Float);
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
        var var7: Int = 0;
        for (act in 0...38) {
            var parent2: tool.Controller = this.parent;
            var bindings: tool.Controller.BindingProfiles;
            bindings = parent2.get_bindings();
            var padA2: Array<Int>;
            padA2 = bindings.padA;
            var var83: Bool;
            if (!parent2.padIsDown(bindings.padA[act]) && !parent2.padIsDown(parent2.get_bindings().padB[act]) && !parent2.padIsDown(parent2.get_bindings().padC[act])) {
                var var49: Int = parent2.get_bindings().primary[act];
                var var57: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var49 < 0) {
                    var57 = false;
                } else {
                    var57 = hxd.Key.isDown(var49);
                }
                var var17: Bool;
                if (!var57) {
                    var var61: Int = parent2.get_bindings().secondary[act];
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var61 < 0) {
                        var17 = false;
                    } else {
                        var17 = hxd.Key.isDown(var61);
                    }
                } else {
                    var17 = true;
                }
                if (!var17) {
                    var var73: Int = parent2.get_bindings().third[act];
                    var83 = (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var73 < 0 ? false : hxd.Key.isDown(var73));
                } else {
                    var83 = true;
                }
            } else {
                var83 = true;
            }
            if (var83) {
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

