// This file has been completely decompiled.
package shader;

class Ghost extends hxsl.Shader {
    static var SRC = {
        @param var inputTexture : Sampler2D;
        @param var normalTexture : Sampler2D;
        @param var pixelUVScale : Vec2;
        var textureColor : Vec4;
        var calculatedUV : Vec2;

        function fragment() {
            var pixelColor : Vec4 = inputTexture.get(calculatedUV);
            var pixelNormal : Vec3 = unpackNormal(normalTexture.get(calculatedUV));
            var outLineScale : Float = (1.0 + dot(vec3(1.0, 1.0, 1.0), pixelNormal)) / 2.0;
            var alpha : Float = pixelColor.w * 0.7;
            if( pixelColor.x == 1.0 && pixelColor.y == 0.0 && pixelColor.z == 1.0 ) {
                textureColor = vec4(pixelColor.xyz, alpha);
            } else {
                var blue : Vec3 = vec3(0.61, 0.93, 1.0);
                var white : Vec3 = vec3(1.0, 1.0, 1.0);
                textureColor = vec4(mix(blue, white, outLineScale), alpha);
            }
        }
    };

    public function new(tex: h3d.mat.Texture, norm: h3d.mat.Texture) {
        super();
        this.inputTexture = tex;
        this.normalTexture = norm;
        this.pixelUVScale = new h3d.Vector(1.0 / this.inputTexture.width, 1.0 / this.inputTexture.height);
    }
}
