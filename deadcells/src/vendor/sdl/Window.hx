package sdl;

class Window {
    public static var windows: Array<sdl.Window> = [];

    public var win: hl.Abstract<"sdl_window">;
    public var glctx: hl.Abstract<"sdl_gl">;
    public var lastFrame: Float;
    public var title: String;
    public var vsync: Bool;
    public var displayMode: Int;

    public function new(title: String, width: Int, height: Int, x: Int = 805240832, y: Int = 805240832, sdlFlags: Int = 36) {
        while (true) {
            this.win = Native.n34522_win_create_ex(x, y, width, height, sdlFlags);
            if (this.win == null) {
                throw "Failed to create window";
            }
            this.glctx = Native.n34524_win_get_glcontext(this.win);
            if (this.glctx != null && Native.n34504_gl_init() && this.testGL()) {
                break;
            }
            this.destroy();
            if (sdl.Sdl.onGlContextRetry()) {
                continue;
            }
            sdl.Sdl.onGlContextError();
            break;
        }
        this.set_title(title);
        sdl.Window.windows.push(this);
        this.set_vsync(true);
    }

    public function testGL(): Bool {
        var v: String = null;
        var glv: String = null;
        var match2: Bool = false;
        var match3: Bool = false;
        var minVer: Int = 0;
        var var38: Int = 0;
        try {
            var reg: EReg = new EReg("[0-9]+\\.[0-9]+", "");
            var var1: Dynamic = sdl.GL.getParameter(35724);
            if (var1 == null) {
                v = null;
            } else {
                v = Std.string(var1);
            }
            var1 = sdl.GL.getParameter(7938);
            if (var1 == null) {
                glv = null;
            } else {
                glv = Std.string(var1);
            }
            var isOpenGLES: Bool = glv != null && glv.indexOf("ES", null) >= 0;
            var shaderVersion: Int = 120;
            if (isOpenGLES) {
                match2 = reg.match(v);
                if (match2) {
                    shaderVersion = Std.int(Math.min(100.0, Math.round(Std.parseFloat(reg.matched(0)) * 100.0)));
                }
            } else {
                shaderVersion = 130;
                match3 = reg.match(v);
                if (match3) {
                    minVer = 150;
                    var38 = Math.round(Std.parseFloat(reg.matched(0)) * 100.0);
                    shaderVersion = var38;
                    if (var38 < minVer) {
                        shaderVersion = minVer;
                    }
                }
            }
            var vertex: Null<Int> = Native.n30625_gl_create_shader(35633);
            Native.n30626_gl_shader_source(vertex, ["#version " + shaderVersion, "void main() { gl_Position = vec4(1.0); }"].join("\n"));
            Native.n30627_gl_compile_shader(vertex);
            var1 = Native.n30629_gl_get_shader_parameter(vertex, 35713);
            if (cast(var1, Float) != 1.0) {
                throw "Failed to compile VS (" + sdl.GL.getShaderInfoLog(vertex) + ")";
            }
            var fragment: Null<Int> = Native.n30625_gl_create_shader(35632);
            if (isOpenGLES) {
                Native.n30626_gl_shader_source(fragment, ["#version " + shaderVersion, "lowp vec4 color; void main() { color = vec4(1.0); }"].join("\n"));
            } else {
                Native.n30626_gl_shader_source(fragment, ["#version " + shaderVersion, "out vec4 color; void main() { color = vec4(1.0); }"].join("\n"));
            }
            Native.n30627_gl_compile_shader(fragment);
            var1 = Native.n30629_gl_get_shader_parameter(fragment, 35713);
            if (cast(var1, Float) != 1.0) {
                throw "Failed to compile FS (" + sdl.GL.getShaderInfoLog(fragment) + ")";
            }
            var p: Null<Int> = Native.n30633_gl_create_program();
            Native.n30635_gl_attach_shader(p, vertex);
            Native.n30635_gl_attach_shader(p, fragment);
            Native.n30636_gl_link_program(p);
            var1 = Native.n30637_gl_get_program_parameter(p, 35714);
            if (cast(var1, Float) != 1.0) {
                throw "Failed to link (" + sdl.GL.getProgramInfoLog(p) + ")";
            }
            Native.n30639_gl_delete_shader(vertex);
            Native.n30639_gl_delete_shader(fragment);
            return true;
        } catch (var1:Dynamic) {
            return false;
        }
    }

    public function set_title(name: String): String {
        Native.n34523_win_set_title(this.win, (@:privateAccess name.toUtf8()));
        this.title = name;
        return name;
    }

    public function set_displayMode(mode: Int): Int {
        if (mode == this.displayMode) {
            return mode;
        }
        if (Native.n34526_win_set_fullscreen(this.win, mode)) {
            this.displayMode = mode;
        }
        return this.displayMode;
    }

    public function get_width(): Int {
        var w: Int = 0;
        var win2: hl.Abstract<"sdl_window"> = this.win;
        var var4: hl.Ref<Int> = new hl.Ref(w);
        Native.n34527_win_get_size(win2, var4, null);
        return w;
    }

    public function get_height(): Int {
        var h: Int = 0;
        var win2: hl.Abstract<"sdl_window"> = this.win;
        var var4: hl.Ref<Int> = new hl.Ref(h);
        Native.n34527_win_get_size(win2, null, var4);
        return h;
    }

    public function set_vsync(v: Bool): Bool {
        Native.n34529_set_vsync(v);
        this.vsync = v;
        return v;
    }

    public function present(): Void {
        if (this.vsync && sdl.Sdl.isWin32) {
            var spent: Float = Sys.time() - this.lastFrame;
            if (spent < 0.005) {
                Sys.sleep(0.005 - spent);
            }
        }
        Native.n34525_win_swap_window(this.win);
        this.lastFrame = Sys.time();
    }

    public function destroy(): Void {
        try {
            Native.n34528_win_destroy(this.win, this.glctx);
        } catch (var1:Dynamic) {
        }
        this.win = null;
        this.glctx = null;
        sdl.Window.windows.remove(this);
    }
}
