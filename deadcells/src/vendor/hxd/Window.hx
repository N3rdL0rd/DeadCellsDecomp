package hxd;

class Window {
    public static var CODEMAP: Array<Int> = cast (__anon_37947)();
    public static var inst: hxd.Window = null;

    public var resizeEvents: haxe.ds.List<Dynamic>;
    public var eventTargets: haxe.ds.List<Dynamic>;
    public var window: sdl.Window;
    public var fullScreenMode: Int;
    public var windowWidth: Int;
    public var windowHeight: Int;
    public var curMouseX: Int;
    public var curMouseY: Int;
    public var wasBlurred: Bool;

    public function new(title: String, width: Int, height: Int) {
        this.curMouseY = 0;
        this.curMouseX = 0;
        this.windowHeight = 600;
        this.windowWidth = 800;
        this.fullScreenMode = 2;
        this.windowWidth = width;
        this.windowHeight = height;
        this.eventTargets = new haxe.ds.List<Dynamic>();
        this.resizeEvents = new haxe.ds.List<Dynamic>();
        this.window = new sdl.Window(title, width, height);
    }

    public static function getInstance(): hxd.Window {
        return hxd.Window.inst;
    }

    public static function initChars(): Void {
        var var4: Array<Int>;
        for (i in 0...26) {
            var4 = hxd.Window.CODEMAP;
            var4[97 + i] = 65 + i;
        }
        var var21: Array<Int> = hxd.Window.CODEMAP;
        var21[1058] = 112;
        var var28: Array<Int> = hxd.Window.CODEMAP;
        var28[1059] = 113;
        var var36: Array<Int> = hxd.Window.CODEMAP;
        var36[1060] = 114;
        var var44: Array<Int> = hxd.Window.CODEMAP;
        var44[1061] = 115;
        var var52: Array<Int> = hxd.Window.CODEMAP;
        var52[1062] = 116;
        var var60: Array<Int> = hxd.Window.CODEMAP;
        var60[1063] = 117;
        var var68: Array<Int> = hxd.Window.CODEMAP;
        var68[1064] = 118;
        var var76: Array<Int> = hxd.Window.CODEMAP;
        var76[1065] = 119;
        var var84: Array<Int> = hxd.Window.CODEMAP;
        var84[1066] = 120;
        var var92: Array<Int> = hxd.Window.CODEMAP;
        var92[1067] = 121;
        var var100: Array<Int> = hxd.Window.CODEMAP;
        var100[1068] = 122;
        var var108: Array<Int> = hxd.Window.CODEMAP;
        var108[1069] = 123;
        var var116: Array<Int> = hxd.Window.CODEMAP;
        var116[1084] = 111;
        var var124: Array<Int> = hxd.Window.CODEMAP;
        var124[1085] = 106;
        var var132: Array<Int> = hxd.Window.CODEMAP;
        var132[1086] = 109;
        var var140: Array<Int> = hxd.Window.CODEMAP;
        var140[1087] = 107;
        var var148: Array<Int> = hxd.Window.CODEMAP;
        var148[1088] = 108;
        var var156: Array<Int> = hxd.Window.CODEMAP;
        var156[1089] = 97;
        var var164: Array<Int> = hxd.Window.CODEMAP;
        var164[1090] = 98;
        var var172: Array<Int> = hxd.Window.CODEMAP;
        var172[1091] = 99;
        var var180: Array<Int> = hxd.Window.CODEMAP;
        var180[1092] = 100;
        var var188: Array<Int> = hxd.Window.CODEMAP;
        var188[1093] = 101;
        var var196: Array<Int> = hxd.Window.CODEMAP;
        var196[1094] = 102;
        var var204: Array<Int> = hxd.Window.CODEMAP;
        var204[1095] = 103;
        var var212: Array<Int> = hxd.Window.CODEMAP;
        var212[1096] = 104;
        var var220: Array<Int> = hxd.Window.CODEMAP;
        var220[1097] = 105;
        var var228: Array<Int> = hxd.Window.CODEMAP;
        var228[1098] = 96;
        var var236: Array<Int> = hxd.Window.CODEMAP;
        var236[1099] = 110;
        var intMap: haxe.ds.IntMap<Int> = new haxe.ds.IntMap<Int>();
        intMap.set(1225, 272);
        intMap.set(1229, 528);
        intMap.set(1224, 273);
        intMap.set(1228, 529);
        intMap.set(1226, 274);
        intMap.set(1230, 530);
        intMap.set(1075, 33);
        intMap.set(1078, 34);
        intMap.set(1077, 35);
        intMap.set(1074, 36);
        intMap.set(1080, 37);
        intMap.set(1082, 38);
        intMap.set(1079, 39);
        intMap.set(1081, 40);
        intMap.set(1073, 45);
        intMap.set(127, 46);
        intMap.set(1085, 106);
        intMap.set(1087, 107);
        intMap.set(1088, 108);
        intMap.set(1086, 109);
        intMap.set(1099, 110);
        intMap.set(1084, 111);
        var keys: haxe.ds.IntMap<Int> = intMap;
        var sdl_: { function hasNext(): Bool; function next(): Int; } = keys.keys();
        while (sdl_.hasNext()) {
            var sdl_1: Int = sdl_.next();
            var get2: Int = cast(keys.get(sdl_1), Int);
            var var311: Array<Int> = hxd.Window.CODEMAP;
            var311[sdl_1] = get2;
        }
    }

