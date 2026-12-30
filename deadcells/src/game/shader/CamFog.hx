// This file has been completely decompiled.
package shader;

class CamFog extends hxsl.Shader {
    static var SRC = {
        @global var time : Float;
        @param var texture : Sampler2D;
        @param var uvScale : Vec2;
        @param var topColor : Vec4;
        @param var botColor : Vec4;
        @param var lnParams : Vec4;
        @param var lmParams : Vec4;
        @param var lfParams : Vec4;
        @param var lContribs : Vec3;
        @param var speed : Float;
        @param var cameraPos : Vec2;
        var calculatedUV : Vec2;
        var pixelColor : Vec4;
        var absolutePosition : Vec4;
        var screenUV : Vec2;

        function fragment() {
            var baseUV : Vec2 = absolutePosition.xy * uvScale;
            var intensity : Vec3 = vec3(texture.get(baseUV / lnParams.z + (time * lnParams.xy * speed + cameraPos) * uvScale * lnParams.w).x, texture.get(baseUV / lmParams.z + (time * lmParams.xy * speed + cameraPos) * uvScale * lmParams.w).y, texture.get(baseUV / lfParams.z + (time * lfParams.xy * speed + cameraPos) * uvScale * lfParams.w).z);
            var intensity : Float = saturate(dot(intensity, lContribs));
            pixelColor = mix(topColor, botColor, screenUV.y);
            pixelColor.w *= intensity;
        }
    };

    public function new(texture: h3d.mat.Texture) {
        super();
        if (texture.wrap != h3d.mat.Data.Wrap.Repeat) {
            throw "texture wrap whould be set on Repeat";
        }
        this.texture = texture;
        this.uvScale.set(1.0 / texture.width, 1.0 / texture.height, 1.0, 1.0);
        this.speed = 48.0;
        this.topColor.set(1.0, 1.0, 1.0, 0.0);
        this.botColor.set(1.0, 1.0, 1.0, 1.0);
        this.lnParams.set(1.0, 0.0, 1.0, 0.66);
        this.lmParams.set(0.5, 1.0, 0.875, 0.33);
        this.lfParams.set(-0.5, -1.0, 0.75, 0.05);
        this.lContribs.set(0.33, 0.33, 0.33, 1.0);
    }
}
