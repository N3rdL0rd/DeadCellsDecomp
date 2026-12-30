// This file has been completely decompiled.
package shader;

class PointLight extends hxsl.Shader {
    static var SRC = {
        @param var range : Float;
        @param var decayStart : Float;
        @param var decayPower : Float;
        @param var intensity : Float;
        @param var depth : Float;
        @global var light : {gbuffer : Sampler2D, depthScale : Float};
        var spritePosition : Vec4;
        var pixelColor : Vec4;
        var lightColor : Vec3;
        var screenUV : Vec2;

        function fragment() {
            var dat : Vec4 = light.gbuffer.get(screenUV);
            var normal : Vec3 = unpackNormal(dat);
            var fragDepth : Float = dat.w;
            if( fragDepth < depth ) discard;
            var dvec : Vec3 = vec3(-spritePosition.xy, (fragDepth - depth) * light.depthScale);
            var maxRange : Float = range * decayStart;
            var distance : Float = length(dvec);
            var attenuation : Float = 1.0 - clamp((distance - maxRange) / (range - maxRange), 0.0, 1.0);
            attenuation = pow(attenuation, decayPower);
            var diff : Float = max(dot(normal, normalize(dvec)), 0.0);
            lightColor = pixelColor.xyz * intensity * diff * attenuation;
        }
    };

    public function new() {
        super();
        this.intensity = 1.0;
        this.decayPower = 1.0;
        this.decayStart = 0.0;
        this.depth = 0.0;
    }
}
