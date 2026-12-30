// This file has been completely decompiled.
package shader;

class DirLight extends hxsl.Shader {
    static var SRC = {
        @global var screen : {normal : Sampler2D};
        @param var direction : Vec3;
        var screenUV : Vec2;
        var pixelColor : Vec4;
        var lightColor : Vec3;

        function fragment() {
            var normal : Vec3 = unpackNormal(screen.normal.get(screenUV)).xyz;
            var diff : Float = max(dot(normal, -direction), 0.0);
            lightColor = pixelColor.xyz * diff;
        }
    };

    public function new() {
        super();
    }
}
