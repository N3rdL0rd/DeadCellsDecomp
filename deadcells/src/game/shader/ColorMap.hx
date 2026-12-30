// This file has been completely decompiled.
package shader;

class ColorMap extends hxsl.Shader {
    static var SRC = {
        @param var map : Sampler2D;
        var textureColor : Vec4;

        function fragment() {
            var uv : Vec2 = textureColor.xy;
            textureColor.xyz = map.get(uv).xyz;
        }
    };

    public function new(map: h3d.mat.Texture) {
        super();
        this.map = map;
        this.priority = 40;
    }
}