    public function event(e: hxd.Event): Void {
        var var2 = (@:privateAccess this.eventTargets.h);
        while (var2 != null) {
            var item2: Dynamic = var2.item;
            var et: ((hxd.Event) -> Void) = var2.item;
            var next2 = var2.next;
            var2 = var2.next;
            et(e);
        }
    }

    public function addEventTarget(et: ((hxd.Event) -> Void)): Void {
        this.eventTargets.add(et);
    }

    public function removeEventTarget(et: ((hxd.Event) -> Void)): Void {
        var e: ((hxd.Event) -> Void);
        var var2 = (@:privateAccess this.eventTargets.h);
        while (var2 != null) {
            var item2: Dynamic = var2.item;
            e = var2.item;
            var next2 = var2.next;
            var2 = var2.next;
            if (Reflect.compareMethods(e, et)) {
                this.eventTargets.remove(e);
                break;
            }
        }
    }

    public function addResizeEvent(f: (Void -> Void)): Void {
        this.resizeEvents.push(f);
    }

    public function onResize(e: Dynamic): Void {
        var var2 = (@:privateAccess this.resizeEvents.h);
        while (var2 != null) {
            var item2: Dynamic = var2.item;
            var r: (Void -> Void) = var2.item;
            var next2 = var2.next;
            var2 = var2.next;
            r();
        }
    }

    public function setFullScreen(v: Bool): Void {
        var var2: Int;
        var window2: sdl.Window = this.window;
        if (v) {
            var2 = this.fullScreenMode;
        } else {
            var2 = 0;
        }
        window2.set_displayMode(var2);
    }

    public function get_mouseX(): Int {
        return this.curMouseX;
    }

    public function get_mouseY(): Int {
        return this.curMouseY;
    }

    public function get_width(): Int {
        return this.windowWidth;
    }

    public function get_height(): Int {
        return this.windowHeight;
    }

    public function set_vsync(b: Bool): Bool {
        this.window.set_vsync(b);
        return b;
    }

