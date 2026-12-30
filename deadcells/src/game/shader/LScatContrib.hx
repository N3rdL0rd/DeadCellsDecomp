// This file has been completely decompiled.
package shader;

class LScatContrib extends hxsl.Shader {
    static var SRC = {
        @param var value : Float;
        var lscatContrib : Float;

        function fragment() {
            lscatContrib = value;
        }
    };

    public function new(value: Float) {
        super();
        this.value = value;
        this.priority = 1;
    }
}
