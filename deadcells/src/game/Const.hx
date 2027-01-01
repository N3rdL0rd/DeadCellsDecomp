// This file has been completely decompiled.
import haxe.macro.Expr;
#if macro
import haxe.macro.Context;
#else
import libs.Rand;
#end

class Const {
#if !macro
    public static var CDB_PATH: String = "data.cdb";
    public static var GLOBAL_FPS: Int = 60;
    public static var FIXED_FPS: Int = 30;
    public static var GRID: Int = 24;
    public static var GRID_INV: Float = 0.041666666666666664;
    public static var GRID_INV_MID: Float = 0.020833333333333332;
    public static var GOLDEN_RATIO: Float = 1.6180339887;
    public static var _INFINITE: Int = 99999;
    public static var INFINITE(get, never):Int;

    public static function get_INFINITE(): Int {
        return 99999;
    }

    public static var INFINITEf: Float = 99999.0;
    public static var VORONOI_EPSILON: Float = 0.1;
    public static var _uniq: Int = 0;
    public static var DP_BACKGROUND: Int = Const._uniq++;
    public static var DP_ROOM_WALLS_BG: Int = Const._uniq++;
    public static var DP_ROOM_WALLS: Int = Const._uniq++;
    public static var DP_ROOM_WALLS_FX: Int = Const._uniq++;
    public static var DP_ROOM_BACK_DECO: Int = Const._uniq++;
    public static var DP_ROOM_BACK: Int = Const._uniq++;
    public static var DP_ROOM_BACK_FX: Int = Const._uniq++;
    public static var DP_ROOM_MAIN_BACK: Int = Const._uniq++;
    public static var DP_ROOM_MAIN: Int = Const._uniq++;
    public static var DP_ROOM_MAIN_HERO: Int = Const._uniq++;
    public static var DP_ROOM_FRONT_HERO: Int = Const._uniq++;
    public static var DP_ROOM_MAIN_FX: Int = Const._uniq++;
    public static var DP_ROOM_FRONT: Int = Const._uniq++;
    public static var DP_ROOM_SMOKE: Int = Const._uniq++;
    public static var DP_FOREGROUND_BG: Int = Const._uniq++;
    public static var DP_FOREGROUND: Int = Const._uniq++;
    public static var DP_FOREGROUND_FX: Int = Const._uniq++;
    public static var DP_CTX_UI: Int = Const._uniq++;
    public static var DP_DEBUG: Int = Const._uniq++;
    public static var DP_MAX: Int = Const._uniq;
    public static var _uniq2: Int = 0;
    public static var ROOT_DP_MAIN: Int = Const._uniq2++;
    public static var ROOT_DP_MASK: Int = Const._uniq2++;
    public static var ROOT_DP_CTX_UI: Int = Const._uniq2++;
    public static var ROOT_DP_MENU: Int = Const._uniq2++;
    public static var ROOT_DP_HUD: Int = Const._uniq2++;
    public static var ROOT_DP_CINE_BARS: Int = Const._uniq2++;
    public static var ROOT_DP_DEBUG: Int = Const._uniq2++;
    public static var ROOT_DP_TWITCHVOTES: Int = Const._uniq2++;
    public static var ROOT_DP_MAX: Int = Const._uniq2++;
    public static var ROOT_DP_MAIN_MASK: Int = 100;
    public static var ROOT_DP_PAD_UI: Int = 101;

    public static function secToFrames(v: Float): Float {
        return 60.0 * v;
    }

    public static function framesToSec(v: Float): Float {
        return v / 60.0;
    }

    public static inline function gridToPix(v: Float): Float {
        return v * 24.0;
    }

    public static inline function pixToGrid(v: Float): Int {
        return Std.int(v * 0.041666666666666664);
    }

    public static function coordId(cx: Int, cy: Int): Int {
        return cx + 1024 + (cy + 1024) * 2048;
    }

    public static function getInfos(k: String): Data.Truelle {
        if (Data.truelle == null) {
            return null;
        }
        return Data.truelle.byId.get(k);
    }

