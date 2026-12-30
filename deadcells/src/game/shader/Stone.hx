// This file has been completely decompiled.
package shader;

class Stone extends hxsl.Shader {
    static var SRC = {
        var pixelColor : Vec4;
        @param var brightness : Float;
        @param var contrast : Float;

        function getLum( c : Vec4 ) : Float {
            var lum : Vec4 = vec4(0.299, 0.587, 0.114, 0.0);
            return dot(c, lum);
        }

        function fragment() {
            pixelColor.xyz = vec3(getLum(pixelColor));
            pixelColor.xyz = ((pixelColor.xyz - 0.5) * contrast) + 0.5;
            pixelColor.xyz += brightness;
        }
    };

    public function new(contrast: Float, brightness: Float) {
        super();
        this.brightness = brightness / 10.0;
        this.contrast = Math.max(0.0, contrast);
    }
}
