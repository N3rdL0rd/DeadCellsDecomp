package hxd;

class System {
    public static var setCursor: ((hxd.Cursor) -> Void) = hxd.System.setNativeCursor;
    public static var loopFunc: (Void -> Void);
    public static var dismissErrors: Bool = false;
    public static var sentinel: hl.UI.Sentinel = new hl.UI.Sentinel(30.0, __anon_37939);
    public static var currentNativeCursor: hxd.Cursor = hxd.Cursor.Default;
    public static var currentCustomCursor: hxd.Cursor.CustomCursor;
    public static var cursorVisible: Bool = true;
    public static var _lang: String;
    public static var _loc: String;

    public static function set_allowTimeout(b: Bool): Bool {
        return (hxd.System.sentinel : hl.UI.Sentinel).pause = !b;
    }

    public static function timeoutTick(): Void {
        (hxd.System.sentinel : hl.UI.Sentinel).tick();
    }

    public static function getRawLocale(): String {
        return (@:privateAccess Sys.makePath(Native.n31168_sys_locale()));
    }

    public static function getLocale(): String {
        if (hxd.System._loc == null) {
            var str: String = (@:privateAccess Sys.makePath(Native.n31168_sys_locale()));
            if (str == null) {
                str = "en";
            }
            hxd.System._loc = (new EReg("[.@_]", "g")).split(str)[0];
        }
        return hxd.System._loc;
    }

    public static function get_lang(): String {
        if (hxd.System._lang == null) {
            var str: String = hxd.System.getLocale();
            hxd.System._lang = str.split("-").shift();
        }
        return hxd.System._lang;
    }

    public static function exit(): Void {
        try {
            Sys.exit(0);
        } catch (var0:Dynamic) {
            hxd.System.exit();
        }
    }

    public static function getValue(s: hxd.SystemValue): Bool {
        switch (s) {
            case IsWindowed:
                return true;
            default:
        }
        return false;
    }

    public static function getDefaultFrameRate(): Float {
        return 60.0;
    }

    public static function updateCursor(): Void {
        if (hxd.System.currentCustomCursor != null) {
            var change: Int = hxd.System.currentCustomCursor.update(hxd.Timer.elapsedTime);
            if (change != -1) {
                (hxd.System.currentCustomCursor.alloc[change] : sdl.Cursor.Cursor).set();
            }
        }
    }

    public static function setNativeCursor(c: hxd.Cursor): Void {
        var cur: hl.Abstract<"sdl_cursor"> = null;
        var var37: Int;
        var c1Frames: Array<hxd.BitmapData>;
        var frame: hxd.BitmapData;
        var pixels: hxd.Pixels;
        var pixelsBytes: haxe.io.Bytes;
        var bytesB: hl.Bytes;
        var pixelsHeight: Int;
        var surf: hl.Abstract<"sdl_surface">;
        var c1Alloc: Array<hl.Abstract<"sdl_cursor">>;
        var var43: hl.Abstract<"sdl_cursor">;
        if (Type.enumEq(c, hxd.System.currentNativeCursor)) {
            return;
        }
        hxd.System.currentNativeCursor = c;
        hxd.System.currentCustomCursor = null;
        if (c == hxd.Cursor.Hide) {
            hxd.System.cursorVisible = false;
            Native.n31158_show_cursor(false);
            return;
        }
        switch (c) {
            case Default:
                cur = Native.n31155_cursor_create_system(0);
            case Button:
                cur = Native.n31155_cursor_create_system(11);
            case Move:
                cur = Native.n31155_cursor_create_system(9);
            case TextInput:
                cur = Native.n31155_cursor_create_system(1);
            case Hide:
                throw "assert";
            case Custom(c1):
                if (c1.alloc == null) {
                    c1.alloc = new Array();
                    var37 = 0;
                    c1Frames = cast c1.frames;
                    while (true) {
                        if (var37 >= c1Frames.length) {
                            break;
                        }
                        frame = c1Frames[var37];
                        var37++;
                        pixels = frame.getPixels();
                        pixels.convert(hxd.PixelFormat.BGRA);
                        pixelsBytes = pixels.bytes;
                        bytesB = (@:privateAccess pixels.bytes.b);
                        pixelsHeight = pixels.height;
                        surf = sdl.Surface.Surface.fromBGRA(bytesB, pixels.width, pixels.height);
                        c1Alloc = cast c1.alloc;
                        var43 = Native.n31154_cursor_create(surf, c1.offsetX, c1.offsetY);
                        c1Alloc.push(var43);
                        Native.n31159_free_surface(surf);
                        surf = null;
                        pixels.dispose();
                    }
                }
                if (c1.frames.length > 1) {
                    hxd.System.currentCustomCursor = c1;
                    c1.reset();
                }
                cur = c1.alloc[c1.frameIndex];
        }
        (cur : sdl.Cursor.Cursor).set();
        if (!hxd.System.cursorVisible) {
            hxd.System.cursorVisible = true;
            Native.n31158_show_cursor(true);
        }
    }

