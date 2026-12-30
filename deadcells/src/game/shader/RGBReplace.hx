// This file has been completely decompiled.
package shader;

class RGBReplace extends hxsl.Shader {
    static var SRC = {
        @param var colorR : Vec3;
        @param var colorG : Vec3;
        @param var colorB : Vec3;
        @param var power : Float;
        var pixelColor : Vec4;

        function fragment() {
            pixelColor.xyz = (colorR * pixelColor.x) + (colorG * pixelColor.y) + (colorB * pixelColor.z);
            pixelColor.xyz *= power;
        }
    };

    public function new(colorR: Int, colorG: Null<Int>, colorB: Null<Int>) {
        super();
        this.colorR.setColor(colorR);
        this.colorG.setColor(colorG);
        this.colorB.setColor(colorB);
        this.power = 1.0;
    }
}
