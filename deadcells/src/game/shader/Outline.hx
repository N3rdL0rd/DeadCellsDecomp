// This file has been completely decompiled.
package shader;

class Outline extends hxsl.Shader {
    static var SRC = {
        @param var texture : Sampler2D;
        @param var color : Vec4;
        @param var threshold : Float;
        @param var uvScale : Vec2;
        @param var sprScaleX : Float;
        @param var sprScaleY : Float;
        var calculatedUV : Vec2;
        var pixelColor : Vec4;

        function fragment() {
            var outline : Bool = false;
            var col : Vec4 = texture.get(vec2(calculatedUV.x, calculatedUV.y));
            if( col.w <= threshold ) {
                var colL : Vec4 = texture.get(vec2(calculatedUV.x - uvScale.x / sprScaleX, calculatedUV.y));
                var colR : Vec4 = texture.get(vec2(calculatedUV.x + uvScale.x / sprScaleX, calculatedUV.y));
                var colT : Vec4 = texture.get(vec2(calculatedUV.x, calculatedUV.y - uvScale.y / sprScaleY));
                var colD : Vec4 = texture.get(vec2(calculatedUV.x, calculatedUV.y + uvScale.y / sprScaleY));
                outline = outline || (colL.w > threshold) || (colR.w > threshold) || (colT.w > threshold) || (colD.w > threshold);
            }
            pixelColor = if( outline ) color else pixelColor;
        }
    };

    public function new(texture: h3d.mat.Texture, color: Int = -16777216) {
        super();
        this.texture = texture;
        this.color = h3d.Vector.fromColor(color);
        this.threshold = 0.05;
        this.uvScale.set(1.0 / texture.width, 1.0 / texture.height, 0.0, 1.0);
        this.sprScaleX = 1.0;
        this.sprScaleY = 1.0;
        this.priority = -1;
    }
}
