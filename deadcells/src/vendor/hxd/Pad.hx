package hxd;

class Pad {
    public static var CONFIG_SDL: { var A: Int; var B: Int; var LB: Int; var LT: Int; var RB: Int; var RT: Int; var X: Int; var Y: Int; var analogClick: Int; var analogX: Int; var analogY: Int; var back: Int; var dpadDown: Int; var dpadLeft: Int; var dpadRight: Int; var dpadUp: Int; var names: Array<String>; var ranalogClick: Int; var ranalogX: Int; var ranalogY: Int; var start: Int; } = {analogX: 0, analogY: 1, ranalogX: 2, ranalogY: 3, A: 6, B: 7, X: 8, Y: 9, LB: 15, RB: 16, LT: 4, RT: 5, back: 10, start: 12, analogClick: 13, ranalogClick: 14, dpadUp: 17, dpadDown: 18, dpadLeft: 19, dpadRight: 20, names: ["LX", "LY", "RX", "RY", "LT", "RT", "A", "B", "X", "Y", "Back", null, "Start", "LCLK", "RCLK", "LB", "RB", "DUp", "DDown", "DLeft", "DRight"]};
    public static var DEFAULT_CONFIG: { var A: Int; var B: Int; var LB: Int; var LT: Int; var RB: Int; var RT: Int; var X: Int; var Y: Int; var analogClick: Int; var analogX: Int; var analogY: Int; var back: Int; var dpadDown: Int; var dpadLeft: Int; var dpadRight: Int; var dpadUp: Int; var names: Array<String>; var ranalogClick: Int; var ranalogX: Int; var ranalogY: Int; var start: Int; } = hxd.Pad.CONFIG_SDL;
    public static var waitPad: ((hxd.Pad) -> Void);
    public static var initDone: Bool = false;
    public static var pads: haxe.ds.IntMap<hxd.Pad> = new haxe.ds.IntMap();

    public var analogButtonThresholdsPress: Float;
    public var analogButtonThresholdsRelease: Float;
    public var connected: Bool;
    public var index: Int;
    public var xAxis: Float;
    public var yAxis: Float;
    public var buttons: Array<Dynamic>;
    public var values: Array<Float>;
    public var prevButtons: Array<Dynamic>;
    public var d: sdl.GameController;

    public function new() {
        this.prevButtons = [];
        this.values = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.buttons = [];
        this.yAxis = 0.0;
        this.xAxis = 0.0;
        this.index = -1;
        this.connected = true;
        this.analogButtonThresholdsRelease = 0.25;
        this.analogButtonThresholdsPress = 0.3;
    }

    public static function syncPads(): Void {
        var p: { function hasNext(): Bool; function next(): hxd.Pad; } = hxd.Pad.pads.iterator();
        while (p.hasNext()) {
            var p1: hxd.Pad = p.next();
            var buttonsLength: Int = p1.buttons.length;
            for (i in 0...buttonsLength) {
                p1.prevButtons[i] = p1.buttons[i];
            }
        }
    }

    public static function onEvent(e: sdl.Event): Void {
        var var36: Int;
        var var46: Int;
        var eButton: Int;
        var var65: Float;
        var p: hxd.Pad = hxd.Pad.pads.get(e.controller);
        var eType: Int = e.type;
        switch (eType) {
            case 100:
                if (hxd.Pad.initDone) {
                    if (p != null) {
                        hxd.Pad.pads.remove(p.index);
                        p.d.close();
                        p.connected = false;
                        p.onDisconnect();
                    }
                    hxd.Pad.initPad(e.controller);
                }
            case 101:
                if (p != null) {
                    hxd.Pad.pads.remove(p.index);
                    p.d.close();
                    p.connected = false;
                    p.onDisconnect();
                }
            case 102:
                if (p != null && e.button > -1) {
                    var36 = e.button + 6;
                    p.buttons[var36] = true;
                    p.values[var36] = 1.0;
                }
            case 103:
                if (p != null && e.button > -1) {
                    var46 = e.button + 6;
                    p.buttons[var46] = false;
                    p.values[var46] = 0.0;
                }
            case 104:
                if (p != null && e.button > -1 && e.button < 6) {
                    eButton = e.button;
                    var65 = e.value / 32767.0;
                    p._detectAnalogButton(eButton, var65);
                    if (eButton != 1 && eButton != 3) {
                        p.values[eButton] = var65;
                    } else {
                        p.values[eButton] = -var65;
                    }
                    switch (eButton) {
                        case 0:
                            p.xAxis = var65;
                        case 1:
                            p.yAxis = var65;
                    }
                }
        }
    }

