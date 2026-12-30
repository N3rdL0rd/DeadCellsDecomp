// This file has been completely decompiled.
package shader;

class Glitch extends hxsl.Shader {
    static var SRC = {
        @global var time : Float;
        @param var inputTexture : Sampler2D;
        @param var inputScale : Vec2;
        @param var noiseTexture : Sampler2D;
        @param var noiseScale : Vec2;
        @param var blockSize : Float;
        @param var offsetSize : Vec3;
        var textureColor : Vec4;
        var calculatedUV : Vec2;
        var absolutePosition : Vec4;

        function fragment() {
            var pxNoise : Vec2 = floor(absolutePosition.xy / blockSize);
            pxNoise += floor(floor(time * 16.0) * vec2(1234.0, 3543.0) / blockSize);
            var uvNoise : Vec2 = pxNoise * noiseScale;
            var lineSample : Vec4 = noiseTexture.get(uvNoise.yy);
            var blockSample : Vec4 = noiseTexture.get(uvNoise.xy);
            var threshold : Vec2 = vec2(1.2 - fract(time * 3.0) * 0.6, 1.2 - fract(time * 5.0) * 0.45);
            threshold += noiseTexture.get(time * noiseScale * 6.0).x * 2.0;
            var offsetDir : Vec2 = vec2(lineSample.x, blockSample.y) > threshold;
            offsetDir *= vec2((floor(lineSample.z + 0.5) - 0.5) * 2.0, (floor(blockSample.z + 0.5) - 0.5) * 2.0);
            var uvr : Vec2 = calculatedUV + offsetDir * offsetSize.x * inputScale;
            var uvg : Vec2 = calculatedUV + offsetDir * offsetSize.y * inputScale;
            var uvb : Vec2 = calculatedUV + offsetDir * offsetSize.z * inputScale;
            var cr : Vec4 = inputTexture.get(uvr);
            var cg : Vec4 = inputTexture.get(uvg);
            var cb : Vec4 = inputTexture.get(uvb);
            textureColor = vec4(cr.x, cg.y, cb.z, saturate(cr.w + cg.w + cb.w));
        }
    };

    public function new(tex: h3d.mat.Texture, noise: h3d.mat.Texture) {
        super();
        this.inputTexture = tex;
        this.inputScale.set(1.0 / tex.width, 1.0 / tex.height, 0.0, 1.0);
        this.noiseTexture = noise;
        this.noiseScale.set(1.0 / noise.width, 1.0 / noise.height, 0.0, 1.0);
        this.blockSize = 8.0;
        this.offsetSize.set(3.0, 6.0, 4.0, 1.0);
        this.priority = 90;
    }

    public function updateSpriteTexture(tex: h3d.mat.Texture): Void {
        this.inputTexture = tex;
        this.inputScale.set(1.0 / tex.width, 1.0 / tex.height, 0.0, 1.0);
    }
}
