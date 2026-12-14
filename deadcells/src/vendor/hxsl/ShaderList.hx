package hxsl;

class ShaderList {
    public var s: hxsl.Shader;
    public var next: hxsl.ShaderList;

    public function new(s: hxsl.Shader, n: hxsl.ShaderList) {
        this.s = s;
        this.next = n;
    }

    public static function addSort(s: hxsl.Shader, shaders: hxsl.ShaderList): hxsl.ShaderList {
        var prev: hxsl.ShaderList = null;
        var hd: hxsl.ShaderList = shaders;
        while (hd != null) {
            if (hd.s.priority >= s.priority) {
                break;
            }
            prev = hd;
            hd = hd.next;
        }
        if (prev == null) {
            return new hxsl.ShaderList(s, shaders);
        }
        prev.next = new hxsl.ShaderList(s, prev.next);
        return shaders;
    }
}
