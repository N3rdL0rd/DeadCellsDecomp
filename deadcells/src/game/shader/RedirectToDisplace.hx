// This file has been completely decompiled.
package shader;

class RedirectToDisplace extends hxsl.Shader {
    static var SRC = {
        var displaceBias : Float;
        var reflectAlpha : Float;
        var lscatContrib : Float;

        function fragment() {
            displaceBias = 1.0;
            reflectAlpha = 0.0;
            lscatContrib = 0.0;
        }
    };

    public function new() {
        super();
    }
}
