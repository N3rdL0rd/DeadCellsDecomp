package h3d.mat;

class Defaults {
    public static var defaultKillAlphaThreshold: Float = 0.5;
    public static var loadingTextureColor: Int = -65281;
    public static var shadowShader: hxsl.Shader;

    public static function set_shadowShader(s: hxsl.Shader): hxsl.Shader {
        h3d.mat.Defaults.shadowShader = s;
        return s;
    }

    public static function get_shadowShader(): hxsl.Shader {
        var s: hxsl.Shader = h3d.mat.Defaults.shadowShader;
        if (s == null) {
            s = new h3d.shader.Shadow();
            h3d.mat.Defaults.set_shadowShader(s);
            h3d.mat.Defaults.shadowShader.setPriority(-1);
        }
        return s;
    }
}
