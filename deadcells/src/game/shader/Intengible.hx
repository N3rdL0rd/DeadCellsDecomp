// This file has been completely decompiled.
package shader;

class Intengible extends hxsl.Shader {
    static var SRC = {
        @global var time : Float;
        @param var noiseTexture : Sampler2D;
        @param var noiseScale : Vec2;
        var pixelColor : Vec4;
        var absolutePosition : Vec4;

        function fragment() {
            var pxNoise : Vec2 = floor(absolutePosition.xy / 0.1);
            pxNoise += floor(floor(time * 16.0) * vec2(1234.0, 3543.0) / 1.0);
            var uvNoise : Vec2 = pxNoise * noiseScale;
            var noiseCol : Vec4 = noiseTexture.get(uvNoise.xy);
            pixelColor = pixelColor * vec4(1.0, 1.0, 1.0, max(0.1, noiseCol.x));
        }
    };

    public function new(noise: h3d.mat.Texture) {
        super();
        this.noiseTexture = noise;
        this.noiseScale.set(1.0 / noise.width, 1.0 / noise.height, 0.0, 1.0);
        this.priority = 90;
    }
}
