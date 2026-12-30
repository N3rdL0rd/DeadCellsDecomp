// This file has been completely decompiled.
package shader;

class Reflected extends hxsl.Shader {
    static var SRC = {
        @global var reflectPlane : Vec4;
        @param var reflectY : Float;
        var reflectDepth : Float;

        function fragment() {
            var size : Float = (reflectPlane.y - reflectPlane.x);
            reflectDepth = (reflectPlane.y - reflectY) / size;
        }
    };

    public function new(reflectY: Float) {
        super();
        this.reflectY = reflectY;
        this.priority = 2;
    }
}
