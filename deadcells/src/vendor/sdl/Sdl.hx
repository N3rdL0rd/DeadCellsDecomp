package sdl;

class Sdl {
    public static var initDone: Bool = false;
    public static var isWin32: Bool = false;
    public static var requiredGLMajor: Int = 3;
    public static var requiredGLMinor: Int = 2;
    public static var event: sdl.Event = new sdl.Event();

    public static function detectKeyboardLayout(): String {
        return (@:privateAccess String.fromUTF8(Native.n34521_detect_keyboard_layout()));
    }

    public static function getDevices(): Array<String> {
        var d: String;
        var a: Array<String> = ([] : Array<String>);
        var arr: hl.NativeArray<Dynamic> = Native.n34520_get_devices();
        var dnames: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        for (v in arr) {
            if (v == null) {
                break;
            }
            d = StringTools.trim((@:privateAccess String.__alloc__(v, v.ucs2Length(0))));
            if (!dnames.exists(d) && !StringTools.startsWith(d, "RDP")) {
                dnames.set(d, true);
                a.push(d);
            }
        }
        return a;
    }

    public static function processEvents(onEvent: ((sdl.Event) -> Bool)): Bool {
        var ret: Bool;
        while (Native.n34519_event_loop(sdl.Sdl.event)) {
            ret = onEvent(sdl.Sdl.event);
            if (sdl.Sdl.event.type == 0 && ret) {
                return false;
            }
        }
        return true;
    }

    public static function onGlContextError(): Void {
        var devices: Array<String> = sdl.Sdl.getDevices();
        var device: String = devices[0];
        if (device == null) {
            device = "Unknown";
        }
        var flags: Int = 0 | 2;
        var msg: String = 'The application was unable to create an OpenGL context\nfor your $device video card.\nOpenGL ${sdl.Sdl.requiredGLMajor}.${sdl.Sdl.requiredGLMinor}+ is required, please update your driver.';
        hl.UI.dialog("OpenGL Error", msg, cast flags);
        Sys.exit(-1);
    }

    public static function onGlContextRetry(): Bool {
        return false;
    }

    public static function init(): Void {
        if (sdl.Sdl.initDone) {
            return;
        }
        sdl.Sdl.initDone = true;
        if (!Native.n34517_init_once()) {
            throw "Failed to init SDL";
        }
        sdl.Sdl.isWin32 = Native.n34518_detect_win32();
    }
}