    public static function getArray0(k: String): Array<Float> {
        var c: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get(k));
        if (c == null) {
            return null;
        }
        return c.value0;
    }

    public static function getArray1(k: String): Array<Float> {
        var c: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get(k));
        if (c == null) {
            return null;
        }
        return c.value1;
    }

    public static function getString0(k: String): String {
        var c: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get(k));
        if (c == null) {
            return null;
        }
        var cValue: Dynamic = c.value0;
        var cValue2: String = (cValue == null ? null : Std.string(cValue));
        return cValue2;
    }

    public static function getString1(k: String): String {
        var c: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get(k));
        if (c == null) {
            return null;
        }
        var cValue: Dynamic = c.value1;
        var cValue2: String = (cValue == null ? null : Std.string(cValue));
        return cValue2;
    }

    public static function getSubArray0(k: String): Array<Array<Float>> {
        var c: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get(k));
        if (c == null) {
            return null;
        }
        return c.value0;
    }

    public static function getSubArray1(k: String): Array<Array<Float>> {
        var c: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get(k));
        if (c == null) {
            return null;
        }
        return c.value1;
    }

    public static function getAdjustedMobTier(baseMobTier: Int, tierSum: Int): Int {
        return baseMobTier;
    }

    public static inline function getIdealMobTier(upgradesCount: Int): Int {
        return (upgradesCount < 1 ? 1 : upgradesCount);
    }

    public static function getAverage0(k: String, rseed: Rand): Float {
        var c: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get(k));
        if (c == null) {
            return 0.0;
        }
        var cValue: Dynamic = c.value0;
        if (cValue == null) {
            return 0.0;
        }
        var typeof: Type.ValueType = Type.typeof(cValue);
        switch (typeof) {
            case TInt, TFloat:
            case TBool:
                return (cast(cValue, Bool) == true ? 1.0 : 0.0);
            case TClass(var13):
                if (var13 != hl.types.ArrayBase) {
                    if (var13 != String) {
                        return 0.0;
                    }
                    var cValue2: String = (cValue == null ? null : Std.string(cValue));
                    return cast(Std.parseInt("0x" + cValue2.substr(1, 999)), Int);
                }
                var cValue3: Array<Float> = cValue;
                if (cValue3.length == 1) {
                    return cValue3[0];
                }
                return (cValue3[0] + cValue3[1]) * 0.5;
            default:
                return 0.0;
        }
        return cast(cValue, Float);
    }

    public static function getAverage1(k: String, rseed: Rand): Float {
        var c: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get(k));
        if (c == null) {
            return 0.0;
        }
        var cValue: Dynamic = c.value1;
        if (cValue == null) {
            return 0.0;
        }
        var typeof: Type.ValueType = Type.typeof(cValue);
        switch (typeof) {
            case TInt, TFloat:
            case TBool:
                return (cast(cValue, Bool) == true ? 1.0 : 0.0);
            case TClass(var13):
                if (var13 != hl.types.ArrayBase) {
                    if (var13 != String) {
                        return 0.0;
                    }
                    var cValue2: String = (cValue == null ? null : Std.string(cValue));
                    return cast(Std.parseInt("0x" + cValue2.substr(1, 999)), Int);
                }
                var cValue3: Array<Float> = cValue;
                if (cValue3.length == 1) {
                    return cValue3[0];
                }
                return (cValue3[0] + cValue3[1]) * 0.5;
            default:
                return 0.0;
        }
        return cast(cValue, Float);
    }

    public static function getCooldownReduction(tier: Int): Float {
        return 0.8 * ((tier : Float) > 20 ? 1.0 : Math.pow((tier : Float) / 20, 0.33));
    }

    public static function getActionBasedCDR(baseSec: Float, incPerTier: Float, tier: Int, cap: Float): Float {
        var value: Float = baseSec + (tier - 1) * incPerTier;
        return (value < cap ? value : cap);
    }

    public static function getActionBasedCDRFromItem(itemInf: Data.Item, tier: Int): Float {
        var scaledValueCap: Float = (itemInf.commonProps.scaledValueCap == null ? 999.0 : cast(itemInf.commonProps.scaledValueCap, Float));
        var value: Float = cast(itemInf.commonProps.actcdr, Float) + (tier - 1) * cast(itemInf.commonProps.actcdrIncPerTier, Float);
        return (value < scaledValueCap ? value : scaledValueCap);
    }

    public static function scaleHeroValueToTier(base: Dynamic, tier: Int): Float {
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var base2: Float;
        if (base == null) {
            base2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(base);
            switch (typeof) {
                case TInt, TFloat:
                    base2 = cast(base, Float);
                case TBool:
                    base2 = (cast(base, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var base3: Array<Float> = base;
                    if (base3.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            base2 = base3[0];
                        } else {
                            var base4: Float = base3[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value2: Float = base4 * value;
                            base2 = (Type.typeof(base3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                        }
                    } else {
                        if (flag) {
                            base2 = (base3[0] + base3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var base5: Float = base3[0];
                                var base6: Float = base3[1];
                                base2 = base5 + Math.random() * (base6 - base5);
                            } else {
                                var base7: Float = base3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                base2 = base7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (base3[1] - base7);
                            }
                        }
                    }
                case TClass(String):
                    base2 = cast(Std.parseInt("0x" + (base == null ? null : Std.string(base)).substr(1, 999)), Int);
                default:
                    base2 = 0.0;
            }
        }
        return base2 * Math.pow(1.15, tier - 1);
    }

    public static function scaleValueToTier(base: Dynamic, tier: Int, scaleFactor: Float): Float {
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var base2: Float;
        if (base == null) {
            base2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(base);
            switch (typeof) {
                case TInt, TFloat:
                    base2 = cast(base, Float);
                case TBool:
                    base2 = (cast(base, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var base3: Array<Float> = base;
                    if (base3.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            base2 = base3[0];
                        } else {
                            var base4: Float = base3[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value2: Float = base4 * value;
                            base2 = (Type.typeof(base3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                        }
                    } else {
                        if (flag) {
                            base2 = (base3[0] + base3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var base5: Float = base3[0];
                                var base6: Float = base3[1];
                                base2 = base5 + Math.random() * (base6 - base5);
                            } else {
                                var base7: Float = base3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                base2 = base7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (base3[1] - base7);
                            }
                        }
                    }
                case TClass(String):
                    base2 = cast(Std.parseInt("0x" + (base == null ? null : Std.string(base)).substr(1, 999)), Int);
                default:
                    base2 = 0.0;
            }
        }
        return base2 * Math.pow(scaleFactor, tier - 1);
    }

    public static function scaleMobValueToTier(base: Dynamic, tier: Int): Float {
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var base2: Float;
        if (base == null) {
            base2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(base);
            switch (typeof) {
                case TInt, TFloat:
                    base2 = cast(base, Float);
                case TBool:
                    base2 = (cast(base, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var base3: Array<Float> = base;
                    if (base3.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            base2 = base3[0];
                        } else {
                            var base4: Float = base3[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value2: Float = base4 * value;
                            base2 = (Type.typeof(base3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                        }
                    } else {
                        if (flag) {
                            base2 = (base3[0] + base3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var base5: Float = base3[0];
                                var base6: Float = base3[1];
                                base2 = base5 + Math.random() * (base6 - base5);
                            } else {
                                var base7: Float = base3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                base2 = base7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (base3[1] - base7);
                            }
                        }
                    }
                case TClass(String):
                    base2 = cast(Std.parseInt("0x" + (base == null ? null : Std.string(base)).substr(1, 999)), Int);
                default:
                    base2 = 0.0;
            }
        }
        return base2 * Math.pow(1.09, tier - 1) * (1.0 + (tier - 1) * 0.55);
    }

    public static function scaleMobLifeToTier(base: Dynamic, tier: Int): Float {
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var base2: Float;
        if (base == null) {
            base2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(base);
            switch (typeof) {
                case TInt, TFloat:
                    base2 = cast(base, Float);
                case TBool:
                    base2 = (cast(base, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var base3: Array<Float> = base;
                    if (base3.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            base2 = base3[0];
                        } else {
                            var base4: Float = base3[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value2: Float = base4 * value;
                            base2 = (Type.typeof(base3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                        }
                    } else {
                        if (flag) {
                            base2 = (base3[0] + base3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var base5: Float = base3[0];
                                var base6: Float = base3[1];
                                base2 = base5 + Math.random() * (base6 - base5);
                            } else {
                                var base7: Float = base3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                base2 = base7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (base3[1] - base7);
                            }
                        }
                    }
                case TClass(String):
                    base2 = cast(Std.parseInt("0x" + (base == null ? null : Std.string(base)).substr(1, 999)), Int);
                default:
                    base2 = 0.0;
            }
        }
        return base2 * Math.pow(1.08, tier - 1) * (1.0 + (tier - 1) * 0.12);
    }

    public static var SCALE_FACTORS_CACHES: haxe.Constraints.IMap<Dynamic, Dynamic>;

    public static function initCache(): Void {
        var n: Int = Std.int(75);
        Const.SCALE_FACTORS_CACHES = new haxe.ds.StringMap<Dynamic>();
        var idx: Int = 0;
        for (tid in ["Brutality", "Tactic", "Survival"]) {
            var values: Array<Float> = ([] : Array<Float>);
            if (n > 0) {
                values[n - 1] = cast(null, Float);
            }
            Const.SCALE_FACTORS_CACHES.set(tid, values);
            var values2: Array<Float> = ([] : Array<Float>);
            if (n > 0) {
                values2[n - 1] = cast(null, Float);
            }
            var lifeBonuses: Array<Float> = values2;
            var truelleData: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get("HeroLifeStartScale"));
            var values3: Array<Float> = (truelleData == null ? null : cast truelleData.value0);
            var delta: Float = 0 - values3[idx];
            for (t in 1...lifeBonuses.length) {
                if (t <= 1) {
                    lifeBonuses[t] = 0.0;
                } else {
                    var truelleData: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get("HeroLifeTierCap"));
                    var values4: Array<Float> = (truelleData == null ? null : cast truelleData.value0);
                    var cap: Float = values4[idx];
                    var value: Float;
                    if (cap < t - 1) {
                        value = 0;
                    } else {
                        var truelleData: Data.Truelle = (Data.truelle == null ? null : Data.truelle.byId.get("HeroLifeStartScale"));
                        var values5: Array<Float> = (truelleData == null ? null : cast truelleData.value0);
                        value = values5[idx] + (t - 2) / (cap - 1.0) * delta;
                    }
                    lifeBonuses[t] = value;
                }
            }
            (Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>)[0] = 1.0;
            (Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>)[1] = 1.0;
            for (t in 2...n) {
                (Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>)[t] = (Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>)[t - 1] + lifeBonuses[t];
            }
            idx++;
        }
    }

    public static inline function invalidateCache(): Void {
        Const.SCALE_FACTORS_CACHES = null;
    }

    public static function getLifeScalingFromTier(tid: String, t: Int): Float {
        if (Const.SCALE_FACTORS_CACHES == null) {
            Const.initCache();
        }
        if (t >= (Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>).length) {
            return (Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>)[(Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>).length - 1];
        }
        return (Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>)[t];
    }

    public static function hasLifeUpgradeAtTier(tid: String, t: Int): Bool {
        if (Const.SCALE_FACTORS_CACHES == null) {
            Const.initCache();
        }
        if (t <= 1) {
            return true;
        }
        return (Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>)[t] - (Const.SCALE_FACTORS_CACHES.get(tid) : Array<Float>)[t - 1] > 0.0;
    }

    public static function scaleHeroLifeToTier(base: Float, inventory: tool.Inventory, brutalityTier: Int, tacticTier: Int, survivalTier: Int): Int {
        var scaleValueToTier3: Float;
        var value: Float;
        var scaledHealthBonus: Float = 0.0;
        if (inventory != null && inventory.hasItem("P_ScaledHealth")) {
            var inf = Data.item.byId.get("P_ScaledHealth");
            var t: Int;
            switch ((inf.tier1Id.toString() : SwitchCases.TierCase)) {
                case Brutality:
                    t = brutalityTier;
                case Survival:
                    t = survivalTier;
                case Tactic:
                    t = tacticTier;
            }
            var scaleValueToTier: Float = Const.scaleValueToTier(inf.props.prct, t, cast(inf.commonProps.customScaling, Float));
            var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
            scaleValueToTier3 = (scaleValueToTier < commonPropsScaledValueCap ? scaleValueToTier : commonPropsScaledValueCap);
            scaledHealthBonus = scaleValueToTier3;
        }
        var value2: Float = base * Const.getLifeScalingFromTier("Brutality", brutalityTier) * Const.getLifeScalingFromTier("Tactic", tacticTier) * Const.getLifeScalingFromTier("Survival", survivalTier);
        value = (inventory != null && inventory.hasItem("P_Health") ? 1.0 + cast(Data.item.byId.get("P_Health").props.prct, Float) : 1.0);
        var value3: Float = value2 * value * (1.0 + scaledHealthBonus);
        return Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0)));
    }

    public static function scaleMoneyToTier(price: Float, tier: Int, pretty: Null<Bool> = false): Int {
        var value: Float = price + 100.0 * (tier - 1);
        var p: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
        if (cast(pretty, Bool)) {
            return Const.prettifyPrice(p);
        }
        return p;
    }

    extern public static inline function rollRange(range: Array<Float>, ?rng: libs.Rand): Float {
        var rangeRng: libs.Rand = rng;
        return if (range.length == 1) {
            if (Cdb.NO_RANDOM) {
                range[0];
            } else {
                var rolled: Float = range[0] * (rangeRng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rangeRng.rand() * 0.20000000000000007);
                Type.typeof(range[0]) == Type.ValueType.TInt ? libs.MLib.round(rolled) : rolled;
            }
        } else if (rangeRng == null) {
            var low: Float = range[0];
            var high: Float = range[1];
            low + Math.random() * (high - low);
        } else {
            var base: Float = range[0];
            base + rangeRng.rand() * (range[1] - base);
        };
    }

    extern public static inline function rollTier(range: Array<Float>, ?rng: libs.Rand, deterministic: Bool = false): Float {
        var rangeRng: libs.Rand = rng;
        return if (range.length == 1) {
            if (deterministic || Cdb.NO_RANDOM) {
                range[0];
            } else {
                var rolled: Float = range[0] * (rangeRng == null ? 0.9 + Math.random() * 0.20000000000000007 : 0.9 + rangeRng.rand() * 0.20000000000000007);
                Type.typeof(range[0]) == Type.ValueType.TInt ? libs.MLib.round(rolled) : rolled;
            }
        } else if (deterministic) {
            (range[0] + range[1]) * 0.5;
        } else if (rangeRng == null) {
            var low: Float = range[0];
            var high: Float = range[1];
            low + Math.random() * (high - low);
        } else {
            var base: Float = range[0];
            base + rangeRng.rand() * (range[1] - base);
        };
    }

    extern public static inline function toFloat(value: Dynamic, ?rng: libs.Rand, deterministic: Bool = false): Float {
        var tierRng: libs.Rand = rng;
        var tierDet: Bool = deterministic;
        return if (value == null) {
            0.0;
        } else {
            switch (Type.typeof(value)) {
                case TInt, TFloat:
                    cast(value, Float);
                case TBool:
                    cast(value, Bool) == true ? 1.0 : 0.0;
                case TClass(Array):
                    var arr: Array<Float> = cast value;
                    Const.rollTier(arr, tierRng, tierDet);
                case TClass(String):
                    cast(Std.parseInt("0x" + (value == null ? null : Std.string(value)).substr(1, 999)), Int);
                default:
                    0.0;
            }
        };
    }

    public static inline function scaleCollectorBossDamage(dmg: Float): Float {
        return (cast 30000) * dmg / 100.0;
    }

    public static function prettifyPrice(v: Float): Int {
        if (v < 10.0) {
            if (v > 0.0) {
                var n: Int = Std.int(v + 0.5);
                return (n < v ? n + 1 : n);
            }
            if (v < 0.0) {
                var n2: Int = Std.int(v - 0.5);
                return (n2 < v ? n2 + 1 : n2);
            }
            return 0;
        } else {
            if (v < 500.0) {
                var value: Float = v / 10.0;
                return Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))) * 10;
            }
            if (v < 5000.0) {
                var value2: Float = v / 50.0;
                return Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) * 50;
            }
            var value3: Float = v / 100.0;
            return Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) * 100;
        }
    }
#end

    #if macro
    static var truelle:Map<String, Dynamic>;

    static function constant(id:Expr, field:String):Expr {
        var name = switch (id.expr) {
            case EConst(CString(s)): s;
            default: Context.error("Expected a constant's id", id.pos);
        }
        if (truelle == null) {
            var path = Context.definedValue("resourcesPath") + "/data.cdb";
            Context.registerModuleDependency("Const", path);
            var sheets:Array<Dynamic> = haxe.Json.parse(sys.io.File.getContent(path)).sheets;
            truelle = new Map();
            for (sheet in sheets)
                if (sheet.name == "truelle")
                    for (line in (sheet.lines : Array<Dynamic>))
                        truelle.set(line.id, line);
        }
        var value:Dynamic = truelle.exists(name) ? Reflect.field(truelle.get(name), field) : null;
        if (value == null)
            Context.error('No $field for "$name" in the truelle sheet of data.cdb', id.pos);
        var literal = macro 0;
        literal.expr = EConst(Std.is(value, Int) ? CInt(Std.string(value)) : CFloat(Std.string(value)));
        return literal;
    }
    #end

    /* Constants of the `truelle` sheet of data.cdb, fixed when the game is compiled. */

    public static macro function value0(id:Expr):Expr {
        return constant(id, "value0");
    }

    public static macro function value1(id:Expr):Expr {
        return constant(id, "value1");
    }

    public static macro function color(id:Expr):Expr {
        return constant(id, "color");
    }
}

