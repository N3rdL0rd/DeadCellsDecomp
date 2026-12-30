// This file has been completely decompiled.
package shader;

class FowAdd extends hxsl.Shader {
    static var SRC = {
        var spritePosition : Vec4;
        var pixelColor : Vec4;
        var screenUV : Vec2;
        @param var texture : Sampler2D;
        @param var decay : Vec2;

        function fragment() {
            var old : Float = texture.get(screenUV).x;
            var l : Float = (length(spritePosition.xy) - decay.x) / decay.y;
            pixelColor.x *= 1.0 - l;
            pixelColor.x = max(pixelColor.x, old);
            pixelColor.w = 1.0;
        }
    };

    public function new() {
        super();
    }

    public function setDecay(start: Float, range: Float): Void {
        this.decay.x = start;
        this.decay.y = range;
    }
}

class FowApply extends hxsl.Shader {
    static var SRC = {
        var calculatedUV : Vec2;
        var pixelColor : Vec4;
        @param var texture : Sampler2D;
        @param var uvScale : Vec2;
        @param var uvDelta : Vec2;

        function fragment() {
            var t : Vec4 = texture.get(calculatedUV * uvScale + uvDelta);
            pixelColor.w *= t.x;
        }
    };

    public function new(texture: h3d.mat.Texture) {
        super();
        this.uvScale.set(1.0, 1.0, 0.0, 1.0);
        this.texture = texture;
    }
}

class FowText extends hxsl.Shader {
    static var SRC = {
        var pixelColor : Vec4;
        @param var texture : Sampler2D;
        @param var uv : Vec2;

        function fragment() {
            pixelColor.w *= texture.get(uv).x;
        }
    };

    public function new(texture: h3d.mat.Texture) {
        super();
        this.texture = texture;
    }
}
