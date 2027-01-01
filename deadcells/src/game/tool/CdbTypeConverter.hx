// This file has been completely decompiled.
package tool;

import shader.ColorSwapping.ColorSwapEntry;
import shader.GlowKey.GlowKeyParams;

typedef ColorSwapData = {
    var source: Int;
    var target: Int;
    var tolerance: Float;
}

typedef CdbGlowData = {
    @:optional var animationIntensity: Null<Float>;
    @:optional var animationMask: Dynamic;
    @:optional var animationSpeed: Null<Float>;
    var glowInner: Int;
    @:optional var glowKey: Null<Int>;
    @:optional var glowOuter: Null<Int>;
    var isAnimated: Bool;
    @:optional var power: Null<Float>;
}

class CdbTypeConverter {
    public static function getColorSwapData(mobInfo: Data.Mob): Array<ColorSwapEntry> {
        var colorsData: Array<ColorSwapEntry> = ([] : Array<ColorSwapEntry>);
        if (mobInfo.colorSwaps != null) {
            for (i in 0...mobInfo.colorSwaps.length) {
                var colorSwapData: ColorSwapData = (cast mobInfo.colorSwaps : Array<ColorSwapData>)[i];
                colorsData.push({ source: colorSwapData.source, target: colorSwapData.target, tolerance: colorSwapData.tolerance });
            }
        }
        return colorsData;
    }

    public static function getGlowData(info: Dynamic): Array<GlowKeyParams> {
	var colorsData: Array<GlowKeyParams> = ([] : Array<GlowKeyParams>);
	try {
		if (info.glowData != null) {
			for (i in 0...cast(info.glowData.length, Int)) {
				var glowData: CdbGlowData = (info.glowData : Array<Dynamic>)[i];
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
