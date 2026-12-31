// This file has been completely decompiled.
package level;

import level.DecoTypes.AnimatedLight;
import level.LevelMap;
import level.BiomeDisp;
import light.PointLight;
import shader.CamFog;
import shader.CombineLight;

class DynamicBiomeDisp extends BiomeDisp {
    public var mainBiome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
    public var otherBiome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; };
    public var dynamicLights: Array<{ var kind: String; var light: PointLight; }>;
    public var cachedLightConfs: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var config: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; };
    public var mainDustConf: { var bigDustAlpha: Float; var bigDustColor: Int; var smallDustAlpha: Float; var smallDustColor: Int; };
    public var otherDustConf: { var bigDustAlpha: Float; var bigDustColor: Int; var smallDustAlpha: Float; var smallDustColor: Int; };
    public var mainCamFogConf: { var botAlpha: Float; var botColor: Int; var topAlpha: Float; var topColor: Int; };
    public var otherCamFogConf: { var botAlpha: Float; var botColor: Int; var topAlpha: Float; var topColor: Int; };

    public function new(level: pr.Level, map: LevelMap, mainBiomeKind: String, otherBiomeKind: String, blendConfiguration: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; }, parallaxInfo: Array<DynElem>) {
        this.config = blendConfiguration;
        super(level, map, cast parallaxInfo);
        this.mainBiome = Data.biome.byId.get(mainBiomeKind);
        this.otherBiome = Data.biome.byId.get(otherBiomeKind);
        this.cachedLightConfs = new haxe.ds.StringMap<Dynamic>();
        this.lightConfs = new haxe.ds.ObjectMap<Dynamic,String>();
        this.dynamicLights = ([] : Array<{ var kind: String; var light: PointLight; }>);
    }

    public static function readLightConf(lightKind: String, biomeKind: String): { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } {
        var baseConf: { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; } = Data.lightConf.byId.get(lightKind);
        var baseConfColor: Int = baseConf.color;
        var baseConfIntensity: Dynamic = baseConf.intensity;
        var baseConfIntensity2: Float;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (baseConfIntensity == null) {
            baseConfIntensity2 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(baseConfIntensity);
            switch (typeof2) {
                case TInt, TFloat:
                    baseConfIntensity2 = cast(baseConfIntensity, Float);
                case TBool:
                    baseConfIntensity2 = (cast(baseConfIntensity, Bool) == true ? 1.0 : 0.0);
                case TClass(var19):
                    if (var19 != hl.types.ArrayBase) {
                        if (var19 != String) {
                            baseConfIntensity2 = 0.0;
                        } else {
                            var baseConfIntensity3: String = (baseConfIntensity == null ? null : Std.string(baseConfIntensity));
                            baseConfIntensity2 = cast(Std.parseInt("0x" + baseConfIntensity3.substr(1, 999)), Int);
                        }
                    } else {
                        var baseConfIntensity4: Array<Float>;
                        baseConfIntensity4 = baseConfIntensity;
                        if (baseConfIntensity4.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var baseConfIntensity5: Float;
                                baseConfIntensity5 = baseConfIntensity4[0];
                                var value: Float;
                                if (rangeRng == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float;
                                    seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value2: Float;
                                value2 = baseConfIntensity5 * value;
                                var baseConfIntensity: Float = (Type.typeof(baseConfIntensity4[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                baseConfIntensity2 = baseConfIntensity;
                            } else {
                                baseConfIntensity2 = baseConfIntensity4[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                baseConfIntensity2 = (baseConfIntensity4[0] + baseConfIntensity4[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var baseConfIntensity6: Float;
                                    baseConfIntensity6 = baseConfIntensity4[0];
                                    var rangeUpper: Float = baseConfIntensity4[1];
                                    baseConfIntensity2 = baseConfIntensity6 + Math.random() * (rangeUpper - baseConfIntensity6);
                                } else {
                                    var baseConfIntensity7: Float;
                                    baseConfIntensity7 = baseConfIntensity4[0];
                                    var seed2: Float;
                                    seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    baseConfIntensity2 = baseConfIntensity7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (baseConfIntensity4[1] - baseConfIntensity7);
                                }
                            }
                        }
                    }
                default:
                    baseConfIntensity2 = 0.0;
            }
        }
        var baseConfIntensity8: Null<Float> = baseConfIntensity2;
        var baseConfDecayStart: Dynamic = baseConf.decayStart;
        var baseConfDecayStart2: Float;
        var rangeRng2: libs.Rand = null;
        var rangeDeterministic2: Bool = false;
        if (baseConfDecayStart == null) {
            baseConfDecayStart2 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(baseConfDecayStart);
            switch (typeof3) {
                case TInt, TFloat:
                    baseConfDecayStart2 = cast(baseConfDecayStart, Float);
                case TBool:
                    baseConfDecayStart2 = (cast(baseConfDecayStart, Bool) == true ? 1.0 : 0.0);
                case TClass(var187):
                    if (var187 != hl.types.ArrayBase) {
                        if (var187 != String) {
                            baseConfDecayStart2 = 0.0;
                        } else {
                            var baseConfDecayStart3: String = (baseConfDecayStart == null ? null : Std.string(baseConfDecayStart));
                            baseConfDecayStart2 = cast(Std.parseInt("0x" + baseConfDecayStart3.substr(1, 999)), Int);
                        }
                    } else {
                        var baseConfDecayStart4: Array<Float>;
                        baseConfDecayStart4 = baseConfDecayStart;
                        if (baseConfDecayStart4.length == 1) {
                            if (!rangeDeterministic2 && !Cdb.NO_RANDOM) {
                                var baseConfDecayStart5: Float;
                                baseConfDecayStart5 = baseConfDecayStart4[0];
                                var value4: Float;
                                if (rangeRng2 == null) {
                                    value4 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed3: Float;
                                    seed3 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                    rangeRng2.seed = seed3;
                                    value4 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value5: Float;
                                value5 = baseConfDecayStart5 * value4;
                                var baseConfDecayStart: Float = (Type.typeof(baseConfDecayStart4[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                baseConfDecayStart2 = baseConfDecayStart;
                            } else {
                                baseConfDecayStart2 = baseConfDecayStart4[0];
                            }
                        } else {
                            if (rangeDeterministic2) {
                                baseConfDecayStart2 = (baseConfDecayStart4[0] + baseConfDecayStart4[1]) * 0.5;
                            } else {
                                if (rangeRng2 == null) {
                                    var baseConfDecayStart6: Float;
                                    baseConfDecayStart6 = baseConfDecayStart4[0];
                                    var rangeUpper2: Float = baseConfDecayStart4[1];
                                    baseConfDecayStart2 = baseConfDecayStart6 + Math.random() * (rangeUpper2 - baseConfDecayStart6);
                                } else {
                                    var baseConfDecayStart7: Float;
                                    baseConfDecayStart7 = baseConfDecayStart4[0];
                                    var seed4: Float;
                                    seed4 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                    rangeRng2.seed = seed4;
                                    baseConfDecayStart2 = baseConfDecayStart7 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (baseConfDecayStart4[1] - baseConfDecayStart7);
                                }
                            }
                        }
                    }
                default:
                    baseConfDecayStart2 = 0.0;
            }
        }
        var baseConfDecayPower: Dynamic = baseConf.decayPower;
        var baseConfDecayPower2: Float;
        var rangeRng3: libs.Rand = null;
        var rangeDeterministic3: Bool = false;
        if (baseConfDecayPower == null) {
            baseConfDecayPower2 = 0.0;
        } else {
            var typeof4: Type.ValueType = Type.typeof(baseConfDecayPower);
            switch (typeof4) {
                case TInt, TFloat:
                    baseConfDecayPower2 = cast(baseConfDecayPower, Float);
                case TBool:
                    baseConfDecayPower2 = (cast(baseConfDecayPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var325):
                    if (var325 != hl.types.ArrayBase) {
                        if (var325 != String) {
                            baseConfDecayPower2 = 0.0;
                        } else {
                            var baseConfDecayPower3: String = (baseConfDecayPower == null ? null : Std.string(baseConfDecayPower));
                            baseConfDecayPower2 = cast(Std.parseInt("0x" + baseConfDecayPower3.substr(1, 999)), Int);
                        }
                    } else {
                        var baseConfDecayPower4: Array<Float>;
                        baseConfDecayPower4 = baseConfDecayPower;
                        if (baseConfDecayPower4.length == 1) {
                            if (!rangeDeterministic3 && !Cdb.NO_RANDOM) {
                                var baseConfDecayPower5: Float;
                                baseConfDecayPower5 = baseConfDecayPower4[0];
                                var value7: Float;
                                if (rangeRng3 == null) {
                                    value7 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed5: Float;
                                    seed5 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                    rangeRng3.seed = seed5;
                                    value7 = 0.9 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value8: Float;
                                value8 = baseConfDecayPower5 * value7;
                                var baseConfDecayPower: Float = (Type.typeof(baseConfDecayPower4[0]) == Type.ValueType.TInt ? Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) : value8);
                                baseConfDecayPower2 = baseConfDecayPower;
                            } else {
                                baseConfDecayPower2 = baseConfDecayPower4[0];
                            }
                        } else {
                            if (rangeDeterministic3) {
                                baseConfDecayPower2 = (baseConfDecayPower4[0] + baseConfDecayPower4[1]) * 0.5;
                            } else {
                                if (rangeRng3 == null) {
                                    var baseConfDecayPower6: Float;
                                    baseConfDecayPower6 = baseConfDecayPower4[0];
                                    var rangeUpper3: Float = baseConfDecayPower4[1];
                                    baseConfDecayPower2 = baseConfDecayPower6 + Math.random() * (rangeUpper3 - baseConfDecayPower6);
                                } else {
                                    var baseConfDecayPower7: Float;
                                    baseConfDecayPower7 = baseConfDecayPower4[0];
                                    var seed6: Float;
                                    seed6 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                    rangeRng3.seed = seed6;
                                    baseConfDecayPower2 = baseConfDecayPower7 + ((Std.int(seed6) & 1073741823) : Int) % 10007 / 10007.0 * (baseConfDecayPower4[1] - baseConfDecayPower7);
                                }
                            }
                        }
                    }
                default:
                    baseConfDecayPower2 = 0.0;
            }
        }
        var baseConfRadius: Dynamic = baseConf.radius;
        var baseConfRadius2: Float;
        var rangeRng4: libs.Rand = null;
        var rangeDeterministic4: Bool = false;
        if (baseConfRadius == null) {
            baseConfRadius2 = 0.0;
        } else {
            var typeof5: Type.ValueType = Type.typeof(baseConfRadius);
            switch (typeof5) {
                case TInt, TFloat:
                    baseConfRadius2 = cast(baseConfRadius, Float);
                case TBool:
                    baseConfRadius2 = (cast(baseConfRadius, Bool) == true ? 1.0 : 0.0);
                case TClass(var463):
                    if (var463 != hl.types.ArrayBase) {
                        if (var463 != String) {
                            baseConfRadius2 = 0.0;
                        } else {
                            var baseConfRadius3: String = (baseConfRadius == null ? null : Std.string(baseConfRadius));
                            baseConfRadius2 = cast(Std.parseInt("0x" + baseConfRadius3.substr(1, 999)), Int);
                        }
                    } else {
                        var baseConfRadius4: Array<Float>;
                        baseConfRadius4 = baseConfRadius;
                        if (baseConfRadius4.length == 1) {
                            if (!rangeDeterministic4 && !Cdb.NO_RANDOM) {
                                var baseConfRadiu: Float;
                                baseConfRadiu = baseConfRadius4[0];
                                var value10: Float;
                                if (rangeRng4 == null) {
                                    value10 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed7: Float;
                                    seed7 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                    rangeRng4.seed = seed7;
                                    value10 = 0.9 + ((Std.int(seed7) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value11: Float;
                                value11 = baseConfRadiu * value10;
                                var baseConfRadius: Float = (Type.typeof(baseConfRadius4[0]) == Type.ValueType.TInt ? Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) : value11);
                                baseConfRadius2 = baseConfRadius;
                            } else {
                                baseConfRadius2 = baseConfRadius4[0];
                            }
                        } else {
                            if (rangeDeterministic4) {
                                baseConfRadius2 = (baseConfRadius4[0] + baseConfRadius4[1]) * 0.5;
                            } else {
                                if (rangeRng4 == null) {
                                    var baseConfRadiu2: Float;
                                    baseConfRadiu2 = baseConfRadius4[0];
                                    var rangeUpper4: Float = baseConfRadius4[1];
                                    baseConfRadius2 = baseConfRadiu2 + Math.random() * (rangeUpper4 - baseConfRadiu2);
                                } else {
                                    var baseConfRadiu3: Float;
                                    baseConfRadiu3 = baseConfRadius4[0];
                                    var seed8: Float;
                                    seed8 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                    rangeRng4.seed = seed8;
                                    baseConfRadius2 = baseConfRadiu3 + ((Std.int(seed8) & 1073741823) : Int) % 10007 / 10007.0 * (baseConfRadius4[1] - baseConfRadiu3);
                                }
                            }
                        }
                    }
                default:
                    baseConfRadius2 = 0.0;
            }
        }
        var baseConfRadius5: Null<Float> = baseConfRadius2;
        var baseConfDepth: Dynamic = baseConf.depth;
        var baseConfDepth2: Float;
        var rangeRng5: libs.Rand = null;
        var rangeDeterministic5: Bool = false;
        if (baseConfDepth == null) {
            baseConfDepth2 = 0.0;
        } else {
            var typeof6: Type.ValueType = Type.typeof(baseConfDepth);
            switch (typeof6) {
                case TInt, TFloat:
                    baseConfDepth2 = cast(baseConfDepth, Float);
                case TBool:
                    baseConfDepth2 = (cast(baseConfDepth, Bool) == true ? 1.0 : 0.0);
                case TClass(var601):
                    if (var601 != hl.types.ArrayBase) {
                        if (var601 != String) {
                            baseConfDepth2 = 0.0;
                        } else {
                            var baseConfDepth3: String = (baseConfDepth == null ? null : Std.string(baseConfDepth));
                            baseConfDepth2 = cast(Std.parseInt("0x" + baseConfDepth3.substr(1, 999)), Int);
                        }
                    } else {
                        var baseConfDepth4: Array<Float>;
                        baseConfDepth4 = baseConfDepth;
                        if (baseConfDepth4.length == 1) {
                            if (!rangeDeterministic5 && !Cdb.NO_RANDOM) {
                                var baseConfDepth5: Float;
                                baseConfDepth5 = baseConfDepth4[0];
                                var value13: Float;
                                if (rangeRng5 == null) {
                                    value13 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed9: Float;
                                    seed9 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                    rangeRng5.seed = seed9;
                                    value13 = 0.9 + ((Std.int(seed9) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value14: Float;
                                value14 = baseConfDepth5 * value13;
                                var baseConfDepth: Float = (Type.typeof(baseConfDepth4[0]) == Type.ValueType.TInt ? Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))) : value14);
                                baseConfDepth2 = baseConfDepth;
                            } else {
                                baseConfDepth2 = baseConfDepth4[0];
                            }
                        } else {
                            if (rangeDeterministic5) {
                                baseConfDepth2 = (baseConfDepth4[0] + baseConfDepth4[1]) * 0.5;
                            } else {
                                if (rangeRng5 == null) {
                                    var baseConfDepth6: Float;
                                    baseConfDepth6 = baseConfDepth4[0];
                                    var rangeUpper5: Float = baseConfDepth4[1];
                                    baseConfDepth2 = baseConfDepth6 + Math.random() * (rangeUpper5 - baseConfDepth6);
                                } else {
                                    var baseConfDepth7: Float;
                                    baseConfDepth7 = baseConfDepth4[0];
                                    var seed10: Float;
                                    seed10 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                    rangeRng5.seed = seed10;
                                    baseConfDepth2 = baseConfDepth7 + ((Std.int(seed10) & 1073741823) : Int) % 10007 / 10007.0 * (baseConfDepth4[1] - baseConfDepth7);
                                }
                            }
                        }
                    }
                default:
                    baseConfDepth2 = 0.0;
            }
        }
        var lConf: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = { color: baseConfColor, intensity: baseConfIntensity8, decayStart: baseConfDecayStart2, decayPower: baseConfDecayPower2, radius: baseConfRadius5, depth: baseConfDepth2 };
        var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = Data.biome.byId.get(biomeKind);
        var list: Array<{ var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; }> = ([] : Array<{ var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; }>);
        for (lightColor in biome.lightColors) {
            if (lightColor.conf == lightKind) {
                list.push(lightColor);
            }
        }
        var biomeConf: { var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; } = list[0];
        if (biomeConf != null) {
            lConf.color = biomeConf.color;
            if (biomeConf.intensity != null) {
                lConf.intensity = biomeConf.intensity;
            }
            if (biomeConf.radius != null) {
                lConf.radius = biomeConf.radius;
            }
            if (biomeConf.decayStart != null) {
                lConf.decayStart = cast(biomeConf.decayStart, Float);
            }
            if (biomeConf.decayPower != null) {
                lConf.decayPower = cast(biomeConf.decayPower, Float);
            }
            if (biomeConf.depth != null) {
                lConf.depth = cast(biomeConf.depth, Float);
            }
        }
        return lConf;
    }

    public override function render(): Void {
        super.render();
        this.reloadRenderConf();
    }

    public override function reloadRenderConf(): Void {
        super.reloadRenderConf();
        this.reloadBlends();
    }

    public function reloadBlends(): Void {
        this.reloadLightConfs();
        this.reloadDustConf();
    }

    public function getBlendRatioAt(px: Float, py: Float): Float {
        return 0.0;
    }

    public function getViewportBlendRatio(): Float {
        return this.getBlendRatioAt(this.level.viewport.x, this.level.viewport.y);
    }

    public function updateAmbianceBlends(): Void {
        if (this.config.blendLights) {
            this.updateDynamicLights();
        }
        if (this.config.blendCamFog) {
            this.updateCameraFog();
        }
        if (this.config.blendAmbientFog) {
            this.updateAmbientFog();
        }
        if (this.config.blendAmbient) {
            this.updateAmbientLight();
        }
        if (this.config.blendGroundSmoke) {
            this.updateGroundSmoke();
        }
        if (this.config.blendShadows) {
            this.updateShadows();
        }
    }

    public function readOrCacheLightConf(lightKind: String, biomeKind: String): { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } {
        if ((cast this.cachedLightConfs.get(biomeKind) : haxe.Constraints.IMap<Dynamic, Dynamic>) == null) {
            this.cachedLightConfs.set(biomeKind, (new haxe.ds.StringMap<Dynamic>() : haxe.Constraints.IMap<Dynamic, Dynamic>));
        }
        var conf: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = (cast this.cachedLightConfs.get(biomeKind) : haxe.Constraints.IMap<Dynamic, Dynamic>).get(lightKind);
        if (conf == null) {
            (cast this.cachedLightConfs.get(biomeKind) : haxe.Constraints.IMap<Dynamic, Dynamic>).set(lightKind, DynamicBiomeDisp.readLightConf(lightKind, biomeKind));
        }
        return (cast this.cachedLightConfs.get(biomeKind) : haxe.Constraints.IMap<Dynamic, Dynamic>).get(lightKind);
    }

    public override function applyLightConf(light: PointLight, lightKind: String, radius: Float = -1.0): Void {
        if (!this.config.blendLights) {
            super.applyLightConf(light, lightKind);
            return;
        }
        var baseConf: { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; } = Data.lightConf.byId.get(lightKind);
        var conf: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = this.readOrCacheLightConf(lightKind, this.mainBiome.id);
        var conf2: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = this.readOrCacheLightConf(lightKind, this.otherBiome.id);
        var ratio: Float = this.getBlendRatioAt(light.x, light.y);
        var confColor: Int = conf.color;
        var conf2Color: Int = conf2.color;
        var value: Float = ((confColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((confColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((confColor & 255) : UInt) / (255 : UInt);
        var value4: Float = ((conf2Color >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((conf2Color >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((conf2Color & 255) : UInt) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, ratio));
        light.setColor(Std.int((value + (value4 - value) * min) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min) * 255.0));
        var confIntensity: Float = cast(conf.intensity, Float);
        light.shader.intensity = confIntensity + (cast(conf2.intensity, Float) - confIntensity) * ratio;
        var confDecayStart: Float = conf.decayStart;
        light.shader.decayStart = confDecayStart + (conf2.decayStart - confDecayStart) * ratio;
        var confDecayPower: Float = conf.decayPower;
        light.shader.decayPower = confDecayPower + (conf2.decayPower - confDecayPower) * ratio;
        var confRadius: Float = cast(conf.radius, Float);
        light.set_range(confRadius + (cast(conf2.radius, Float) - confRadius) * ratio);
        var confDepth: Float = conf.depth;
        var value7: Float = (conf2.depth - confDepth) * ratio;
        light.depth = confDepth + value7;
        if (baseConf.disableWallShadows) {
            light.visibilityGroup = 2;
        }
        for (al in this.animatedLights) {
            if (al.light == light) {
                this.animatedLights.remove(al);
                break;
            }
        }
        if (baseConf.animated) {
            this.animatedLights.push(new AnimatedLight(light));
        }
        this.lightConfs.set(light, lightKind);
    }

    public function reloadLightConfs(): Void {
        if (this.lightConfs != null) {
            var light: { function hasNext(): Bool; function next(): PointLight; } = this.lightConfs.keys();
            while (light.hasNext()) {
                var light2: PointLight;
                light2 = light.next();
                var lightConf: String;
                lightConf = this.lightConfs.get(light2);
                this.applyLightConf(light2, lightConf);
            }
        }
    }

    public function updateDynamicLights(): Void {
        for (dl in this.dynamicLights) {
            this.applyLightConf(dl.light, dl.kind);
        }
    }

    public function reloadDustConf(): Void {
        var bigDustAlpha: Float = 0.0;
        var smallDustAlpha: Float = 0.0;
        var bigDustColor: Int = this.biomeFxColor;
        var smallDustColor: Int = this.biomeFxColor;
        if (this.mainBiome.camEffects != null) {
            if (this.mainBiome.camEffects.lensDustBigColor != null) {
                bigDustColor = cast(this.mainBiome.camEffects.lensDustBigColor, Int);
            }
            if (this.mainBiome.camEffects.lensDustBigAlpha != null) {
                bigDustAlpha = cast(this.mainBiome.camEffects.lensDustBigAlpha, Float);
            }
            if (this.mainBiome.camEffects.lensDustSmallColor != null) {
                smallDustColor = cast(this.mainBiome.camEffects.lensDustSmallColor, Int);
            }
            if (this.mainBiome.camEffects.lensDustSmallAlpha != null) {
                smallDustAlpha = cast(this.mainBiome.camEffects.lensDustSmallAlpha, Float);
            }
        }
        this.mainDustConf = { bigDustAlpha: bigDustAlpha, smallDustAlpha: smallDustAlpha, bigDustColor: bigDustColor, smallDustColor: smallDustColor };
        if (this.otherBiome.camEffects != null) {
            if (this.otherBiome.camEffects.lensDustBigColor != null) {
                bigDustColor = cast(this.otherBiome.camEffects.lensDustBigColor, Int);
            }
            if (this.otherBiome.camEffects.lensDustBigAlpha != null) {
                bigDustAlpha = cast(this.otherBiome.camEffects.lensDustBigAlpha, Float);
            }
            if (this.otherBiome.camEffects.lensDustSmallColor != null) {
                smallDustColor = cast(this.otherBiome.camEffects.lensDustSmallColor, Int);
            }
            if (this.otherBiome.camEffects.lensDustSmallAlpha != null) {
                smallDustAlpha = cast(this.otherBiome.camEffects.lensDustSmallAlpha, Float);
            }
        }
        this.otherDustConf = { bigDustAlpha: bigDustAlpha, smallDustAlpha: smallDustAlpha, bigDustColor: bigDustColor, smallDustColor: smallDustColor };
    }

    public override function updateBiomeFx(): Void {
        if (!this.config.blendCamDust) {
            super.updateBiomeFx();
            return;
        }
        if (this.mainDustConf == null || this.otherDustConf == null) {
            this.reloadDustConf();
        }
        var ratio: Float = this.getViewportBlendRatio();
        var mainDustConfBigDustColor: Int = this.mainDustConf.bigDustColor;
        var otherDustConfBigDustColor: Int = this.otherDustConf.bigDustColor;
        var value: Float = ((mainDustConfBigDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainDustConfBigDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainDustConfBigDustColor & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherDustConfBigDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherDustConfBigDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherDustConfBigDustColor & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, ratio));
        var bigDustColor: Int = Std.int((value + (value4 - value) * min2) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min2) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min2) * 255.0);
        var mainDustConfBigDustAlpha: Float = this.mainDustConf.bigDustAlpha;
        var bigDustAlpha: Float = mainDustConfBigDustAlpha + (this.otherDustConf.bigDustAlpha - mainDustConfBigDustAlpha) * ratio;
        var mainDustConfSmallDustColor: Int = this.mainDustConf.smallDustColor;
        var otherDustConfSmallDustColor: Int = this.otherDustConf.smallDustColor;
        var value7: Float = ((mainDustConfSmallDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value8: Float = ((mainDustConfSmallDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value9: Float = ((mainDustConfSmallDustColor & 255) : UInt) / (255 : UInt);
        var value10: Float = ((otherDustConfSmallDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value11: Float = ((otherDustConfSmallDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value12: Float = ((otherDustConfSmallDustColor & 255) : UInt) / (255 : UInt);
        var min3: Float = Math.min(1.0, Math.max(0.0, ratio));
        var smallDustColor: Int = Std.int((value7 + (value10 - value7) * min3) * 255.0) << 16 | Std.int((value8 + (value11 - value8) * min3) * 255.0) << 8 | Std.int((value9 + (value12 - value9) * min3) * 255.0);
        var mainDustConfSmallDustAlpha: Float = this.mainDustConf.smallDustAlpha;
        var smallDustAlpha: Float = mainDustConfSmallDustAlpha + (this.otherDustConf.smallDustAlpha - mainDustConfSmallDustAlpha) * ratio;
        this.level.fx.biomeBase(bigDustColor, bigDustAlpha, smallDustColor, smallDustAlpha);
    }

    public function loadCamFogConf(biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; }): { var botAlpha: Float; var botColor: Int; var topAlpha: Float; var topColor: Int; } {
        var conf: { var botAlpha: Float; var botColor: Int; var topAlpha: Float; var topColor: Int; } = { topColor: this.biomeFxColor, topAlpha: 0.0, botColor: this.biomeFxColor, botAlpha: 0.0 };
        if (biome != null && biome.camEffects != null) {
            if (biome.camEffects.camFogTopColor != null) {
                conf.topColor = cast(biome.camEffects.camFogTopColor, Int);
            }
            if (biome.camEffects.camFogTopAlpha != null) {
                conf.topAlpha = cast(biome.camEffects.camFogTopAlpha, Float);
            }
            if (biome.camEffects.camFogBotColor != null) {
                conf.botColor = cast(biome.camEffects.camFogBotColor, Int);
            }
            if (biome.camEffects.camFogBotAlpha != null) {
                conf.botAlpha = cast(biome.camEffects.camFogBotAlpha, Float);
            }
        }
        return conf;
    }

    public override function loadCamFog(dat: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; }): Void {
        if (!this.config.blendCamFog) {
            super.loadCamFog(dat);
            return;
        }
        if (this.camFog != null) {
            var camFog: h2d.Graphics = this.camFog;
            if (camFog != null && camFog.parent != null) {
                camFog.parent.removeChild(camFog);
            }
            this.camFogShader = null;
        }
        this.mainCamFogConf = this.loadCamFogConf(this.mainBiome);
        this.otherCamFogConf = this.loadCamFogConf(this.otherBiome);
        if (this.mainCamFogConf.topAlpha > 0.0 || this.mainCamFogConf.botAlpha > 0.0 || this.otherCamFogConf.topAlpha > 0.0 || this.otherCamFogConf.botAlpha > 0.0) {
            this.camFog = new h2d.Graphics(null);
            this.camFog.beginFill(16777215);
            this.camFog.drawRect(0.0, 0.0, this.lmap.wid * 24, this.lmap.hei * 24);
            this.camFog.endFill();
            this.camFog.blendMode = h2d.BlendMode.Add;
            this.level.scroller.addChildAt(this.camFog, Const.DP_FOREGROUND_FX);
            var t: h3d.mat.Texture = hxd.Res.rgbCloud.toTexture();
            t.set_wrap(h3d.mat.Data.Wrap.Repeat);
            this.camFogShader = new CamFog(t);
            (cast this.camFog.addShader(this.camFogShader) : CamFog);
            this.updateCameraFog();
        }
    }

    public function updateCameraFog(): Void {
        if (this.camFogShader == null) {
            return;
        }
        var blend: Float = this.getViewportBlendRatio();
        var camFogShaderTopColor__: h3d.Vector = this.camFogShader.topColor;
        var mainCamFogConfTopColor: Int = this.mainCamFogConf.topColor;
        var otherCamFogConfTopColor: Int = this.otherCamFogConf.topColor;
        var value: Float = ((mainCamFogConfTopColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainCamFogConfTopColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainCamFogConfTopColor & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherCamFogConfTopColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherCamFogConfTopColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherCamFogConfTopColor & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, blend));
        var color: Int = Std.int((value + (value4 - value) * min2) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min2) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min2) * 255.0);
        var mainCamFogConfTopAlpha: Float = this.mainCamFogConf.topAlpha;
        var color2: Int = color & 16777215 | Std.int((mainCamFogConfTopAlpha + (this.otherCamFogConf.topAlpha - mainCamFogConfTopAlpha) * blend) * 255.0) << 24;
        camFogShaderTopColor__.x = (color2 >> 16 & 255) / 255.0;
        camFogShaderTopColor__.y = (color2 >> 8 & 255) / 255.0;
        camFogShaderTopColor__.z = (color2 & 255) / 255.0;
        camFogShaderTopColor__.w = (color2 >>> 24) / 255.0;
        var camFogShaderBotColor__: h3d.Vector = this.camFogShader.botColor;
        var mainCamFogConfBotColor: Int = this.mainCamFogConf.botColor;
        var otherCamFogConfBotColor: Int = this.otherCamFogConf.botColor;
        var value7: Float = ((mainCamFogConfBotColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value8: Float = ((mainCamFogConfBotColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value9: Float = ((mainCamFogConfBotColor & 255) : UInt) / (255 : UInt);
        var value10: Float = ((otherCamFogConfBotColor >>> 16 & 255) : UInt) / (255 : UInt);
        var value11: Float = ((otherCamFogConfBotColor >>> 8 & 255) : UInt) / (255 : UInt);
        var value12: Float = ((otherCamFogConfBotColor & 255) : UInt) / (255 : UInt);
        var min3: Float = Math.min(1.0, Math.max(0.0, blend));
        var color3: Int = Std.int((value7 + (value10 - value7) * min3) * 255.0) << 16 | Std.int((value8 + (value11 - value8) * min3) * 255.0) << 8 | Std.int((value9 + (value12 - value9) * min3) * 255.0);
        var mainCamFogConfBotAlpha: Float = this.mainCamFogConf.botAlpha;
        var color4: Int = color3 & 16777215 | Std.int((mainCamFogConfBotAlpha + (this.otherCamFogConf.botAlpha - mainCamFogConfBotAlpha) * blend) * 255.0) << 24;
        camFogShaderBotColor__.x = (color4 >> 16 & 255) / 255.0;
        camFogShaderBotColor__.y = (color4 >> 8 & 255) / 255.0;
        camFogShaderBotColor__.z = (color4 & 255) / 255.0;
        camFogShaderBotColor__.w = (color4 >>> 24) / 255.0;
    }

    public function updateAmbientLight(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeAmbient: Int = this.mainBiome.ambient;
        var otherBiomeAmbient: Int = this.otherBiome.ambient;
        var value: Float = ((mainBiomeAmbient >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainBiomeAmbient >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainBiomeAmbient & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherBiomeAmbient >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherBiomeAmbient >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherBiomeAmbient & 255) : UInt) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var ambientColorLerped: Int = Std.int((value + (value4 - value) * min) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min) * 255.0);
        var mainBiomeAmbientScale: Float = cast(this.mainBiome.ambientScale, Float);
        var ambientScale: Float = mainBiomeAmbientScale + (cast(this.otherBiome.ambientScale, Float) - mainBiomeAmbientScale) * blendRatio;
        var value7: Float = ambientScale / 255.0;
        var x: Float = (ambientColorLerped >> 16 & 255) * value7;
        var y: Float = (ambientColorLerped >> 8 & 255) * value7;
        var z: Float = (ambientColorLerped & 255) * value7;
        var value8: Float = (ambientColorLerped >>> 24) * value7;
        var scrollerAmbientLight: h3d.Vector = this.level.scroller.ambientLight;
        scrollerAmbientLight.x = x;
        scrollerAmbientLight.y = y;
        scrollerAmbientLight.z = z;
        scrollerAmbientLight.w = ambientScale;
    }

    public function updateShadows(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeCelShadow: Int = this.mainBiome.celShadow;
        var otherBiomeCelShadow: Int = this.otherBiome.celShadow;
        var value: Float = ((mainBiomeCelShadow >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainBiomeCelShadow >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainBiomeCelShadow & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherBiomeCelShadow >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherBiomeCelShadow >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherBiomeCelShadow & 255) : UInt) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var value7: Float = value + (value4 - value) * min;
        var value8: Float = value2 + (value5 - value2) * min;
        var value9: Float = value3 + (value6 - value3) * min;
        var shadowColorBlend: Int = Std.int(value7 * 255.0) << 16 | Std.int(value8 * 255.0) << 8 | Std.int(value9 * 255.0);
        var scrollerShadowColor: h3d.Vector = this.level.scroller.shadowColor;
        var n: Int = -16777216 | shadowColorBlend;
        scrollerShadowColor.x = ((-16777216 | shadowColorBlend) >> 16 & 255) / 255.0;
        scrollerShadowColor.y = (n >> 8 & 255) / 255.0;
        scrollerShadowColor.z = (n & 255) / 255.0;
        scrollerShadowColor.w = (n >>> 24) / 255.0;
    }

    public function updateAmbientFog(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeFogScale: Float = this.mainBiome.fogScale;
        this.level.scroller.fogFactor = mainBiomeFogScale + (this.otherBiome.fogScale - mainBiomeFogScale) * blendRatio;
        var mainBiomeFog: UInt = this.mainBiome.fog;
        var otherBiomeFog: UInt = this.otherBiome.fog;
        var value: Float = (mainBiomeFog >>> 16 & 255) / (255 : UInt);
        var value2: Float = (mainBiomeFog >>> 8 & 255) / (255 : UInt);
        var value3: Float = (mainBiomeFog & 255) / (255 : UInt);
        var value4: Float = (otherBiomeFog >>> 16 & 255) / (255 : UInt);
        var value5: Float = (otherBiomeFog >>> 8 & 255) / (255 : UInt);
        var value6: Float = (otherBiomeFog & 255) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var rtMix0 = (value + (value4 - value) * min);
        var rtMix1 = (value2 + (value5 - value2) * min);
        var rtMix2 = (value3 + (value6 - value3) * min);
        var rtScale0 = rtMix0 * 255.0;
        var rtScale1 = rtMix1 * 255.0;
        var rtScale2 = rtMix2 * 255.0;
        var fogColorBlend: Int = Std.int(rtScale0) << 16 | Std.int(rtScale1) << 8 | Std.int(rtScale2);
        var scrollerFogColor: h3d.Vector = this.level.scroller.fogColor;
        var n: Int = -16777216 | fogColorBlend;
        scrollerFogColor.x = (n >> 16 & 255) / 255.0;
        scrollerFogColor.y = (n >> 8 & 255) / 255.0;
        scrollerFogColor.z = (n & 255) / 255.0;
        scrollerFogColor.w = (n >>> 24) / 255.0;
        var fogColor__2: h3d.Vector = RecoveredField.read(this.level.scroller.lightCombine.shader, (null : CombineLight)).fogColor;
        var scrollerFogColor2: h3d.Vector = this.level.scroller.fogColor;
        fogColor__2.x = scrollerFogColor2.x;
        fogColor__2.y = scrollerFogColor2.y;
        fogColor__2.z = scrollerFogColor2.z;
        fogColor__2.w = scrollerFogColor2.w;
    }

    public function updateGroundSmoke(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeSmoke: Int = this.mainBiome.smoke;
        var otherBiomeSmoke: Int = this.otherBiome.smoke;
        var value: Float = ((mainBiomeSmoke >>> 16 & 255) : UInt) / (255 : UInt);
        var value2: Float = ((mainBiomeSmoke >>> 8 & 255) : UInt) / (255 : UInt);
        var value3: Float = ((mainBiomeSmoke & 255) : UInt) / (255 : UInt);
        var value4: Float = ((otherBiomeSmoke >>> 16 & 255) : UInt) / (255 : UInt);
        var value5: Float = ((otherBiomeSmoke >>> 8 & 255) : UInt) / (255 : UInt);
        var value6: Float = ((otherBiomeSmoke & 255) : UInt) / (255 : UInt);
        var min: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var smokeColorLerped: Int = Std.int((value + (value4 - value) * min) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min) * 255.0);
        var n: Int = -16777216 | smokeColorLerped;
        this.smokeColor = new h3d.Vector((n >> 16 & 255) * 0.00392156862745098, (n >> 8 & 255) * 0.00392156862745098, (n & 255) * 0.00392156862745098, (n >>> 24) * 0.00392156862745098);
        var tgSmokeColor: h3d.Vector = this.tgSmoke.color;
        var smokeColor: h3d.Vector = this.smokeColor;
        tgSmokeColor.x = smokeColor.x;
        tgSmokeColor.y = smokeColor.y;
        tgSmokeColor.z = smokeColor.z;
        tgSmokeColor.w = smokeColor.w;
    }
}
