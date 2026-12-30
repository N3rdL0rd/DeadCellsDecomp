// This file has been completely decompiled.
package shader;

class Foggy extends hxsl.Shader {
    static var SRC = {
        @global var time : Float;
        @param var texture : Sampler2D;
        @param var uvScale : Vec2;
        @const @param var mode : Int;
        @param var alpha : Float;
        @param var contrib : Float;
        @param var speed : Float;
        @param var scale : Float;
        @param var power : Float;
        var calculatedUV : Vec2;
        var pixelColor : Vec4;
        var absolutePosition : Vec4;

        function fragment() {
            var baseUV : Vec2 = absolutePosition.xy * uvScale;
            var ir : Float = texture.get(baseUV / scale + time * speed * vec2(-0.6, 1.0)).x;
            var ig : Float = texture.get(baseUV / scale + time * speed * vec2(0.07, 0.38)).y;
            var intensity : Float = 0.0;
            switch( mode ) {
            case 0:
                intensity = (ir + ig) / 2.0;
            case 1:
                intensity = ir * ig;
            case 2:
                intensity = 1.0 - ir * ig;
            default:
                intensity = 0.0;
            }
            pixelColor.w *= alpha * mix(1.0, pow(intensity, power), contrib);
        }
    };

    public function new(texture: h3d.mat.Texture) {
        super();
        if (texture.wrap != h3d.mat.Data.Wrap.Repeat) {
            throw "texture wrap whould be set on Repeat";
        }
        this.texture = texture;
        this.uvScale.set(1.0 / texture.width, 1.0 / texture.height, 1.0, 1.0);
        this.speed = 0.04;
        this.mode = 1;
        this.power = 2.0;
        this.scale = 1.0;
        this.alpha = 1.0;
        this.contrib = 1.0;
    }
}
