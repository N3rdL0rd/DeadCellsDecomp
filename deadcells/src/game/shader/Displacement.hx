// This file has been completely decompiled.
package shader;

class Displacement extends h3d.shader.ScreenShader {
    static var SRC = {
        @param var texture : Sampler2D;
        @param var normalMap : Sampler2D;
        @param var displacement : Vec2;

        function fragment() {
            var s : Vec4 = normalMap.get(input.uv);
            var n : Vec3 = unpackNormal(s);
            var off : Vec2 = n.xy * displacement;
            off *= (normalMap.get(input.uv + off).zz > vec2(0.0)).x;
            output.color = texture.get(input.uv + off);
        }
    };

    public function new() {
        super();
    }
}
