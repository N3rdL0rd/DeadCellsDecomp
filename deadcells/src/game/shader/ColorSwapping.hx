// This file has been completely decompiled.
package shader;

class ColorSwapping extends hxsl.Shader {
    static var SRC = {
        @const @param var MAX_COLORS_COUNT : Int = 16;
        @param var colorsCount : Int;
        @param var sources : Array<Vec4,MAX_COLORS_COUNT>;
        @param var targets : Array<Vec4,MAX_COLORS_COUNT>;
        var pixelColor : Vec4;
        var textureColor : Vec4;

        function rgbToHcv( rgb : Vec3 ) : Vec3 {
            var p : Vec4 = if( (rgb.y < rgb.z) ) vec4(rgb.zy, -1.0, 2.0 / 3.0) else vec4(rgb.yz, 0.0, -1.0 / 3.0);
            var q : Vec4 = if( (rgb.x < p.x) ) vec4(p.xyw, rgb.x) else vec4(rgb.x, p.yzx);
            var c : Float = q.x - min(q.w, q.y);
            var h : Float = abs((q.w - q.y) / (6.0 * c + 1e-06) + q.z);
            return vec3(h, c, q.x);
        }

        function rgbToHsv( rgb : Vec3 ) : Vec3 {
            var hcv : Vec3 = rgbToHcv(rgb);
            var s : Float = hcv.y / (hcv.z + 1e-06);
            return vec3(hcv.x, s, hcv.z);
        }

        function hueToRgb( hue : Float ) : Vec3 {
            var r : Float = abs(hue * 6.0 - 3.0) - 1.0;
            var g : Float = 2.0 - abs(hue * 6.0 - 2.0);
            var b : Float = 2.0 - abs(hue * 6.0 - 4.0);
            return saturate(vec3(r, g, b));
        }

        function hsvToRgb( hsv : Vec3 ) : Vec3 {
            var rgb : Vec3 = hueToRgb(hsv.x);
            return ((rgb - 1.0) * hsv.y + 1.0) * hsv.z;
        }

        function fragment() {
            var ref : Vec3 = rgbToHsv(textureColor.xyz);
            for( i in 0 ... colorsCount ) {
                var source : Vec3 = rgbToHsv(sources[i].xyz);
                var target : Vec3 = rgbToHsv(targets[i].xyz);
                var result : Vec3 = pixelColor.xyz;
                var diff : Vec3 = ref - source;
                if( abs(diff.x) < targets[i].w && abs(diff.y) < targets[i].w && abs(diff.z) < targets[i].w ) {
                    result = rgbToHsv(result);
                    result.x = target.x + ref.x - source.x;
                    result.y = result.y * target.y / source.y;
                    result.z = result.z * target.z / source.z;
                    result = hsvToRgb(result);
                }
                pixelColor.xyz = result;
            }
        }
    };

    public function new(colorsData: Array<{ var source: Int; var target: Int; @:optional var tolerance: Null<Float>; }>) {
        super();
        this.setColorsData(colorsData);
        this.priority = 28;
    }

    public function setColorsData(colorsData: Array<{ var source: Int; var target: Int; @:optional var tolerance: Null<Float>; }>): Void {
    if (colorsData == null) {
        this.colorsCount = 0;
        return;
    }
    if (colorsData.length > this.MAX_COLORS_COUNT) {
        tool.log.LogUtils.logError("Trying to set too many colors data. Keeping only the " + this.MAX_COLORS_COUNT + " first.", cast { fileName: "src/shader/ColorSwapping.hx", lineNumber: 89, className: "shader.ColorSwapping", methodName: "setColorsData" });
        colorsData = colorsData.slice(0, this.MAX_COLORS_COUNT);
    }
    this.colorsCount = colorsData.length;
    for (i in 0...this.colorsCount) {
        var colorData = colorsData[i];
        colorData.source = -16777216 | colorData.source;
        colorData.target = -16777216 | colorData.target;
        var colorDataSource = colorData.source;
        var rgbScaleSource: Float = 0.00392156862745098;
        this.sources[i] = new h3d.Vector(
            (colorDataSource >> 16 & 255) * rgbScaleSource,
            (colorDataSource >> 8 & 255) * rgbScaleSource,
            (colorDataSource & 255) * rgbScaleSource,
            (colorDataSource >>> 24) * rgbScaleSource
        );
        var colorDataTarget = colorData.target;
        var rgbScaleTarget: Float = 0.00392156862745098;
        this.targets[i] = new h3d.Vector(
            (colorDataTarget >> 16 & 255) * rgbScaleTarget,
            (colorDataTarget >> 8 & 255) * rgbScaleTarget,
            (colorDataTarget & 255) * rgbScaleTarget,
            (colorDataTarget >>> 24) * rgbScaleTarget
        );
        this.targets[i].w = cast colorData.tolerance;
    }
}
}
