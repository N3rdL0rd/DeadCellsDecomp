// This file has been completely decompiled.
package shader;

class Base2d extends h3d.shader.Base2d {
    static var SRC = {
        @global var reflectedDefault : Float;
        @param var displaceOcc : Float;
        @param var flipY : Float;
        @param var depthValue : Float;
        var preOutput : {colsil : Vec4, displace : Vec4, glow : Vec4, laccu : Vec4, lsocc : Vec4, nrmldp : Vec4, depth : Vec4, rdepth : Vec4};
        var selfIllu : Float;
        var glowColor : Vec3;
        var lscatColor : Vec3;
        var lscatContrib : Float;
        var pixelNormal : Vec3;
        var lightColor : Vec3;
        var lightDepth : Float;
        var reflectDepth : Float;
        var screenUV : Vec2;
        var displaceBias : Float;
        var reflectAlpha : Float;

        function packDepth( z : Float ) : Vec3 {
            var color : Vec3 = fract(min(z, 0.99999) * vec3(1.0, 255.0, 255.0 * 255.0));
            return color - (color.yzz * vec3(1.0 / 255.0, 1.0 / 255.0, 0.0));
        }

        function vertex() {
            var tmp : Vec3 = vec3(absolutePosition.xy, 1.0);
            absolutePosition.x = dot(tmp, filterMatrixA);
            absolutePosition.y = dot(tmp, filterMatrixB);
            outputPosition = absolutePosition;
            outputPosition.xy = (outputPosition.xy + viewport.xy) * viewport.zw;
            if( true ) outputPosition.xy -= halfPixelInverse;
            output.position = outputPosition;
            screenUV = screenToUv(outputPosition.xy);
            if( flipY > 0.0 ) screenUV.y = 1.0 - screenUV.y;
            glowColor = vec3(0.0);
            lscatColor = vec3(0.0);
            lscatContrib = 1.0;
            pixelNormal = vec3(0.0, 0.0, 1.0);
            lightColor = vec3(0.0);
            lightDepth = 0.0;
            selfIllu = 1.0;
            displaceBias = 0.0;
            reflectDepth = reflectedDefault;
            reflectAlpha = 1.0;
        }

        function fragment() {
            if( killAlpha && pixelColor.w < 0.5 ) discard;
            preOutput.laccu = vec4(lightColor, 1.0);
            preOutput.colsil = vec4(pixelColor.xyz, selfIllu);
            preOutput.nrmldp = vec4(packNormal(pixelNormal).xyz, lightDepth);
            preOutput.glow = vec4(glowColor, pixelColor.w);
            preOutput.lsocc = vec4(lscatColor, pixelColor.w * lscatContrib);
            preOutput.displace = mix(vec4(0.5, 0.5, 0.0, pixelColor.w * displaceOcc), pixelColor, displaceBias);
            preOutput.depth = vec4(depthValue, depthValue, depthValue, 1.0);
            output.color = pixelColor * (1.0 - displaceBias);
            if( pixelColor.w < 0.8 ) reflectAlpha = 0.0;
            preOutput.rdepth = vec4(packDepth(min(reflectDepth, 0.99999999)), reflectAlpha);
        }
    };

    public function new() {
        super();
    }
}
