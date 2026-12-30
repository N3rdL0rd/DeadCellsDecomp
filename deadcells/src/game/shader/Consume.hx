// This file has been completely decompiled.
package shader;

class Consume extends hxsl.Shader {
    static var SRC = {
        @param var map : Sampler2D;
        @param var useGlow : Float;
        var textureColor : Vec4;
        var spritePosition : Vec4;

        function fragment() {
            var hole : Float = map.get(spritePosition.xy).x;
            textureColor.w *= hole;
            var sample : Vec2 = map.get(spritePosition.xy).xy;
            var border : Float = saturate(sample.x - sample.y) * textureColor.w;
            border = if( border > 0.5 ) 1.0 else 0.0;
            border *= useGlow;
            textureColor.xyz = mix(textureColor.xyz, vec3(1.0, 0.0, 1.0), border);
        }
    };

    public function new(map: h3d.mat.Texture, glow: Bool) {
        super();
        this.map = map;
        this.useGlow = (glow ? 1.0 : 0.0);
        this.priority = 30;
    }
}
