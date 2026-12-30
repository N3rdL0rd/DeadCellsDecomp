// This file has been completely decompiled.
package shader;

class ColorBlend extends hxsl.Shader {
    static var SRC = {
        @param var color : Vec3;
        @param var factor : Float;
        var pixelColor : Vec4;

        function fragment() {
            pixelColor.xyz = mix(pixelColor.xyz, color, factor);
        }
    };

    public function new(color: Int, factor: Float) {
        super();
        this.color = h3d.Vector.fromColor(color);
        this.factor = factor;
    }
}
