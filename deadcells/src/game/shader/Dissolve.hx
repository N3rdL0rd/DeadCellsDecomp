// This file has been completely decompiled.
package shader;

class Dissolve extends hxsl.Shader {
    static var SRC = {
        @param var sTime : Float;
        @param var noise : Sampler2D;
        var pixelColor : Vec4;
        var calculatedUV : Vec2;

        function fragment() {
            var pixel : Vec4 = noise.get(calculatedUV);
            var slowedTime : Float = sTime / 10.0;
            if( pixel.x <= slowedTime ) discard;
        }
    };

    public function new(noise: h3d.mat.Texture) {
        super();
        if (noise.wrap != h3d.mat.Data.Wrap.Repeat) {
            throw "texture wrap whould be set on Repeat";
        }
        this.noise = noise;
        this.sTime = 0.0;
    }
}
