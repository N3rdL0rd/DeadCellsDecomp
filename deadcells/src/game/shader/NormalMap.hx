// This file has been completely decompiled.
package shader;

class NormalMap extends hxsl.Shader {
    static var SRC = {
        @param var texture : Sampler2D;
        @param var scale : Vec3;
        var pixelNormal : Vec3;
        var calculatedUV : Vec2;

        function fragment() {
            pixelNormal.xy = texture.get(calculatedUV).xy * 2.0 - 1.0;
            pixelNormal.xyz = normalize(pixelNormal.xyz);
            pixelNormal.z = sqrt(1.0 - dot(pixelNormal.xy, pixelNormal.xy));
            pixelNormal *= scale;
        }
    };

    public function new(texture: h3d.mat.Texture) {
        super();
        this.texture = texture;
        this.scale.set(1.0, 1.0, 1.0, 1.0);
        this.priority = 10;
    }
}