    public static function initPad(index: Int): Void {
        var sp: sdl.GameController = new sdl.GameController(index);
        if (sp.ptr == null) {
            return;
        }
        var p: hxd.Pad = new hxd.Pad();
        p.index = Native.n31147_gctrl_get_id(sp.ptr);
        p.d = sp;
        hxd.Pad.pads.set(p.index, p);
        var var24: Float = Native.n31148_gctrl_get_axis(sp.ptr, 0) / 32767.0;
        p._detectAnalogButton(0, var24);
        p.values[0] = var24;
        p.xAxis = var24;
        var var34: Float = Native.n31148_gctrl_get_axis(sp.ptr, 1) / 32767.0;
        p._detectAnalogButton(1, var34);
        p.values[1] = -var34;
        p.yAxis = var34;
        var var48: Float = Native.n31148_gctrl_get_axis(sp.ptr, 2) / 32767.0;
        p._detectAnalogButton(2, var48);
        p.values[2] = var48;
        var var61: Float = Native.n31148_gctrl_get_axis(sp.ptr, 3) / 32767.0;
        p._detectAnalogButton(3, var61);
        p.values[3] = -var61;
        var var75: Float = Native.n31148_gctrl_get_axis(sp.ptr, 4) / 32767.0;
        p._detectAnalogButton(4, var75);
        p.values[4] = var75;
        var var88: Float = Native.n31148_gctrl_get_axis(sp.ptr, 5) / 32767.0;
        p._detectAnalogButton(5, var88);
        p.values[5] = var88;
        var var14: Bool = Native.n31149_gctrl_get_button(sp.ptr, 0);
        p.buttons[6] = var14;
        p.values[6] = (var14 ? 1.0 : 0.0);
        var var108: Bool = Native.n31149_gctrl_get_button(sp.ptr, 1);
        p.buttons[7] = var108;
        p.values[7] = (var108 ? 1.0 : 0.0);
        var var122: Bool = Native.n31149_gctrl_get_button(sp.ptr, 2);
        p.buttons[8] = var122;
        p.values[8] = (var122 ? 1.0 : 0.0);
        var var136: Bool = Native.n31149_gctrl_get_button(sp.ptr, 3);
        p.buttons[9] = var136;
        p.values[9] = (var136 ? 1.0 : 0.0);
        var var150: Bool = Native.n31149_gctrl_get_button(sp.ptr, 4);
        p.buttons[10] = var150;
        p.values[10] = (var150 ? 1.0 : 0.0);
        var var164: Bool = Native.n31149_gctrl_get_button(sp.ptr, 5);
        p.buttons[11] = var164;
        p.values[11] = (var164 ? 1.0 : 0.0);
        var var178: Bool = Native.n31149_gctrl_get_button(sp.ptr, 6);
        p.buttons[12] = var178;
        p.values[12] = (var178 ? 1.0 : 0.0);
        var var192: Bool = Native.n31149_gctrl_get_button(sp.ptr, 7);
        p.buttons[13] = var192;
        p.values[13] = (var192 ? 1.0 : 0.0);
        var var206: Bool = Native.n31149_gctrl_get_button(sp.ptr, 8);
        p.buttons[14] = var206;
        p.values[14] = (var206 ? 1.0 : 0.0);
        var var220: Bool = Native.n31149_gctrl_get_button(sp.ptr, 9);
        p.buttons[15] = var220;
        p.values[15] = (var220 ? 1.0 : 0.0);
        var var234: Bool = Native.n31149_gctrl_get_button(sp.ptr, 10);
        p.buttons[16] = var234;
        p.values[16] = (var234 ? 1.0 : 0.0);
        var var248: Bool = Native.n31149_gctrl_get_button(sp.ptr, 11);
        p.buttons[17] = var248;
        p.values[17] = (var248 ? 1.0 : 0.0);
        var var262: Bool = Native.n31149_gctrl_get_button(sp.ptr, 12);
        p.buttons[18] = var262;
        p.values[18] = (var262 ? 1.0 : 0.0);
        var var276: Bool = Native.n31149_gctrl_get_button(sp.ptr, 13);
        p.buttons[19] = var276;
        p.values[19] = (var276 ? 1.0 : 0.0);
        var var290: Bool = Native.n31149_gctrl_get_button(sp.ptr, 14);
        p.buttons[20] = var290;
        p.values[20] = (var290 ? 1.0 : 0.0);
        hxd.Pad.waitPad(p);
    }

    public static function wait(onPad: ((hxd.Pad) -> Void)): Void {
        hxd.Pad.waitPad = onPad;
        if (!hxd.Pad.initDone) {
            hxd.Pad.initDone = true;
            var c: Int = Native.n31146_gctrl_count();
            for (idx in 0...c) {
                hxd.Pad.initPad(idx);
            }
            haxe.MainLoop.add(hxd.Pad.syncPads);
        }
    }

    public function rumble(strength: Float, time_s: Float): Void {
        this.d.rumble(strength, Std.int(time_s * 1000.0));
    }

    public function get_name(): String {
        if (this.index < 0) {
            return "Dummy GamePad";
        }
        return (@:privateAccess String.fromUTF8(Native.n31150_gctrl_get_name(this.d.ptr)));
    }

    public function _detectAnalogButton(index: Int, v: Float): Void {
        if (this.analogButtonThresholdsPress < v) {
            if (this.values[index] < v) {
                this.buttons[index] = true;
            }
        }
        if (v < this.analogButtonThresholdsRelease) {
            if (v < this.values[index]) {
                this.buttons[index] = false;
            }
        }
    }

    public dynamic function onDisconnect(): Void {
    }
}
