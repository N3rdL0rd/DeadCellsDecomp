// This file has been completely decompiled.
package shader;

class GradientMap extends hxsl.Shader {
    static var SRC = {
        @param var texture : Sampler2D;
        @param var scale : Float;
        @param var ratio : Float;
        var pixelColor : Vec4;

        function getLum( c : Vec3 ) : Float {
            var lum : Vec3 = vec3(0.299, 0.587, 0.114);
            return dot(c, lum);
        }

        function fragment() {
            var originalColor : Vec3 = pixelColor.xyz;
            var gradientColor : Vec3 = texture.get(vec2(getLum(originalColor), ratio)).xyz;
            pixelColor.xyz = mix(originalColor, gradientColor, scale);
        }
    };

    public function new(texture: h3d.mat.Texture, scale: Null<Float> = 1.0, ratio: Float = 0.5) {
        super();
        this.texture = texture;
        this.scale = cast(scale, Float);
        this.ratio = ratio;
        this.priority = 3;
    }
}
