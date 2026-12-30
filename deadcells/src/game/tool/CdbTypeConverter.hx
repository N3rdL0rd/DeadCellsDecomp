// This file has been completely decompiled.
package tool;

class CdbTypeConverter {
    public static function getColorSwapData(mobInfo: Rows.MobRow): Array<{ var source: Int; var target: Int; @:optional var tolerance: Null<Float>; }> {
        var colorsData: Array<{ var source: Int; var target: Int; @:optional var tolerance: Null<Float>; }> = ([] : Array<{ var source: Int; var target: Int; @:optional var tolerance: Null<Float>; }>);
        if (mobInfo.colorSwaps != null) {
            for (i in 0...mobInfo.colorSwaps.length) {
                var colorSwapData: { var source: Int; var target: Int; var tolerance: Float; };
                colorSwapData = (cast mobInfo.colorSwaps : Array<{ var source: Int; var target: Int; var tolerance: Float; }>)[i];
                colorsData.push({ source: colorSwapData.source, target: colorSwapData.target, tolerance: colorSwapData.tolerance });
            }
        }
        return colorsData;
    }

    public static function getGlowData(info: Dynamic): Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> {
	var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
	try {
		if (info.glowData != null) {
			for (i in 0...cast(info.glowData.length, Int)) {
				var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Dynamic; @:optional var animationSpeed: Null<Float>; var glowInner: Int; @:optional var glowKey: Null<Int>; @:optional var glowOuter: Null<Int>; var isAnimated: Bool; @:optional var power: Null<Float>; } = (info.glowData : Array<Dynamic>)[i];
				var animationTextureMask: h3d.mat.Texture = null;
				if (glowData.isAnimated) {
					var noiseTexture = tool.CdbTypeConverter.convertNoiseTextureEnum(glowData.animationMask);
					animationTextureMask = Assets.getNoiseTexture(noiseTexture);
				}
				colorsData.push({ key: glowData.glowKey, inner: glowData.glowInner, outer: glowData.glowOuter, power: glowData.power, animationTextureMask: animationTextureMask, animationSpeed: glowData.animationSpeed, animationIntensity: glowData.animationIntensity });
			}
		}
	} catch (e:Dynamic) {
		tool.log.LogUtils.logError("Trying to extract glow infos from incompatible data type : " + Std.string(Type.getClass(info)) + ".", { fileName: "src/tool/CdbTypeConverter.hx", lineNumber: 47, className: "tool.CdbTypeConverter", methodName: "getGlowData" });
	}
	return colorsData;
}

    public static function convertNoiseTextureEnum(dataEnum: Dynamic): NoiseTexture {
        if (cast(dataEnum, Float) != (cast 0) && cast(dataEnum, Float) != (cast 0)) {
            if (cast(dataEnum, Float) != (cast 1) && cast(dataEnum, Float) != (cast 1)) {
                if (cast(dataEnum, Float) != (cast 2) && cast(dataEnum, Float) != (cast 2)) {
                    if (cast(dataEnum, Float) != (cast 3) && cast(dataEnum, Float) != (cast 3)) {
                        if (cast(dataEnum, Float) != (cast 4) && cast(dataEnum, Float) != (cast 4)) {
                            return NoiseTexture.RgbCloud;
                        }
                        return NoiseTexture.DarknessScreenEffect;
                    }
                    return NoiseTexture.DarknessCloud;
                }
                return NoiseTexture.RgbNoise;
            } else {
                return NoiseTexture.RgbCloud;
            }
        } else {
            return NoiseTexture.PerlinNoise;
        }
    }
}
