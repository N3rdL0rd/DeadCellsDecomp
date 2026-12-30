// This file has been completely decompiled.
package shader;

class GradientHiLo extends hxsl.Shader {
    static var SRC = {
        @param var loColor : Vec3;
        @param var hiColor : Vec3;
        @param var scale : Float;
        var pixelColor : Vec4;

        function getLum( c : Vec3 ) : Float {
            var lum : Vec3 = vec3(0.299, 0.587, 0.114);
            return dot(c, lum);
        }

        function fragment() {
            var originalColor : Vec3 = pixelColor.xyz;
            var gradientColor : Vec3 = mix(loColor, hiColor, getLum(originalColor));
            pixelColor.xyz = mix(originalColor, gradientColor, scale);
        }
    };

    public function new(loColor: Int, hiColor: Int, scale: Null<Float> = 1.0) {
        super();
        this.loColor.setColor(loColor);
        this.hiColor.setColor(hiColor);
        this.scale = cast(scale, Float);
    }
}
