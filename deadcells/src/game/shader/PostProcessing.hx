// This file has been completely decompiled.
package shader;

class PostProcessing extends h3d.shader.ScreenShader {
    static var SRC = {
        @const @param var enableChromaticAberration : Bool;
        @const @param var enableDesaturation : Bool;
        @const @param var enableDecal : Bool;
        @const @param var enableGlitch : Bool;
        @const @param var enableVhs : Bool;
        @const @param var enableCropping : Bool;
        @const @param var enableFlipX : Bool;
        @const @param var enableFlipY : Bool;
        @const @param var enableVignette : Bool;
        @param var time : Float;
        @param var texture : Sampler2D;
        @param var inputScale : Vec2;
        @param var caRdir : Vec2;
        @param var caGdir : Vec2;
        @param var caBdir : Vec2;
        @param var caAmount : Float;
        @param var desatKeepColor : Vec3;
        @param var desatAmount : Float;
        @param var decalA : Vec2;
        @param var decalB : Vec2;
        @param var decalC : Vec2;
        @param var decalD : Vec2;
        @param var decalAmount : Float;
        @param var decalAlpha : Float;
        @param var maxUV : Vec2;
        @param var glitchAmount : Float;
        @param var glitchTexture : Sampler2D;
        @param var glitchScale : Vec2;
        @param var noiseTexture : Sampler2D;
        @param var hShiftScale : Float;
        @param var vShiftScale : Float;
        @param var croppingStep : Float;
        @param var croppingRatio : Float;
        @param var croppingWidthFactor : Float;
        @param var croppingHeightFactor : Float;
        @param var vignetteAmount : Float;
        @param var vignetteDeadArea : Float;
        @param var vignetteMaxArea : Float;
        @param var vignetteTexture : Sampler2D;
        @param var vignetteColor : Vec4;
        @param var vignetteIsAnimated : Float;

        function getLum( c : Vec3 ) : Float {
            var lum : Vec3 = vec3(0.299, 0.587, 0.114);
            return dot(c, lum);
        }

        function saturate( input : Vec4 ) : Vec4 {
            return clamp(input, vec4(0.0), vec4(1.0));
        }

        function map( value : Float, min1 : Float, max1 : Float, min2 : Float, max2 : Float ) : Float {
            return min2 + (value - min1) * (max2 - min2) / (max1 - min1);
        }

        function getVignetteTexture( offset : Vec2, speed : Float ) : Vec4 {
            var uvDir : Vec2 = normalize(input.uv - vec2(0.5));
            var panSpeed : Float = time * speed;
            var texLeft : Vec4 = vignetteTexture.get(input.uv + vec2(1.0, offset.y) * panSpeed);
            var texRight : Vec4 = vignetteTexture.get(input.uv + vec2(-1.0, offset.y) * panSpeed);
            var texUp : Vec4 = vignetteTexture.get(input.uv + vec2(offset.x, 1.0) * panSpeed);
            var texBottom : Vec4 = vignetteTexture.get(input.uv + vec2(offset.x, -1.0) * panSpeed);
            return saturate(texLeft * -1.0 * uvDir.x) + saturate(texRight * uvDir.x) + saturate(texUp * -1.0 * uvDir.y) + saturate(texBottom * uvDir.y);
        }

        function fragment() {
            pixelColor = vec4(texture.get(input.uv).xyz, 1.0);
            if( enableDecal ) {
                pixelColor.xyz = (1.0 - 4.0 * decalAlpha) * pixelColor.xyz + decalAlpha * texture.get(vec2(clamp(input.uv.x + decalA.x, 0.0, maxUV.x), clamp(input.uv.y + decalA.y, 0.0, maxUV.y))).xyz + decalAlpha * texture.get(vec2(clamp(input.uv.x + decalB.x, 0.0, maxUV.x), clamp(input.uv.y + decalB.y, 0.0, maxUV.y))).xyz + decalAlpha * texture.get(vec2(clamp(input.uv.x + decalC.x, 0.0, maxUV.x), clamp(input.uv.y + decalC.y, 0.0, maxUV.y))).xyz + decalAlpha * texture.get(vec2(clamp(input.uv.x + decalD.x, 0.0, maxUV.x), clamp(input.uv.y + decalD.y, 0.0, maxUV.y))).xyz;
            }
            if( enableChromaticAberration ) {
                pixelColor.x = texture.get(vec2(clamp(input.uv.x + caRdir.x * caAmount, 0.0, maxUV.x), clamp(input.uv.y + caRdir.y * caAmount, 0.0, maxUV.y))).x;
                pixelColor.y = texture.get(vec2(clamp(input.uv.x + caGdir.x * caAmount, 0.0, maxUV.x), clamp(input.uv.y + caGdir.y * caAmount, 0.0, maxUV.y))).y;
                pixelColor.z = texture.get(vec2(clamp(input.uv.x + caBdir.x * caAmount, 0.0, maxUV.x), clamp(input.uv.y + caBdir.y * caAmount, 0.0, maxUV.y))).z;
            }
            if( enableDesaturation ) {
                var diff : Vec3 = max(pixelColor.xyz, desatKeepColor) - min(pixelColor.xyz, desatKeepColor);
                var diff : Float = dot(diff, vec3(1.0));
                diff = min(max(diff, 0.0), 1.0);
                var desatColor : Vec3 = vec3(getLum(pixelColor.xyz));
                pixelColor.xyz = mix(pixelColor.xyz, desatColor, diff * desatAmount);
            }
            if( enableGlitch ) {
                var blockSize : Int = 16;
                var offsetSize : Vec3 = vec3(6.0, 12.0, 8.0);
                var pxNoise : Vec2 = floor(input.uv / inputScale / float(blockSize));
                pxNoise += floor(floor(time * 16.0) * vec2(1234.0, 3543.0) / float(blockSize));
                var uvNoise : Vec2 = pxNoise * glitchScale;
                var lineSample : Vec4 = glitchTexture.get(uvNoise.yy);
                var blockSample : Vec4 = glitchTexture.get(uvNoise.xy);
                var threshold : Vec2 = vec2(1.2 - fract(time * 5.0) * 0.6, 1.2 - fract(time * 7.0) * 0.33);
                var offsetDir : Vec2 = vec2(lineSample.x, blockSample.y) > threshold;
                offsetDir *= vec2((floor(lineSample.z + 0.5) - 0.5) * 2.0, (floor(blockSample.z + 0.5) - 0.5) * 2.0);
                var offset : Vec3 = offsetSize * glitchAmount;
                var uvr : Vec2 = calculatedUV + offsetDir * offset.x * inputScale;
                var uvg : Vec2 = calculatedUV + offsetDir * offset.y * inputScale;
                var uvb : Vec2 = calculatedUV + offsetDir * offset.z * inputScale;
                var cr : Vec4 = texture.get(uvr);
                var cg : Vec4 = texture.get(uvg);
                var cb : Vec4 = texture.get(uvb);
                pixelColor.xyz = vec3(cr.x, cg.y, cb.z);
            }
            if( enableVhs ) {
                vhs();
            }
            if( enableCropping ) {
                var uv : Vec2 = input.uv;
                var steppedRatio : Float = floor((croppingRatio) * croppingStep) / croppingStep;
                steppedRatio /= 2.0;
                var multiplier : Float = step(steppedRatio / croppingWidthFactor, uv.x);
                multiplier *= step(steppedRatio / croppingHeightFactor, uv.y);
                multiplier *= 1.0 - step(1.0 - steppedRatio / croppingWidthFactor, uv.x);
                multiplier *= 1.0 - step(1.0 - steppedRatio / croppingHeightFactor, uv.y);
                pixelColor.xyz = pixelColor.xyz * multiplier;
            }
            if( enableFlipX || enableFlipY ) {
                var flippedUVX : Float = if( enableFlipX ) 1.0 - input.uv.x else input.uv.x;
                var flippedUVY : Float = if( enableFlipY ) 1.0 - input.uv.y else input.uv.y;
                var flippedUV : Vec2 = vec2(flippedUVX, flippedUVY);
                var flippedCol : Vec3 = texture.get(flippedUV).xyz;
                pixelColor.xyz = flippedCol;
            }
            if( enableVignette ) {
                var uvMapping : Vec2 = input.uv * (1.0 - input.uv.yx);
                var vignetteFactor : Float = pow(uvMapping.x * uvMapping.y * 8.0, vignetteAmount);
                vignetteFactor = map(vignetteFactor, vignetteMaxArea, vignetteDeadArea, 0.0, 1.0);
                vignetteFactor = clamp(vignetteFactor, 0.0, 1.0);
                var vignetteFinal : Vec4 = vignetteColor;
                if( vignetteIsAnimated > 0.0 ) {
                    var tex1 : Vec4 = getVignetteTexture(vec2(0.3, 0.4), 0.05);
                    var tex2 : Vec4 = getVignetteTexture(vec2(-0.4, -0.1), 0.15);
                    var tex3 : Vec4 = getVignetteTexture(vec2(0.5, -0.35), 0.1);
                    vignetteFinal = mix(tex1 * tex2 * tex3, vignetteColor, 0.5);
                }
                pixelColor = mix(vignetteFinal, pixelColor, vignetteFactor);
            }
        }

        function vhs() {
            var uv : Vec2 = input.uv;
            uv.x = (uv.x + (sin(uv.y * 500.0) / 100.0) * hShiftScale);
            var vShift : Float = vShiftScale * time;
            uv.y = (uv.y + vShift) % 1.0;
            var video : Vec4 = texture.get(uv);
            pixelColor.xyz = video.xyz;
        }
    };

    public function new() {
        super();
        var v45: h3d.Vector = new h3d.Vector();
        v45.x = 1.0;
        v45.y = 1.0;
        v45.z = 0.0;
        v45.w = 1.0;
        v45.normalize();
        this.caRdir.set(0.0, -1.0, 0.0, 1.0);
        this.caGdir.set(v45.x, v45.y, 0.0, 1.0);
        this.caBdir.set(-v45.x, v45.y, 0.0, 1.0);
        this.caAmount = 0.0;
        this.desatAmount = 0.0;
        this.vignetteAmount = 0.0;
        this.vignetteDeadArea = 1.0;
        this.vignetteMaxArea = 0.0;
        this.vignetteColor = new h3d.Vector();
        this.vignetteColor.set(0.0, 0.1, 0.3, 1.0);
        this.vignetteIsAnimated = 0.0;
    }
}
