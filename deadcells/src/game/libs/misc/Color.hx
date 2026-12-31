// This file has been completely decompiled.
package libs.misc;

class Color {
    public static var WHITE: { var b: Int; var g: Int; var r: Int; } = {r: 255, g: 255, b: 255};

    public static function capInt(c: Int, sat: Float, lum: Float): Int {
        var n: Int;
        var n2: Int;
        var n3: Int;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var n4: Int = c >> 16 & 255;
        var n5: Int = c >> 8 & 255;
        var n6: Int = c & 255;
        var value4: Float = n4 / 255.0;
        var value5: Float = n5 / 255.0;
        var value6: Float = n6 / 255.0;
        var value7: Float;
        if (value5 >= value4 && value6 >= value4) {
            value7 = value4;
        } else {
            if (value6 >= value5) {
                value7 = value5;
            } else {
                value7 = value6;
            }
        }
        var value8: Float;
        if (value4 >= value5 && value4 >= value6) {
            value8 = value4;
        } else {
            if (value5 >= value6) {
                value8 = value5;
            } else {
                value8 = value6;
            }
        }
        var value9: Float = value8 - value7;
        var value10: Float = 0.0;
        var sat2: Float = 0.0;
        var value11: Float = value8;
        if (value9 != 0.0) {
            sat2 = value9 / value8;
            var value12: Float = ((value8 - value4) / 6.0 + value9 / 2.0) / value9;
            var value13: Float = ((value8 - value5) / 6.0 + value9 / 2.0) / value9;
            var value14: Float = ((value8 - value6) / 6.0 + value9 / 2.0) / value9;
            if (value4 == value8) {
                value10 = value14 - value13;
            } else {
                if (value5 == value8) {
                    value10 = 0.3333333333333333 + value12 - value14;
                } else {
                    if (value6 == value8) {
                        value10 = 0.6666666666666666 + value13 - value12;
                    }
                }
            }
            if (value10 < 0.0) {
                value10 += 1.0;
            }
            if (value10 > 1.0) {
                value10 -= 1.0;
            }
        }
        if (sat < sat2) {
            sat2 = sat;
        }
        if (lum < value8) {
            value11 = lum;
        }
        if (sat2 == 0.0) {
            var n7: Int = Math.round(value11 * 255.0);
            n = n7;
            n2 = n7;
            n3 = n7;
        } else {
            var value15: Float = value10 * 6.0;
            var value16: Int = Math.floor(value15);
            var value17: Float = value11 * (1.0 - sat2);
            var value18: Float = value11 * (1.0 - sat2 * (value15 - value16));
            var value19: Float = value11 * (1.0 - sat2 * (1.0 - (value15 - value16)));
            if (value16 != 0 && value16 != 6) {
                if (value16 == 1) {
                    value = value18;
                    value2 = value11;
                    value3 = value17;
                } else if (value16 == 2) {
                    value = value17;
                    value2 = value11;
                    value3 = value19;
                } else if (value16 == 3) {
                    value = value17;
                    value2 = value18;
                    value3 = value11;
                } else if (value16 == 4) {
                    value = value19;
                    value2 = value17;
                    value3 = value11;
                } else {
                    value = value11;
                    value2 = value17;
                    value3 = value18;
                }
            } else {
                value = value11;
                value2 = value19;
                value3 = value17;
            }
            n3 = Math.round(value * 255.0);
            n2 = Math.round(value2 * 255.0);
            n = Math.round(value3 * 255.0);
        }
        return n3 << 16 | n2 << 8 | n;
    }

    public static function hue(c: { var b: Int; var g: Int; var r: Int; }, f: Float): { var b: Int; var g: Int; var r: Int; } {
        var value: Float = c.r / 255.0;
        var value2: Float = c.g / 255.0;
        var value3: Float = c.b / 255.0;
        var value4: Float;
        if (value2 >= value && value3 >= value) {
            value4 = value;
        } else {
            if (value3 >= value2) {
                value4 = value2;
            } else {
                value4 = value3;
            }
        }
        var value5: Float;
        if (value >= value2 && value >= value3) {
            value5 = value;
        } else {
            if (value2 >= value3) {
                value5 = value2;
            } else {
                value5 = value3;
            }
        }
        var value6: Float = value5 - value4;
        var value7: Float = 0.0;
        var value8: Float = 0.0;
        var value9: Float = 0.0;
        if (value6 != 0.0) {
            value8 = value6 / value5;
            var value10: Float = ((value5 - value) / 6.0 + value6 / 2.0) / value6;
            var value11: Float = ((value5 - value2) / 6.0 + value6 / 2.0) / value6;
            var value12: Float = ((value5 - value3) / 6.0 + value6 / 2.0) / value6;
            if (value == value5) {
                value7 = value12 - value11;
            } else {
                if (value2 == value5) {
                    value7 = 0.3333333333333333 + value10 - value12;
                } else {
                    if (value3 == value5) {
                        value7 = 0.6666666666666666 + value11 - value10;
                    }
                }
            }
            if (value7 < 0.0) {
                value7 += 1.0;
            }
            if (value7 > 1.0) {
                value7 -= 1.0;
            }
        }
        value7 += f;
        if (value7 > 1.0) {
            value7 = 1.0;
        }
        if (value7 < 0.0) {
            value7 = 0.0;
        }
        var result: { var b: Int; var g: Int; var r: Int; } = { r: 0, g: 0, b: 0 };
        var value13: Float = 0.0;
        var value14: Float = 0.0;
        var value15: Float = 0.0;
        if (value8 == 0.0) {
            result.r = result.g = result.b = Math.round(value5 * 255.0);
        } else {
            var value16: Float = value7 * 6.0;
            var value17: Int = Math.floor(value16);
            var value18: Float = value5 * (1.0 - value8);
            var value19: Float = value5 * (1.0 - value8 * (value16 - value17));
            var value20: Float = value5 * (1.0 - value8 * (1.0 - (value16 - value17)));
            if (value17 != 0 && value17 != 6) {
                if (value17 == 1) {
                    value13 = value19;
                    value14 = value5;
                    value15 = value18;
                } else if (value17 == 2) {
                    value13 = value18;
                    value14 = value5;
                    value15 = value20;
                } else if (value17 == 3) {
                    value13 = value18;
                    value14 = value19;
                    value15 = value5;
                } else if (value17 == 4) {
                    value13 = value20;
                    value14 = value18;
                    value15 = value5;
                } else {
                    value13 = value5;
                    value14 = value18;
                    value15 = value19;
                }
            } else {
                value13 = value5;
                value14 = value20;
                value15 = value18;
            }
            result.r = Math.round(value13 * 255.0);
            result.g = Math.round(value14 * 255.0);
            result.b = Math.round(value15 * 255.0);
        }
        return result;
    }

