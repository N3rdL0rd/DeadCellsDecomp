// This file has been completely decompiled.
package tool;

class CdbTypeConverter {
    public static function getColorSwapData(mobInfo: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }): Array<{ var source: Int; var target: Int; @:optional var tolerance: Null<Float>; }> {
        var colorsData: Array<{ var source: Int; var target: Int; @:optional var tolerance: Null<Float>; }> = ([] : Array<{ var source: Int; var target: Int; @:optional var tolerance: Null<Float>; }>);
        if (mobInfo.colorSwaps != null) {
            var colorSwapsLength: Int = mobInfo.colorSwaps.length;
            for (i in 0...colorSwapsLength) {
                var colorSwapData: { var source: Int; var target: Int; var tolerance: Float; };
                colorSwapData = mobInfo.colorSwaps[i];
                colorsData.push({ source: colorSwapData.source, target: colorSwapData.target, tolerance: colorSwapData.tolerance });
            }
        }
        return colorsData;
    }

    public static function getGlowData(info: Dynamic): Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> {
        var var7: Int = 0;
        var var10: Array<Dynamic> = null;
        var glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationMask: Dynamic; @:optional var animationSpeed: Null<Float>; var glowInner: Int; @:optional var glowKey: Null<Int>; @:optional var glowOuter: Null<Int>; var isAnimated: Bool; @:optional var power: Null<Float>; } = null;
        var animationTextureMask: h3d.mat.Texture = cast null;
        var noiseTexture: NoiseTexture = cast null;
        var glowDataGlowKey: Null<Int> = null;
        var var16: { @:optional var animationIntensity: Null<Float>; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = null;
        var glowDataGlowInner: Int = 0;
        var glowDataGlowOuter: Null<Int> = null;
        var glowDataPower: Null<Float> = null;
        var glowDataAnimationSpeed: Null<Float> = null;
        var glowDataAnimationIntensity: Null<Float> = null;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = ([] : Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>);
        try {
            var var6: Dynamic = (info : Dynamic).glowData;
            if (var6 != null) {
                var6 = ((info : Dynamic).glowData : Dynamic).length;
                var7 = cast(var6, Int);
                for (i in 0...var7) {
                    var6 = (info : Dynamic).glowData;
                    var10 = var6;
                    var6 = var10[i];
                    glowData = var6;
                    animationTextureMask = null;
                    if (glowData.isAnimated) {
                        var6 = glowData.animationMask;
                        noiseTexture = tool.CdbTypeConverter.convertNoiseTextureEnum(var6);
                        animationTextureMask = Assets.getNoiseTexture(noiseTexture);
                    }
                    glowDataGlowKey = glowData.glowKey;
                    var16 = cast {};
                    var16.key = glowData.glowKey;
                    glowDataGlowInner = glowData.glowInner;
                    var16.inner = glowData.glowInner;
                    glowDataGlowOuter = glowData.glowOuter;
                    var16.outer = glowData.glowOuter;
                    glowDataPower = glowData.power;
                    var16.power = glowData.power;
                    var16.animationTextureMask = animationTextureMask;
                    glowDataAnimationSpeed = glowData.animationSpeed;
                    var16.animationSpeed = glowData.animationSpeed;
                    glowDataAnimationIntensity = glowData.animationIntensity;
                    var16.animationIntensity = glowData.animationIntensity;
                    colorsData.push(cast var16);
                    continue;
                }
            }
        } catch (var6:Dynamic) {
            tool.log.LogUtils.logError("Trying to extract glow infos from incompatible data type : " + Std.string(Type.getClass(info)) + ".", cast { fileName: "src/tool/CdbTypeConverter.hx", lineNumber: 47, className: "tool.CdbTypeConverter", methodName: "getGlowData" });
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
