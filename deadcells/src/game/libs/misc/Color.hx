// This file has been completely decompiled.
package libs.misc;

class Color {
    public static var WHITE: { var b: Int; var g: Int; var r: Int; } = {r: 255, g: 255, b: 255};

    public static function capInt(c: Int, sat: Float, lum: Float): Int {
        var var44: Float;
        var var11: Float;
        var var82: Int;
        var var83: Int;
        var var84: Int;
        var var99: Float;
        var var100: Float;
        var var101: Float;
        var var39: Float = (c >> 16 & 255) / 255.0;
        var var41: Float = (c >> 8 & 255) / 255.0;
        var var43: Float = (c & 255) / 255.0;
        if (var41 >= var39 && var43 >= var39) {
            var44 = var39;
        } else {
            if (var43 >= var41) {
                var44 = var41;
            } else {
                var44 = var43;
            }
        }
        if (var39 >= var41 && var39 >= var43) {
            var11 = var39;
        } else {
            if (var41 >= var43) {
                var11 = var41;
            } else {
                var11 = var43;
            }
        }
        var var12: Float = var11 - var44;
        var var13: Float = 0.0;
        var var14: Float = 0.0;
        var var45: Float = var11;
        if (var12 != 0.0) {
            var14 = var12 / var11;
            var var51: Float = ((var11 - var39) / 6.0 + var12 / 2.0) / var12;
            var var57: Float = ((var11 - var41) / 6.0 + var12 / 2.0) / var12;
            var var63: Float = ((var11 - var43) / 6.0 + var12 / 2.0) / var12;
            if (var39 == var11) {
                var13 = var63 - var57;
            } else {
                if (var41 == var11) {
                    var13 = 0.3333333333333333 + var51 - var63;
                } else {
                    if (var43 == var11) {
                        var13 = 0.6666666666666666 + var57 - var51;
                    }
                }
            }
            if (var13 < 0.0) {
                var13 += 1.0;
            }
            if (var13 > 1.0) {
                var13 -= 1.0;
            }
        }
        if (sat < var14) {
            var14 = sat;
        }
        if (lum < var11) {
            var45 = lum;
        }
        if (var14 == 0.0) {
            var var23: Int = Math.round(var45 * 255.0);
            var82 = var23;
            var83 = var23;
            var84 = var23;
        } else {
            var var86: Float = var13 * 6.0;
            var var87: Int = Math.floor(var13 * 6.0);
            var var89: Float = var45 * (1.0 - var14);
            var var91: Float = var45 * (1.0 - var14 * (var86 - var87));
            var var97: Float = var45 * (1.0 - var14 * (1.0 - (var86 - var87)));
            if (var87 != 0 && var87 != 6) {
                switch (var87) {
                    case 1:
                        var99 = var91;
                        var100 = var45;
                        var101 = var89;
                    case 2:
                        var99 = var89;
                        var100 = var45;
                        var101 = var97;
                    case 3:
                        var99 = var89;
                        var100 = var91;
                        var101 = var45;
                    case 4:
                        var99 = var97;
                        var100 = var89;
                        var101 = var45;
                    default:
                        var99 = var45;
                        var100 = var89;
                        var101 = var91;
                }
            } else {
                var99 = var45;
                var100 = var97;
                var101 = var89;
            }
            var84 = Math.round(var99 * 255.0);
            var83 = Math.round(var100 * 255.0);
            var82 = Math.round(var101 * 255.0);
        }
        return var84 << 16 | var83 << 8 | var82;
    }
    public static function hue(c: { var b: Int; var g: Int; var r: Int; }, f: Float): { var b: Int; var g: Int; var r: Int; } {
        var var34: Float;
        var var8: Float;
        var var93: Float;
        var var94: Float;
        var var95: Float;
        var var27: Float = c.r / 255.0;
        var var30: Float = c.g / 255.0;
        var var33: Float = c.b / 255.0;
        if (var30 >= var27 && var33 >= var27) {
            var34 = var27;
        } else {
            if (var33 >= var30) {
                var34 = var30;
            } else {
                var34 = var33;
            }
        }
        if (var27 >= var30 && var27 >= var33) {
            var8 = var27;
        } else {
            if (var30 >= var33) {
                var8 = var30;
            } else {
                var8 = var33;
            }
        }
        var var9: Float = var8 - var34;
        var var10: Float = 0.0;
        var var11: Float = 0.0;
        if (var9 != 0.0) {
            var11 = var9 / var8;
            var var40: Float = ((var8 - var27) / 6.0 + var9 / 2.0) / var9;
            var var46: Float = ((var8 - var30) / 6.0 + var9 / 2.0) / var9;
            var var52: Float = ((var8 - var33) / 6.0 + var9 / 2.0) / var9;
            if (var27 == var8) {
                var10 = var52 - var46;
            } else {
                if (var30 == var8) {
                    var10 = 0.3333333333333333 + var40 - var52;
                } else {
                    if (var33 == var8) {
                        var10 = 0.6666666666666666 + var46 - var40;
                    }
                }
            }
            if (var10 < 0.0) {
                var10 += 1.0;
            }
            if (var10 > 1.0) {
                var10 -= 1.0;
            }
        }
        var var64: Float = var10 + f;
        var var65: Float = var64;
        if (var64 > 1.0) {
            var65 = 1.0;
        }
        if (var64 < 0.0) {
            var65 = 0.0;
        }
        var var4: { var b: Int; var g: Int; var r: Int; } = { r: 0, g: 0, b: 0 };
        if (var11 == 0.0) {
            var4.r = var4.g = var4.b = Math.round(var8 * 255.0);
        } else {
            var var80: Float = var65 * 6.0;
            var var81: Int = Math.floor(var65 * 6.0);
            var var83: Float = var8 * (1.0 - var11);
            var var85: Float = var8 * (1.0 - var11 * (var80 - var81));
            var var91: Float = var8 * (1.0 - var11 * (1.0 - (var80 - var81)));
            if (var81 != 0 && var81 != 6) {
                switch (var81) {
                    case 1:
                        var93 = var85;
                        var94 = var8;
                        var95 = var83;
                    case 2:
                        var93 = var83;
                        var94 = var8;
                        var95 = var91;
                    case 3:
                        var93 = var83;
                        var94 = var85;
                        var95 = var8;
                    case 4:
                        var93 = var91;
                        var94 = var83;
                        var95 = var8;
                    default:
                        var93 = var8;
                        var94 = var83;
                        var95 = var85;
                }
            } else {
                var93 = var8;
                var94 = var91;
                var95 = var83;
            }
            var4.r = Math.round(var93 * 255.0);
            var4.g = Math.round(var94 * 255.0);
            var4.b = Math.round(var95 * 255.0);
        }
        return var4;
    }

