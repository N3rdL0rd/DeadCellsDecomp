// This file has been completely decompiled.
package shader;

class HotlineText extends hxsl.Shader {
    static var SRC = {
        @global var time : Float;
        var pixelColor : Vec4;
        @param var depth : Float;

        function fragment() {
            var col : Vec3 = 1.0 + 0.5 * cos(time * 6.0 + vec3(0.0, 2.0, 3.0));
            col = col - min(vec3(depth * 0.25, depth * 0.25, depth * 0.25), vec3(1.0, 1.0, 1.0));
            if( pixelColor.x >= 0.1 || pixelColor.y >= 0.1 || pixelColor.z >= 0.1 ) {
                pixelColor.xyz = col;
            }
        }
    };

    public function new() {
        super();
    }
}