    public function onEvent(e: sdl.Event): Bool {
        var x: Int;
        var var154: Int;
        var eh: hxd.Event = null;
        var eType: Int = e.type;
        switch (eType) {
            case 0:
                return this.onClose();
            case 1:
                this.curMouseX = e.mouseX;
                this.curMouseY = e.mouseY;
                eh = new hxd.Event(hxd.EventKind.EMove, e.mouseX, e.mouseY);
                if (eh != null) {
                    this.event(eh);
                }
                return true;
            case 3:
                this.curMouseX = e.mouseX;
                this.curMouseY = e.mouseY;
                eh = new hxd.Event(hxd.EventKind.EPush, e.mouseX, e.mouseY);
                x = e.button - 1;
                var var17: Int = switch (x) {
                    case 0: 0;
                    case 1: 2;
                    case 2: 1;
                    default: x;
                }
                eh.button = var17;
                if (eh != null) {
                    this.event(eh);
                }
                return true;
            case 4:
                this.curMouseX = e.mouseX;
                this.curMouseY = e.mouseY;
                eh = new hxd.Event(hxd.EventKind.ERelease, e.mouseX, e.mouseY);
                x = e.button - 1;
                var var55: Int = switch (x) {
                    case 0: 0;
                    case 1: 2;
                    case 2: 1;
                    default: x;
                }
                eh.button = var55;
                if (eh != null) {
                    this.event(eh);
                }
                return true;
            case 5:
                eh = new hxd.Event(hxd.EventKind.EWheel, this.get_mouseX(), this.get_mouseY());
                eh.wheelDelta = -e.wheelDelta;
                if (eh != null) {
                    this.event(eh);
                }
                return true;
            case 6:
                var eState: Int = e.state;
                switch (eState) {
                    case 4:
                        this.windowWidth = this.window.get_width();
                        this.windowHeight = this.window.get_height();
                        this.onResize(null);
                    case 8:
                        this.event(new hxd.Event(hxd.EventKind.EOver));
                    case 9:
                        this.event(new hxd.Event(hxd.EventKind.EOut));
                    case 10:
                        this.wasBlurred = false;
                        this.event(new hxd.Event(hxd.EventKind.EFocus));
                    case 11:
                        this.wasBlurred = true;
                        this.event(new hxd.Event(hxd.EventKind.EFocusLost));
                }
                if (eh != null) {
                    this.event(eh);
                }
                return true;
            case 7:
                var event2: hxd.Event = new hxd.Event(hxd.EventKind.EKeyDown);
                eh = event2;
                var var95: Int = e.keyCode & 1073741824;
                if (var95 != 0) {
                    e.keyCode = (e.keyCode & 1073741823) + 1000;
                }
                eh.keyCode = hxd.Window.CODEMAP[e.keyCode];
                var var109: Int = eh.keyCode & 768;
                if (var109 != 0) {
                    e.keyCode = event2.keyCode & 255;
                    this.onEvent(e);
                }
                if (eh != null) {
                    this.event(eh);
                }
                return true;
            case 8:
                var event3: hxd.Event = new hxd.Event(hxd.EventKind.EKeyUp);
                eh = event3;
                var var121: Int = e.keyCode & 1073741824;
                if (var121 != 0) {
                    e.keyCode = (e.keyCode & 1073741823) + 1000;
                }
                eh.keyCode = hxd.Window.CODEMAP[e.keyCode];
                var var138: Int = eh.keyCode & 768;
                if (var138 != 0) {
                    e.keyCode = event3.keyCode & 255;
                    this.onEvent(e);
                }
                if (eh != null) {
                    this.event(eh);
                }
                return true;
            case 9:
                eh = new hxd.Event(hxd.EventKind.ETextInput, this.get_mouseX(), this.get_mouseY());
                var var152: Int = e.keyCode & 255;
                if (var152 < 127) {
                    var154 = var152;
                } else {
                    if (var152 < 224) {
                        var154 = (var152 & 63) << 6 | (e.keyCode >> 8 & 127);
                    } else {
                        if (var152 < 240) {
                            var154 = (var152 & 31) << 12 | (e.keyCode >> 8 & 127) << 6 | (e.keyCode >> 16 & 127);
                        } else {
                            var154 = (var152 & 15) << 18 | (e.keyCode >> 8 & 127) << 12 | (e.keyCode >> 16 & 127) << 6 | (e.keyCode >> 24 & 127);
                        }
                    }
                }
                eh.charCode = var154;
                if (eh != null) {
                    this.event(eh);
                }
                return true;
            case 100, 101, 102, 103, 104:
                hxd.Pad.onEvent(e);
                if (eh != null) {
                    this.event(eh);
                }
                return true;
            default:
                if (eh != null) {
                    this.event(eh);
                }
                return true;
        }
    }

    public dynamic function onClose(): Bool {
        return true;
    }

    public static function __anon_37947(): Array<Int> {
        var var0: Array<Int> = ([] : Array<Int>);
        for (i in 0...2048) {
            var0.push(i);
        }
        return var0;
    }
}
