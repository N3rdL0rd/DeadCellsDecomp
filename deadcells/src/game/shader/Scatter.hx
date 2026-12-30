// This file has been completely decompiled.
package shader;

class Scatter extends h3d.shader.ScreenShader {
    static var SRC = {
        @const @param var numSamples : Int;
        @param var exposure : Float;
        @param var decay : Float;
        @param var density : Float;
        @param var weight : Float;
        @param var lightPos : Vec2;
        @param var texture : Sampler2D;

        function fragment() {
            var dtCoord : Vec2 = input.uv - lightPos.xy;
            var coord : Vec2 = input.uv;
            dtCoord *= 1.0 / float(numSamples) * density;
            var rdecay : Float = 1.0 - ((1.0 - decay) * 64.0 / float(numSamples));
            var rweight : Float = weight * 64.0 / float(numSamples);
            var decayValue : Float = 1.0;
            var color : Vec3 = vec3(0.0);
            var sample : Vec3 = vec3(0.0);
            for( i in 0 ... numSamples ) {
                coord -= dtCoord;
                sample = texture.get(coord).xyz * decayValue * rweight;
                color += sample;
                decayValue *= rdecay;
            }
            output.color = vec4(color * exposure, 1.0);
        }
    };

    public function new() {
        super();
        this.numSamples = 64;
        this.exposure = 0.05;
        this.decay = 0.95;
        this.density = 0.9;
        this.weight = 1.0;
        this.lightPos.set(0.5, 0.5, 0.0, 1.0);
    }
}
