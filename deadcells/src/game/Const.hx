// This file has been completely decompiled.
import libs.Rand;

class Const {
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

    public static function getInfos(k: String): { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } {
        if (Data.truelle == null) {
            return null;
        }
        return cast Data.truelle.byId.get(k);
    }

    public static function getArray0(k: String): Array<Float> {
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get(k);
        }
        if (c == null) {
            return null;
        }
        return c.value0;
    }

    public static function getArray1(k: String): Array<Float> {
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get(k);
        }
        if (c == null) {
            return null;
        }
        return c.value1;
    }

    public static function getString0(k: String): String {
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get(k);
        }
        if (c == null) {
            return null;
        }
        var cValue0: Dynamic = c.value0;
        var var10: String;
        if (cValue0 == null) {
            var10 = null;
        } else {
            var10 = Std.string(cValue0);
        }
        return var10;
    }

    public static function getString1(k: String): String {
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get(k);
        }
        if (c == null) {
            return null;
        }
        var cValue1: Dynamic = c.value1;
        var var10: String;
        if (cValue1 == null) {
            var10 = null;
        } else {
            var10 = Std.string(cValue1);
        }
        return var10;
    }

    public static function getSubArray0(k: String): Array<Array<Float>> {
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get(k);
        }
        if (c == null) {
            return null;
        }
        return c.value0;
    }

    public static function getSubArray1(k: String): Array<Array<Float>> {
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get(k);
        }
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
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get(k);
        }
        if (c == null) {
            return 0.0;
        }
        var cValue0: Dynamic = c.value0;
        if (cValue0 == null) {
            return 0.0;
        }
        var typeof2: Type.ValueType = Type.typeof(cValue0);
        switch (typeof2) {
            case TInt, TFloat:
            case TBool:
                return (cast(cValue0, Bool) == true ? 1.0 : 0.0);
            case TClass(var13):
                if (var13 != hl.types.ArrayBase) {
                    if (var13 != String) {
                        return 0.0;
                    }
                    var var21: String;
                    if (cValue0 == null) {
                        var21 = null;
                    } else {
                        var21 = Std.string(cValue0);
                    }
                    return cast(Std.parseInt("0x" + var21.substr(1, 999)), Int);
                }
                var var16: Array<Float> = cValue0;
                if (var16.length == 1) {
                    return var16[0];
                }
                return (var16[0] + var16[1]) * 0.5;
            default:
                return 0.0;
        }
        return cast(cValue0, Float);
    }

    public static function getAverage1(k: String, rseed: Rand): Float {
        var c: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        if (Data.truelle == null) {
            c = null;
        } else {
            c = Data.truelle.byId.get(k);
        }
        if (c == null) {
            return 0.0;
        }
        var cValue1: Dynamic = c.value1;
        if (cValue1 == null) {
            return 0.0;
        }
        var typeof2: Type.ValueType = Type.typeof(cValue1);
        switch (typeof2) {
            case TInt, TFloat:
            case TBool:
                return (cast(cValue1, Bool) == true ? 1.0 : 0.0);
            case TClass(var13):
                if (var13 != hl.types.ArrayBase) {
                    if (var13 != String) {
                        return 0.0;
                    }
                    var var21: String;
                    if (cValue1 == null) {
                        var21 = null;
                    } else {
                        var21 = Std.string(cValue1);
                    }
                    return cast(Std.parseInt("0x" + var21.substr(1, 999)), Int);
                }
                var var16: Array<Float> = cValue1;
                if (var16.length == 1) {
                    return var16[0];
                }
                return (var16[0] + var16[1]) * 0.5;
            default:
                return 0.0;
        }
        return cast(cValue1, Float);
    }

    public static function getCooldownReduction(tier: Int): Float {
        return 0.8 * ((tier : Float) > 20 ? 1.0 : Math.pow((tier : Float) / 20, 0.33));
    }

    public static function getActionBasedCDR(baseSec: Float, incPerTier: Float, tier: Int, cap: Float): Float {
        var var4: Float = baseSec + (tier - 1) * incPerTier;
        return (var4 < cap ? var4 : cap);
    }

    public static function getActionBasedCDRFromItem(itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }, tier: Int): Float {
        var var2: Float = (itemInf.commonProps.scaledValueCap == null ? 999.0 : cast(itemInf.commonProps.scaledValueCap, Float));
        var var17: Float = cast(itemInf.commonProps.actcdr, Float) + (tier - 1) * cast(itemInf.commonProps.actcdrIncPerTier, Float);
        return (var17 < var2 ? var17 : var2);
    }

    public static function scaleHeroValueToTier(base: Dynamic, tier: Int): Float {
        var var5: Float;
        if (base == null) {
            var5 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(base);
            switch (typeof2) {
                case TInt, TFloat:
                    var5 = cast(base, Float);
                case TBool:
                    var5 = (cast(base, Bool) == true ? 1.0 : 0.0);
                case TClass(var12):
                    if (var12 != hl.types.ArrayBase) {
                        if (var12 != String) {
                            var5 = 0.0;
                        } else {
                            var var27: String;
                            if (base == null) {
                                var27 = null;
                            } else {
                                var27 = Std.string(base);
                            }
                            var5 = cast(Std.parseInt("0x" + var27.substr(1, 999)), Int);
                        }
                    } else {
                        var var15: Array<Float>;
                        var15 = base;
                        if (var15.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var41: Float;
                                var41 = var15[0];
                                var var19: Float;
                                if (null == null) {
                                    var19 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var51: Float;
                                    var51 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var51;
                                    var19 = 0.9 + ((Std.int(var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var63: Float;
                                var63 = var41 * var19;
                                var var76: Float;
                                if (Type.typeof(var15[0]) == Type.ValueType.TInt) {
                                    var76 = Std.int((var63 > 0.0 ? var63 + 0.5 : (var63 < 0.0 ? var63 - 0.5 : 0.0)));
                                } else {
                                    var76 = var63;
                                }
                                var5 = var76;
                            } else {
                                var5 = var15[0];
                            }
                        } else {
                            if (false) {
                                var5 = (var15[0] + var15[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var94: Float;
                                    var94 = var15[0];
                                    var5 = var94 + Math.random() * (var15[1] - var94);
                                } else {
                                    var var110: Float;
                                    var110 = var15[0];
                                    var var118: Float;
                                    var118 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var118;
                                    var5 = var110 + ((Std.int(var118) & 1073741823) : Int) % 10007 / 10007.0 * (var15[1] - var110);
                                }
                            }
                        }
                    }
                default:
                    var5 = 0.0;
            }
        }
        return var5 * Math.pow(1.15, tier - 1);
    }

    public static function scaleValueToTier(base: Dynamic, tier: Int, scaleFactor: Float): Float {
        var var6: Float;
        if (base == null) {
            var6 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(base);
            switch (typeof2) {
                case TInt, TFloat:
                    var6 = cast(base, Float);
                case TBool:
                    var6 = (cast(base, Bool) == true ? 1.0 : 0.0);
                case TClass(var13):
                    if (var13 != hl.types.ArrayBase) {
                        if (var13 != String) {
                            var6 = 0.0;
                        } else {
                            var var28: String;
                            if (base == null) {
                                var28 = null;
                            } else {
                                var28 = Std.string(base);
                            }
                            var6 = cast(Std.parseInt("0x" + var28.substr(1, 999)), Int);
                        }
                    } else {
                        var var16: Array<Float>;
                        var16 = base;
                        if (var16.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var42: Float;
                                var42 = var16[0];
                                var var20: Float;
                                if (null == null) {
                                    var20 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var52: Float;
                                    var52 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var52;
                                    var20 = 0.9 + ((Std.int(var52) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var64: Float;
                                var64 = var42 * var20;
                                var var77: Float;
                                if (Type.typeof(var16[0]) == Type.ValueType.TInt) {
                                    var77 = Std.int((var64 > 0.0 ? var64 + 0.5 : (var64 < 0.0 ? var64 - 0.5 : 0.0)));
                                } else {
                                    var77 = var64;
                                }
                                var6 = var77;
                            } else {
                                var6 = var16[0];
                            }
                        } else {
                            if (false) {
                                var6 = (var16[0] + var16[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var95: Float;
                                    var95 = var16[0];
                                    var6 = var95 + Math.random() * (var16[1] - var95);
                                } else {
                                    var var111: Float;
                                    var111 = var16[0];
                                    var var119: Float;
                                    var119 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var119;
                                    var6 = var111 + ((Std.int(var119) & 1073741823) : Int) % 10007 / 10007.0 * (var16[1] - var111);
                                }
                            }
                        }
                    }
                default:
                    var6 = 0.0;
            }
        }
        return var6 * Math.pow(scaleFactor, tier - 1);
    }

    public static function scaleMobValueToTier(base: Dynamic, tier: Int): Float {
        var var5: Float;
        if (base == null) {
            var5 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(base);
            switch (typeof2) {
                case TInt, TFloat:
                    var5 = cast(base, Float);
                case TBool:
                    var5 = (cast(base, Bool) == true ? 1.0 : 0.0);
                case TClass(var12):
                    if (var12 != hl.types.ArrayBase) {
                        if (var12 != String) {
                            var5 = 0.0;
                        } else {
                            var var27: String;
                            if (base == null) {
                                var27 = null;
                            } else {
                                var27 = Std.string(base);
                            }
                            var5 = cast(Std.parseInt("0x" + var27.substr(1, 999)), Int);
                        }
                    } else {
                        var var15: Array<Float>;
                        var15 = base;
                        if (var15.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var41: Float;
                                var41 = var15[0];
                                var var19: Float;
                                if (null == null) {
                                    var19 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var51: Float;
                                    var51 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var51;
                                    var19 = 0.9 + ((Std.int(var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var63: Float;
                                var63 = var41 * var19;
                                var var76: Float;
                                if (Type.typeof(var15[0]) == Type.ValueType.TInt) {
                                    var76 = Std.int((var63 > 0.0 ? var63 + 0.5 : (var63 < 0.0 ? var63 - 0.5 : 0.0)));
                                } else {
                                    var76 = var63;
                                }
                                var5 = var76;
                            } else {
                                var5 = var15[0];
                            }
                        } else {
                            if (false) {
                                var5 = (var15[0] + var15[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var94: Float;
                                    var94 = var15[0];
                                    var5 = var94 + Math.random() * (var15[1] - var94);
                                } else {
                                    var var110: Float;
                                    var110 = var15[0];
                                    var var118: Float;
                                    var118 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var118;
                                    var5 = var110 + ((Std.int(var118) & 1073741823) : Int) % 10007 / 10007.0 * (var15[1] - var110);
                                }
                            }
                        }
                    }
                default:
                    var5 = 0.0;
            }
        }
        return var5 * Math.pow(1.09, tier - 1) * (1.0 + (tier - 1) * 0.55);
    }

    public static function scaleMobLifeToTier(base: Dynamic, tier: Int): Float {
        var var5: Float;
        if (base == null) {
            var5 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(base);
            switch (typeof2) {
                case TInt, TFloat:
                    var5 = cast(base, Float);
                case TBool:
                    var5 = (cast(base, Bool) == true ? 1.0 : 0.0);
                case TClass(var12):
                    if (var12 != hl.types.ArrayBase) {
                        if (var12 != String) {
                            var5 = 0.0;
                        } else {
                            var var27: String;
                            if (base == null) {
                                var27 = null;
                            } else {
                                var27 = Std.string(base);
                            }
                            var5 = cast(Std.parseInt("0x" + var27.substr(1, 999)), Int);
                        }
                    } else {
                        var var15: Array<Float>;
                        var15 = base;
                        if (var15.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var41: Float;
                                var41 = var15[0];
                                var var19: Float;
                                if (null == null) {
                                    var19 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var51: Float;
                                    var51 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var51;
                                    var19 = 0.9 + ((Std.int(var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var63: Float;
                                var63 = var41 * var19;
                                var var76: Float;
                                if (Type.typeof(var15[0]) == Type.ValueType.TInt) {
                                    var76 = Std.int((var63 > 0.0 ? var63 + 0.5 : (var63 < 0.0 ? var63 - 0.5 : 0.0)));
                                } else {
                                    var76 = var63;
                                }
                                var5 = var76;
                            } else {
                                var5 = var15[0];
                            }
                        } else {
                            if (false) {
                                var5 = (var15[0] + var15[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var94: Float;
                                    var94 = var15[0];
                                    var5 = var94 + Math.random() * (var15[1] - var94);
                                } else {
                                    var var110: Float;
                                    var110 = var15[0];
                                    var var118: Float;
                                    var118 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var118;
                                    var5 = var110 + ((Std.int(var118) & 1073741823) : Int) % 10007 / 10007.0 * (var15[1] - var110);
                                }
                            }
                        }
                    }
                default:
                    var5 = 0.0;
            }
        }
        return var5 * Math.pow(1.08, tier - 1) * (1.0 + (tier - 1) * 0.12);
    }

    public static var SCALE_FACTORS_CACHES: haxe.Constraints.IMap<Dynamic, Dynamic>;

    public static function initCache(): Void {
        var var15: Array<Float>;
        var var61: Array<Float>;
        var lifeBonuses: Array<Float>;
        var var19: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var76: Float;
        var var22: Array<Float>;
        var delta: Float;
        var lifeBonusesLength: Int;
        var var23: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var96: Array<Float>;
        var cap: Float;
        var var30: Float;
        var var28: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var var111: Array<Float>;
        var get3: Array<Float>;
        var get4: Array<Float>;
        var get5: Array<Float>;
        var get2: Array<Float>;
        var n: Int = Std.int(cast 75);
        Const.SCALE_FACTORS_CACHES = new haxe.ds.StringMap<Dynamic>();
        var idx: Int = 0;
        var tid_src = ["Brutality", "Tactic", "Survival"];
        var varArr0_631 = tid_src;
        var varI0_631: Int = 0;
        while (true) {
            if (varI0_631 >= varArr0_631.length) break;
            var tid = varArr0_631[varI0_631++];
            var15 = ([] : Array<Float>);
            if (n > 0) {
                var15[n - 1] = cast(null, Float);
            }
            Const.SCALE_FACTORS_CACHES.set(tid, var15);
            var61 = ([] : Array<Float>);
            if (n > 0) {
                var61[n - 1] = cast(null, Float);
            }
            lifeBonuses = var61;
            if (Data.truelle == null) {
                var19 = null;
            } else {
                var19 = Data.truelle.byId.get("HeroLifeStartScale");
            }
            var76 = cast 0;
            if (var19 == null) {
                var22 = null;
            } else {
                var22 = var19.value0;
            }
            delta = var76 - var22[idx];
            lifeBonusesLength = lifeBonuses.length;
            for (t in 1...lifeBonusesLength) {
                if (t <= 1) {
                    lifeBonuses[t] = 0.0;
                } else {
                    if (Data.truelle == null) {
                        var23 = null;
                    } else {
                        var23 = Data.truelle.byId.get("HeroLifeTierCap");
                    }
                    if (var23 == null) {
                        var96 = null;
                    } else {
                        var96 = var23.value0;
                    }
                    cap = var96[idx];
                    if (cap < t - 1) {
                        var30 = cast 0;
                    } else {
                        if (Data.truelle == null) {
                            var28 = null;
                        } else {
                            var28 = Data.truelle.byId.get("HeroLifeStartScale");
                        }
                        if (var28 == null) {
                            var111 = null;
                        } else {
                            var111 = var28.value0;
                        }
                        var30 = var111[idx] + (t - 2) / (cap - 1.0) * delta;
                    }
                    lifeBonuses[t] = var30;
                }
            }
            get3 = Const.SCALE_FACTORS_CACHES.get(tid);
            get3[0] = 1.0;
            get4 = Const.SCALE_FACTORS_CACHES.get(tid);
            get4[1] = 1.0;
            for (t in 2...n) {
                get5 = Const.SCALE_FACTORS_CACHES.get(tid);
                get2 = Const.SCALE_FACTORS_CACHES.get(tid);
                get5[t] = get2[t - 1] + lifeBonuses[t];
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
        var var13: Int = 0;
        var t: Int;
        var var23: Float;
        var var58: Float;
        var scaledHealthBonus: Float = 0.0;
        if (inventory != null && inventory.hasItem("P_ScaledHealth")) {
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get("P_ScaledHealth");
            var infTier1: String = inf.tier1;
            var var131: Int;
            switch (infTier1) {
                case "Brutality":
                    t = brutalityTier;
                    var131 = brutalityTier;
                case "Survival":
                    t = survivalTier;
                    var131 = survivalTier;
                case "Tactic":
                    t = tacticTier;
                    var131 = tacticTier;
                default:
                    var131 = var13;
            }
            var scaleValueToTier2: Float = Const.scaleValueToTier(inf.props.prct, var131, cast(inf.commonProps.customScaling, Float));
            var commonPropsScaledValueCap: Float = cast(inf.commonProps.scaledValueCap, Float);
            if (scaleValueToTier2 < commonPropsScaledValueCap) {
                var23 = scaleValueToTier2;
            } else {
                var23 = commonPropsScaledValueCap;
            }
            scaledHealthBonus = var23;
        }
        var var46: Float = base * Const.getLifeScalingFromTier("Brutality", brutalityTier) * Const.getLifeScalingFromTier("Tactic", tacticTier) * Const.getLifeScalingFromTier("Survival", survivalTier);
        if (inventory != null && inventory.hasItem("P_Health")) {
            var58 = 1.0 + cast((cast Data.item.byId.get("P_Health") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.prct, Float);
        } else {
            var58 = 1.0;
        }
        var var62: Float = var46 * var58 * (1.0 + scaledHealthBonus);
        return Std.int((var62 > 0.0 ? var62 + 0.5 : (var62 < 0.0 ? var62 - 0.5 : 0.0)));
    }

    public static function scaleMoneyToTier(price: Float, tier: Int, pretty: Null<Bool> = false): Int {
        var var4: Float = price + 100.0 * (tier - 1);
        var p: Int = Std.int((var4 > 0.0 ? var4 + 0.5 : (var4 < 0.0 ? var4 - 0.5 : 0.0)));
        if (cast(pretty, Bool)) {
            return Const.prettifyPrice(p);
        }
        return p;
    }

    public static inline function scaleCollectorBossDamage(dmg: Float): Float {
        return (cast 30000) * dmg / 100.0;
    }

    public static function prettifyPrice(v: Float): Int {
        if (v < 10.0) {
            if (v > 0.0) {
                var var3: Int;
                var3 = Std.int(v + 0.5);
                return (var3 < v ? var3 + 1 : var3);
            }
            if (v < 0.0) {
                var var13: Int;
                var13 = Std.int(v - 0.5);
                return (var13 < v ? var13 + 1 : var13);
            }
            return 0;
        } else {
            if (v < 500.0) {
                var var20: Float;
                var20 = v / 10.0;
                return Std.int((var20 > 0.0 ? var20 + 0.5 : (var20 < 0.0 ? var20 - 0.5 : 0.0))) * 10;
            }
            if (v < 5000.0) {
                var var30: Float;
                var30 = v / 50.0;
                return Std.int((var30 > 0.0 ? var30 + 0.5 : (var30 < 0.0 ? var30 - 0.5 : 0.0))) * 50;
            }
            var var40: Float = v / 100.0;
            return Std.int((var40 > 0.0 ? var40 + 0.5 : (var40 < 0.0 ? var40 - 0.5 : 0.0))) * 100;
        }
    }

}
