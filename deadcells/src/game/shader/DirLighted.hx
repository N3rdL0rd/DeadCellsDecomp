// This file has been completely decompiled.
package shader;

class DirLighted extends hxsl.Shader {
    static var SRC = {
        @global var light : {shadowColor : Vec3, dirVec : Vec3};
        var pixelNormal : Vec3;
        var pixelColor : Vec4;

        function fragment() {
            var diff : Float = max(dot(pixelNormal, -light.dirVec), 0.0);
            diff = (vec2(diff) > vec2(0.5)).x;
            diff = max(diff, 0.33);
            pixelColor.xyz = mix(light.shadowColor * pixelColor.xyz, pixelColor.xyz, diff);
        }
    };

    public function new() {
        super();
        this.priority = 25;
    }
}
