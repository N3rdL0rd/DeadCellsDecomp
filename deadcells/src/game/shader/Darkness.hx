// This file has been completely decompiled.
package shader;

class Darkness extends h3d.shader.ScreenShader {
    static var SRC = {
        @param var srcTex : Sampler2D;
        @param var bplTex : Sampler2D;
        @param var depthTex : Sampler2D;
        @param var viewport : Vec4;
        @param var baseColor : Vec4;
        @param var smokeTex : Sampler2D;
        @param var smokeColor : Vec4;
        @param var smokeScale : Float;
        @param var smokeUVSscale : Vec2;
        @param var smokeSpeed : Float;
        @param var time : Float;

        function fragment() {
            var c : Vec4 = srcTex.get(input.uv);
            var lum : Float = getLum(c.xyz);
            var lightInt : Float = bplTex.get(input.uv).x;
            var wall : Float = depthTex.get(input.uv).w;
            c = mix(c, vec4(lum * baseColor.x, lum * baseColor.y, lum * baseColor.z, 1.0), (1.0 - lightInt) * (0.65 + 0.35 * wall));
            var smokeUV : Vec2 = (viewport.xy / viewport.zw + input.uv) * viewport.zw * smokeUVSscale;
            var uvR : Vec2 = vec2(smokeUV.x + time * smokeSpeed * 0.06, smokeUV.y + time * smokeSpeed * 0.101);
            var uvG : Vec2 = vec2(smokeUV.x + time * smokeSpeed * -0.041, smokeUV.y + time * smokeSpeed * 0.063);
            var uvB : Vec2 = vec2(smokeUV.x + time * smokeSpeed * 0.023, smokeUV.y + time * smokeSpeed * -0.022);
            var intensity : Float = 1.0 - smokeTex.get(uvR).x * smokeTex.get(uvG).y * smokeTex.get(uvB).z;
            intensity *= intensity;
            intensity *= intensity;
            output.color = mix(c, mix(c, smokeColor, intensity * 0.12), (1.0 - lightInt) * (0.05 + 0.95 * wall));
        }

        function getLum( c : Vec3 ) : Float {
            var lum : Vec3 = vec3(0.299, 0.587, 0.114);
            return dot(c, lum);
        }
    };

    public function new(smokeTex: h3d.mat.Texture) {
        super();
        this.smokeTex = smokeTex;
        this.smokeScale = 0.5;
        this.smokeSpeed = 0.16;
        this.smokeUVSscale.set(1.0 / smokeTex.width, 1.0 / smokeTex.height, 0.0, 1.0);
        this.smokeColor.set(0.9058823529411765, 0.06666666666666667, 0.5490196078431373, 0.0);
        this.baseColor.set(0.7803921568627451, 0.09019607843137255, 0.1803921568627451, 0.0);
    }
}