    public static dynamic function reportError(e: Dynamic): Void {
        var var6: String = null;
        var err: String = null;
        var stack: String = haxe.CallStack.toString(haxe.CallStack.exceptionStack());
        try {
            var6 = Std.string(e);
            err = var6;
        } catch (var4:Dynamic) {
            var6 = "????";
            err = "????";
        }
        Sys.println(var6 + stack);
        if (hxd.System.dismissErrors) {
            return;
        }
        var f: hl.UI.WinLog = new hl.UI.WinLog("Uncaught Exception", 500, 400);
        f.setTextContent(err + "\n" + stack);
        var but: hl.UI.Button = new hl.UI.Button(f, "Continue");
        but.onClick = () -> hl.UI.stopLoop();
        but = new hl.UI.Button(f, "Dismiss all");
        but.onClick = __anon_31166;
        but = new hl.UI.Button(f, "Exit");
        but.onClick = () -> Sys.exit(0);
        while ((cast hl.UI.loop(true) : Int) != 2) {
            hxd.System.timeoutTick();
        }
        f.destroy();
    }

    public static function runMainLoop(): Void {
        var reportError: ((Dynamic) -> Void) = (e) -> hxd.System.reportError(e);
        while (true) {
            try {
                hl.Api.setErrorHandler(reportError);
                (@:privateAccess haxe.MainLoop.tick());
                if (!hxd.System.mainLoop()) {
                    break;
                }
                continue;
            } catch (var3:Dynamic) {
                hl.Api.setErrorHandler(null);
                reportError(var3);
                continue;
            }
        }
        Sys.exit(0);
    }

    public static function start(init: (Void -> Void)): Void {
        var width: Int = 800;
        var height: Int = 600;
        var size: String = "1280x720";
        var title: String = null;
        if (title == null) {
            title = "";
        }
        if (size != null) {
            var p: Array<String> = size.split("x");
            width = cast(Std.parseInt(p[0]), Int);
            height = cast(Std.parseInt(p[1]), Int);
        }
        hxd.System.timeoutTick();
        sdl.Sdl.init();
        hxd.Window.initChars();
        hxd.Window.inst = new hxd.Window(title, width, height);
        init();
        hxd.System.timeoutTick();
        haxe.Timer.delay(hxd.System.runMainLoop, 0);
    }

    public static function mainLoop(): Bool {
        if (!sdl.Sdl.processEvents(hxd.Window.inst.onEvent)) {
            return false;
        }
        hxd.System.timeoutTick();
        if (hxd.System.loopFunc != null) {
            hxd.System.loopFunc();
        }
        var cur: h3d.Engine = h3d.Engine.CURRENT;
        if (cur != null && cur.ready) {
            cur.driver.present();
        }
        return true;
    }

    public static function setLoop(f: (Void -> Void)): Void {
        hxd.System.loopFunc = f;
    }

    public static function getCurrentLoop(): (Void -> Void) {
        return hxd.System.loopFunc;
    }

    public static function __anon_31166(): Void {
        hxd.System.dismissErrors = true;
        hl.UI.stopLoop();
    }

    public static function __anon_37939(): Void {
        throw "Program timeout (infinite loop?)";
    }
}
