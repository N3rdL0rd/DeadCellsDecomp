// This file has been completely decompiled.
package shader;

class CombineLight extends h3d.shader.ScreenShader {
    static var SRC = {
        @const @param var enableLights : Bool;
        @const @param var enableFog : Bool;
        @param var lightFactor : Float;
        @param var viewport : Vec4;
        @param var time : Float;
        @param var ambient : Vec3;
        @param var colorTex : Sampler2D;
        @param var depthTex : Sampler2D;
        @param var lightTex : Sampler2D;
        @param var splatterTex : Sampler2D;
        @param var fogColor : Vec3;
        @param var fogScale : Float;
        @param var fogTex : Sampler2D;
        @param var fogUVSscale : Vec2;
        @param var fogSpeed : Float;

        function whitePreservingLumaBasedReinhardToneMapping( color : Vec3 ) : Vec3 {
            var white : Float = 2.0;
            var luma : Float = dot(color, vec3(0.2126, 0.7152, 0.0722));
            var toneMappedLuma : Float = luma * (1.0 + luma / (white * white)) / (1.0 + luma);
            color *= toneMappedLuma / luma;
            return color;
        }

        function uncharted2ToneMapping( color : Vec3 ) : Vec3 {
            var A : Float = 0.15;
            var B : Float = 0.5;
            var C : Float = 0.1;
            var D : Float = 0.2;
            var E : Float = 0.02;
            var F : Float = 0.3;
            var W : Float = 11.2;
            var exposure : Float = 2.0;
            color *= exposure;
            color = ((color * (A * color + C * B) + D * E) / (color * (A * color + B) + D * F)) - E / F;
            var white : Float = ((W * (A * W + C * B) + D * E) / (W * (A * W + B) + D * F)) - E / F;
            color /= white;
            return color;
        }

        function RomBinDaHouseToneMapping( color : Vec3 ) : Vec3 {
            color = exp(-1.0 / (2.72 * color + 0.15));
            return color;
        }

        function fragment() {
            var cdata : Vec4 = colorTex.get(input.uv);
            var selfi : Float = cdata.w;
            var lum : Float = 0.0;
            if( enableLights ) {
                var pcol : Vec3 = cdata.xyz;
                var lcol : Vec3 = lightTex.get(input.uv).xyz * lightFactor;
                lum = getLum(lcol);
                var litted : Vec3 = pcol * (ambient + lcol);
                litted = uncharted2ToneMapping(litted);
                pixelColor.xyz = mix(litted, pcol, selfi);
            } else {
                pixelColor.xyz = cdata.xyz;
            }
            {
                var splatColor : Vec4 = splatterTex.get(input.uv);
                var lum : Float = getLum(pixelColor.xyz);
                pixelColor.xyz = mix(pixelColor.xyz, splatColor.xyz * (0.3 + 0.7 * lum), splatColor.w * (1.0 - selfi));
            }
            if( enableFog ) {
                var depth : Float = depthTex.get(input.uv).w;
                var fogUV : Vec2 = (viewport.xy / viewport.zw + input.uv) * viewport.zw * fogUVSscale;
                var uvR : Vec2 = vec2(fogUV.x - time * fogSpeed * 0.6, fogUV.y + time * fogSpeed * 0.5);
                var uvG : Vec2 = vec2(fogUV.x + time * fogSpeed * 0.47, fogUV.y + time * fogSpeed * 0.38);
                var uvB : Vec2 = vec2(fogUV.x + time * fogSpeed * 0.8, fogUV.y + time * fogSpeed * -0.18);
                var intensity : Float = 1.0 - fogTex.get(uvR).x * fogTex.get(uvG).y * fogTex.get(uvB).z;
                intensity *= intensity;
                var q : Float = depth * (1.0 - lum * intensity) * fogScale * (1.0 - selfi);
                pixelColor.xyz = mix(pixelColor.xyz, fogColor, q);
            }
            pixelColor.w = 1.0;
        }

        function getLum( c : Vec3 ) : Float {
            var lum : Vec3 = vec3(0.299, 0.587, 0.114);
            return dot(c, lum);
        }
    };

    public function new(fogTex: h3d.mat.Texture) {
        super();
        this.fogScale = 0.5;
        this.fogSpeed = 0.08;
        this.fogColor.set(0.0, 0.0, 1.0, 0.0);
        this.enableFog = fogTex != null;
        if (this.enableFog) {
            this.fogTex = fogTex;
            this.fogUVSscale.set(1.0 / fogTex.width, 1.0 / fogTex.height, 0.0, 1.0);
        }
    }
}
