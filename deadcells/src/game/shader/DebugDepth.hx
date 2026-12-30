// This file has been completely decompiled.
package shader;

class DebugDepth extends h3d.shader.ScreenShader {
    static var SRC = {
        @param var texture : Sampler2D;

        function fragment() {
            var depth : Float = unpack(texture.get(input.uv));
            output.color = vec4(depth.xxx, 1.0);
        }
    };

    public function new() {
        super();
    }
}
