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

    public function new(level_: pr.Level, map: LevelMap, mainBiomeKind: String, otherBiomeKind: String, blendConfiguration: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; }, parallaxInfo: Array<DynElem>) {
        this.config = blendConfiguration;
        super(level_, map, cast parallaxInfo);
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
        var var12: Float;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (baseConfIntensity == null) {
            var12 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(baseConfIntensity);
            switch (typeof2) {
                case TInt, TFloat:
                    var12 = cast(baseConfIntensity, Float);
                case TBool:
                    var12 = (cast(baseConfIntensity, Bool) == true ? 1.0 : 0.0);
                case TClass(var19):
                    if (var19 != hl.types.ArrayBase) {
                        if (var19 != String) {
                            var12 = 0.0;
                        } else {
                            var var35: String = (baseConfIntensity == null ? null : Std.string(baseConfIntensity));
                            var12 = cast(Std.parseInt("0x" + var35.substr(1, 999)), Int);
                        }
                    } else {
                        var var22: Array<Float>;
                        var22 = baseConfIntensity;
                        if (var22.length == 1) {
                            if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                var var75: Float;
                                var75 = var22[0];
                                var var27: Float;
                                if (rangeRng == null) {
                                    var27 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var85: Float;
                                    var85 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var85;
                                    var27 = 0.9 + ((Std.int(var85) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var97: Float;
                                var97 = var75 * var27;
                                var var110: Float = (Type.typeof(var22[0]) == Type.ValueType.TInt ? Std.int((var97 > 0.0 ? var97 + 0.5 : (var97 < 0.0 ? var97 - 0.5 : 0.0))) : var97);
                                var12 = var110;
                            } else {
                                var12 = var22[0];
                            }
                        } else {
                            if (rangeDeterministic) {
                                var12 = (var22[0] + var22[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var var128: Float;
                                    var128 = var22[0];
                                    var rangeUpper: Float = var22[1];
                                    var12 = var128 + Math.random() * (rangeUpper - var128);
                                } else {
                                    var var144: Float;
                                    var144 = var22[0];
                                    var var152: Float;
                                    var152 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = var152;
                                    var12 = var144 + ((Std.int(var152) & 1073741823) : Int) % 10007 / 10007.0 * (var22[1] - var144);
                                }
                            }
                        }
                    }
                default:
                    var12 = 0.0;
            }
        }
        var var36: Null<Float> = var12;
        var baseConfDecayStart: Dynamic = baseConf.decayStart;
        var var180: Float;
        var rangeRng2: libs.Rand = null;
        var rangeDeterministic2: Bool = false;
        if (baseConfDecayStart == null) {
            var180 = 0.0;
        } else {
            var typeof3: Type.ValueType = Type.typeof(baseConfDecayStart);
            switch (typeof3) {
                case TInt, TFloat:
                    var180 = cast(baseConfDecayStart, Float);
                case TBool:
                    var180 = (cast(baseConfDecayStart, Bool) == true ? 1.0 : 0.0);
                case TClass(var187):
                    if (var187 != hl.types.ArrayBase) {
                        if (var187 != String) {
                            var180 = 0.0;
                        } else {
                            var var306: String = (baseConfDecayStart == null ? null : Std.string(baseConfDecayStart));
                            var180 = cast(Std.parseInt("0x" + var306.substr(1, 999)), Int);
                        }
                    } else {
                        var var191: Array<Float>;
                        var191 = baseConfDecayStart;
                        if (var191.length == 1) {
                            if (!rangeDeterministic2 && !Cdb.NO_RANDOM) {
                                var var204: Float;
                                var204 = var191[0];
                                var var213: Float;
                                if (rangeRng2 == null) {
                                    var213 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var218: Float;
                                    var218 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                    rangeRng2.seed = var218;
                                    var213 = 0.9 + ((Std.int(var218) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var230: Float;
                                var230 = var204 * var213;
                                var var245: Float = (Type.typeof(var191[0]) == Type.ValueType.TInt ? Std.int((var230 > 0.0 ? var230 + 0.5 : (var230 < 0.0 ? var230 - 0.5 : 0.0))) : var230);
                                var180 = var245;
                            } else {
                                var180 = var191[0];
                            }
                        } else {
                            if (rangeDeterministic2) {
                                var180 = (var191[0] + var191[1]) * 0.5;
                            } else {
                                if (rangeRng2 == null) {
                                    var var263: Float;
                                    var263 = var191[0];
                                    var rangeUpper2: Float = var191[1];
                                    var180 = var263 + Math.random() * (rangeUpper2 - var263);
                                } else {
                                    var var279: Float;
                                    var279 = var191[0];
                                    var var287: Float;
                                    var287 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                    rangeRng2.seed = var287;
                                    var180 = var279 + ((Std.int(var287) & 1073741823) : Int) % 10007 / 10007.0 * (var191[1] - var279);
                                }
                            }
                        }
                    }
                default:
                    var180 = 0.0;
            }
        }
        var baseConfDecayPower: Dynamic = baseConf.decayPower;
        var var318: Float;
        var rangeRng3: libs.Rand = null;
        var rangeDeterministic3: Bool = false;
        if (baseConfDecayPower == null) {
            var318 = 0.0;
        } else {
            var typeof4: Type.ValueType = Type.typeof(baseConfDecayPower);
            switch (typeof4) {
                case TInt, TFloat:
                    var318 = cast(baseConfDecayPower, Float);
                case TBool:
                    var318 = (cast(baseConfDecayPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var325):
                    if (var325 != hl.types.ArrayBase) {
                        if (var325 != String) {
                            var318 = 0.0;
                        } else {
                            var var444: String = (baseConfDecayPower == null ? null : Std.string(baseConfDecayPower));
                            var318 = cast(Std.parseInt("0x" + var444.substr(1, 999)), Int);
                        }
                    } else {
                        var var329: Array<Float>;
                        var329 = baseConfDecayPower;
                        if (var329.length == 1) {
                            if (!rangeDeterministic3 && !Cdb.NO_RANDOM) {
                                var var342: Float;
                                var342 = var329[0];
                                var var351: Float;
                                if (rangeRng3 == null) {
                                    var351 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var356: Float;
                                    var356 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                    rangeRng3.seed = var356;
                                    var351 = 0.9 + ((Std.int(var356) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var368: Float;
                                var368 = var342 * var351;
                                var var383: Float = (Type.typeof(var329[0]) == Type.ValueType.TInt ? Std.int((var368 > 0.0 ? var368 + 0.5 : (var368 < 0.0 ? var368 - 0.5 : 0.0))) : var368);
                                var318 = var383;
                            } else {
                                var318 = var329[0];
                            }
                        } else {
                            if (rangeDeterministic3) {
                                var318 = (var329[0] + var329[1]) * 0.5;
                            } else {
                                if (rangeRng3 == null) {
                                    var var401: Float;
                                    var401 = var329[0];
                                    var rangeUpper3: Float = var329[1];
                                    var318 = var401 + Math.random() * (rangeUpper3 - var401);
                                } else {
                                    var var417: Float;
                                    var417 = var329[0];
                                    var var425: Float;
                                    var425 = (rangeRng3.seed * 16807.0) % 2147483647.0;
                                    rangeRng3.seed = var425;
                                    var318 = var417 + ((Std.int(var425) & 1073741823) : Int) % 10007 / 10007.0 * (var329[1] - var417);
                                }
                            }
                        }
                    }
                default:
                    var318 = 0.0;
            }
        }
        var baseConfRadius: Dynamic = baseConf.radius;
        var var456: Float;
        var rangeRng4: libs.Rand = null;
        var rangeDeterministic4: Bool = false;
        if (baseConfRadius == null) {
            var456 = 0.0;
        } else {
            var typeof5: Type.ValueType = Type.typeof(baseConfRadius);
            switch (typeof5) {
                case TInt, TFloat:
                    var456 = cast(baseConfRadius, Float);
                case TBool:
                    var456 = (cast(baseConfRadius, Bool) == true ? 1.0 : 0.0);
                case TClass(var463):
                    if (var463 != hl.types.ArrayBase) {
                        if (var463 != String) {
                            var456 = 0.0;
                        } else {
                            var var582: String = (baseConfRadius == null ? null : Std.string(baseConfRadius));
                            var456 = cast(Std.parseInt("0x" + var582.substr(1, 999)), Int);
                        }
                    } else {
                        var var467: Array<Float>;
                        var467 = baseConfRadius;
                        if (var467.length == 1) {
                            if (!rangeDeterministic4 && !Cdb.NO_RANDOM) {
                                var var480: Float;
                                var480 = var467[0];
                                var var489: Float;
                                if (rangeRng4 == null) {
                                    var489 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var494: Float;
                                    var494 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                    rangeRng4.seed = var494;
                                    var489 = 0.9 + ((Std.int(var494) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var506: Float;
                                var506 = var480 * var489;
                                var var521: Float = (Type.typeof(var467[0]) == Type.ValueType.TInt ? Std.int((var506 > 0.0 ? var506 + 0.5 : (var506 < 0.0 ? var506 - 0.5 : 0.0))) : var506);
                                var456 = var521;
                            } else {
                                var456 = var467[0];
                            }
                        } else {
                            if (rangeDeterministic4) {
                                var456 = (var467[0] + var467[1]) * 0.5;
                            } else {
                                if (rangeRng4 == null) {
                                    var var539: Float;
                                    var539 = var467[0];
                                    var rangeUpper4: Float = var467[1];
                                    var456 = var539 + Math.random() * (rangeUpper4 - var539);
                                } else {
                                    var var555: Float;
                                    var555 = var467[0];
                                    var var563: Float;
                                    var563 = (rangeRng4.seed * 16807.0) % 2147483647.0;
                                    rangeRng4.seed = var563;
                                    var456 = var555 + ((Std.int(var563) & 1073741823) : Int) % 10007 / 10007.0 * (var467[1] - var555);
                                }
                            }
                        }
                    }
                default:
                    var456 = 0.0;
            }
        }
        var var48: Null<Float> = var456;
        var baseConfDepth: Dynamic = baseConf.depth;
        var var594: Float;
        var rangeRng5: libs.Rand = null;
        var rangeDeterministic5: Bool = false;
        if (baseConfDepth == null) {
            var594 = 0.0;
        } else {
            var typeof6: Type.ValueType = Type.typeof(baseConfDepth);
            switch (typeof6) {
                case TInt, TFloat:
                    var594 = cast(baseConfDepth, Float);
                case TBool:
                    var594 = (cast(baseConfDepth, Bool) == true ? 1.0 : 0.0);
                case TClass(var601):
                    if (var601 != hl.types.ArrayBase) {
                        if (var601 != String) {
                            var594 = 0.0;
                        } else {
                            var var720: String = (baseConfDepth == null ? null : Std.string(baseConfDepth));
                            var594 = cast(Std.parseInt("0x" + var720.substr(1, 999)), Int);
                        }
                    } else {
                        var var605: Array<Float>;
                        var605 = baseConfDepth;
                        if (var605.length == 1) {
                            if (!rangeDeterministic5 && !Cdb.NO_RANDOM) {
                                var var618: Float;
                                var618 = var605[0];
                                var var627: Float;
                                if (rangeRng5 == null) {
                                    var627 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var632: Float;
                                    var632 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                    rangeRng5.seed = var632;
                                    var627 = 0.9 + ((Std.int(var632) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var644: Float;
                                var644 = var618 * var627;
                                var var659: Float = (Type.typeof(var605[0]) == Type.ValueType.TInt ? Std.int((var644 > 0.0 ? var644 + 0.5 : (var644 < 0.0 ? var644 - 0.5 : 0.0))) : var644);
                                var594 = var659;
                            } else {
                                var594 = var605[0];
                            }
                        } else {
                            if (rangeDeterministic5) {
                                var594 = (var605[0] + var605[1]) * 0.5;
                            } else {
                                if (rangeRng5 == null) {
                                    var var677: Float;
                                    var677 = var605[0];
                                    var rangeUpper5: Float = var605[1];
                                    var594 = var677 + Math.random() * (rangeUpper5 - var677);
                                } else {
                                    var var693: Float;
                                    var693 = var605[0];
                                    var var701: Float;
                                    var701 = (rangeRng5.seed * 16807.0) % 2147483647.0;
                                    rangeRng5.seed = var701;
                                    var594 = var693 + ((Std.int(var701) & 1073741823) : Int) % 10007 / 10007.0 * (var605[1] - var693);
                                }
                            }
                        }
                    }
                default:
                    var594 = 0.0;
            }
        }
        var lConf: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = { color: baseConfColor, intensity: var36, decayStart: var180, decayPower: var318, radius: var48, depth: var594 };
        var biome: { var ambient: Int; @:optional var ambientScale: Null<Float>; @:optional var atlasName: String; @:optional var camEffects: { @:optional var ambianceChangeBufferSize: Null<Float>; @:optional var camFogBotAlpha: Null<Float>; @:optional var camFogBotColor: Null<Int>; @:optional var camFogTopAlpha: Null<Float>; @:optional var camFogTopColor: Null<Int>; @:optional var lensDustBigAlpha: Null<Float>; @:optional var lensDustBigColor: Null<Int>; @:optional var lensDustSmallAlpha: Null<Float>; @:optional var lensDustSmallColor: Null<Int>; }; var celShadow: Int; @:optional var cloud: Null<Int>; @:optional var commonAtlas: Null<Int>; var floorJunkDensity: Float; var floorStamps: Float; var fog: Int; var fogScale: Float; @:optional var glowData: Array<DynElem>; @:optional var id: String; @:optional var lavaBg: Null<Int>; @:optional var lavaSurface: Null<Int>; @:optional var layers: Array<DynElem>; @:optional var lightColors: Array<{ var color: Int; var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; var intensity: Dynamic; var radius: Dynamic; }>; var oneWayOpaque: Bool; @:optional var reverbKind: Null<Int>; @:optional var reverbMix: Null<Float>; @:optional var scatterConf: String; var smoke: Int; @:optional var smokeShader: { @:optional var alpha: Null<Float>; @:optional var contrib: Null<Float>; @:optional var mode: Null<Int>; @:optional var power: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; }; @:optional var uiProps: { var alphaBlack: Float; var alphaBlue: Float; var alphaGradientBot: Float; }; var vegetation: Float; var vegetationRandScale: Bool; var wallJunkDensity: Float; var water: Int; @:optional var waterLight: Null<Int>; } = Data.biome.byId.get(biomeKind);
        var var55: Array<{ var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; }> = ([] : Array<{ var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; }>);
        for (var60 in biome.lightColors) {
            if (var60.conf == lightKind) {
                var55.push(var60);
            }
        }
        var biomeConf: { var color: Int; @:optional var conf: String; @:optional var decayPower: Null<Float>; @:optional var decayStart: Null<Float>; @:optional var depth: Null<Float>; @:optional var intensity: Dynamic; @:optional var radius: Dynamic; } = var55[0];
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

    public override function applyLightConf(light_: PointLight, lightKind: String, radius: Float = -1.0): Void {
        if (!this.config.blendLights) {
            super.applyLightConf(light_, lightKind);
            return;
        }
        var baseConf: { var animated: Bool; var color: Int; var decayPower: Dynamic; var decayStart: Dynamic; var depth: Dynamic; var disableWallShadows: Bool; var intensity: Dynamic; var name: String; var radius: Dynamic; } = Data.lightConf.byId.get(lightKind);
        var conf: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = this.readOrCacheLightConf(lightKind, this.mainBiome.id);
        var conf2: { var color: Int; var decayPower: Float; var decayStart: Float; var depth: Float; @:optional var intensity: Null<Float>; @:optional var radius: Null<Float>; } = this.readOrCacheLightConf(lightKind, this.otherBiome.id);
        var ratio: Float = this.getBlendRatioAt(light_.x, light_.y);
        var confColor: Int = conf.color;
        var conf2Color: Int = conf2.color;
        var var54: Float = ((confColor >>> 16 & 255) : UInt) / (255 : UInt);
        var var61: Float = ((confColor >>> 8 & 255) : UInt) / (255 : UInt);
        var var66: Float = ((confColor & 255) : UInt) / (255 : UInt);
        var var73: Float = ((conf2Color >>> 16 & 255) : UInt) / (255 : UInt);
        var var80: Float = ((conf2Color >>> 8 & 255) : UInt) / (255 : UInt);
        var var85: Float = ((conf2Color & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, ratio));
        light_.setColor(Std.int((var54 + (var73 - var54) * min2) * 255.0) << 16 | Std.int((var61 + (var80 - var61) * min2) * 255.0) << 8 | Std.int((var66 + (var85 - var66) * min2) * 255.0));
        var confIntensity: Float = cast(conf.intensity, Float);
        light_.shader.intensity__ = confIntensity + (cast(conf2.intensity, Float) - confIntensity) * ratio;
        var confDecayStart: Float = conf.decayStart;
        light_.shader.decayStart__ = confDecayStart + (conf2.decayStart - confDecayStart) * ratio;
        var confDecayPower: Float = conf.decayPower;
        light_.shader.decayPower__ = confDecayPower + (conf2.decayPower - confDecayPower) * ratio;
        var confRadius: Float = cast(conf.radius, Float);
        light_.set_range(confRadius + (cast(conf2.radius, Float) - confRadius) * ratio);
        var confDepth: Float = conf.depth;
        var var134: Float = (conf2.depth - confDepth) * ratio;
        light_.depth = confDepth + var134;
        if (baseConf.disableWallShadows) {
            light_.visibilityGroup = 2;
        }
        for (al in this.animatedLights) {
            if (al.light == light_) {
                this.animatedLights.remove(al);
                break;
            }
        }
        if (baseConf.animated) {
            this.animatedLights.push(new AnimatedLight(light_));
        }
        this.lightConfs.set(light_, lightKind);
    }

    public function reloadLightConfs(): Void {
        if (this.lightConfs != null) {
            var light_: { function hasNext(): Bool; function next(): PointLight; } = this.lightConfs.keys();
            while (light_.hasNext()) {
                var light_1: PointLight;
                light_1 = light_.next();
                var get2: String;
                get2 = this.lightConfs.get(light_1);
                this.applyLightConf(light_1, get2);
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
        var var54: Float = ((mainDustConfBigDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var var61: Float = ((mainDustConfBigDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var var66: Float = ((mainDustConfBigDustColor & 255) : UInt) / (255 : UInt);
        var var73: Float = ((otherDustConfBigDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var var80: Float = ((otherDustConfBigDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var var85: Float = ((otherDustConfBigDustColor & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, ratio));
        var bigDustColor: Int = Std.int((var54 + (var73 - var54) * min2) * 255.0) << 16 | Std.int((var61 + (var80 - var61) * min2) * 255.0) << 8 | Std.int((var66 + (var85 - var66) * min2) * 255.0);
        var mainDustConfBigDustAlpha: Float = this.mainDustConf.bigDustAlpha;
        var bigDustAlpha: Float = mainDustConfBigDustAlpha + (this.otherDustConf.bigDustAlpha - mainDustConfBigDustAlpha) * ratio;
        var mainDustConfSmallDustColor: Int = this.mainDustConf.smallDustColor;
        var otherDustConfSmallDustColor: Int = this.otherDustConf.smallDustColor;
        var var117: Float = ((mainDustConfSmallDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var var124: Float = ((mainDustConfSmallDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var var129: Float = ((mainDustConfSmallDustColor & 255) : UInt) / (255 : UInt);
        var var136: Float = ((otherDustConfSmallDustColor >>> 16 & 255) : UInt) / (255 : UInt);
        var var143: Float = ((otherDustConfSmallDustColor >>> 8 & 255) : UInt) / (255 : UInt);
        var var148: Float = ((otherDustConfSmallDustColor & 255) : UInt) / (255 : UInt);
        var min3: Float = Math.min(1.0, Math.max(0.0, ratio));
        var smallDustColor: Int = Std.int((var117 + (var136 - var117) * min3) * 255.0) << 16 | Std.int((var124 + (var143 - var124) * min3) * 255.0) << 8 | Std.int((var129 + (var148 - var129) * min3) * 255.0);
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
            var camFog2: h2d.Graphics = this.camFog;
            if (camFog2 != null && camFog2.parent != null) {
                camFog2.parent.removeChild(camFog2);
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
            var t: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
            t.set_wrap(h3d.mat.Wrap.Repeat);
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
        var camFogShaderTopColor__: h3d.Vector = this.camFogShader.topColor__;
        var mainCamFogConfTopColor: Int = this.mainCamFogConf.topColor;
        var otherCamFogConfTopColor: Int = this.otherCamFogConf.topColor;
        var var34: Float = ((mainCamFogConfTopColor >>> 16 & 255) : UInt) / (255 : UInt);
        var var41: Float = ((mainCamFogConfTopColor >>> 8 & 255) : UInt) / (255 : UInt);
        var var46: Float = ((mainCamFogConfTopColor & 255) : UInt) / (255 : UInt);
        var var53: Float = ((otherCamFogConfTopColor >>> 16 & 255) : UInt) / (255 : UInt);
        var var60: Float = ((otherCamFogConfTopColor >>> 8 & 255) : UInt) / (255 : UInt);
        var var65: Float = ((otherCamFogConfTopColor & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, blend));
        var var86: Int = Std.int((var34 + (var53 - var34) * min2) * 255.0) << 16 | Std.int((var41 + (var60 - var41) * min2) * 255.0) << 8 | Std.int((var46 + (var65 - var46) * min2) * 255.0);
        var mainCamFogConfTopAlpha: Float = this.mainCamFogConf.topAlpha;
        var var97: Int = var86 & 16777215 | Std.int((mainCamFogConfTopAlpha + (this.otherCamFogConf.topAlpha - mainCamFogConfTopAlpha) * blend) * 255.0) << 24;
        camFogShaderTopColor__.x = (var97 >> 16 & 255) / 255.0;
        camFogShaderTopColor__.y = (var97 >> 8 & 255) / 255.0;
        camFogShaderTopColor__.z = (var97 & 255) / 255.0;
        camFogShaderTopColor__.w = (var97 >>> 24) / 255.0;
        var camFogShaderBotColor__: h3d.Vector = this.camFogShader.botColor__;
        var mainCamFogConfBotColor: Int = this.mainCamFogConf.botColor;
        var otherCamFogConfBotColor: Int = this.otherCamFogConf.botColor;
        var var135: Float = ((mainCamFogConfBotColor >>> 16 & 255) : UInt) / (255 : UInt);
        var var143: Float = ((mainCamFogConfBotColor >>> 8 & 255) : UInt) / (255 : UInt);
        var var149: Float = ((mainCamFogConfBotColor & 255) : UInt) / (255 : UInt);
        var var157: Float = ((otherCamFogConfBotColor >>> 16 & 255) : UInt) / (255 : UInt);
        var var165: Float = ((otherCamFogConfBotColor >>> 8 & 255) : UInt) / (255 : UInt);
        var var171: Float = ((otherCamFogConfBotColor & 255) : UInt) / (255 : UInt);
        var min3: Float = Math.min(1.0, Math.max(0.0, blend));
        var var200: Int = Std.int((var135 + (var157 - var135) * min3) * 255.0) << 16 | Std.int((var143 + (var165 - var143) * min3) * 255.0) << 8 | Std.int((var149 + (var171 - var149) * min3) * 255.0);
        var mainCamFogConfBotAlpha: Float = this.mainCamFogConf.botAlpha;
        var var215: Int = var200 & 16777215 | Std.int((mainCamFogConfBotAlpha + (this.otherCamFogConf.botAlpha - mainCamFogConfBotAlpha) * blend) * 255.0) << 24;
        camFogShaderBotColor__.x = (var215 >> 16 & 255) / 255.0;
        camFogShaderBotColor__.y = (var215 >> 8 & 255) / 255.0;
        camFogShaderBotColor__.z = (var215 & 255) / 255.0;
        camFogShaderBotColor__.w = (var215 >>> 24) / 255.0;
    }

    public function updateAmbientLight(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeAmbient: Int = this.mainBiome.ambient;
        var otherBiomeAmbient: Int = this.otherBiome.ambient;
        var var38: Float = ((mainBiomeAmbient >>> 16 & 255) : UInt) / (255 : UInt);
        var var45: Float = ((mainBiomeAmbient >>> 8 & 255) : UInt) / (255 : UInt);
        var var50: Float = ((mainBiomeAmbient & 255) : UInt) / (255 : UInt);
        var var57: Float = ((otherBiomeAmbient >>> 16 & 255) : UInt) / (255 : UInt);
        var var64: Float = ((otherBiomeAmbient >>> 8 & 255) : UInt) / (255 : UInt);
        var var69: Float = ((otherBiomeAmbient & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var ambientColorLerped: Int = Std.int((var38 + (var57 - var38) * min2) * 255.0) << 16 | Std.int((var45 + (var64 - var45) * min2) * 255.0) << 8 | Std.int((var50 + (var69 - var50) * min2) * 255.0);
        var mainBiomeAmbientScale: Float = cast(this.mainBiome.ambientScale, Float);
        var ambientScale: Float = mainBiomeAmbientScale + (cast(this.otherBiome.ambientScale, Float) - mainBiomeAmbientScale) * blendRatio;
        var var96: Float = ambientScale / 255.0;
        var var101: Float = (ambientColorLerped >> 16 & 255) * var96;
        var var106: Float = (ambientColorLerped >> 8 & 255) * var96;
        var var109: Float = (ambientColorLerped & 255) * var96;
        var var110: Float = (ambientColorLerped >>> 24) * var96;
        var scrollerAmbientLight: h3d.Vector = this.level.scroller.ambientLight;
        scrollerAmbientLight.x = var101;
        scrollerAmbientLight.y = var106;
        scrollerAmbientLight.z = var109;
        scrollerAmbientLight.w = ambientScale;
    }

    public function updateShadows(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeCelShadow: Int = this.mainBiome.celShadow;
        var otherBiomeCelShadow: Int = this.otherBiome.celShadow;
        var var33: Float = ((mainBiomeCelShadow >>> 16 & 255) : UInt) / (255 : UInt);
        var var40: Float = ((mainBiomeCelShadow >>> 8 & 255) : UInt) / (255 : UInt);
        var var45: Float = ((mainBiomeCelShadow & 255) : UInt) / (255 : UInt);
        var var52: Float = ((otherBiomeCelShadow >>> 16 & 255) : UInt) / (255 : UInt);
        var var59: Float = ((otherBiomeCelShadow >>> 8 & 255) : UInt) / (255 : UInt);
        var var64: Float = ((otherBiomeCelShadow & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var var86: Float = var33 + (var52 - var33) * min2;
        var var87: Float = var40 + (var59 - var40) * min2;
        var var88: Float = var45 + (var64 - var45) * min2;
        var shadowColorBlend: Int = Std.int(var86 * 255.0) << 16 | Std.int(var87 * 255.0) << 8 | Std.int(var88 * 255.0);
        var scrollerShadowColor: h3d.Vector = this.level.scroller.shadowColor;
        var var92: Int = -16777216 | shadowColorBlend;
        scrollerShadowColor.x = ((-16777216 | shadowColorBlend) >> 16 & 255) / 255.0;
        scrollerShadowColor.y = (var92 >> 8 & 255) / 255.0;
        scrollerShadowColor.z = (var92 & 255) / 255.0;
        scrollerShadowColor.w = (var92 >>> 24) / 255.0;
    }

    public function updateAmbientFog(): Void {
        var blendRatio: Float = this.getViewportBlendRatio();
        var mainBiomeFogScale: Float = this.mainBiome.fogScale;
        this.level.scroller.fogFactor = mainBiomeFogScale + (this.otherBiome.fogScale - mainBiomeFogScale) * blendRatio;
        var mainBiomeFog: UInt = this.mainBiome.fog;
        var otherBiomeFog: UInt = this.otherBiome.fog;
        var var43: Float = (mainBiomeFog >>> 16 & 255) / (255 : UInt);
        var var50: Float = (mainBiomeFog >>> 8 & 255) / (255 : UInt);
        var var55: Float = (mainBiomeFog & 255) / (255 : UInt);
        var var62: Float = (otherBiomeFog >>> 16 & 255) / (255 : UInt);
        var var69: Float = (otherBiomeFog >>> 8 & 255) / (255 : UInt);
        var var74: Float = (otherBiomeFog & 255) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var rtMix0 = (var43 + (var62 - var43) * min2);
        var rtMix1 = (var50 + (var69 - var50) * min2);
        var rtMix2 = (var55 + (var74 - var55) * min2);
        var rtScale0 = rtMix0 * 255.0;
        var rtScale1 = rtMix1 * 255.0;
        var rtScale2 = rtMix2 * 255.0;
        var fogColorBlend: Int = Std.int(rtScale0) << 16 | Std.int(rtScale1) << 8 | Std.int(rtScale2);
        var scrollerFogColor: h3d.Vector = this.level.scroller.fogColor;
        var var99: Int = -16777216 | fogColorBlend;
        scrollerFogColor.x = (var99 >> 16 & 255) / 255.0;
        scrollerFogColor.y = (var99 >> 8 & 255) / 255.0;
        scrollerFogColor.z = (var99 & 255) / 255.0;
        scrollerFogColor.w = (var99 >>> 24) / 255.0;
        var fogColor__2: h3d.Vector = RecoveredField.read(this.level.scroller.lightCombine.shader, (null : CombineLight)).fogColor__;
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
        var var41: Float = ((mainBiomeSmoke >>> 16 & 255) : UInt) / (255 : UInt);
        var var48: Float = ((mainBiomeSmoke >>> 8 & 255) : UInt) / (255 : UInt);
        var var53: Float = ((mainBiomeSmoke & 255) : UInt) / (255 : UInt);
        var var60: Float = ((otherBiomeSmoke >>> 16 & 255) : UInt) / (255 : UInt);
        var var67: Float = ((otherBiomeSmoke >>> 8 & 255) : UInt) / (255 : UInt);
        var var72: Float = ((otherBiomeSmoke & 255) : UInt) / (255 : UInt);
        var min2: Float = Math.min(1.0, Math.max(0.0, blendRatio));
        var smokeColorLerped: Int = Std.int((var41 + (var60 - var41) * min2) * 255.0) << 16 | Std.int((var48 + (var67 - var48) * min2) * 255.0) << 8 | Std.int((var53 + (var72 - var53) * min2) * 255.0);
        var var94: Int = -16777216 | smokeColorLerped;
        this.smokeColor = new h3d.Vector((var94 >> 16 & 255) * 0.00392156862745098, (var94 >> 8 & 255) * 0.00392156862745098, (var94 & 255) * 0.00392156862745098, (var94 >>> 24) * 0.00392156862745098);
        var tgSmokeColor: h3d.Vector = this.tgSmoke.color;
        var smokeColor2: h3d.Vector = this.smokeColor;
        tgSmokeColor.x = smokeColor2.x;
        tgSmokeColor.y = smokeColor2.y;
        tgSmokeColor.z = smokeColor2.z;
        tgSmokeColor.w = smokeColor2.w;
    }
}
