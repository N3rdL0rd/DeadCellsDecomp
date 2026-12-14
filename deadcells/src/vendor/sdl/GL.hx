package sdl;

class GL {
    public static function getShaderInfoLog(s: Null<Int>): String {
        return (@:privateAccess String.fromUTF8(Native.n34507_gl_get_shader_info_bytes(s)));
    }

    public static function getProgramInfoLog(p: Null<Int>): String {
        return (@:privateAccess String.fromUTF8(Native.n34506_gl_get_program_info_bytes(p)));
    }

    public static function getParameter(name: Int): Dynamic {
        if (name != 7936 && name != 7937 && name != 7938 && name != 35724) {
            throw "Not implemented";
        }
        return (@:privateAccess String.fromUTF8(Native.n34505_gl_get_string(name)));
    }
}
