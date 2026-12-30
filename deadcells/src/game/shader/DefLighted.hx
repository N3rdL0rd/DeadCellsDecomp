// This file has been completely decompiled.
package shader;

class DefLighted extends hxsl.Shader {
    static var SRC = {
        @param var depth : Float;
        var lightDepth : Float;
        var selfIllu : Float;

        function fragment() {
            lightDepth = depth;
            selfIllu = 0.0;
        }
    };

    public function new(depth: Null<Float> = 0.0) {
        super();
        this.depth = cast(depth, Float);
        this.priority = 20;
    }
}
