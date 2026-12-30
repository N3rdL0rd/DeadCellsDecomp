// This file has been completely decompiled.
package shader;

class LightningMask extends h3d.shader.ScreenShader {
    static var SRC = {
        @param var texture : Sampler2D;
        @param var mask : Sampler2D;
        @param var lightPos : Vec2;
        @param var effectIntensity : Float;
        @param var step : Float = 1.5;
        @param var rimLightIntensity : Float = 0.8;
        @param var shadowIntensity : Float = 0.55;
        @param var bgLight : Float = 3.0;

        function fragment() {
            var uv : Vec2 = input.uv;
            var col : Vec3 = texture.get(uv).xyz;
            var colA : Float = texture.get(uv).w;
            var depthMask : Vec3 = mask.get(uv).xyz;
            var sobelTex : Vec3 = rimLight(step / 642.0, step / 362.0, uv).xyz;
            if( depthMask.x > 0.97 ) {
                depthMask.xyz = vec3(bgLight);
                sobelTex.xyz = vec3(0.0);
            }
            if( depthMask.x < 0.97 ) depthMask.xyz = vec3(shadowIntensity);
            depthMask.xyz = mix(vec3(1.0), depthMask.xyz, effectIntensity);
            pixelColor.xyz = (col.xyz * depthMask) + ((sobelTex * effectIntensity) * vec3(rimLightIntensity));
            pixelColor.w = colA;
        }

        function rimLight( stepx : Float, stepy : Float, center : Vec2 ) : Vec3 {
            var tleft : Float = intensity(mask.get(center + vec2(-stepx, stepy)));
            var left : Float = intensity(mask.get(center + vec2(-stepx, 0.0)));
            var bleft : Float = intensity(mask.get(center + vec2(-stepx, -stepy)));
            var top : Float = intensity(mask.get(center + vec2(0.0, stepy)));
            var bottom : Float = intensity(mask.get(center + vec2(0.0, -stepy)));
            var tright : Float = intensity(mask.get(center + vec2(stepx, stepy)));
            var right : Float = intensity(mask.get(center + vec2(stepx, 0.0)));
            var bright : Float = intensity(mask.get(center + vec2(stepx, -stepy)));
            var x : Float = tleft + 2.0 * left + bleft - tright - 2.0 * right - bright;
            var y : Float = -tleft - 2.0 * top - tright + bleft + 2.0 * bottom + bright;
            var lightDir : Vec2 = normalize(center - lightPos);
            return max(vec3(sqrt(x * x + y * y)) * dot(vec2(x, y), lightDir), vec3(0.0));
        }

        function intensity( color : Vec4 ) : Float {
            return sqrt((color.x * color.x) + (color.y * color.y) + (color.z * color.z));
        }
    };

    public function new() {
        super();
    }
}
