// This file has been completely decompiled.
package shader.slider;

class ColorSlider extends hxsl.Shader {
    static var SRC = {
        @param var width : Float;
        @param var step : Float;
        var input : {position : Vec2};
        var pixelColor : Vec4;

        function distributedPos( inputX : Float ) : Float {
            var x : Float = inputX / width;
            var n : Int = int(x / step + 0.5);
            var pos : Float = float(n) * step;
            return pos;
        }

        function hsv2rgb( c : Vec3 ) : Vec3 {
            var K : Vec4 = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
            var p : Vec3 = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
            return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
        }
    };

    public function new(width: Float = 1.0, step: Float = 1.0) {
        super();
        this.width = width;
        this.step = step;
    }
}