    public static function brightnessInt(cint: Int, delta: Float): Int {
        var brightness2: { var b: Int; var g: Int; var r: Int; } = libs.misc.Color.brightness({ r: cint >> 16 & 255, g: cint >> 8 & 255, b: cint & 255 }, delta);
        return brightness2.r << 16 | brightness2.g << 8 | brightness2.b;
    }

    public static function brightness(c: { var b: Int; var g: Int; var r: Int; }, delta: Float): { var b: Int; var g: Int; var r: Int; } {
        var var34: Float;
        var var8: Float;
        var var66: Float;
        var var73: Float;
        var var100: Float;
        var var101: Float;
        var var102: Float;
        var var27: Float = c.r / 255.0;
        var var30: Float = c.g / 255.0;
        var var33: Float = c.b / 255.0;
        if (var30 >= var27 && var33 >= var27) {
            var34 = var27;
        } else {
            if (var33 >= var30) {
                var34 = var30;
            } else {
                var34 = var33;
            }
        }
        if (var27 >= var30 && var27 >= var33) {
            var8 = var27;
        } else {
            if (var30 >= var33) {
                var8 = var30;
            } else {
                var8 = var33;
            }
        }
        var var9: Float = var8 - var34;
        var var10: Float = 0.0;
        var var11: Float = 0.0;
        if (var9 != 0.0) {
            var11 = var9 / var8;
            var var40: Float = ((var8 - var27) / 6.0 + var9 / 2.0) / var9;
            var var46: Float = ((var8 - var30) / 6.0 + var9 / 2.0) / var9;
            var var52: Float = ((var8 - var33) / 6.0 + var9 / 2.0) / var9;
            if (var27 == var8) {
                var10 = var52 - var46;
            } else {
                if (var30 == var8) {
                    var10 = 0.3333333333333333 + var40 - var52;
                } else {
                    if (var33 == var8) {
                        var10 = 0.6666666666666666 + var46 - var40;
                    }
                }
            }
            if (var10 < 0.0) {
                var10 += 1.0;
            }
            if (var10 > 1.0) {
                var10 -= 1.0;
            }
        }
        if (delta < 0.0) {
            var66 = var8 + delta;
            if (var8 + delta < 0.0) {
                var66 = 0.0;
            }
        } else {
            var d: Float = 1.0 - var8;
            if (delta < d) {
                var66 = var8 + delta;
            } else {
                var66 = 1.0;
                var73 = var11 - (delta - d);
                var11 = var73;
                if (var73 < 0.0) {
                    var11 = 0.0;
                }
            }
        }
        var var4: { var b: Int; var g: Int; var r: Int; } = { r: 0, g: 0, b: 0 };
        if (var11 == 0.0) {
            var4.r = var4.g = var4.b = Math.round(var66 * 255.0);
        } else {
            var var87: Float = var10 * 6.0;
            var var88: Int = Math.floor(var10 * 6.0);
            var var90: Float = var66 * (1.0 - var11);
            var var92: Float = var66 * (1.0 - var11 * (var87 - var88));
            var var98: Float = var66 * (1.0 - var11 * (1.0 - (var87 - var88)));
            if (var88 != 0 && var88 != 6) {
                switch (var88) {
                    case 1:
                        var100 = var92;
                        var101 = var66;
                        var102 = var90;
                    case 2:
                        var100 = var90;
                        var101 = var66;
                        var102 = var98;
                    case 3:
                        var100 = var90;
                        var101 = var92;
                        var102 = var66;
                    case 4:
                        var100 = var98;
                        var101 = var90;
                        var102 = var66;
                    default:
                        var100 = var66;
                        var101 = var90;
                        var102 = var92;
                }
            } else {
                var100 = var66;
                var101 = var98;
                var102 = var90;
            }
            var4.r = Math.round(var100 * 255.0);
            var4.g = Math.round(var101 * 255.0);
            var4.b = Math.round(var102 * 255.0);
        }
        return var4;
    }

    public static function interpolateInt(from: Int, to: Int, ratio: Float): Int {
        var var5: Float = (from >>> 16 : UInt);
        var var6: Float = var5 + (((to >>> 16 : UInt) : Float) - var5) * ratio;
        var var22: Float = ((from >>> 8 & 255) : UInt);
        var var8: Float = var22 + ((((to >>> 8 & 255) : UInt) : Float) - var22) * ratio;
        var var31: Float = ((from & 255) : UInt);
        var var10: Float = var31 + ((((to & 255) : UInt) : Float) - var31) * ratio;
        return Std.int((var6 > 0.0 ? var6 + 0.5 : (var6 < 0.0 ? var6 - 0.5 : 0.0))) << 16 | Std.int((var8 > 0.0 ? var8 + 0.5 : (var8 < 0.0 ? var8 - 0.5 : 0.0))) << 8 | Std.int((var10 > 0.0 ? var10 + 0.5 : (var10 < 0.0 ? var10 - 0.5 : 0.0)));
    }

}
