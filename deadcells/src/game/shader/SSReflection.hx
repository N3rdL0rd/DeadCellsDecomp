// This file has been completely decompiled.
package shader;

class SSReflection extends hxsl.Shader {
    static var SRC = {
        @param var normal : Sampler2D;
        @param var time : Float;
        @param var stepSize : Float;
        @global var reflect : {depth : Sampler2D, color : Sampler2D, bgColor : Sampler2D};
        @global var reflectPlane : Vec4;
        @range(1,64) @const @param var steps : Int;
        var pixelColor : Vec4;
        @var var calculatedUV : Vec2;
        @const @param var applyNoiseOnOriginalColor : Bool;
        var screenUV : Vec2;

        function unpackDepth( v : Vec4 ) : Float {
            return dot(v, vec4(1.0, 1.0 / 255.0, 1.0 / (255.0 * 255.0), 0.0));
        }

        function calcWaterDepth( waterY : Float ) : Float {
            var absY : Float = (waterY - 0.5) * -2.0;
            return 1.0 - (reflectPlane.z - absY) / (reflectPlane.z - reflectPlane.w);
        }

        function calcReflectedY( water : Vec3, reflectedZ : Float ) : Float {
            return water.y - (reflectedZ - water.z) * (reflectPlane.z - reflectPlane.w);
        }

        function fragment() {
            var water : Vec3 = vec3(screenUV, 0.0);
            water.z = calcWaterDepth(water.y);
            var nuv : Vec2 = vec2(calculatedUV.x / 128.0, 3.0 * pow((1.0 - water.z), 0.5));
            var s0 : Vec4 = normal.get(nuv + vec2(time * -0.1, 0.0));
            var s1 : Vec4 = normal.get(nuv + vec2(time * 0.144, 0.3));
            var s2 : Vec4 = normal.get(nuv + vec2(time * -0.19, 0.6));
            var s : Vec4 = s0 * 0.33 + s1 * 0.33 + s2 * 0.33;
            var n : Vec3 = unpackNormal(s);
            water.xy = water.xy + n.xy * vec2(0.01 - 0.008 * water.z, 0.005);
            water.y = max(water.y, reflectPlane.z * -0.5 + 0.5 + 0.01);
            water.z = calcWaterDepth(water.y);
            var uv : Vec2 = vec2(water.x, 0.0);
            var dz : Float = 1.0 / ((reflectPlane.z - reflectPlane.w) * 0.5 / stepSize);
            var by : Float = reflectPlane.z * -0.5 + 0.5 + floor((water.y - (reflectPlane.z * -0.5 + 0.5)) / stepSize) * stepSize;
            var cz : Float = calcWaterDepth(by);
            var tz : Float = 0.0;
            for( i in 0 ... steps ) {
                uv.y = calcReflectedY(water, cz);
                tz = unpackDepth(reflect.depth.get(uv));
                dz *= 1.0 - float(abs(tz - cz) < 0.05);
                cz = min((cz + dz), 1.0);
            }
            uv.y = calcReflectedY(water, cz);
            var col : Vec4 = if( cz < 0.99 ) reflect.color.get(uv) else reflect.bgColor.get(uv);
            var originalColor : Vec3 = pixelColor.xyz;
            var r : Float = 0.2 + (cz - water.z) * 1.8;
            if( applyNoiseOnOriginalColor ) r += n.x * 0.08;
            r = clamp(r, 0.2, 0.85);
            pixelColor.xyz = originalColor * r + col.xyz * (1.0 - r);
        }
    };

    public function new() {
        super();
        this.steps = 8;
        this.stepSize = 0.5;
        this.time = 0.0;
    }
}
