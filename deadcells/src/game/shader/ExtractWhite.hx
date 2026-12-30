// This file has been completely decompiled.
package shader;

class ExtractWhite extends h3d.shader.ScreenShader {
    static var SRC = {
        @param var texture : Sampler2D;

        function fragment() {
            var pixel : Vec4 = texture.get(calculatedUV);
            var white : Float = if( (pixel.x > 0.8 && pixel.y > 0.8 && pixel.z > 0.8) ) 1.0 else 0.0;
            pixelColor = vec4(pixel.xyz * white, white);
        }
    };

    public function new() {
        super();
    }
}
