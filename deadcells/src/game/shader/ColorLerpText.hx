// This file has been completely decompiled.
package shader;

class ColorLerpText extends hxsl.Shader {
    static var SRC = {
        var pixelColor : Vec4;
        @param var baseColor : Vec3;
        @param var endColor : Vec3;
        @param var lerpPos : Float;

        function fragment() {
            var col : Vec3 = mix(baseColor, endColor, lerpPos);
            if( pixelColor.x >= 0.1 || pixelColor.y >= 0.1 || pixelColor.z >= 0.1 ) {
                pixelColor.xyz = col;
            }
        }
    };

    public function new(baseColor: Int = 16711680, endColor: Int = 16777215, lerpSpeed: Null<Float>) {
        if (lerpSpeed == null) {
            1.0;
        }
        super();
        this.baseColor = h3d.Vector.fromColor(baseColor);
        this.endColor = h3d.Vector.fromColor(endColor);
    }
}