    public static function brightnessInt(cint: Int, delta: Float): Int {
        var brightness: { var b: Int; var g: Int; var r: Int; } = libs.misc.Color.brightness({ r: cint >> 16 & 255, g: cint >> 8 & 255, b: cint & 255 }, delta);
        return brightness.r << 16 | brightness.g << 8 | brightness.b;
    }

    public static function brightness(c: { var b: Int; var g: Int; var r: Int; }, delta: Float): { var b: Int; var g: Int; var r: Int; } {
        var value: Float;
        var value3: Float;
        var value4: Float;
        var value5: Float = c.r / 255.0;
        var value6: Float = c.g / 255.0;
        var value7: Float = c.b / 255.0;
        var value8: Float;
        if (value6 >= value5 && value7 >= value5) {
            value8 = value5;
        } else {
            if (value7 >= value6) {
                value8 = value6;
            } else {
                value8 = value7;
            }
        }
        var value9: Float;
        if (value5 >= value6 && value5 >= value7) {
            value9 = value5;
        } else {
            if (value6 >= value7) {
                value9 = value6;
            } else {
                value9 = value7;
            }
        }
        var value10: Float = value9 - value8;
        var value2: Float = 0.0;
        var value11: Float = 0.0;
        if (value10 != 0.0) {
            value11 = value10 / value9;
            var value12: Float = ((value9 - value5) / 6.0 + value10 / 2.0) / value10;
            var value13: Float = ((value9 - value6) / 6.0 + value10 / 2.0) / value10;
            var value14: Float = ((value9 - value7) / 6.0 + value10 / 2.0) / value10;
            if (value5 == value9) {
                value2 = value14 - value13;
            } else {
                if (value6 == value9) {
                    value2 = 0.3333333333333333 + value12 - value14;
                } else {
                    if (value7 == value9) {
                        value2 = 0.6666666666666666 + value13 - value12;
                    }
                }
            }
            if (value2 < 0.0) {
                value2 += 1.0;
            }
            if (value2 > 1.0) {
                value2 -= 1.0;
            }
        }
        var value15: Float;
        if (delta < 0.0) {
            value15 = value9 + delta;
            if (value9 + delta < 0.0) {
                value15 = 0.0;
            }
        } else {
            var d: Float = 1.0 - value9;
            if (delta < d) {
                value15 = value9 + delta;
            } else {
                value15 = 1.0;
                var value16: Float;
                value16 = value11 - (delta - d);
                value11 = value16;
                if (value16 < 0.0) {
                    value11 = 0.0;
                }
            }
        }
        var result: { var b: Int; var g: Int; var r: Int; } = { r: 0, g: 0, b: 0 };
        if (value11 == 0.0) {
            result.r = result.g = result.b = Math.round(value15 * 255.0);
        } else {
            var value17: Float = value2 * 6.0;
            var value18: Int = Math.floor(value17);
            var value19: Float = value15 * (1.0 - value11);
            var value20: Float = value15 * (1.0 - value11 * (value17 - value18));
            var value21: Float = value15 * (1.0 - value11 * (1.0 - (value17 - value18)));
            if (value18 != 0 && value18 != 6) {
                if (value18 == 1) {
                    value = value20;
                    value3 = value15;
                    value4 = value19;
                } else if (value18 == 2) {
                    value = value19;
                    value3 = value15;
                    value4 = value21;
                } else if (value18 == 3) {
                    value = value19;
                    value3 = value20;
                    value4 = value15;
                } else if (value18 == 4) {
                    value = value21;
                    value3 = value19;
                    value4 = value15;
                } else {
                    value = value15;
                    value3 = value19;
                    value4 = value20;
                }
            } else {
                value = value15;
                value3 = value21;
                value4 = value19;
            }
            result.r = Math.round(value * 255.0);
            result.g = Math.round(value3 * 255.0);
            result.b = Math.round(value4 * 255.0);
        }
        return result;
    }

    public static function interpolateInt(from: Int, to: Int, ratio: Float): Int {
        var value: Float = (from >>> 16 : UInt);
        var value2: Float = value + (((to >>> 16 : UInt) : Float) - value) * ratio;
        var value3: Float = ((from >>> 8 & 255) : UInt);
        var value4: Float = value3 + ((((to >>> 8 & 255) : UInt) : Float) - value3) * ratio;
        var value5: Float = ((from & 255) : UInt);
        var value6: Float = value5 + ((((to & 255) : UInt) : Float) - value5) * ratio;
        return Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) << 16 | Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) << 8 | Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
    }
}
